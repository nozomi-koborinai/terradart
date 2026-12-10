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

const _exampleRequiredErrors = [
  'unused_import',
  'unused_local_variable',
  'dead_code',
];

const _exampleRequiredLints = [
  'prefer_final_locals',
  'require_trailing_commas',
];

const _cookbookRequiredLints = [..._exampleRequiredLints, 'unnecessary_ignore'];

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

List<String> _childAnalysisOptionsViolations(
  Map<String, ({String content, String expectedInclude})> optionsByDir, {
  required List<String> requiredErrors,
  required List<String> requiredLints,
}) {
  final violations = <String>[];
  for (final MapEntry(key: name, value: (:content, :expectedInclude))
      in optionsByDir.entries) {
    final doc = loadYaml(content);
    if (doc is! YamlMap) {
      violations.add('$name: analysis_options.yaml must be a YAML map');
      continue;
    }
    if (doc['include'] != expectedInclude) {
      violations.add(
        '$name: analysis_options.yaml must include '
        '$expectedInclude (found: ${doc['include']})',
      );
    }
    final analyzer = doc['analyzer'];
    if (analyzer is YamlMap) {
      final language = analyzer['language'];
      if (language is YamlMap) {
        for (final mode in _requiredStrictModes) {
          if (language.containsKey(mode) && language[mode] != true) {
            violations.add(
              '$name: analyzer.language.$mode must not be disabled',
            );
          }
        }
      }
      final errors = analyzer['errors'];
      if (errors is YamlMap) {
        for (final MapEntry(:key, :value) in errors.entries) {
          final errName = key.toString().trim();
          final severity = value.toString().trim().toLowerCase();
          if (severity == 'ignore') {
            violations.add(
              '$name: analyzer.errors.$errName: ignore is forbidden; '
              'fix the diagnostic or use a justified line-level ignore',
            );
          } else if (requiredErrors.contains(errName) && severity != 'error') {
            violations.add(
              '$name: analyzer.errors.$errName must remain error '
              '(found: $severity)',
            );
          }
        }
      }
    }
    final linter = doc['linter'];
    if (linter is YamlMap) {
      final rules = linter['rules'];
      if (rules is YamlMap) {
        for (final rule in requiredLints) {
          if (rules[rule] == false) {
            violations.add('$name: linter.rules.$rule must not be disabled');
          }
        }
      }
    }
  }
  return violations;
}

/// Violations in `examples/*/analysis_options.yaml`.
///
/// Every example package under `examples/` must include the shared
/// `examples/analysis_options.yaml` rather than copying settings or falling
/// back to a bare `package:lints/recommended.yaml`, and must not weaken its
/// strict modes, error promotions, or required lint rules.
List<String> exampleAnalysisOptionsViolations(
  Map<String, String> optionsByExample,
) => _childAnalysisOptionsViolations(
  {
    for (final MapEntry(:key, :value) in optionsByExample.entries)
      key: (content: value, expectedInclude: '../analysis_options.yaml'),
  },
  requiredErrors: _exampleRequiredErrors,
  requiredLints: _exampleRequiredLints,
);

