import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'doc_snippets.dart';

const _skippedDirs = {'.dart_tool', 'build', 'generated'};

final _template = RegExp(r'(?<!\$)\$\{|(?<!%)%\{');

const _fix =
    'a string with a reference inside is `.expression(...)`, not '
    '`.literal(...)`; pass a whole attribute as its getter, or as '
    '`.expression(x.interpolation)` where the types differ';

/// The lines of [source] that pass `.literal(...)` a string holding a
/// reference: a getter's `.interpolation`, or a `${...}` Terraform evaluates.
///
/// A list or a map is a literal whatever its members hold. A string kept in a
/// variable of the same file counts where that variable is passed.
List<int> literalReferences(String source) {
  final parsed = parseString(
    content: source,
    featureSet: FeatureSet.latestLanguageVersion(),
    throwIfDiagnostics: false,
  );
  final names = _DeclaredNames();
  parsed.unit.accept(names);
  final arguments = _LiteralArguments();
  parsed.unit.accept(arguments);
  return [
    for (final a in arguments.found)
      if (_holdsReference(a, names))
        parsed.lineInfo.getLocation(a.offset).lineNumber,
  ];
}

bool _holdsReference(Expression e, _DeclaredNames names) => switch (e) {
  SimpleStringLiteral(:final value) => value.contains(_template),
  AdjacentStrings(:final strings) => strings.any(
    (s) => _holdsReference(s, names),
  ),
  StringInterpolation(:final elements) =>
    elements.whereType<InterpolationExpression>().any(
          (i) => _holdsReference(i.expression, names),
        ) ||
        elements.whereType<InterpolationString>().any(
          (s) => s.value.contains(_template),
        ),
  PropertyAccess(:final propertyName) => propertyName.name == 'interpolation',
  PrefixedIdentifier(:final identifier) => identifier.name == 'interpolation',
  SimpleIdentifier() => switch (names.initializerOf(e)) {
    final value? => _holdsReference(value, names),
    null => false,
  },
  _ => false,
};

/// Each scope's names, with the initializer of a variable and null for a
/// parameter or a loop variable, whose value the source does not give.
final class _DeclaredNames extends GeneralizingAstVisitor<void> {
  final _scopes = <AstNode, Map<String, Expression?>>{};

  Expression? initializerOf(SimpleIdentifier use) {
    for (AstNode? node = use; node != null; node = node.parent) {
      final names = _scopes[node];
      if (names != null && names.containsKey(use.name)) return names[use.name];
    }
    return null;
  }

  void _declare(AstNode node, String? name, [Expression? initializer]) {
    final scope = node.parent!.thisOrAncestorMatching(
      (n) =>
          n is Block ||
          n is FunctionExpression ||
          n is ClassMember && n is! FieldDeclaration ||
          n is ForStatement ||
          n is ForElement ||
          n is ClassDeclaration ||
          n is CompilationUnit,
    )!;
    if (name != null) (_scopes[scope] ??= {})[name] = initializer;
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    _declare(node, node.name.lexeme, node.initializer);
    super.visitVariableDeclaration(node);
  }

  @override
  void visitFormalParameter(FormalParameter node) {
    _declare(node, node.name?.lexeme);
    super.visitFormalParameter(node);
  }

  @override
  void visitDeclaredIdentifier(DeclaredIdentifier node) {
    _declare(node, node.name.lexeme);
    super.visitDeclaredIdentifier(node);
  }
}

final class _LiteralArguments extends RecursiveAstVisitor<void> {
  final found = <Expression>[];

  @override
  void visitArgumentList(ArgumentList node) {
    if (node.leftParenthesis.previous?.lexeme == 'literal') {
      found.addAll(node.arguments.whereType<Expression>());
    }
    super.visitArgumentList(node);
  }
}

List<String> _fileViolations(String root) => [
  for (final f in Directory(root).listSync(recursive: true).whereType<File>())
    if (f.path.endsWith('.dart') && !p.split(f.path).any(_skippedDirs.contains))
      for (final line in literalReferences(f.readAsStringSync()))
        '${f.path}:$line: $_fix',
];

