import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:test/test.dart';

const _skippedDirs = {
  '.dart_tool',
  '.git',
  'build',
  'fixtures',
  'golden',
  'node_modules',
  'spike',
  'tf-out',
};

const _repoTestRoots = ['packages', 'tool', 'examples', 'cookbook'];

String _normalizedBody(FunctionBody body) {
  final tokens = <String>[];
  Token? token = body.beginToken;
  final end = body.endToken;
  while (token != null) {
    tokens.add(token.lexeme);
    if (identical(token, end)) break;
    token = token.next;
  }
  return tokens.join(' ');
}

String _declarationKind(FunctionDeclaration decl) {
  if (decl.isGetter) return 'getter';
  if (decl.isSetter) return 'setter';
  return 'function';
}

String? _packageOf(String normalizedPath) {
  final match = RegExp(r'^packages/([^/]+)/').firstMatch(normalizedPath);
  return match?.group(1);
}

/// Suggests the canonical shared test-support location for [paths].
String suggestedSharedLocation(Iterable<String> paths) {
  final normalized = paths.map((p) => p.replaceAll(r'\', '/')).toList();
  if (normalized.every((p) => p.startsWith('tool/'))) {
    return 'tool/test_support.dart';
  }
  final packages = normalized.map(_packageOf).toSet();
  if (packages.length == 1 && packages.single != null) {
    return switch (packages.single!) {
      'terradart_cli' => 'packages/terradart_cli/test/support.dart',
      'terradart_core' => 'packages/terradart_core/test/helpers/',
      'terradart_google' => 'packages/terradart_google/test/_helpers.dart',
      final pkg => 'packages/$pkg/test/support/test_helpers.dart',
    };
  }
  if (packages.every((pkg) => pkg != null)) {
    if (normalized.every((p) => p.endsWith('/test/synth_test.dart'))) {
      return 'packages/terradart_core/test/helpers/provider_synth_helpers.dart';
    }
    return 'packages/terradart_core/test/helpers/';
  }
  return 'tool/test_support.dart';
}

/// Returns violations when a private top-level function (or getter/setter) with
/// the same name and same token-normalized body appears in more than one Dart
/// test file.
List<String> duplicatePrivateTestHelperViolations(
  Map<String, String> testSources,
) {
  final grouped =
      <
        (String name, String kind, String body),
        List<({String path, int line})>
      >{};

  final sortedEntries = [
    for (final MapEntry(:key, :value) in testSources.entries)
      (path: key.replaceAll(r'\', '/'), source: value),
  ]..sort((a, b) => a.path.compareTo(b.path));
  for (final (:path, :source) in sortedEntries) {
    final parsed = parseString(
      content: source,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    );
    for (final decl
        in parsed.unit.declarations.whereType<FunctionDeclaration>()) {
      final name = decl.name.lexeme;
      if (!name.startsWith('_')) continue;
      final kind = _declarationKind(decl);
      final body = _normalizedBody(decl.functionExpression.body);
      final line = parsed.lineInfo.getLocation(decl.offset).lineNumber;
      (grouped[(name, kind, body)] ??= []).add((path: path, line: line));
    }
  }

  final violations = <String>[];
  final entries = grouped.entries.toList()
    ..sort((a, b) {
      final byName = a.key.$1.compareTo(b.key.$1);
      if (byName != 0) return byName;
      return a.value.first.path.compareTo(b.value.first.path);
    });

  for (final MapEntry(key: (name, kind, _), value: hits) in entries) {
    final uniquePaths = {for (final h in hits) h.path};
    if (uniquePaths.length < 2) continue;
    final locations = hits.map((h) => '${h.path}:${h.line}').join(', ');
    final target = suggestedSharedLocation(uniquePaths);
    violations.add(
      'duplicate private top-level $kind `$name` with identical body in '
      '${uniquePaths.length} test files ($locations) — extract into `$target` '
      'and import it from each caller',
    );
  }
  return violations;
}

/// Loads all Dart test files (`*_test.dart`) across the repository.
Map<String, String> loadRepoTestSources([String repoRoot = '.']) {
  final sources = <String, String>{};
  final normalizedRoot = repoRoot
      .replaceAll(r'\', '/')
      .replaceFirst(RegExp(r'/+$'), '');
  final rootPrefix = normalizedRoot == '.' || normalizedRoot.isEmpty
      ? ''
      : '$normalizedRoot/';

  void walk(Directory dir) {
    for (final entity in dir.listSync()) {
      final path = entity.path.replaceAll(r'\', '/');
      final name = path.split('/').last;
      if (entity is Directory) {
        if (_skippedDirs.contains(name)) continue;
        walk(entity);
      } else if (entity is File && path.endsWith('_test.dart')) {
        final rel = rootPrefix.isNotEmpty && path.startsWith(rootPrefix)
            ? path.substring(rootPrefix.length)
            : path;
        sources[rel] = entity.readAsStringSync();
      }
    }
  }

  for (final sub in _repoTestRoots) {
    final dir = Directory(rootPrefix.isEmpty ? sub : '$normalizedRoot/$sub');
    if (dir.existsSync()) walk(dir);
  }
  return sources;
}

void main() {
  test('duplicatePrivateTestHelperViolations catches identical private helpers '
      'across test files and names the shared location', () {
    final violations = duplicatePrivateTestHelperViolations({
      'packages/terradart_aws/test/synth_test.dart': '''
Map<String, dynamic> _fixtureSchema() {
  // comment ignored
  return const {};
}
''',
      'packages/terradart_azure/test/synth_test.dart': '''
Map<String, dynamic> _fixtureSchema() { return const {}; }
''',
      'packages/terradart_codegen/test/a_test.dart': '''
String _prefix(String s) => s.toUpperCase();
''',
      'packages/terradart_codegen/test/b_test.dart': '''
String _prefix(String s) => s.toUpperCase();
''',
      'tool/a_test.dart': '''
Map<String, String> _ledger() => const {};
''',
      'tool/b_test.dart': '''
Map<String, String> _ledger() => const {};
''',
    });

    expect(violations, hasLength(3));
    expect(
      violations[0],
      allOf(
        contains('`_fixtureSchema`'),
        contains('packages/terradart_aws/test/synth_test.dart:1'),
        contains('packages/terradart_azure/test/synth_test.dart:1'),
        contains(
          'packages/terradart_core/test/helpers/provider_synth_helpers.dart',
        ),
      ),
    );
    expect(
      violations[1],
      allOf(
        contains('`_ledger`'),
        contains('tool/a_test.dart:1'),
        contains('tool/b_test.dart:1'),
        contains('tool/test_support.dart'),
      ),
    );
    expect(
      violations[2],
      allOf(
        contains('`_prefix`'),
        contains('packages/terradart_codegen/test/a_test.dart:1'),
        contains('packages/terradart_codegen/test/b_test.dart:1'),
        contains('packages/terradart_codegen/test/support/test_helpers.dart'),
      ),
    );
  });

  test(
    'duplicatePrivateTestHelperViolations ignores public functions, distinct '
    'bodies, class methods, and single-file helpers',
    () {
      final violations = duplicatePrivateTestHelperViolations({
        'tool/a_test.dart': '''
String publicHelper(String s) => s;
String _sameNameDifferentBody() => 'a';
String _onlyInOneFile() => 'unique';
class _Box {
  String _method() => 'same';
}
''',
        'tool/b_test.dart': '''
String publicHelper(String s) => s;
String _sameNameDifferentBody() => 'b';
class _Box {
  String _method() => 'same';
}
''',
      });

      expect(violations, isEmpty);
    },
  );

  test('suggestedSharedLocation follows existing package conventions', () {
    expect(
      suggestedSharedLocation(['tool/a_test.dart', 'tool/b_test.dart']),
      'tool/test_support.dart',
    );
    expect(
      suggestedSharedLocation([
        'packages/terradart_cli/test/a_test.dart',
        'packages/terradart_cli/test/b_test.dart',
      ]),
      'packages/terradart_cli/test/support.dart',
    );
    expect(
      suggestedSharedLocation([
        'packages/terradart_core/test/a_test.dart',
        'packages/terradart_core/test/b_test.dart',
      ]),
      'packages/terradart_core/test/helpers/',
    );
    expect(
      suggestedSharedLocation([
        'packages/terradart_google/test/a_test.dart',
        'packages/terradart_google/test/b_test.dart',
      ]),
      'packages/terradart_google/test/_helpers.dart',
    );
    expect(
      suggestedSharedLocation([
        'packages/terradart_codegen/test/a_test.dart',
        'packages/terradart_codegen/test/b_test.dart',
      ]),
      'packages/terradart_codegen/test/support/test_helpers.dart',
    );
    expect(
      suggestedSharedLocation([
        'packages/terradart_aws/test/synth_test.dart',
        'packages/terradart_azure/test/synth_test.dart',
      ]),
      'packages/terradart_core/test/helpers/provider_synth_helpers.dart',
    );
    expect(
      suggestedSharedLocation([
        'packages/terradart_hcl/test/a_test.dart',
        'packages/terradart_migrate/test/b_test.dart',
      ]),
      'packages/terradart_core/test/helpers/',
    );
  });

  test('duplicatePrivateTestHelperViolations catches duplicate private getters '
      'and keeps declaration kinds distinct', () {
    final violations = duplicatePrivateTestHelperViolations({
      'tool/a_test.dart': '''
String get _fixtureDir => 'fixtures/a';
String get _sameBody => 'x';
''',
      'tool/b_test.dart': '''
String get _fixtureDir => 'fixtures/a';
String _sameBody() => 'x';
''',
    });

    expect(violations, hasLength(1));
    expect(
      violations.single,
      allOf(
        contains('duplicate private top-level getter `_fixtureDir`'),
        contains('tool/a_test.dart:1'),
        contains('tool/b_test.dart:1'),
        contains('tool/test_support.dart'),
      ),
    );
  });

  test(
    'loadRepoTestSources collects test files and skips ignored directories',
    () {
      final tmp = Directory.systemTemp.createTempSync('test_helper_dup_');
      addTearDown(() => tmp.deleteSync(recursive: true));

      void write(String rel, String content) {
        final file = File('${tmp.path}/$rel')
          ..parent.createSync(recursive: true);
        file.writeAsStringSync(content);
      }

      write('packages/demo/test/a_test.dart', 'void main() {}');
      write('packages/demo/test/support/helper.dart', 'void h() {}');
      write('packages/demo/test/fixtures/f_test.dart', 'void main() {}');
      write('packages/demo/test/golden/g_test.dart', 'void main() {}');
      write('tool/check_test.dart', 'void main() {}');
      write('tool/spike/scratch_test.dart', 'void main() {}');

      final sources = loadRepoTestSources('${tmp.path}/');
      expect(
        sources.keys,
        unorderedEquals([
          'packages/demo/test/a_test.dart',
          'tool/check_test.dart',
        ]),
      );
    },
  );

  test('no private top-level test helper is copy-pasted across test files', () {
    final sources = loadRepoTestSources();
    expect(sources, isNotEmpty);
    final violations = duplicatePrivateTestHelperViolations(sources);
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
