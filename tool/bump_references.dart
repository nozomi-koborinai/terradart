import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/cli/lint_override_command.dart'
    show loadLintDebtLedger;
import 'package:terradart_codegen/src/codegen/dropped_inputs.dart'
    show splitDroppedInputKey;
import 'package:terradart_codegen/src/codegen/wrapper_overrides/_registry.dart';
import 'package:terradart_migrate/terradart_migrate.dart';

import 'bump_api_surface.dart' show laneManifests;
import 'google_enum_sources.dart' show inputLabel, stringInputs, visitInputs;
import 'record_dropped_inputs.dart' show droppedInputDebtPath;
import 'reference_debt.dart';
import 'wrap_lanes.dart' show parseWrapLanes, providersPath, referenceDebtLanes;

const _exitUsage = 64;

/// What a bump's lanes hold before or after it.
class ReferenceState {
  const ReferenceState({
    this.typed = const {},
    this.strings = const {},
    this.paramOrder = const {},
    this.awaitingReview = const {},
    this.dropped = const {},
  });

  factory ReferenceState.fromJson(Map<String, dynamic> json) => ReferenceState(
    typed: (json['typed'] as Map).cast(),
    strings: (json['strings'] as List).cast<String>().toSet(),
    paramOrder: {
      for (final MapEntry(:key, :value) in (json['paramOrder'] as Map).entries)
        key as String: (value as List).cast<String>().toSet(),
    },
    awaitingReview: (json['awaitingReview'] as Map).cast(),
    dropped: (json['dropped'] as List).cast<String>().toSet(),
  );

  /// Input → the type it references.
  final Map<String, String> typed;
  final Set<String> strings;

  /// `<type>` or `data.<type>` → its override's `paramOrder`, when it has one.
  final Map<String, Set<String>> paramOrder;

  /// Input → its `awaiting-review:` line of [referenceDebtPath].
  final Map<String, String> awaitingReview;

  /// The keys of [droppedInputDebtPath].
  final Set<String> dropped;

  Map<String, Object> toJson() => {
    'typed': typed,
    'strings': strings.toList(),
    'paramOrder': {
      for (final MapEntry(:key, :value) in paramOrder.entries)
        key: value.toList(),
    },
    'awaitingReview': awaitingReview,
    'dropped': dropped.toList(),
  };
}

/// Guesses which string inputs name a resource. Wider than
/// `tool/reference_debt.dart` and wrong more often, so nothing blocks on it.
class ReferenceNet {
  ReferenceNet(List<MigrateManifest> manifests)
    : _catalog = resourceTypes(manifests) {
    for (final manifest in manifests) {
      final typeOf = {
        for (final entry in manifest.entries) entry.className: entry.tfType,
      };
      visitInputs(manifest, (key, slot) {
        final (_, type, path) = key;
        final leaf = path.split('.').last;
        if (slot.kind == MigrateSlotKind.reference) {
          final target = typeOf[slot.dartType] ?? '${slot.dartType}';
          ((_typed[leaf] ??= {})[target] ??= {}).add(type);
        } else if (slot.kind == MigrateSlotKind.scalar) {
          (_strings[leaf] ??= {}).add(type);
        }
      });
    }
  }

  final Set<String> _catalog;
  final _typed = <String, Map<String, Set<String>>>{};
  final _strings = <String, Set<String>>{};

  static final _suffix = RegExp(r'_(ids?|arns?|refs?|uris?|self_links?)$');

  /// Why the input at [path] of [type] may name a resource, or null.
  String? why(String type, String path) {
    if (referenceNamedBy(type, path, _catalog) case final target?) {
      return 'named after `$target`';
    }
    final leaf = path.split('.').last;
    final own = !path.contains('.');
    int others(Set<String> types) => types.where((t) => t != type).length;

    final strings = others(_strings[leaf] ?? const {});
    final targets = [
      for (final MapEntry(key: target, value: types)
          in (_typed[leaf] ?? const <String, Set<String>>{}).entries)
        if (others(types) case final n when n > 0) (target: target, types: n),
    ]..sort((a, b) => b.types.compareTo(a.types));
    final typed = targets.fold(0, (sum, t) => sum + t.types);
    if (typed > 0 && typed * 3 >= strings) {
      final (:target, :types) = targets.first;
      if (own && target == type) return null;
      return 'references `$target` on $types other '
          '${types == 1 ? 'type' : 'types'}';
    }

    final suffix = _suffix.firstMatch(leaf);
    if (suffix == null) return null;
    if (own && type.endsWith('_${leaf.substring(0, suffix.start)}')) {
      return null;
    }
    // A string on several types already was looked at and stayed a string.
    return typed == 0 && strings >= 3 ? null : 'ends in `${suffix[0]}`';
  }
}