List<String> _snippetViolations(Iterable<Snippet> snippets) => [
  for (final s in snippets)
    if (s.code.contains('literal('))
      for (final line in literalReferences(
        s.isLibrary ? s.code : 'void body() {\n${s.code}\n}',
      ))
        '${s.doc}:${s.line + line - (s.isLibrary ? 1 : 2)}: $_fix',
];

void main() {
  group('literalReferences', () {
    List<int> lines(String body) => literalReferences('void f() {\n$body\n}');

    for (final (name, body) in [
      ('a dot shorthand', r"g(a: .literal('User:${x.email.interpolation}'));"),
      ('a named type', r"g(TfArg.literal('User:${x.interpolation}'));"),
      ('a typed RefTo', r"g(RefTo<X>.literal('User:${x.interpolation}'));"),
      ('adjacent strings', r"g(.literal('a/' 'b/${x.id.interpolation}'));"),
      ('a whole attribute', r'g(.literal(x.email.interpolation));'),
      ('a hand-written address', r"g(.literal('id=\${google_x.main.id}'));"),
      ('a raw template', r"g(.literal(r'orders-${var.suffix}'));"),
      (
        'a string from a variable',
        r"final a = 'b/${x.interpolation}'; final c = '$a/d'; g(.literal(c));",
      ),
    ]) {
      test('finds $name', () => expect(lines(body), [2]));
    }

    for (final (name, body) in [
      ('an expression', r"g(.expression('User:${x.interpolation}'));"),
      ('a Dart value', r"g(.literal('projects/$projectId/x'));"),
      (
        'a list',
        r"g(.literal(['${x.arn.interpolation}/*', x.interpolation]));",
      ),
      ('a map', r"g(.literal({'ROLE': role.arn.interpolation}));"),
      ('an escaped template', r"g(.literal(r'user/$${aws:username}'));"),
      ('a stage name', r"g(.literal(r'$default'));"),
    ]) {
      test('takes $name', () => expect(lines(body), isEmpty));
    }
  });

  group('a variable is the one in scope', () {
    const holds = r"final a = 'b/${x.interpolation}';";

    for (final (name, source, lines) in [
      (
        'not a later one of another function',
        "void f() {\n$holds\ng(.literal(a));\n}\nvoid h() { final a = 'b'; }",
        [3],
      ),
      (
        'not one of another function',
        "void f() { final a = 'b'; g(.literal(a)); }\nvoid h() { $holds }",
        <int>[],
      ),
      (
        'the closest one',
        "$holds\nvoid f() { final a = 'b'; g(.literal(a)); }",
        <int>[],
      ),
      ('a field', "class C {\n$holds\nvoid f() {\ng(.literal(a));\n}\n}", [4]),
      (
        'not one a parameter hides',
        '$holds\nvoid f(String a) => g(.literal(a));',
        <int>[],
      ),
      (
        'not one a loop variable hides',
        "$holds\nvoid f() { for (final a in ['b']) g(.literal(a)); }",
        <int>[],
      ),
    ]) {
      test(name, () => expect(literalReferences(source), lines));
    }
  });

  test('a snippet violation names the line in its document', () {
    const code = "add(\n  X(a: .literal('u:\${x.interpolation}')),\n);";
    expect(_snippetViolations([Snippet(doc: 'd.md', line: 10, code: code)]), [
      allOf(startsWith('d.md:11: '), contains('`.expression(...)`')),
    ]);
  });

  test('no example, cookbook or documentation snippet passes a string with a '
      'reference inside to `.literal`', () {
    final root = Directory.current.path;
    final violations = [
      ..._fileViolations('examples'),
      ..._fileViolations('cookbook'),
      for (final doc in snippetDocuments(root))
        ..._snippetViolations(
          extractSnippets(doc, File(doc).readAsStringSync()),
        ),
      for (final package in docCommentPackages)
        for (final f in Directory(
          'packages/$package/lib',
        ).listSync(recursive: true).whereType<File>())
          if (f.path.endsWith('.dart'))
            ..._snippetViolations(
              extractDocCommentSnippets(f.path, f.readAsStringSync()).snippets,
            ),
    ];
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
