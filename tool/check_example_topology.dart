import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart';

import 'example_synth_gates.dart';
import 'quickstart_slugs.dart';

Future<void> main(List<String> args) async {
  final reuseTfOut = args.contains('--reuse-tf-out');
  final errors = <String>[];
  final config = _loadConfig(errors);
  if (errors.isNotEmpty) {
    _fail(errors);
  }

  final unwired = <String, Map<String, String>>{};
  for (final slug in quickstartSlugs()) {
    final json = reuseTfOut
        ? _readTfOut(slug, errors)
        : await synthExample(slug, errors);
    if (json == null) continue;
    unwired[slug] = _unwiredMustReference(json, config.mustBeReferenced);
  }
  if (errors.isEmpty) errors.addAll(topologyErrors(config, unwired));

  if (errors.isNotEmpty) {
    _fail(errors);
  }
  print(
    'check_example_topology: OK (${config.strict.length} strict '
    'quickstart(s), ${config.notStrict.length} listed with a reason)',
  );
}

const _configPath = 'tool/example_topology_allowlist.yaml';

typedef TopologyConfig = ({
  Set<String> strict,
  Map<String, String> notStrict,
  Set<String> mustBeReferenced,
});

/// What breaks [config], given the resources of each quickstart that no
/// sibling references (address to type; empty when all are wired).
///
/// Every quickstart is in `strict` or in `not_strict` with a reason, so a new
/// one cannot stay out of the check unseen. A `not_strict` line is stale once
/// the quickstart is wired or gone.
List<String> topologyErrors(
  TopologyConfig config,
  Map<String, Map<String, String>> unwired,
) {
  final (:strict, :notStrict, mustBeReferenced: _) = config;
  return [
    for (final MapEntry(key: slug, value: resources) in unwired.entries)
      if (strict.contains(slug))
        for (final MapEntry(key: address, value: type) in resources.entries)
          'examples/$slug: $address is not referenced by any sibling '
              '(expected incoming ref for $type); wire it through a `ref`'
      else if (!notStrict.containsKey(slug))
        if (resources.isEmpty)
          'examples/$slug: add it to `strict` in $_configPath'
        else
          'examples/$slug: ${(resources.keys.toList()..sort()).join(', ')} '
              'is not referenced by any sibling; wire it through a `ref` and '
              'add the quickstart to `strict` in $_configPath',
    for (final slug in strict)
      if (!unwired.containsKey(slug))
        '$_configPath: `strict` names $slug, which is not an example; remove '
            'the line',
    for (final MapEntry(key: slug, value: reason) in notStrict.entries)
      if (!unwired.containsKey(slug))
        '$_configPath: `not_strict` names $slug, which is not an example; '
            'remove the line'
      else if (strict.contains(slug))
        '$_configPath: $slug is in `strict` and in `not_strict`; keep one'
      else if (unwired[slug]!.isEmpty)
        '$_configPath: the `not_strict` reason for $slug is stale, every '
            'resource is wired now; move it to `strict`'
      else if (reason.trim().isEmpty)
        '$_configPath: `not_strict` needs a reason for $slug',
  ];
}

TopologyConfig _loadConfig(List<String> errors) {
  final file = File(_configPath);
  if (!file.existsSync()) {
    errors.add('Missing ${file.path}');
    return (strict: {}, notStrict: {}, mustBeReferenced: {});
  }
  final doc = loadYaml(file.readAsStringSync());
  if (doc is! YamlMap) {
    errors.add('$_configPath: expected a map');
    return (strict: {}, notStrict: {}, mustBeReferenced: {});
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
    strict: readList('strict'),
    notStrict: readReasons('not_strict'),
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
