import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

const _requiredStrictModes = [
  'strict-casts',
  'strict-inference',
  'strict-raw-types',
];

/// Violations in `packages/*/analysis_options.yaml`.
///
/// Package-wide `analyzer.errors: <code: ignore>` suppressions outlive the
/// migrations they were added for and get copy-pasted into new packages; fix
/// the diagnostic or scope a justified suppression to the single line instead.
List<String> packageAnalysisOptionsViolations(
  Map<String, String> optionsByPackage,
) {
  final violations = <String>[];
  for (final MapEntry(key: pkg, value: content) in optionsByPackage.entries) {
    final doc = loadYaml(content);
    if (doc is! YamlMap) {
      violations.add('$pkg: analysis_options.yaml must be a YAML map');
      continue;
    }
    final analyzer = doc['analyzer'];
    if (analyzer is! YamlMap) {
      violations.add('$pkg: missing analyzer section');
      continue;
    }
    final language = analyzer['language'];
    if (language is! YamlMap) {
      violations.add('$pkg: missing analyzer.language strict-mode settings');
    } else {
      for (final mode in _requiredStrictModes) {
        if (language[mode] != true) {
          violations.add('$pkg: analyzer.language.$mode must be true');
        }
      }
    }
    final errors = analyzer['errors'];
    if (errors is YamlMap) {
      for (final MapEntry(:key, :value) in errors.entries) {
        if (value.toString().trim().toLowerCase() == 'ignore') {
          violations.add(
            '$pkg: analyzer.errors.$key: ignore is forbidden at package '
            'scope; fix the diagnostic or add a justified line-level ignore',
          );
        }
      }
    }
  }
  return violations;
}

void main() {
  test(
    'packageAnalysisOptionsViolations catches ignores and missing strict modes',
    () {
      final violations = packageAnalysisOptionsViolations({
        'terradart_bad': '''
include: package:lints/recommended.yaml
analyzer:
  language:
    strict-casts: true
    strict-inference: false
  errors:
    use_null_aware_elements: ignore
''',
        'terradart_good': '''
include: package:lints/recommended.yaml
analyzer:
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true
  errors:
    dead_code: error
''',
      });
      expect(violations, hasLength(3));
      expect(violations[0], contains('strict-inference'));
      expect(violations[1], contains('strict-raw-types'));
      expect(violations[2], contains('use_null_aware_elements: ignore'));
    },
  );

  test(
    'every workspace package enables strict modes with no error ignores',
    () {
      final packageDirs =
          Directory('packages')
              .listSync()
              .whereType<Directory>()
              .where((d) => File('${d.path}/pubspec.yaml').existsSync())
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path));
      final optionsByPackage = <String, String>{};
      for (final dir in packageDirs) {
        final name = dir.uri.pathSegments.where((s) => s.isNotEmpty).last;
        final file = File('${dir.path}/analysis_options.yaml');
        expect(file.existsSync(), isTrue, reason: '${file.path} missing');
        optionsByPackage[name] = file.readAsStringSync();
      }
      expect(packageAnalysisOptionsViolations(optionsByPackage), isEmpty);
    },
  );
}
