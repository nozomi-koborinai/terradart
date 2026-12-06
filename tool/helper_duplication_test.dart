import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:test/test.dart';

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
}
