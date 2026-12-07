import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/source/line_info.dart';
import 'package:test/test.dart';

final _visibleForTestingIgnore = RegExp(
  r'^//\s*ignore(?:_for_file)?:\s*(?:[^,\n]+,\s*)*'
  r'invalid_use_of_visible_for_testing_member(?:\s*,|\s*$)',
);

/// Returns violations for `@visibleForTesting` annotations and
/// `invalid_use_of_visible_for_testing_member` ignore comments in [source].
///
/// Dart only exempts `test/` from `@visibleForTesting`, not `tool/*_test.dart`.
/// Annotating helpers under `tool/` therefore forces every sibling test file to
/// suppress `invalid_use_of_visible_for_testing_member` file-wide, masking real
/// violations against package APIs.
List<String> toolVisibleForTestingViolations(String path, String source) {
  final parsed = parseString(
    content: source,
    featureSet: FeatureSet.latestLanguageVersion(),
    throwIfDiagnostics: false,
  );
  final violations = <String>[];

  final visitor = _VisibleForTestingVisitor(path, parsed.lineInfo, violations);
  parsed.unit.visitChildren(visitor);

  Token? token = parsed.unit.beginToken;
  while (token != null) {
    Token? comment = token.precedingComments;
    while (comment != null) {
      final text = comment.lexeme.trim();
      if (_visibleForTestingIgnore.hasMatch(text)) {
        final line = parsed.lineInfo.getLocation(comment.offset).lineNumber;
        violations.add(
          '$path:$line: "$text" — remove this ignore comment and drop '
          '`@visibleForTesting` from the `tool/` helper it calls.',
        );
      }
      comment = comment.next;
    }
    if (token.isEof) break;
    token = token.next;
  }
  return violations;
}

final class _VisibleForTestingVisitor extends RecursiveAstVisitor<void> {
  _VisibleForTestingVisitor(this._path, this._lineInfo, this._violations);

  final String _path;
  final LineInfo _lineInfo;
  final List<String> _violations;

  @override
  void visitAnnotation(Annotation node) {
    final name = node.name;
    final simple = switch (name) {
      SimpleIdentifier() => name.name,
      PrefixedIdentifier() => name.identifier.name,
    };
    if (simple == 'visibleForTesting') {
      final line = _lineInfo.getLocation(node.offset).lineNumber;
      _violations.add(
        '$_path:$line: `@visibleForTesting` under `tool/` forces sibling '
        '`tool/*_test.dart` files to suppress '
        '`invalid_use_of_visible_for_testing_member` file-wide; remove the '
        'annotation.',
      );
    }
    super.visitAnnotation(node);
  }
}

void main() {
  test(
    'toolVisibleForTestingViolations catches annotations and ignore comments',
    () {
      expect(
        toolVisibleForTestingViolations(
          'tool/a.dart',
          '@visibleForTesting\nvoid helper() {}\n',
        ),
        [contains('tool/a.dart:1:')],
      );
      expect(
        toolVisibleForTestingViolations(
          'tool/b.dart',
          '@meta.visibleForTesting\nclass Helper {}\n',
        ),
        [contains('tool/b.dart:1:')],
      );
      expect(
        toolVisibleForTestingViolations(
          'tool/c_test.dart',
          '// ignore_for_file: invalid_use_of_visible_for_testing_member\n'
              'void main() {}\n',
        ),
        [contains('tool/c_test.dart:1:')],
      );
      expect(
        toolVisibleForTestingViolations(
          'tool/d_test.dart',
          'void main() {\n'
              '  // ignore: unused_local_variable, '
              'invalid_use_of_visible_for_testing_member\n'
              '  final x = 1;\n'
              '}\n',
        ),
        [contains('tool/d_test.dart:2:')],
      );
      expect(
        toolVisibleForTestingViolations(
          'tool/e.dart',
          "const doc = '@visibleForTesting';\n"
              "const ig = '// ignore_for_file: "
              "invalid_use_of_visible_for_testing_member';\n",
        ),
        isEmpty,
      );
    },
  );

  test('no Dart file under tool/ uses @visibleForTesting or suppresses '
      'invalid_use_of_visible_for_testing_member', () {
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
        toolVisibleForTestingViolations(
          file.path.replaceAll(r'\', '/'),
          file.readAsStringSync(),
        ),
      );
    }
    expect(violations, isEmpty);
  });
}