/// Violations in non-Flutter `cookbook/**/analysis_options.yaml` files.
///
/// Every non-Flutter package under `cookbook/` must include the shared
/// `cookbook/analysis_options.yaml` at its relative depth and must not weaken
/// strict modes, error promotions, or required lint rules.
List<String> cookbookAnalysisOptionsViolations(
  Map<String, ({String content, String expectedInclude})> optionsByPackage,
) => _childAnalysisOptionsViolations(
  optionsByPackage,
  requiredErrors: _exampleRequiredErrors,
  requiredLints: _cookbookRequiredLints,
);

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

  test('root, every workspace package, and provider package examples enable '
      'unnecessary_ignore, and provider packages enable '
      'prefer_relative_imports', () {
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
    final missingPreferRelative = <String>[];
    for (final dir in packageDirs) {
      final normalized = dir.path.replaceAll(r'\', '/');
      final pkgOpts = File('$normalized/analysis_options.yaml');
      final pkgContent = pkgOpts.readAsStringSync();
      optionsByPath[pkgOpts.path] = pkgContent;
      if (laneOutputDirs.contains(normalized)) {
        if (!hasLinterRule(pkgContent, 'prefer_relative_imports')) {
          missingPreferRelative.add(
            '${pkgOpts.path}: enable `prefer_relative_imports` under '
            '`linter.rules` so generated wrappers are checked by the lint.',
          );
        }
        final exampleOpts = File('$normalized/example/analysis_options.yaml');
        expect(
          exampleOpts.existsSync(),
          isTrue,
          reason: '${exampleOpts.path} missing for provider package example',
        );
        final content = exampleOpts.readAsStringSync();
        optionsByPath[exampleOpts.path] = content;
        exampleOptionsByPackage[exampleOpts.path] = content;
      }
    }

    expect(unnecessaryIgnoreViolations(optionsByPath), isEmpty);
    expect(missingPreferRelative, isEmpty);
    expect(packageAnalysisOptionsViolations(exampleOptionsByPackage), isEmpty);
  });

  test(
    'exampleAnalysisOptionsViolations catches missing include and weakened settings',
    () {
      final violations = exampleAnalysisOptionsViolations({
        'bare_example': 'include: package:lints/recommended.yaml\n',
        'weakened_example': '''
include: ../analysis_options.yaml
analyzer:
  language:
    strict-casts: false
  errors:
    dead_code: ignore
    unused_import: warning
linter:
  rules:
    prefer_final_locals: false
''',
        'good_minimal': 'include: ../analysis_options.yaml\n',
        'good_with_exclude': '''
include: ../analysis_options.yaml
analyzer:
  exclude:
    - app/**
''',
      });
      expect(violations, hasLength(5));
      expect(violations[0], contains('bare_example'));
      expect(violations[0], contains('../analysis_options.yaml'));
      expect(violations[1], contains('strict-casts'));
      expect(violations[2], contains('dead_code: ignore'));
      expect(violations[3], contains('unused_import must remain error'));
      expect(violations[4], contains('prefer_final_locals'));
    },
  );

  test('examples/analysis_options.yaml defines shared strict config and every '
      'example includes it', () {
    final sharedFile = File('examples/analysis_options.yaml');
    expect(
      sharedFile.existsSync(),
      isTrue,
      reason: 'examples/analysis_options.yaml missing',
    );
    final sharedContent = sharedFile.readAsStringSync();
    expect(
      packageAnalysisOptionsViolations({
        'examples/analysis_options.yaml': sharedContent,
      }),
      isEmpty,
    );
    final sharedDoc = loadYaml(sharedContent) as YamlMap;
    expect(sharedDoc['include'], 'package:lints/recommended.yaml');
    final errors = (sharedDoc['analyzer'] as YamlMap)['errors'] as YamlMap?;
    for (final code in _exampleRequiredErrors) {
      expect(
        errors?[code],
        'error',
        reason:
            'examples/analysis_options.yaml: analyzer.errors.$code must be error',
      );
    }
    for (final rule in _exampleRequiredLints) {
      expect(
        hasLinterRule(sharedContent, rule),
        isTrue,
        reason:
            'examples/analysis_options.yaml: linter.rules must enable $rule',
      );
    }

    final exampleDirs =
        Directory('examples')
            .listSync()
            .whereType<Directory>()
            .where((d) => File('${d.path}/pubspec.yaml').existsSync())
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    expect(exampleDirs, isNotEmpty);

    final optionsByExample = <String, String>{};
    for (final dir in exampleDirs) {
      final name = dir.uri.pathSegments.where((s) => s.isNotEmpty).last;
      final file = File('${dir.path}/analysis_options.yaml');
      expect(file.existsSync(), isTrue, reason: '${file.path} missing');
      optionsByExample[name] = file.readAsStringSync();
    }
    expect(exampleAnalysisOptionsViolations(optionsByExample), isEmpty);
  });

  test(
    'cookbookAnalysisOptionsViolations catches bare includes, wrong relative '
    'depth, and weakened settings',
    () {
      final violations = cookbookAnalysisOptionsViolations({
        'cookbook/bare': (
          content: 'include: package:lints/recommended.yaml\n',
          expectedInclude: '../analysis_options.yaml',
        ),
        'cookbook/nested/wrong_depth': (
          content: 'include: ../analysis_options.yaml\n',
          expectedInclude: '../../analysis_options.yaml',
        ),
        'cookbook/weakened': (
          content: '''
include: ../analysis_options.yaml
analyzer:
  language:
    strict-raw-types: false
  errors:
    dead_code: warning
linter:
  rules:
    unnecessary_ignore: false
''',
          expectedInclude: '../analysis_options.yaml',
        ),
        'cookbook/nested/good': (
          content: '''
include: ../../analysis_options.yaml
analyzer:
  exclude:
    - lib/**/*.g.dart
''',
          expectedInclude: '../../analysis_options.yaml',
        ),
      });
      expect(violations, hasLength(5));
      expect(violations[0], contains('cookbook/bare'));
      expect(violations[1], contains('../../analysis_options.yaml'));
      expect(violations[2], contains('strict-raw-types'));
      expect(violations[3], contains('dead_code must remain error'));
      expect(violations[4], contains('unnecessary_ignore'));
    },
  );

  test('cookbook/analysis_options.yaml defines shared strict config and every '
      'non-Flutter cookbook package includes it', () {
    final sharedFile = File('cookbook/analysis_options.yaml');
    expect(
      sharedFile.existsSync(),
      isTrue,
      reason: 'cookbook/analysis_options.yaml missing',
    );
    final sharedContent = sharedFile.readAsStringSync();
    expect(
      packageAnalysisOptionsViolations({
        'cookbook/analysis_options.yaml': sharedContent,
      }),
      isEmpty,
    );
    expect(
      unnecessaryIgnoreViolations({
        'cookbook/analysis_options.yaml': sharedContent,
      }),
      isEmpty,
    );
    final sharedDoc = loadYaml(sharedContent) as YamlMap;
    expect(sharedDoc['include'], 'package:lints/recommended.yaml');
    final errors = (sharedDoc['analyzer'] as YamlMap)['errors'] as YamlMap?;
    for (final code in _exampleRequiredErrors) {
      expect(
        errors?[code],
        'error',
        reason:
            'cookbook/analysis_options.yaml: analyzer.errors.$code must be error',
      );
    }
    for (final rule in _cookbookRequiredLints) {
      expect(
        hasLinterRule(sharedContent, rule),
        isTrue,
        reason:
            'cookbook/analysis_options.yaml: linter.rules must enable $rule',
      );
    }

    final cookbookPkgDirs = <Directory>[];
    void walk(Directory dir) {
      for (final entity in dir.listSync()) {
        if (entity is! Directory) continue;
        final name = entity.uri.pathSegments.where((s) => s.isNotEmpty).last;
        if (const {'.dart_tool', 'build', 'tf-out'}.contains(name)) continue;
        final pubspecFile = File('${entity.path}/pubspec.yaml');
        if (pubspecFile.existsSync()) {
          final pubspec = loadYaml(pubspecFile.readAsStringSync());
          final deps = pubspec is YamlMap ? pubspec['dependencies'] : null;
          final flutter = deps is YamlMap ? deps['flutter'] : null;
          final isFlutter = flutter is YamlMap && flutter['sdk'] == 'flutter';
          if (!isFlutter) {
            cookbookPkgDirs.add(entity);
          }
        } else {
          walk(entity);
        }
      }
    }

    walk(Directory('cookbook'));
    cookbookPkgDirs.sort((a, b) => a.path.compareTo(b.path));
    expect(cookbookPkgDirs, isNotEmpty);

    final optionsByPackage =
        <String, ({String content, String expectedInclude})>{};
    for (final dir in cookbookPkgDirs) {
      final rel = dir.path.replaceAll(r'\', '/');
      final segmentsUnderCookbook = rel
          .substring('cookbook/'.length)
          .split('/')
          .where((s) => s.isNotEmpty)
          .length;
      final expectedInclude =
          '${List.filled(segmentsUnderCookbook, '..').join('/')}'
          '/analysis_options.yaml';
      final file = File('${dir.path}/analysis_options.yaml');
      expect(file.existsSync(), isTrue, reason: '${file.path} missing');
      optionsByPackage[rel] = (
        content: file.readAsStringSync(),
        expectedInclude: expectedInclude,
      );
    }
    expect(cookbookAnalysisOptionsViolations(optionsByPackage), isEmpty);
  });
}
