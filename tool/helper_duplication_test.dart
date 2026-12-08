import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:test/test.dart';

const _canonicalFunctions = <String, ({String owner, Set<String> aliases})>{
  'quickstartSlugs': (
    owner: 'tool/quickstart_slugs.dart',
    aliases: {'quickstartSlugs', '_quickstartSlugs'},
  ),
  'diffJson': (owner: 'tool/json_diff.dart', aliases: {'diffJson', '_diff'}),
  'traversalOf': (
    owner: 'packages/terradart_migrate/lib/src/emit/tf_expr.dart',
    aliases: {'traversalOf', '_traversalOf'},
  ),
};

/// Fails if any guarded top-level helper is defined outside its canonical
/// shared library (or under a private alias).
List<String> canonicalHelperViolations(Map<String, String> dartSources) {
  final byAlias = <String, ({String canonical, String owner})>{
    for (final MapEntry(key: canonical, value: spec)
        in _canonicalFunctions.entries)
      for (final alias in spec.aliases)
        alias: (canonical: canonical, owner: spec.owner),
  };

  final violations = <String>[];
  final ownersWithCanonical = <String>{};

  for (final MapEntry(key: rawPath, value: source) in dartSources.entries) {
    final path = rawPath.replaceAll(r'\', '/');
    final parsed = parseString(
      content: source,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    );
    for (final decl
        in parsed.unit.declarations.whereType<FunctionDeclaration>()) {
      final name = decl.name.lexeme;
      final rule = byAlias[name];
      if (rule == null) continue;
      if (path == rule.owner && name == rule.canonical) {
        ownersWithCanonical.add(rule.canonical);
        continue;
      }
      final line = parsed.lineInfo.getLocation(decl.offset).lineNumber;
      violations.add(
        '$path:$line: top-level function `$name` must not be defined outside '
        '`${rule.owner}` — reuse `${rule.canonical}` from `${rule.owner}`',
      );
    }
  }

  for (final MapEntry(key: canonical, value: spec)
      in _canonicalFunctions.entries) {
    final normalizedKeys = dartSources.keys.map((k) => k.replaceAll(r'\', '/'));
    if (normalizedKeys.contains(spec.owner) &&
        !ownersWithCanonical.contains(canonical)) {
      violations.add(
        '${spec.owner}: expected canonical top-level function `$canonical`',
      );
    }
  }

  return violations;
}

/// Enforces single definitions for shared internal helpers that previously
/// drifted into duplicated copies across packages.
List<String> helperDuplicationViolations(Map<String, String> dartSources) {
  final declarations = <String, List<String>>{};
  const watched = {
    'compareVersions',
    'dartReservedWords',
    'isDartIdentifier',
    'escapeDartStringBody',
    'closingQuote',
    '_closingQuote',
  };

  for (final MapEntry(key: rawPath, value: source) in dartSources.entries) {
    final path = rawPath.replaceAll(r'\', '/');
    final unit = parseString(content: source).unit;
    for (final decl in unit.declarations) {
      if (decl is FunctionDeclaration) {
        final name = decl.name.lexeme;
        if (watched.contains(name)) {
          (declarations[name] ??= []).add(path);
        }
      } else if (decl is TopLevelVariableDeclaration) {
        for (final v in decl.variables.variables) {
          final name = v.name.lexeme;
          if (watched.contains(name)) {
            (declarations[name] ??= []).add(path);
          }
        }
      }
    }
  }

  final violations = <String>[];
  final closingQuotes = [
    ...?declarations['closingQuote'],
    ...?declarations['_closingQuote'],
  ];
  if (closingQuotes.length > 1) {
    violations.add(
      'closingQuote/_closingQuote declared in multiple files: '
      '${closingQuotes.join(', ')} — reuse closingQuote from '
      'package:terradart_core/internal.dart',
    );
  }
  for (final name in [
    'compareVersions',
    'dartReservedWords',
    'isDartIdentifier',
    'escapeDartStringBody',
  ]) {
    final files = declarations[name] ?? const [];
    if (files.length > 1) {
      final fix = name == 'compareVersions'
          ? 'packages/terradart_cli/lib/src/semver.dart'
          : 'package:terradart_core/internal.dart';
      violations.add(
        '$name declared in multiple files: ${files.join(', ')} — reuse the '
        'single implementation in $fix',
      );
    }
  }
  return violations;
}

void main() {
  test('helperDuplicationViolations catches duplicated declarations', () {
    final violations = helperDuplicationViolations({
      'packages/terradart_cli/lib/src/engine.dart':
          'int compareVersions(String a, String b) => 0;',
      'packages/terradart_cli/lib/src/skill/marker.dart':
          'int? compareVersions(String a, String b) => 0;',
      'packages/terradart_core/lib/src/tf_template.dart':
          'int closingQuote(String s, int from) => from;',
      'packages/terradart_migrate/lib/src/emit/dart_template.dart':
          'int _closingQuote(String s, int from) => from;',
    });
    expect(violations, hasLength(2));
    expect(violations[0], contains('closingQuote'));
    expect(violations[1], contains('compareVersions'));
  });

  test(
    'shared helpers have a single definition across cli, core, and migrate',
    () {
      final sources = <String, String>{};
      for (final pkg in [
        'packages/terradart_cli/lib',
        'packages/terradart_core/lib',
        'packages/terradart_migrate/lib',
      ]) {
        final files =
            Directory(pkg)
                .listSync(recursive: true)
                .whereType<File>()
                .where((f) => f.path.endsWith('.dart'))
                .toList()
              ..sort((a, b) => a.path.compareTo(b.path));
        for (final f in files) {
          sources[f.path.replaceAll(r'\', '/')] = f.readAsStringSync();
        }
      }
      expect(helperDuplicationViolations(sources), isEmpty);
    },
  );

  test(
    'canonicalHelperViolations catches redefined helpers and ignores methods',
    () {
      final violations = canonicalHelperViolations({
        'tool/quickstart_slugs.dart':
            'List<String> quickstartSlugs() => const [];',
        'tool/json_diff.dart':
            'void diffJson(Object? a, Object? b, String p, List<String> o) {}',
        'packages/terradart_migrate/lib/src/emit/tf_expr.dart':
            'Object? traversalOf(String? s) => null;',
        'tool/example_synth_gates.dart':
            'List<String> _quickstartSlugs() => const [];',
        'tool/migrate_fixture_gates.dart':
            'void _diff(Object? a, Object? b, String p, List<String> o) {}',
        'packages/terradart_migrate/lib/src/emit/expand.dart':
            'Object? _traversalOf(String s) => null;',
        'packages/terradart_cli/lib/src/skill/skill_command.dart':
            'class SkillCommand { void _diff(Object a, String b) {} }',
      });
      expect(violations, hasLength(3));
      expect(violations, [
        contains('tool/example_synth_gates.dart:1:'),
        contains('tool/migrate_fixture_gates.dart:1:'),
        contains('packages/terradart_migrate/lib/src/emit/expand.dart:1:'),
      ]);
    },
  );

  test('quickstartSlugs, diffJson, and traversalOf are defined only in their '
      'shared libraries', () {
    final sources = <String, String>{};
    final roots = <Directory>[
      Directory('tool'),
      for (final pkg in const [
        'terradart_cli',
        'terradart_core',
        'terradart_hcl',
        'terradart_migrate',
        'terradart_codegen',
        'terradart_time',
      ])
        Directory('packages/$pkg/lib'),
      for (final entry in Directory(
        'packages',
      ).listSync().whereType<Directory>())
        Directory('${entry.path}/test'),
    ];
    for (final root in roots) {
      if (!root.existsSync()) continue;
      final files =
          root
              .listSync(recursive: true)
              .whereType<File>()
              .where(
                (f) => f.path.endsWith('.dart') && !f.path.endsWith('.g.dart'),
              )
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path));
      for (final f in files) {
        sources[f.path.replaceAll(r'\', '/')] = f.readAsStringSync();
      }
    }
    expect(canonicalHelperViolations(sources), isEmpty);
    for (final spec in _canonicalFunctions.values) {
      expect(
        sources.keys,
        contains(spec.owner),
        reason: 'canonical shared library ${spec.owner} must exist',
      );
    }
  });
}
