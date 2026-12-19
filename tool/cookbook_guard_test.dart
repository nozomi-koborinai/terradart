import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'lane_surface.dart';
import 'wrap_lanes.dart';

const _checkCookbookPath = 'tool/check_cookbook.sh';
const _cookbookWorkflowPath = '.github/workflows/cookbook.yml';
const _skipDirNames = {'.dart_tool', 'build', 'tf-out'};

/// Violations in `.github/workflows/cookbook.yml` path triggers.
///
/// Both `on.push.paths` and `on.pull_request.paths` must include `packages/**`
/// so changes to `terradart_core` or provider packages used by cookbook recipes
/// trigger the full cookbook validation workflow.
List<String> cookbookWorkflowTriggerViolations(String workflowYaml) {
  final violations = <String>[];
  final doc = loadYaml(workflowYaml);
  if (doc is! YamlMap) {
    return ['$_cookbookWorkflowPath: expected top-level YAML mapping'];
  }
  final onConfig = doc['on'];
  if (onConfig is! YamlMap) {
    return ['$_cookbookWorkflowPath: missing `on` mapping'];
  }
  for (final event in const ['push', 'pull_request']) {
    final eventConfig = onConfig[event];
    if (eventConfig is! YamlMap) {
      violations.add('$_cookbookWorkflowPath: missing `on.$event` mapping');
      continue;
    }
    final paths = eventConfig['paths'];
    if (paths is! YamlList) {
      violations.add('$_cookbookWorkflowPath: missing `on.$event.paths` list');
      continue;
    }
    final pathPatterns = {for (final entry in paths) entry.toString()};
    if (!pathPatterns.contains('packages/**')) {
      violations.add(
        '$_cookbookWorkflowPath: `on.$event.paths` must include '
        '`packages/**` so changes under `packages/**` trigger cookbook CI',
      );
    }
  }
  return violations;
}

/// Returns whether a `pubspec.yaml` declares a Flutter SDK dependency.
bool isFlutterPubspec(String pubspecYaml) {
  final doc = loadYaml(pubspecYaml);
  if (doc is! YamlMap) return false;
  final deps = doc['dependencies'];
  if (deps is! YamlMap) return false;
  final flutter = deps['flutter'];
  return flutter is YamlMap && flutter['sdk'] == 'flutter';
}

