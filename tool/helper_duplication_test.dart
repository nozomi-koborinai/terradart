import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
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

typedef _HelperGroup = ({String canonical, Set<String> names, String fix});

const List<_HelperGroup> _guardedHelpers = [
  (
    canonical: 'closingQuote',
    names: {'closingQuote', '_closingQuote'},
    fix: 'package:terradart_core/internal.dart',
  ),
  (
    canonical: 'compareVersions',
    names: {'compareVersions', '_compareVersions'},
    fix: 'packages/terradart_cli/lib/src/semver.dart',
  ),
  (
    canonical: 'dartReservedWords',
    names: {'dartReservedWords', '_dartReservedWords'},
    fix: 'package:terradart_core/internal.dart',
  ),
  (
    canonical: 'isDartIdentifier',
    names: {'isDartIdentifier', '_isDartIdentifier'},
    fix: 'package:terradart_core/internal.dart',
  ),
  (
    canonical: 'escapeDartStringBody',
    names: {
      'escapeDartStringBody',
      '_escapeDartStringBody',
      'dartSingleQuotedBody',
      '_dartSingleQuotedBody',
    },
    fix: 'package:terradart_core/internal.dart',
  ),
  (
    canonical: 'snakeToCamel',
    names: {'snakeToCamel', '_snakeToCamel'},
    fix: 'packages/terradart_codegen/lib/src/codegen/naming.dart',
  ),
  (
    canonical: 'snakeToPascal',
    names: {'snakeToPascal', '_snakeToPascal'},
    fix: 'packages/terradart_codegen/lib/src/codegen/naming.dart',
  ),
];

final class _WatchedDeclarationVisitor extends RecursiveAstVisitor<void> {
  _WatchedDeclarationVisitor(this.watched);

  final Set<String> watched;
  final List<String> found = [];

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    final name = node.name.lexeme;
    if (watched.contains(name)) found.add(name);
    super.visitFunctionDeclaration(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    final name = node.name.lexeme;
    if (watched.contains(name)) found.add(name);
    super.visitMethodDeclaration(node);
  }

  @override
  void visitTopLevelVariableDeclaration(TopLevelVariableDeclaration node) {
    for (final v in node.variables.variables) {
      final name = v.name.lexeme;
      if (watched.contains(name)) found.add(name);
    }
    super.visitTopLevelVariableDeclaration(node);
  }

  @override
  void visitFieldDeclaration(FieldDeclaration node) {
    for (final v in node.fields.variables) {
      final name = v.name.lexeme;
      if (watched.contains(name)) found.add(name);
    }
    super.visitFieldDeclaration(node);
  }
}

/// Enforces single definitions for shared internal helpers that previously
/// drifted into duplicated copies across packages.
List<String> helperDuplicationViolations(Map<String, String> dartSources) {
  final groupByName = <String, _HelperGroup>{
    for (final group in _guardedHelpers)
      for (final name in group.names) name: group,
  };
  final watched = groupByName.keys.toSet();
  final declarations = <String, List<({String path, String name})>>{};

  for (final MapEntry(key: rawPath, value: source) in dartSources.entries) {
    final path = rawPath.replaceAll(r'\', '/');
    final unit = parseString(
      content: source,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    ).unit;
    final visitor = _WatchedDeclarationVisitor(watched);
    unit.accept(visitor);
    for (final name in visitor.found) {
      final group = groupByName[name]!;
      (declarations[group.canonical] ??= []).add((path: path, name: name));
    }
  }

  final violations = <String>[];
  for (final group in _guardedHelpers) {
    final hits = declarations[group.canonical] ?? const [];
    if (hits.length > 1) {
      final locations = hits
          .map(
            (h) => h.name == group.canonical ? h.path : '${h.path} (${h.name})',
          )
          .join(', ');
      violations.add(
        '${group.canonical} declared in multiple files: $locations — reuse '
        '${group.canonical} from ${group.fix}',
      );
    } else if (hits.length == 1 && hits.single.name != group.canonical) {
      final h = hits.single;
      violations.add(
        '${h.path} declares ${h.name} — reuse ${group.canonical} from '
        '${group.fix}',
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
    'helperDuplicationViolations catches private, static, and alias copies',
    () {
      final violations = helperDuplicationViolations({
        'packages/terradart_core/lib/src/dart_source.dart': '''
const Set<String> dartReservedWords = {'class'};
String escapeDartStringBody(String s) => s;
''',
        'packages/terradart_codegen/lib/src/codegen/naming.dart': '''
String snakeToCamel(String s) => s;
String snakeToPascal(String s) => s;
String dartSingleQuotedBody(String s) => s;
const Set<String> _dartReservedWords = {'class'};
''',
        'packages/terradart_codegen/lib/src/codegen/wrap_promote/valid_values_emitter.dart':
            '''
class ValidValuesEmitter {
  static const Set<String> _dartReservedWords = {'class'};
  String _snakeToCamel(String s) => s;
  String _snakeToPascal(String s) => s;
}
''',
      });
      expect(violations, hasLength(4));
      expect(violations, [
        contains('dartReservedWords'),
        contains('escapeDartStringBody'),
        contains('snakeToCamel'),
        contains('snakeToPascal'),
      ]);
    },
  );

  test('shared helpers have a single definition across cli, core, migrate, and '
      'codegen', () {
    final sources = <String, String>{};
    for (final pkg in [
      'packages/terradart_cli/lib',
      'packages/terradart_core/lib',
      'packages/terradart_migrate/lib',
      'packages/terradart_codegen/lib',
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
  });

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
