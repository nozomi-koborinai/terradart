import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

const String _corePubspecPath = 'packages/terradart_core/pubspec.yaml';
const List<String> _dependencySections = ['dependencies', 'dev_dependencies'];

String _formatConstraint(Object? value) {
  if (value is String) return '"$value"';
  return '$value';
}

/// Checks that every `packages/*/pubspec.yaml` in [pubspecsByPath] declares the
/// same `version:` as `terradart_core` and pins every `terradart_*` entry in
/// `dependencies` and `dev_dependencies` to the hosted caret
/// `^<terradart_core version>`.
List<String> packageVersionLockstepViolations(
  Map<String, String> pubspecsByPath,
) {
  final normalized = <String, String>{
    for (final MapEntry(:key, :value) in pubspecsByPath.entries)
      key.replaceAll(r'\', '/'): value,
  };
  final coreSource = normalized[_corePubspecPath];
  if (coreSource == null) {
    return [
      '$_corePubspecPath is missing — cannot determine expected lockstep '
          'version',
    ];
  }

  final Object? coreDoc;
  try {
    coreDoc = loadYaml(coreSource);
  } on YamlException catch (error) {
    return ['$_corePubspecPath: invalid YAML (${error.message})'];
  }
  if (coreDoc is! YamlMap) {
    return ['$_corePubspecPath: pubspec.yaml must be a YAML map'];
  }

  final rawCoreVersion = coreDoc['version'];
  if (rawCoreVersion is! String ||
      rawCoreVersion.isEmpty ||
      rawCoreVersion.trim() != rawCoreVersion) {
    return [
      '$_corePubspecPath: missing or invalid version '
          '(found ${_formatConstraint(rawCoreVersion)})',
    ];
  }

  final coreVersion = rawCoreVersion;
  final expectedConstraint = '^$coreVersion';
  final violations = <String>[];

  final sortedPaths = normalized.keys.toList()..sort();
  for (final path in sortedPaths) {
    final Object? doc;
    if (path == _corePubspecPath) {
      doc = coreDoc;
    } else {
      try {
        doc = loadYaml(normalized[path]!);
      } on YamlException catch (error) {
        violations.add('$path: invalid YAML (${error.message})');
        continue;
      }
    }
    if (doc is! YamlMap) {
      violations.add('$path: pubspec.yaml must be a YAML map');
      continue;
    }

    final rawVersion = doc['version'];
    if (rawVersion is! String || rawVersion != coreVersion) {
      violations.add(
        '$path: version is ${_formatConstraint(rawVersion)} '
        '(expected "$coreVersion")',
      );
    }

    for (final section in _dependencySections) {
      final rawSection = doc[section];
      if (rawSection == null) continue;
      if (rawSection is! YamlMap) {
        violations.add(
          '$path: $section must be a YAML map '
          '(found ${_formatConstraint(rawSection)})',
        );
        continue;
      }

      final depEntries = rawSection.entries.toList()
        ..sort((a, b) => a.key.toString().compareTo(b.key.toString()));
      for (final MapEntry(:key, :value) in depEntries) {
        final dep = key.toString();
        if (!dep.startsWith('terradart_')) continue;
        if (value is! String || value != expectedConstraint) {
          violations.add(
            '$path: $section.$dep has constraint '
            '${_formatConstraint(value)} (expected "$expectedConstraint")',
          );
        }
      }
    }
  }

  return violations;
}

/// Loads every `packages/*/pubspec.yaml` under [repoRoot], keyed by its
/// normalized relative path (e.g. `packages/terradart_google/pubspec.yaml`).
Map<String, String> loadPackagePubspecs([String repoRoot = '.']) {
  final packagesDir = Directory(p.join(repoRoot, 'packages'));
  if (!packagesDir.existsSync()) return const {};

  final dirs =
      packagesDir
          .listSync()
          .whereType<Directory>()
          .where((d) => File(p.join(d.path, 'pubspec.yaml')).existsSync())
          .toList()
        ..sort((a, b) => p.basename(a.path).compareTo(p.basename(b.path)));

  return {
    for (final dir in dirs)
      'packages/${p.basename(dir.path)}/pubspec.yaml': File(
        p.join(dir.path, 'pubspec.yaml'),
      ).readAsStringSync(),
  };
}

void main() {
  test('packageVersionLockstepViolations passes on matching lockstep versions '
      'and hosted caret dependencies', () {
    final violations = packageVersionLockstepViolations({
      'packages/terradart_core/pubspec.yaml': '''
name: terradart_core
version: 0.39.0-dev
dependencies:
  meta: ^1.15.0
''',
      'packages/terradart_google/pubspec.yaml': '''
name: terradart_google
version: 0.39.0-dev
dependencies:
  terradart_core: ^0.39.0-dev
  meta: ^1.15.0
dev_dependencies:
  terradart_codegen: ^0.39.0-dev
  test: ^1.25.6
''',
    });

    expect(violations, isEmpty);
  });

  test('packageVersionLockstepViolations catches package version drift and '
      'missing or non-string versions', () {
    final violations = packageVersionLockstepViolations({
      'packages/terradart_core/pubspec.yaml': '''
name: terradart_core
version: 0.38.1
''',
      'packages/terradart_aws/pubspec.yaml': '''
name: terradart_aws
version: 0.38.0
''',
      'packages/terradart_hcl/pubspec.yaml': '''
name: terradart_hcl
''',
      'packages/terradart_time/pubspec.yaml': '''
name: terradart_time
version: 1.0
''',
    });

    expect(violations, hasLength(3));
    expect(
      violations[0],
      allOf(
        contains('packages/terradart_aws/pubspec.yaml'),
        contains('"0.38.0"'),
        contains('"0.38.1"'),
      ),
    );
    expect(
      violations[1],
      allOf(
        contains('packages/terradart_hcl/pubspec.yaml'),
        contains('null'),
        contains('"0.38.1"'),
      ),
    );
    expect(
      violations[2],
      allOf(
        contains('packages/terradart_time/pubspec.yaml'),
        contains('1.0'),
        contains('"0.38.1"'),
      ),
    );
  });

  test('packageVersionLockstepViolations catches stale carets and non-caret '
      'forms in dependencies and dev_dependencies', () {
    final violations = packageVersionLockstepViolations({
      'packages/terradart_core/pubspec.yaml': '''
name: terradart_core
version: 0.38.1
''',
      'packages/terradart_google/pubspec.yaml': '''
name: terradart_google
version: 0.38.1
dependencies:
  terradart_core: ^0.38.0
  meta: ^1.15.0
dev_dependencies:
  terradart_codegen: any
  test: ^1.25.6
''',
      'packages/terradart_azure/pubspec.yaml': '''
name: terradart_azure
version: 0.38.1
dependencies:
  terradart_core:
    path: ../terradart_core
  terradart_time:
dev_dependencies:
  terradart_cloudflare: 0.38.1
''',
    });

    expect(violations, hasLength(5));
    expect(
      violations[0],
      allOf(
        contains('packages/terradart_azure/pubspec.yaml'),
        contains('dependencies.terradart_core'),
        contains('{path: ../terradart_core}'),
        contains('^0.38.1'),
      ),
    );
    expect(
      violations[1],
      allOf(
        contains('packages/terradart_azure/pubspec.yaml'),
        contains('dependencies.terradart_time'),
        contains('null'),
        contains('^0.38.1'),
      ),
    );
    expect(
      violations[2],
      allOf(
        contains('packages/terradart_azure/pubspec.yaml'),
        contains('dev_dependencies.terradart_cloudflare'),
        contains('"0.38.1"'),
        contains('^0.38.1'),
      ),
    );
    expect(
      violations[3],
      allOf(
        contains('packages/terradart_google/pubspec.yaml'),
        contains('dependencies.terradart_core'),
        contains('^0.38.0'),
        contains('^0.38.1'),
      ),
    );
    expect(
      violations[4],
      allOf(
        contains('packages/terradart_google/pubspec.yaml'),
        contains('dev_dependencies.terradart_codegen'),
        contains('"any"'),
        contains('^0.38.1'),
      ),
    );
  });

  test('packageVersionLockstepViolations reports missing or invalid '
      'terradart_core pubspec and malformed YAML', () {
    expect(packageVersionLockstepViolations(const {}), [
      contains('packages/terradart_core/pubspec.yaml is missing'),
    ]);
    expect(
      packageVersionLockstepViolations({
        'packages/terradart_core/pubspec.yaml': 'name: terradart_core\n',
      }),
      [
        allOf(
          contains('packages/terradart_core/pubspec.yaml'),
          contains('missing or invalid version'),
        ),
      ],
    );
    expect(
      packageVersionLockstepViolations({
        'packages/terradart_core/pubspec.yaml':
            'name: terradart_core\nversion: 0.38.1\n',
        'packages/terradart_bad/pubspec.yaml': 'dependencies: [invalid\n',
      }),
      [
        allOf(
          contains('packages/terradart_bad/pubspec.yaml'),
          contains('invalid YAML'),
        ),
      ],
    );
  });

  test(
    'loadPackagePubspecs collects packages/*/pubspec.yaml sorted by name',
    () {
      final tmp = Directory.systemTemp.createTempSync('lockstep_pubspecs_');
      addTearDown(() => tmp.deleteSync(recursive: true));

      void write(String rel, String content) {
        final file = File(p.join(tmp.path, rel))
          ..parent.createSync(recursive: true);
        file.writeAsStringSync(content);
      }

      write(
        'packages/terradart_google/pubspec.yaml',
        'name: terradart_google\n',
      );
      write('packages/terradart_core/pubspec.yaml', 'name: terradart_core\n');
      write('packages/analysis_options.yaml', 'include: x\n');
      Directory(p.join(tmp.path, 'packages', 'empty_dir')).createSync();

      final loaded = loadPackagePubspecs(tmp.path);
      expect(loaded.keys.toList(), [
        'packages/terradart_core/pubspec.yaml',
        'packages/terradart_google/pubspec.yaml',
      ]);
    },
  );

  test('every packages/*/pubspec.yaml matches terradart_core version and '
      'terradart_* dependency carets', () {
    final pubspecs = loadPackagePubspecs();
    expect(pubspecs.keys, contains(_corePubspecPath));
    expect(pubspecs.length, greaterThan(1));

    final violations = packageVersionLockstepViolations(pubspecs);
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
