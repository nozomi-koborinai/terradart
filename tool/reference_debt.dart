import 'dart:convert';
import 'dart:io';

import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:yaml/yaml.dart';

import 'bump_api_surface.dart' show laneManifests;
import 'google_enum_sources.dart' show InputKey, inputLabel, stringInputs;
import 'wrap_lanes.dart'
    show parseWrapLanes, referenceDebtLanes, referenceTargetsPath;

const referenceDebtPath = 'tool/reference_debt.yaml';

/// The one reason `--fix` writes: a new input nobody has looked at yet.
const awaitingReviewPrefix = 'awaiting-review:';

/// A project, folder, billing account, AWS region or Azure subscription comes
/// from the environment, not from a resource of the same Stack.
const _ambientTargets = {
  'google_project',
  'google_folder',
  'google_billing_subaccount',
  'aws_account_region',
  'aws_directory_service_region',
  'aws_ssoadmin_region',
  'azurerm_subscription',
};

final _suffix = RegExp(
  r'_(ids?|refs?|names?|arns?|self_links?|uris?|urls?|links?)$',
);

String _singular(String name) => name.endsWith('ies')
    ? '${name.substring(0, name.length - 3)}y'
    : RegExp(r'(s|x|z|ch|sh)es$').hasMatch(name)
    ? name.substring(0, name.length - 2)
    : name.endsWith('s') && !name.endsWith('ss')
    ? name.substring(0, name.length - 1)
    : name;

/// The factory [leaf], an input of [type], is named after: one of the
/// type's own service (`google_compute_instance.resource_policies` →
/// `google_compute_resource_policy`), or any whole name (`kms_crypto_key`).
String? namedFactory(String type, String leaf, Set<String> catalog) {
  final stems = {
    leaf,
    leaf.replaceFirst(_suffix, ''),
  }.expand((s) => {s, _singular(s)});
  final parts = type.split('_');
  final provider = parts.first;
  final service = parts.skip(1).toList();
  for (var n = service.length - 1; n >= 0; n--) {
    final prefix = [provider, ...service.take(n)].join('_');
    for (final stem in stems) {
      final target = '${prefix}_$stem';
      if (catalog.contains(target)) return target;
    }
  }
  return null;
}

/// The resource the input at [path] of [type] is named after, unless it is the
/// type's own name or one of [_ambientTargets].
String? referenceNamedBy(String type, String path, Set<String> catalog) {
  final target = namedFactory(type, path.split('.').last, catalog);
  if (target == null || _ambientTargets.contains(target)) return null;
  return target == type && !path.contains('.') ? null : target;
}

/// The `(kind, type, path)` of every input a referenced parent also fills.
Set<InputKey> inputsFilledByParent(MigrateManifest manifest) => {
  for (final entry in manifest.entries)
    for (final slot in entry.slots)
      if (slot.defaultsFrom != null) (entry.kind, entry.tfType, slot.tfName),
};

/// Every plain string input of [manifest] that is named after a factory of
/// [catalog], as `<type>.<path>` (`data.<type>.<path>`) → that factory.
Map<String, String> untypedReferences(
  MigrateManifest manifest,
  Set<String> catalog,
) {
  final filledByParent = inputsFilledByParent(manifest);
  final out = <String, String>{};
  for (final MapEntry(key: input, value: enumValues) in stringInputs(
    manifest,
  ).entries) {
    if (enumValues != null || filledByParent.contains(input)) continue;
    final (_, type, path) = input;
    if (referenceNamedBy(type, path, catalog) case final target?) {
      out[inputLabel(input)] = target;
    }
  }
  return out;
}

