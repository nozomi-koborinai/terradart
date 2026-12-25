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
/// variable counts where the variable is passed, if every declaration of that
/// name in the file holds a reference. A name shared with a plain string is
/// missed, which costs less here than resolving scopes.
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
      if (_holdsReference(a, names.values))
        parsed.lineInfo.getLocation(a.offset).lineNumber,
  ];
}

bool _holdsReference(
  Expression e,
  Map<String, List<Expression?>> declared, [
  Set<String> followed = const {},
]) {
  bool holds(Expression e) => _holdsReference(e, declared, followed);
  return switch (e) {
    SimpleStringLiteral(:final value) => value.contains(_template),
    AdjacentStrings(:final strings) => strings.any(holds),
    StringInterpolation(:final elements) => elements.any(
      (element) => switch (element) {
        InterpolationExpression(:final expression) => holds(expression),
        InterpolationString(:final value) => value.contains(_template),
      },
    ),
    PropertyAccess(:final propertyName) => propertyName.name == 'interpolation',
    PrefixedIdentifier(:final identifier) => identifier.name == 'interpolation',
    SimpleIdentifier(:final name) =>
      !followed.contains(name) &&
          (declared[name]?.every(
                (value) =>
                    value != null &&
                    _holdsReference(value, declared, {...followed, name}),
              ) ??
              false),
    _ => false,
  };
}

/// Every declaration of a name in the file: a variable's initializer, or null
/// where the source does not give the value.
final class _DeclaredNames extends GeneralizingAstVisitor<void> {
  final values = <String, List<Expression?>>{};

  void _declare(String? name, [Expression? value]) {
    if (name != null) (values[name] ??= []).add(value);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    _declare(node.name.lexeme, node.initializer);
    super.visitVariableDeclaration(node);
  }

  @override
  void visitFormalParameter(FormalParameter node) {
    _declare(node.name?.lexeme);
    super.visitFormalParameter(node);
  }

  @override
  void visitDeclaredIdentifier(DeclaredIdentifier node) {
    _declare(node.name.lexeme);
    super.visitDeclaredIdentifier(node);
  }

  @override
  void visitDeclaredVariablePattern(DeclaredVariablePattern node) {
    _declare(node.name.lexeme);
    super.visitDeclaredVariablePattern(node);
  }

  @override
  void visitCatchClauseParameter(CatchClauseParameter node) {
    _declare(node.name.lexeme);
    super.visitCatchClauseParameter(node);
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

  group('a variable', () {
    const holds = r"final a = 'b/${x.interpolation}';";
    const pass = 'g(.literal(a));';

    for (final (name, source) in [
      ('in a field', 'class C { $holds void f() { $pass } }'),
      ('in an enum field', 'enum E { e; $holds void f() { $pass } }'),
      (
        'that holds one in each function',
        'void f() { $holds $pass } void h() { $holds }',
      ),
    ]) {
      test('counts $name', () => expect(literalReferences(source), [1]));
    }

    for (final (name, source) in [
      (
        'another function sets to a plain string',
        "void f() { final a = 'b'; $pass } void h() { $holds }",
      ),
      ('a parameter hides', '$holds void f(String a) { $pass }'),
      ('a loop hides', "$holds void f() { for (final a in ['b']) $pass }"),
      ('a pattern hides', "$holds void f() { final (a, _) = ('b', 1); $pass }"),
      ('a catch hides', '$holds void f() { try {} catch (a) { $pass } }'),
      (
        'its own initializer names',
        r"void f(String b) { { final a = '$a/c'; g(.literal(a)); } }",
      ),
    ]) {
      test('is left alone when $name', () {
        expect(literalReferences(source), isEmpty);
      });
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
