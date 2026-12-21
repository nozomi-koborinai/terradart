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

/// Extracts the `needs` job-id list from a GitHub Actions workflow [job].
List<String> workflowJobNeeds(YamlMap job) {
  final needs = job['needs'];
  if (needs is String) return [needs];
  if (needs is YamlList) return [for (final n in needs) n.toString()];
  return const [];
}

bool _isPathCoveredByPatterns(String targetPath, Set<String> patterns) {
  if (patterns.contains(targetPath)) return true;
  for (final pattern in patterns) {
    if (pattern.endsWith('/**') &&
        targetPath.startsWith(pattern.substring(0, pattern.length - 2))) {
      return true;
    }
  }
  return false;
}

/// Validates that both `on.push.paths` and `on.pull_request.paths` in a
/// GitHub Actions [workflowYaml] include every pattern in [requiredPatterns]
/// and cover every repo-relative path in [requiredCoveredPaths] (either
/// directly or via a `prefix/**` glob).
List<String> workflowPathTriggerViolations(
  String workflowYaml, {
  required String workflowPath,
  Iterable<String> requiredPatterns = const [],
  Iterable<String> requiredCoveredPaths = const [],
}) {
  final Object? doc;
  try {
    doc = loadYaml(workflowYaml);
  } on YamlException catch (e) {
    return ['$workflowPath: invalid YAML (${e.message})'];
  }
  if (doc is! YamlMap) {
    return ['$workflowPath: expected top-level YAML mapping'];
  }
  final onConfig = doc['on'];
  if (onConfig is! YamlMap) {
    return ['$workflowPath: missing `on` mapping'];
  }

  final patternsToRequire = requiredPatterns.toList();
  final coveredPaths = requiredCoveredPaths.toSet().toList()..sort();
  final violations = <String>[];

  for (final event in const ['push', 'pull_request']) {
    final eventConfig = onConfig[event];
    if (eventConfig is! YamlMap) {
      violations.add('$workflowPath: missing `on.$event` mapping');
      continue;
    }
    final paths = eventConfig['paths'];
    if (paths is! YamlList) {
      violations.add('$workflowPath: missing `on.$event.paths` list');
      continue;
    }
    final pathPatterns = {for (final entry in paths) entry.toString()};
    for (final required in patternsToRequire) {
      if (!pathPatterns.contains(required)) {
        violations.add(
          '$workflowPath: `on.$event.paths` must include `$required`',
        );
      }
    }
    if (coveredPaths.isNotEmpty) {
      final uncovered = [
        for (final path in coveredPaths)
          if (!_isPathCoveredByPatterns(path, pathPatterns)) path,
      ];
      if (uncovered.isNotEmpty) {
        violations.add(
          '$workflowPath: `on.$event.paths` does not cover: '
          '${uncovered.join(', ')}',
        );
      }
    }
  }
  return violations;
}