/// Violations in `tool/check_cookbook.sh` static checks (strict analyze flags,
/// `dart test`, and `--list` discovery support).
List<String> checkCookbookScriptStaticViolations(String scriptContent) {
  final violations = <String>[];
  final analyzeMatches = RegExp(
    r'^\s*dart\s+analyze\b[^\n]*',
    multiLine: true,
  ).allMatches(scriptContent).toList();
  if (analyzeMatches.isEmpty) {
    violations.add('$_checkCookbookPath: missing `dart analyze` step');
  } else {
    for (final match in analyzeMatches) {
      // Include continuation lines following `dart analyze` (ending with `\`).
      final lines = scriptContent.substring(match.start).split('\n');
      final commandLines = <String>[];
      for (final line in lines) {
        commandLines.add(line);
        if (!line.trimRight().endsWith(r'\')) break;
      }
      final fullAnalyzeCmd = commandLines.join(' ');
      if (!fullAnalyzeCmd.contains('--fatal-infos')) {
        violations.add(
          '$_checkCookbookPath: `dart analyze` must pass `--fatal-infos`',
        );
      }
      if (!fullAnalyzeCmd.contains('--fatal-warnings')) {
        violations.add(
          '$_checkCookbookPath: `dart analyze` must pass `--fatal-warnings`',
        );
      }
    }
  }

  if (!RegExp(r'^\s*dart\s+test\b', multiLine: true).hasMatch(scriptContent)) {
    violations.add(
      '$_checkCookbookPath: must run `dart test` on cookbook packages with '
      'test suites',
    );
  }

  if (!scriptContent.contains('--list')) {
    violations.add(
      '$_checkCookbookPath: must support `--list` so tests can verify '
      'auto-discovered format, analyze, test, and infra targets',
    );
  }

  return violations;
}

/// Parses tab-separated `<category>\t<path>` lines emitted by
/// `tool/check_cookbook.sh --list`.
Map<String, Set<String>> parseCheckCookbookListOutput(String stdoutText) {
  final out = <String, Set<String>>{};
  for (final rawLine in stdoutText.split('\n')) {
    final line = rawLine.trim();
    if (line.isEmpty) continue;
    final parts = line.split('\t');
    if (parts.length != 2) {
      throw FormatException(
        'Expected "<category>\\t<path>" from $_checkCookbookPath --list, '
        'got: "$line"',
      );
    }
    out.putIfAbsent(parts[0], () => <String>{}).add(parts[1]);
  }
  return out;
}

/// Compares the sets discovered by `tool/check_cookbook.sh --list` against
/// independently discovered filesystem expectations.
List<String> checkCookbookDiscoveryViolations({
  required Map<String, Set<String>> discovered,
  required Map<String, Set<String>> expected,
}) {
  final violations = <String>[];
  for (final MapEntry(key: category, value: want) in expected.entries) {
    final got = discovered[category] ?? const <String>{};
    final missing = want.difference(got).toList()..sort();
    final extra = got.difference(want).toList()..sort();
    for (final path in missing) {
      violations.add(
        '$_checkCookbookPath: `$category` omits `$path` — auto-discover it '
        'instead of hard-coding paths.',
      );
    }
    for (final path in extra) {
      violations.add(
        '$_checkCookbookPath: `$category` reported unexpected path `$path`.',
      );
    }
  }
  return violations;
}

/// Violations for hand-rolled `Resource` or `Data` subclasses under `cookbook/`
/// whose Terraform type is already curated in a workspace provider package.
List<String> handRolledCuratedWrapperViolations(
  Map<String, String> dartSourcesByPath,
  Map<(String, String), String> curatedClassByKindAndTfType,
) {
  final violations = <String>[];
  for (final MapEntry(key: path, value: source) in dartSourcesByPath.entries) {
    final parsed = parseString(
      content: source,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    );
    for (final decl in parsed.unit.declarations) {
      if (decl is! ClassDeclaration) continue;
      final superclass = decl.extendsClause?.superclass.name.lexeme;
      final kind = switch (superclass) {
        'Resource' => 'resource',
        'Data' => 'dataSource',
        _ => null,
      };
      if (kind == null) continue;

      final tfTypes = _extractTerraformTypes(decl);
      for (final tfType in tfTypes) {
        final curated = curatedClassByKindAndTfType[(kind, tfType)];
        if (curated != null) {
          violations.add(
            '$path: hand-rolled $superclass subclass '
            '`${decl.namePart.typeName.lexeme}` for `$tfType` is redundant — '
            '`$curated` is already curated; swap to `$curated` and delete the '
            'hand-rolled wrapper.',
          );
        }
      }
    }
  }
  return violations;
}

Set<String> _extractTerraformTypes(ClassDeclaration decl) {
  final body = decl.body;
  if (body is! BlockClassBody) return const {};
  final constStrings = <String, String>{};
  final found = <String>{};

  for (final member in body.members) {
    if (member is FieldDeclaration) {
      for (final v in member.fields.variables) {
        final init = v.initializer;
        if (init is SimpleStringLiteral) {
          constStrings[v.name.lexeme] = init.value;
          if (v.name.lexeme == 'tfType') {
            found.add(init.value);
          }
        }
      }
    }
  }

  for (final member in body.members) {
    if (member is ConstructorDeclaration) {
      for (final init in member.initializers) {
        if (init is SuperConstructorInvocation) {
          for (final arg
              in init.argumentList.arguments.whereType<NamedArgument>()) {
            if (arg.name.lexeme == 'terraformType') {
              final expr = arg.argumentExpression;
              if (expr is SimpleStringLiteral) {
                found.add(expr.value);
              } else if (expr is SimpleIdentifier) {
                final resolved = constStrings[expr.name];
                if (resolved != null) found.add(resolved);
              }
            }
          }
        }
      }
    }
  }
  return found;
}

List<Directory> _discoverCookbookPackageDirs() {
  final out = <Directory>[];
  void walk(Directory dir) {
    for (final entity in dir.listSync()) {
      if (entity is! Directory) continue;
      final name = entity.uri.pathSegments.where((s) => s.isNotEmpty).last;
      if (_skipDirNames.contains(name)) continue;
      if (File('${entity.path}/pubspec.yaml').existsSync()) {
        out.add(entity);
      } else {
        walk(entity);
      }
    }
  }

  walk(Directory('cookbook'));
  out.sort((a, b) => a.path.compareTo(b.path));
  return out;
}

String _normPath(String path) => path.replaceAll(r'\', '/');

bool _hasTestFiles(Directory pkgDir) {
  final testDir = Directory('${pkgDir.path}/test');
  if (!testDir.existsSync()) return false;
  return testDir
      .listSync(recursive: true)
      .whereType<File>()
      .any((f) => f.path.endsWith('_test.dart'));
}

({Set<String> analyze, Set<String> format, Set<String> test, Set<String> infra})
_expectedCookbookTargets() {
  final analyze = <String>{};
  final format = <String>{};
  final testPkgs = <String>{};
  final infra = <String>{};

  for (final dir in _discoverCookbookPackageDirs()) {
    final rel = _normPath(dir.path);
    final pubspec = File('${dir.path}/pubspec.yaml').readAsStringSync();
    if (isFlutterPubspec(pubspec)) {
      for (final sub in ['lib', 'test']) {
        if (Directory('${dir.path}/$sub').existsSync()) {
          format.add('$rel/$sub');
        }
      }
      continue;
    }
    analyze.add(rel);
    format.add(rel);
    if (_hasTestFiles(dir)) {
      testPkgs.add(rel);
    }
    if (File('${dir.path}/bin/infra.dart').existsSync()) {
      infra.add(rel);
    }
  }

  return (analyze: analyze, format: format, test: testPkgs, infra: infra);
}

void main() {
  test('checkCookbookScriptStaticViolations catches missing fatal flags, '
      'dart test, and --list', () {
    const weak = '''
#!/usr/bin/env bash
dart analyze cookbook/foo
''';
    final violations = checkCookbookScriptStaticViolations(weak);
    expect(violations, hasLength(4));
    expect(violations[0], contains('--fatal-infos'));
    expect(violations[1], contains('--fatal-warnings'));
    expect(violations[2], contains('dart test'));
    expect(violations[3], contains('--list'));

    const strong = '''
#!/usr/bin/env bash
if [[ "\${1:-}" == "--list" ]]; then
  exit 0
fi
dart analyze --fatal-infos --fatal-warnings cookbook/foo
dart test
''';
    expect(checkCookbookScriptStaticViolations(strong), isEmpty);
  });

  test(
    'checkCookbookDiscoveryViolations reports omitted and unexpected paths',
    () {
      final violations = checkCookbookDiscoveryViolations(
        discovered: const {
          'infra': {'cookbook/a', 'cookbook/extra'},
        },
        expected: const {
          'infra': {'cookbook/a', 'cookbook/b'},
        },
      );
      expect(violations, hasLength(2));
      expect(violations[0], contains('omits `cookbook/b`'));
      expect(violations[1], contains('unexpected path `cookbook/extra`'));
    },
  );

  test('handRolledCuratedWrapperViolations flags curated Resource and Data '
      'subclasses', () {
    const sources = {
      'cookbook/demo/lib/curated.dart': '''
final class HandIap extends Resource {
  static const String tfType = 'google_iap_web_cloud_run_service_iam_member';
  HandIap(super.localName) : super(terraformType: tfType, argMap: const {});
}
''',
      'cookbook/demo/lib/uncurated.dart': '''
final class HandCustom extends Resource {
  HandCustom(super.localName)
    : super(terraformType: 'custom_uncurated_thing', argMap: const {});
}
''',
    };
    final violations = handRolledCuratedWrapperViolations(sources, const {
      ('resource', 'google_iap_web_cloud_run_service_iam_member'):
          'GoogleIapWebCloudRunServiceIamMember',
    });
    expect(violations, hasLength(1));
    expect(violations.single, contains('HandIap'));
    expect(violations.single, contains('GoogleIapWebCloudRunServiceIamMember'));
  });

  test(
    'cookbookWorkflowTriggerViolations catches workflows omitting packages/**',
    () {
      const oldWorkflow = '''
name: Cookbook

on:
  push:
    branches: [main]
    paths:
      - "cookbook/**"
      - "tool/check_cookbook.sh"
      - "pubspec.yaml"
      - "pubspec.lock"
  pull_request:
    branches: [main]
    paths:
      - "cookbook/**"
      - "tool/check_cookbook.sh"
      - "pubspec.yaml"
      - "pubspec.lock"
''';
      final oldViolations = cookbookWorkflowTriggerViolations(oldWorkflow);
      expect(oldViolations, hasLength(2));
      expect(oldViolations[0], contains('`on.push.paths`'));
      expect(oldViolations[0], contains('`packages/**`'));
      expect(oldViolations[1], contains('`on.pull_request.paths`'));
      expect(oldViolations[1], contains('`packages/**`'));

      const pushOnly = '''
on:
  push:
    paths:
      - "cookbook/**"
      - "packages/**"
  pull_request:
    paths:
      - "cookbook/**"
''';
      final pushOnlyViolations = cookbookWorkflowTriggerViolations(pushOnly);
      expect(pushOnlyViolations, hasLength(1));
      expect(pushOnlyViolations.single, contains('`on.pull_request.paths`'));

      const fixedWorkflow = '''
on:
  push:
    branches: [main]
    paths:
      - "cookbook/**"
      - "packages/**"
      - "tool/check_cookbook.sh"
      - "pubspec.yaml"
      - "pubspec.lock"
  pull_request:
    branches: [main]
    paths:
      - "cookbook/**"
      - "packages/**"
      - "tool/check_cookbook.sh"
      - "pubspec.yaml"
      - "pubspec.lock"
''';
      expect(cookbookWorkflowTriggerViolations(fixedWorkflow), isEmpty);
    },
  );

  test(
    '$_cookbookWorkflowPath includes packages/** in push and pull_request paths',
    () {
      final workflow = File(_cookbookWorkflowPath).readAsStringSync();
      expect(cookbookWorkflowTriggerViolations(workflow), isEmpty);
    },
  );

  test('tool/check_cookbook.sh enforces strict analyze, runs tests, and '
      'auto-discovers every cookbook package', () {
    final script = File(_checkCookbookPath).readAsStringSync();
    expect(checkCookbookScriptStaticViolations(script), isEmpty);

    final result = Process.runSync('bash', [_checkCookbookPath, '--list']);
    expect(
      result.exitCode,
      0,
      reason: '$_checkCookbookPath --list failed:\n${result.stderr}',
    );
    final discovered = parseCheckCookbookListOutput(result.stdout as String);
    final expected = _expectedCookbookTargets();

    expect(expected.analyze, isNotEmpty);
    expect(expected.test, isNotEmpty);
    expect(expected.infra, isNotEmpty);

    expect(
      checkCookbookDiscoveryViolations(
        discovered: discovered,
        expected: {
          'analyze': expected.analyze,
          'format': expected.format,
          'test': expected.test,
          'infra': expected.infra,
        },
      ),
      isEmpty,
    );
  });

  test('every non-Flutter cookbook package is a root workspace member', () {
    final pubspec =
        loadYaml(File('pubspec.yaml').readAsStringSync()) as YamlMap;
    final workspace = {
      for (final entry in pubspec['workspace'] as YamlList) entry.toString(),
    };
    final missing = <String>[];
    for (final dir in _discoverCookbookPackageDirs()) {
      final rel = _normPath(dir.path);
      final pkgPubspec = File('${dir.path}/pubspec.yaml').readAsStringSync();
      if (isFlutterPubspec(pkgPubspec)) continue;
      if (!workspace.contains(rel)) {
        missing.add(rel);
      }
    }
    expect(
      missing,
      isEmpty,
      reason: 'Add missing cookbook packages to root pubspec.yaml workspace:',
    );
  });

  test('no cookbook file hand-rolls a Resource or Data subclass for an already '
      'curated Terraform type', () {
    final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
    final curated = <(String, String), String>{};
    for (final catalogPath in laneCatalogPaths(lanes)) {
      final file = File(catalogPath);
      if (!file.existsSync()) continue;
      for (final entry in parseCatalogEntries(file.readAsStringSync())) {
        curated[(entry.kind, entry.tfType)] = entry.className;
      }
    }
    expect(curated, isNotEmpty);

    final sources = <String, String>{};
    for (final entity in Directory('cookbook').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final rel = _normPath(entity.path);
      if (rel.split('/').any(_skipDirNames.contains)) continue;
      sources[rel] = entity.readAsStringSync();
    }
    expect(handRolledCuratedWrapperViolations(sources, curated), isEmpty);
  });

  // Runs inside CI's required `tool_tests` job (`ci_gate`) on every PR so
  // cookbook format, analyze, and unit tests stay gated alongside
  // `cookbook.yml`'s full synth and Terraform validation.
  test(
    'all non-Flutter cookbook packages pass strict analyze, format, and unit '
    'tests',
    () {
      final expected = _expectedCookbookTargets();
      final formatTargets = expected.format.toList()..sort();
      final analyzeTargets = expected.analyze.toList()..sort();
      final testTargets = expected.test.toList()..sort();

      final formatResult = Process.runSync(Platform.resolvedExecutable, [
        'format',
        '--output=none',
        '--set-exit-if-changed',
        ...formatTargets,
      ]);
      expect(
        formatResult.exitCode,
        0,
        reason:
            'cookbook format failed:\n${formatResult.stdout}\n'
            '${formatResult.stderr}',
      );

      final analyzeResult = Process.runSync(Platform.resolvedExecutable, [
        'analyze',
        '--fatal-infos',
        '--fatal-warnings',
        ...analyzeTargets,
      ]);
      expect(
        analyzeResult.exitCode,
        0,
        reason:
            'cookbook strict analyze failed:\n${analyzeResult.stdout}\n'
            '${analyzeResult.stderr}',
      );

      for (final pkg in testTargets) {
        final testResult = Process.runSync(Platform.resolvedExecutable, [
          'test',
        ], workingDirectory: pkg);
        expect(
          testResult.exitCode,
          0,
          reason:
              'cookbook unit tests failed in $pkg:\n${testResult.stdout}\n'
              '${testResult.stderr}',
        );
      }
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