ReferenceState readState(List<String> lanes) {
  final providersYaml = File(providersPath).readAsStringSync();
  final typed = <String, String>{};
  final strings = <String>{};
  for (final manifest in laneManifests(providersYaml, lanes)) {
    final filledByParent = inputsFilledByParent(manifest);
    visitInputs(manifest, (key, slot) {
      if (slot.kind == MigrateSlotKind.reference) {
        typed[inputLabel(key)] = '${slot.dartType}';
      }
    });
    strings.addAll([
      for (final MapEntry(:key, value: enumValues) in stringInputs(
        manifest,
      ).entries)
        if (enumValues == null && !filledByParent.contains(key))
          inputLabel(key),
    ]);
  }
  final debt = parseReferenceDebt(File(referenceDebtPath).readAsStringSync());
  return ReferenceState(
    typed: typed,
    strings: strings,
    paramOrder: {
      for (final lane in parseWrapLanes(providersYaml))
        if (lanes.contains(lane.name))
          if (loadWrapperOverrides(rootDir: lane.overridesRoot)
              case final loaded) ...{
            for (final MapEntry(key: type, :value) in loaded.resources.entries)
              if (value.paramOrder case final order?) type: order.toSet(),
            for (final MapEntry(key: type, :value)
                in loaded.dataSources.entries)
              if (value.paramOrder case final order?)
                'data.$type': order.toSet(),
          },
    },
    awaitingReview: {
      for (final lane in lanes)
        for (final MapEntry(key: input, value: reason)
            in (debt[lane] ?? const <String, String>{}).entries)
          if (reason.startsWith(awaitingReviewPrefix)) input: reason,
    },
    dropped: loadLintDebtLedger(droppedInputDebtPath).keys.toSet(),
  );
}

/// What a bump did with the inputs it added:
///
/// - `typed`: input → the class it references
/// - `paramOrder`: the typed ones the bump added to an override's `paramOrder`
/// - `awaitingReview`: input → its new [referenceDebtPath] line
/// - `maybe`: every other new string, and every new input left out of its
///   constructor, that [why] suspects → the suspicion
Map<String, Object> diffReferences(
  ReferenceState before,
  ReferenceState after,
  String? Function(String type, String path) why,
) {
  final typed = {
    for (final MapEntry(key: input, value: target) in after.typed.entries)
      if (!before.typed.containsKey(input)) input: target,
  };
  final awaitingReview = {
    for (final MapEntry(key: input, value: reason)
        in after.awaitingReview.entries)
      if (!before.awaitingReview.containsKey(input)) input: reason,
  };
  final maybe = <String, String>{};
  for (final input in after.strings) {
    if (before.strings.contains(input) || awaitingReview.containsKey(input)) {
      continue;
    }
    final [type, ...path] = input.replaceFirst('data.', '').split('.');
    if (why(type, path.join('.')) case final reason?) maybe[input] = reason;
  }
  for (final key in after.dropped.difference(before.dropped)) {
    final (:type, :input) = splitDroppedInputKey(key);
    if (why(type.replaceFirst('data.', ''), input) case final reason?) {
      maybe[key] = '$reason; not in the constructor, see $droppedInputDebtPath';
    }
  }
  return {
    'typed': typed,
    'paramOrder': [
      for (final MapEntry(key: type, value: order) in after.paramOrder.entries)
        if (before.paramOrder[type] case final old?)
          for (final input in order.difference(old))
            if (typed.containsKey('$type.$input')) '$type.$input',
    ],
    'awaitingReview': awaitingReview,
    'maybe': maybe,
  };
}

void main(List<String> args) {
  final flags = <String, String>{
    for (final a in args.skip(1))
      if (a.startsWith('--') && a.contains('='))
        a.substring(2, a.indexOf('=')): a.substring(a.indexOf('=') + 1),
  };
  final command = args.isEmpty ? null : args.first;
  final lanes = flags['lanes']?.split(',');
  final out = flags['out'];
  final before = flags['before'];
  if (lanes == null ||
      out == null ||
      !(command == 'dump' || command == 'diff' && before != null)) {
    stderr.writeln(
      'Usage: dart tool/bump_references.dart dump --lanes=<a,b> --out=<json>\n'
      '       dart tool/bump_references.dart diff --lanes=<a,b> '
      '--before=<json> --out=<json>',
    );
    exit(_exitUsage);
  }
  final now = readState(lanes);
  final Map<String, Object> result;
  if (before == null) {
    result = now.toJson();
  } else {
    final providersYaml = File(providersPath).readAsStringSync();
    final named = referenceDebtLanes(parseWrapLanes(providersYaml));
    final net = ReferenceNet(
      laneManifests(
        providersYaml,
        {
          for (final lane in lanes) ...{lane, ...?named[lane]},
        }.toList(),
      ),
    );
    result = diffReferences(
      ReferenceState.fromJson(
        jsonDecode(File(before).readAsStringSync()) as Map<String, dynamic>,
      ),
      now,
      net.why,
    );
    stdout.writeln(
      'references: ${(result['typed']! as Map).length} new typed, '
      '${(result['awaitingReview']! as Map).length} awaiting review, '
      '${(result['maybe']! as Map).length} other strings to look at',
    );
  }
  File(out)
    ..createSync(recursive: true)
    ..writeAsStringSync(const JsonEncoder.withIndent('  ').convert(result));
  stdout.writeln('wrote ${p.normalize(out)}');
}
