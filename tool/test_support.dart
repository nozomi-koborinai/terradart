import 'dart:io';

import 'package:yaml/yaml.dart';

import 'wrap_lanes.dart' show WrapLane;

/// Reads a flat YAML string-to-string debt ledger from [path], returning an
/// empty map when the file is empty.
Map<String, String> loadStringLedger(String path) {
  final doc = loadYaml(File(path).readAsStringSync());
  if (doc == null) return const {};
  return {
    for (final MapEntry(:key, :value) in (doc as YamlMap).entries)
      key as String: value as String,
  };
}

/// Constructs a minimal [WrapLane] for `tool/` unit tests.
WrapLane fakeWrapLane(String name, {String? siteTitle}) => WrapLane(
  name: name,
  source: 'example/$name',
  schemaDir: 's',
  outputPackage: 'o',
  overridesRoot: 'r',
  barrelsManifest: 'b',
  resourceProvider: null,
  migrateManifest: 'm',
  siteTitle: siteTitle,
);
