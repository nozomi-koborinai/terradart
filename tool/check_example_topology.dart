import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart';

import 'example_synth_gates.dart' show synthExamples;
import 'quickstart_slugs.dart';

Future<void> main(List<String> args) async {
  final reuseTfOut = args.contains('--reuse-tf-out');
  final errors = <String>[];
  final config = _loadConfig(errors);
  if (errors.isNotEmpty) {
    _fail(errors);
  }

  final unwired = <String, Map<String, String>>{};
  final slugs = quickstartSlugs();
  final synthed = reuseTfOut ? null : await synthExamples(slugs);
  for (final slug in slugs) {
    final Map<String, dynamic>? json;
    if (synthed == null) {
      json = _readTfOut(slug, errors);
    } else {
      errors.addAll(synthed[slug]!.errors);
      json = synthed[slug]!.json;
    }
    if (json == null) continue;
    unwired[slug] = _unwiredMustReference(json, config.mustBeReferenced);
  }
  if (errors.isEmpty) {
    errors.addAll(topologyErrors(config.exceptions, unwired));
  }

  if (errors.isNotEmpty) {
    _fail(errors);
  }
  print(
    'check_example_topology: OK (${unwired.length} quickstart(s), '
    '${config.exceptions.length} exception(s))',
  );
}

const _configPath = 'tool/example_topology_allowlist.yaml';

/// The errors for the resources of each quickstart that no sibling references
/// ([unwired]: address to type; empty when all are wired).
///
/// Every quickstart must be wired unless [exceptions] gives it a reason. A
/// line there is stale once the quickstart is wired or gone.
List<String> topologyErrors(
  Map<String, String> exceptions,
  Map<String, Map<String, String>> unwired,
) => [
  for (final MapEntry(key: slug, value: resources) in unwired.entries)
    if (!exceptions.containsKey(slug))
      for (final MapEntry(key: address, value: type) in resources.entries)
        'examples/$slug: $address is not referenced by any sibling (expected '
            'incoming ref for $type); wire it through a `ref`, or give the '
            'reason under `exceptions` in $_configPath',
  for (final MapEntry(key: slug, value: reason) in exceptions.entries)
    if (!unwired.containsKey(slug))
      '$_configPath: `exceptions` names $slug, which is not an example; '
          'remove the line'
    else if (unwired[slug]!.isEmpty)
      '$_configPath: the exception for $slug is stale, every resource is '
          'wired now; remove the line'
    else if (reason.trim().isEmpty)
      '$_configPath: the exception for $slug needs a reason',
];

({Map<String, String> exceptions, Set<String> mustBeReferenced}) _loadConfig(
  List<String> errors,
) {
  final file = File(_configPath);
  if (!file.existsSync()) {
    errors.add('Missing ${file.path}');
    return (exceptions: {}, mustBeReferenced: {});
  }
  final doc = loadYaml(file.readAsStringSync());
  if (doc is! YamlMap) {
    errors.add('$_configPath: expected a map');
    return (exceptions: {}, mustBeReferenced: {});
  }

  Set<String> readList(String key) {
    final value = doc[key];
    if (value == null) return {};
    if (value is! YamlList) {
      errors.add('$_configPath: $key must be a list');
      return {};
    }
    return value.map((e) => e.toString()).toSet();
  }

  Map<String, String> readReasons(String key) {
    final value = doc[key];
    if (value == null) return {};
    if (value is! YamlMap) {
      errors.add('$_configPath: $key must map a quickstart to its reason');
      return {};
    }
    return {
      for (final e in value.entries) e.key.toString(): '${e.value ?? ''}',
    };
  }

  return (
    exceptions: readReasons('exceptions'),
    mustBeReferenced: readList('must_be_referenced'),
  );
}

Map<String, dynamic>? _readTfOut(String slug, List<String> errors) {
  final out = File('examples/$slug/tf-out/main.tf.json');
  if (!out.existsSync()) {
    errors.add(
      'examples/$slug: missing tf-out/main.tf.json — run '
      '"dart tool/example_synth_gates.dart" before --reuse-tf-out',
    );
    return null;
  }
  return jsonDecode(out.readAsStringSync()) as Map<String, dynamic>;
}

Map<String, String> _unwiredMustReference(
  Map<String, dynamic> root,
  Set<String> mustBeReferenced,
) {
  if (mustBeReferenced.isEmpty) return const {};
  final resources = root['resource'];
  if (resources is! Map) return const {};
  final fullJson = jsonEncode(root);
  final unwired = <String, String>{};
  for (final typeEntry in resources.entries) {
    final tfType = typeEntry.key.toString();
    if (!mustBeReferenced.contains(tfType)) continue;
    final instances = typeEntry.value;
    if (instances is! Map) continue;
    for (final localName in instances.keys) {
      final address = '$tfType.$localName';
      final refNeedle = '\${$address.';
      if (!fullJson.contains(refNeedle)) {
        unwired[address] = tfType;
      }
    }
  }
  return unwired;
}

void _fail(List<String> errors) {
  stderr.writeln('check_example_topology: FAILED');
  for (final e in errors) {
    stderr.writeln('  - $e');
  }
  exit(1);
}