Map<String, Map<String, String>> parseReferenceDebt(String source) {
  final doc = loadYaml(source);
  if (doc == null) return {};
  if (doc is! YamlMap || doc.values.any((v) => v is! YamlMap)) {
    throw const FormatException('$referenceDebtPath: expected lanes of inputs');
  }
  return {
    for (final MapEntry(key: lane, value: inputs) in doc.entries)
      '$lane': {
        for (final MapEntry(key: input, value: reason)
            in (inputs as YamlMap).entries)
          '$input': '$reason',
      },
  };
}

String renderReferenceDebt(Map<String, Map<String, String>> debt) {
  final out = StringBuffer()
    ..writeln('# Inputs named after a factory that stay strings, with why')
    ..writeln('# (tool/reference_debt.dart).')
    ..writeln('#')
    ..writeln('# To type one, add it to the `inputs:` of its lane in')
    ..writeln('# tool/reference_targets.yaml with the attribute the provider')
    ..writeln(
      '# docs or tests pass it, and re-run the wrap lane. A schema bump',
    )
    ..writeln('# records a new one as `$awaitingReviewPrefix`; replace that')
    ..writeln('# with the type or a reason. `--fix` drops an entry whose input')
    ..writeln('# is gone or typed, and never rewrites a reason.');
  for (final MapEntry(key: lane, value: inputs) in debt.entries) {
    if (inputs.isEmpty) continue;
    out.writeln('$lane:');
    for (final input in inputs.keys.toList()..sort()) {
      out.writeln('  $input: ${jsonEncode(inputs[input])}');
    }
  }
  return out.toString();
}

({Map<String, String> debt, List<String> missing, List<String> stale})
syncReferenceDebt(Map<String, String> debt, Map<String, String> untyped) => (
  debt: {
    for (final MapEntry(key: input, value: target) in untyped.entries)
      input: debt[input] ?? '$awaitingReviewPrefix is it a $target?',
  },
  missing: [
    for (final MapEntry(key: input, value: target) in untyped.entries)
      if (!debt.containsKey(input)) '$input (named after $target)',
  ],
  stale: [
    for (final input in debt.keys)
      if (!untyped.containsKey(input)) input,
  ],
);

Set<String> resourceTypes(List<MigrateManifest> manifests) => {
  for (final manifest in manifests)
    for (final entry in manifest.entries)
      if (entry.kind == CatalogKind.resource) entry.tfType,
};

/// Every checked lane of [providersYaml] → its [untypedReferences].
Map<String, Map<String, String>> untypedReferencesByLane(
  String providersYaml,
) => {
  for (final MapEntry(key: lane, value: lanes) in referenceDebtLanes(
    parseWrapLanes(providersYaml),
  ).entries)
    lane: () {
      final manifests = laneManifests(providersYaml, lanes);
      return untypedReferences(manifests.first, resourceTypes(manifests));
    }(),
};

void main(List<String> args) {
  final fix = args.contains('--fix');
  final providersYaml = File('tool/providers.yaml').readAsStringSync();
  final file = File(referenceDebtPath);
  final debt = parseReferenceDebt(
    file.existsSync() ? file.readAsStringSync() : '',
  );
  var failed = false;
  for (final MapEntry(key: lane, value: untyped) in untypedReferencesByLane(
    providersYaml,
  ).entries) {
    final (debt: next, :missing, :stale) = syncReferenceDebt(
      debt[lane] ?? const {},
      untyped,
    );
    debt[lane] = next;
    print(
      'reference_debt ($lane): ${next.length} strings, ${missing.length} '
      'without an entry, ${stale.length} stale',
    );
    if (fix) continue;
    for (final m in missing) {
      print('$m: type it in $referenceTargetsPath, or give the reason here');
    }
    for (final s in stale) {
      print('$s: stale, the input is typed or gone');
    }
    failed = failed || missing.isNotEmpty || stale.isNotEmpty;
  }
  if (fix) {
    file.writeAsStringSync(renderReferenceDebt(debt));
    print('wrote $referenceDebtPath');
  } else if (failed) {
    print('run: dart tool/reference_debt.dart --fix');
    exit(1);
  }
}
