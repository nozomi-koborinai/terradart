import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'wrap_lanes.dart';

const _requiredStrictModes = [
  'strict-casts',
  'strict-inference',
  'strict-raw-types',
];

final _avoidPrintIgnore = RegExp(
  r'^//\s*ignore(?:_for_file)?:\s*(?:[^,\n]+,\s*)*avoid_print(?:\s*,|\s*$)',
);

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

/// Returns whether [content] enables linter [rule] (either as a YAML list
/// entry `- <rule>` or a YAML map entry `<rule>: true`).
bool hasLinterRule(String content, String rule) {
  final doc = loadYaml(content);
  if (doc is! YamlMap) return false;
  final linter = doc['linter'];
  if (linter is! YamlMap) return false;
  final rules = linter['rules'];
  if (rules is YamlList) {
    return rules.any((entry) => entry.toString().trim() == rule);
  }
  if (rules is YamlMap) {
    return rules[rule] == true;
  }
  return false;
}

/// Violations for `analysis_options.yaml` files that must enable
/// `unnecessary_ignore` so dead `// ignore:` comments cannot accumulate.
List<String> unnecessaryIgnoreViolations(Map<String, String> optionsByPath) {
  final violations = <String>[];
  for (final MapEntry(key: path, value: content) in optionsByPath.entries) {
    if (!hasLinterRule(content, 'unnecessary_ignore')) {
      violations.add(
        '$path: enable `unnecessary_ignore` under `linter.rules` so stale '
        '`// ignore:` comments fail `dart analyze`.',
      );
    }
  }
  return violations;
}

/// Returns violations for any per-file or inline `avoid_print` ignore comment
/// in [source] (e.g. `// ignore_for_file: avoid_print`).
List<String> avoidPrintIgnoreViolations(String path, String source) {
  final parsed = parseString(
    content: source,
    featureSet: FeatureSet.latestLanguageVersion(),
    throwIfDiagnostics: false,
  );
  final violations = <String>[];
  Token? token = parsed.unit.beginToken;
  while (token != null) {
    Token? comment = token.precedingComments;
    while (comment != null) {
      final text = comment.lexeme.trim();
      if (_avoidPrintIgnore.hasMatch(text)) {
        final line = parsed.lineInfo.getLocation(comment.offset).lineNumber;
        violations.add(
          '$path:$line: "$text" is redundant — `avoid_print` is disabled for '
          '`tool/` in `tool/analysis_options.yaml`; remove the ignore comment.',
        );
      }
      comment = comment.next;
    }
    if (token.isEof) break;
    token = token.next;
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

  test('tool/analysis_options.yaml includes root and disables avoid_print', () {
    final file = File('tool/analysis_options.yaml');
    expect(file.existsSync(), isTrue);
    final doc = loadYaml(file.readAsStringSync()) as YamlMap;
    expect(doc['include'], '../analysis_options.yaml');
    final linter = doc['linter'] as YamlMap?;
    final rules = linter?['rules'] as YamlMap?;
    expect(rules?['avoid_print'], isFalse);
  });

  test(
    'avoidPrintIgnoreViolations catches standalone, inline, and list ignores',
    () {
      expect(
        avoidPrintIgnoreViolations(
          'tool/a.dart',
          '// ignore_for_file: avoid_print\nvoid main() {}\n',
        ),
        [contains('tool/analysis_options.yaml')],
      );
      expect(
        avoidPrintIgnoreViolations(
          'tool/b.dart',
          '// ignore_for_file: unused_import, avoid_print\nvoid main() {}\n',
        ),
        [contains('tool/analysis_options.yaml')],
      );
      expect(
        avoidPrintIgnoreViolations(
          'tool/c.dart',
          "void main() {\n  print('hi'); // ignore: avoid_print\n}\n",
        ),
        [contains('tool/c.dart:2:')],
      );
      // String literals mentioning the comment are not flagged.
      expect(
        avoidPrintIgnoreViolations(
          'tool/d.dart',
          "const s = '// ignore_for_file: avoid_print';\n",
        ),
        isEmpty,
      );
    },
  );

  test(
    'no Dart file under tool/ reintroduces per-file avoid_print ignores',
    () {
      final violations = <String>[];
      final files =
          Directory('tool')
              .listSync(recursive: true)
              .whereType<File>()
              .where((f) => f.path.endsWith('.dart'))
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path));
      for (final file in files) {
        violations.addAll(
          avoidPrintIgnoreViolations(
            file.path.replaceAll(r'\', '/'),
            file.readAsStringSync(),
          ),
        );
      }
      expect(violations, isEmpty);
    },
  );

  test('unnecessaryIgnoreViolations catches missing or disabled rule', () {
    final violations = unnecessaryIgnoreViolations({
      'a/analysis_options.yaml': '''
linter:
  rules:
    - prefer_final_locals
''',
      'b/analysis_options.yaml': '''
linter:
  rules:
    unnecessary_ignore: false
''',
      'c/analysis_options.yaml': '''
linter:
  rules:
    - unnecessary_ignore
''',
      'd/analysis_options.yaml': '''
linter:
  rules:
    unnecessary_ignore: true
''',
    });
    expect(violations, hasLength(2));
    expect(violations[0], contains('a/analysis_options.yaml'));
    expect(violations[1], contains('b/analysis_options.yaml'));
  });

  test('root, non-lane packages, and provider package examples enable '
      'unnecessary_ignore', () {
    // Generated wrapper files emit `// ignore_for_file: prefer_relative_imports`
    // from codegen's header, so provider package roots themselves cannot enable
    // `unnecessary_ignore`, while root (`tool/`), hand-written packages, and
    // every provider package's `example/` directory must.
    final laneOutputDirs = {
      for (final lane in parseWrapLanes(File(providersPath).readAsStringSync()))
        lane.outputPackage.replaceAll(r'\', '/'),
    };
    final packageDirs =
        Directory('packages')
            .listSync()
            .whereType<Directory>()
            .where((d) => File('${d.path}/pubspec.yaml').existsSync())
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    final optionsByPath = <String, String>{
      'analysis_options.yaml': File('analysis_options.yaml').readAsStringSync(),
    };
    final exampleOptionsByPackage = <String, String>{};
    for (final dir in packageDirs) {
      final normalized = dir.path.replaceAll(r'\', '/');
      if (laneOutputDirs.contains(normalized)) {
        final exampleOpts = File('$normalized/example/analysis_options.yaml');
        expect(
          exampleOpts.existsSync(),
          isTrue,
          reason: '${exampleOpts.path} missing for provider package example',
        );
        final content = exampleOpts.readAsStringSync();
        optionsByPath[exampleOpts.path] = content;
        exampleOptionsByPackage[exampleOpts.path] = content;
      } else {
        final pkgOpts = File('$normalized/analysis_options.yaml');
        optionsByPath[pkgOpts.path] = pkgOpts.readAsStringSync();
      }
    }

    expect(unnecessaryIgnoreViolations(optionsByPath), isEmpty);
    expect(packageAnalysisOptionsViolations(exampleOptionsByPackage), isEmpty);
  });
}
