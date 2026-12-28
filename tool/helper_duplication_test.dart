import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/source/line_info.dart';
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
  'pubGetOfflineFirst': (
    owner: 'tool/sandbox_pub.dart',
    aliases: {'pubGetOfflineFirst', '_pubGetOfflineFirst'},
  ),
  'runGateCommand': (
    owner: 'tool/gate_command.dart',
    aliases: {'runGateCommand', '_runGateCommand'},
  ),
  'markdownTableCells': (
    owner: 'tool/code_spans.dart',
    aliases: {'markdownTableCells', '_cells'},
  ),
  'markdownTableCellSlices': (
    owner: 'tool/code_spans.dart',
    aliases: {'markdownTableCellSlices', '_tableCellSlices'},
  ),
  'scanFencedMarkdownLines': (
    owner: 'tool/code_spans.dart',
    aliases: {
      'scanFencedMarkdownLines',
      '_markdownProseOnly',
      '_markdownProseLines',
    },
  ),
  'declaredPublicNames': (
    owner: 'tool/dart_exports.dart',
    aliases: {'declaredPublicNames', '_declaredPublicNames'},
  ),
  'exportNamespace': (
    owner: 'tool/dart_exports.dart',
    aliases: {'exportNamespace', '_exportNamespace'},
  ),
  'exportedNames': (
    owner: 'tool/dart_exports.dart',
    aliases: {'exportedNames', '_exportedNamesOf'},
  ),
  'entrypointNamespaces': (
    owner: 'tool/dart_exports.dart',
    aliases: {'entrypointNamespaces'},
  ),
  'workflowJobNeeds': (
    owner: 'tool/test_support.dart',
    aliases: {'workflowJobNeeds', '_workflowJobNeeds', '_needsOf', 'needsOf'},
  ),
  'workflowPathTriggerViolations': (
    owner: 'tool/test_support.dart',
    aliases: {
      'workflowPathTriggerViolations',
      '_workflowPathTriggerViolations',
      'cookbookWorkflowTriggerViolations',
      'websiteWorkflowTriggerViolations',
    },
  ),
  'matchGoBracket': (
    owner: 'tool/extract_provider_hints.dart',
    aliases: {'matchGoBracket', '_matchingTok'},
  ),
  'parseGoModule': (
    owner: 'tool/extract_provider_hints.dart',
    aliases: {'parseGoModule', '_parseGoModule'},
  ),
  'readGoModule': (
    owner: 'tool/extract_provider_hints.dart',
    aliases: {'readGoModule', '_readGoModule'},
  ),
  'parseGeneratedEnums': (
    owner: 'tool/leftover_example_generator.dart',
    aliases: {'parseGeneratedEnums', '_enumMembers', '_parseEnums'},
  ),
  'stripDartCommentsAndStrings': (
    owner: 'tool/leftover_example_generator.dart',
    aliases: {
      'stripDartCommentsAndStrings',
      '_stripCommentsAndStrings',
      '_stripComments',
      '_copyString',
    },
  ),
  'hasBreakingMark': (
    owner: 'tool/release_notes.dart',
    aliases: {'hasBreakingMark', '_hasBreakingMark'},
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

const _exportWalkTypes = {
  'ExportDirective',
  'ShowCombinator',
  'HideCombinator',
};

const _pubGetExemptPaths = {
  'tool/sandbox_pub.dart',
  'tool/sandbox_pub_test.dart',
  'tool/helper_duplication_test.dart',
};

const _exportWalkExemptPaths = {
  'tool/dart_exports.dart',
  'tool/dart_exports_test.dart',
  'tool/helper_duplication_test.dart',
};

const _gateCommandExemptPaths = {
  'tool/gate_command.dart',
  'tool/gate_command_test.dart',
  'tool/helper_duplication_test.dart',
};

const _fenceScanExemptPaths = {
  'tool/code_spans.dart',
  'tool/code_spans_test.dart',
  'tool/helper_duplication_test.dart',
};

const _fenceStateVarNames = {
  'fenceChar',
  'fenceLang',
  'inFence',
  'inCodeBlock',
};
final _naiveFenceRegex = RegExp(r'\^\s*(?:\\s\*\s*)?```');

const _goHintsExemptPaths = {
  'tool/extract_provider_hints.dart',
  'tool/extract_provider_hints_test.dart',
  'tool/helper_duplication_test.dart',
};

const _leftoverHelperExemptPaths = {
  'tool/leftover_example_generator.dart',
  'tool/leftover_example_generator_test.dart',
  'tool/helper_duplication_test.dart',
};

const _releaseNotesExemptPaths = {
  'tool/release_notes.dart',
  'tool/release_notes_test.dart',
  'tool/helper_duplication_test.dart',
};

const _goBracketMatcherNames = {
  '_matchingTok',
  '_matching',
  '_match',
  '_matchBrace',
  '_matchParen',
  '_closing',
};

const _processRunnerHelperNames = {'_run', '_runCommand', '_runCmd'};

/// Catches copy-pasted inline `dart pub get --offline` loops, duplicated
/// `_run` / command-list process-runner helpers, AST export-walk directives,
/// and duplicated `migrating_cells` analysis runners in `tool/`.
List<String> toolBoilerplateViolations(Map<String, String> toolSources) {
  final violations = <String>[];
  for (final MapEntry(key: rawPath, value: source) in toolSources.entries) {
    final path = rawPath.replaceAll(r'\', '/');
    final parsed = parseString(
      content: source,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    );
    final visitor = _ToolBoilerplateVisitor(
      path: path,
      lineInfo: parsed.lineInfo,
      violations: violations,
    );
    parsed.unit.accept(visitor);
    if (path == 'tool/migrating_cells.dart' &&
        visitor.analyzeCallers.length > 1) {
      violations.add(
        '$path: multiple top-level functions invoke `analyzeDiagnostics` '
        '(${visitor.analyzeCallers.join(', ')}) — fold into one '
        'parameterized runner',
      );
    }
  }
  return violations;
}

final class _ToolBoilerplateVisitor extends RecursiveAstVisitor<void> {
  _ToolBoilerplateVisitor({
    required this.path,
    required this.lineInfo,
    required this.violations,
  });

  final String path;
  final LineInfo lineInfo;
  final List<String> violations;
  final List<String> analyzeCallers = [];
  String? _topLevelFunction;

  int _lineOf(AstNode node) => lineInfo.getLocation(node.offset).lineNumber;

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    final isTopLevel = node.parent is CompilationUnit;
    final previous = _topLevelFunction;
    if (isTopLevel) {
      final name = node.name.lexeme;
      _topLevelFunction = name;
      if (!_gateCommandExemptPaths.contains(path)) {
        final bodyVisitor = _ProcessRunnerBodyVisitor();
        node.functionExpression.body.accept(bodyVisitor);
        if (bodyVisitor.hasCommandListProcessRun ||
            (_processRunnerHelperNames.contains(name) &&
                bodyVisitor.hasProcessRun)) {
          violations.add(
            '$path:${_lineOf(node)}: top-level process runner `$name` must '
            'not be duplicated outside `tool/gate_command.dart` — reuse '
            '`runGateCommand` from `tool/gate_command.dart`',
          );
        }
      }
      if (!_goHintsExemptPaths.contains(path) &&
          _isGoBracketMatcher(node, name)) {
        violations.add(
          '$path:${_lineOf(node)}: Go token bracket matcher `$name` must not '
          'be duplicated outside `tool/extract_provider_hints.dart` — reuse '
          '`matchGoBracket` from `tool/extract_provider_hints.dart`',
        );
      }
      if (path != 'tool/helper_duplication_test.dart' && name == '_basename') {
        violations.add(
          '$path:${_lineOf(node)}: hand-rolled `_basename` breaks on Windows '
          'paths — use `p.basename` from `package:path/path.dart`',
        );
      }
    }
    super.visitFunctionDeclaration(node);
    _topLevelFunction = previous;
  }

  static bool _isGoBracketMatcher(FunctionDeclaration node, String name) {
    final params = node.functionExpression.parameters?.parameters;
    if (params == null || params.length < 2) return false;
    final firstType = switch (params[0]) {
      RegularFormalParameter(:final type?) => type.toSource(),
      _ => '',
    };
    final secondType = switch (params[1]) {
      RegularFormalParameter(:final type?) => type.toSource(),
      _ => '',
    };
    if (firstType != 'List<GoToken>' || secondType != 'int') return false;
    if (_goBracketMatcherNames.contains(name)) return true;
    final body = node.functionExpression.body.toSource();
    if (!body.contains('depth')) return false;
    if (params.length == 2 &&
        (body.contains('goClosers') ||
            (body.contains("'{'") && body.contains("'}'")) ||
            (body.contains("'('") && body.contains("')'")))) {
      return true;
    }
    return body.contains('goClosers[');
  }

  @override
  void visitListLiteral(ListLiteral node) {
    if (!_pubGetExemptPaths.contains(path)) {
      final strings = <String>[];
      var allStrings = true;
      for (final e in node.elements) {
        if (e is SimpleStringLiteral) {
          strings.add(e.value);
        } else {
          allStrings = false;
          break;
        }
      }
      if (allStrings &&
          strings.contains('pub') &&
          strings.contains('get') &&
          strings.contains('--offline')) {
        violations.add(
          '$path:${_lineOf(node)}: inline `dart pub get --offline` must not '
          'be duplicated outside `tool/sandbox_pub.dart` — reuse '
          '`pubGetOfflineFirst` from `tool/sandbox_pub.dart`',
        );
      }
    }
    super.visitListLiteral(node);
  }

  @override
  void visitNamedType(NamedType node) {
    if (!_exportWalkExemptPaths.contains(path) &&
        _exportWalkTypes.contains(node.name.lexeme)) {
      violations.add(
        '$path:${_lineOf(node)}: AST export walking (`${node.name.lexeme}`) '
        'must not be duplicated outside `tool/dart_exports.dart` — reuse '
        '`exportNamespace`, `exportedNames`, or `entrypointNamespaces` from '
        '`tool/dart_exports.dart`',
      );
    }
    super.visitNamedType(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    if (!_fenceScanExemptPaths.contains(path) &&
        _fenceStateVarNames.contains(node.name.lexeme)) {
      violations.add(
        '$path:${_lineOf(node)}: markdown fence scanning '
        '(`${node.name.lexeme}`) must not be duplicated outside '
        '`tool/code_spans.dart` — reuse `scanFencedMarkdownLines` from '
        '`tool/code_spans.dart`',
      );
    }
    if (!_releaseNotesExemptPaths.contains(path) &&
        (node.name.lexeme == '_breakingMark' ||
            node.name.lexeme == 'breakingMark')) {
      violations.add(
        '$path:${_lineOf(node)}: CHANGELOG breaking-mark detector '
        '(`${node.name.lexeme}`) must not be duplicated outside '
        '`tool/release_notes.dart` — reuse `hasBreakingMark` from '
        '`tool/release_notes.dart`',
      );
    }
    super.visitVariableDeclaration(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (path == 'tool/migrating_cells.dart' &&
        node.methodName.name == 'analyzeDiagnostics' &&
        _topLevelFunction != null &&
        !analyzeCallers.contains(_topLevelFunction)) {
      analyzeCallers.add(_topLevelFunction!);
    }
    if (!_fenceScanExemptPaths.contains(path) &&
        node.realTarget == null &&
        node.methodName.name == 'RegExp') {
      final first = node.argumentList.arguments.firstOrNull;
      if (first is SimpleStringLiteral &&
          _naiveFenceRegex.hasMatch(first.value)) {
        violations.add(
          '$path:${_lineOf(node)}: hand-rolled backtick fence RegExp must not '
          'be duplicated outside `tool/code_spans.dart` — reuse '
          '`scanFencedMarkdownLines` from `tool/code_spans.dart`',
        );
      }
    }
    if (!_goHintsExemptPaths.contains(path) &&
        node.realTarget == null &&
        node.methodName.name == 'RegExp') {
      final first = node.argumentList.arguments.firstOrNull;
      if (first is SimpleStringLiteral &&
          first.value.contains(r'^module\s+(\S+)')) {
        violations.add(
          '$path:${_lineOf(node)}: `go.mod` module parsing must not be '
          'duplicated outside `tool/extract_provider_hints.dart` — reuse '
          '`parseGoModule` or `readGoModule` from '
          '`tool/extract_provider_hints.dart`',
        );
      }
    }
    if (!_leftoverHelperExemptPaths.contains(path) &&
        node.realTarget == null &&
        node.methodName.name == 'RegExp') {
      final first = node.argumentList.arguments.firstOrNull;
      if (first is SimpleStringLiteral &&
          first.value.contains(r'extension\s+type\s+const') &&
          first.value.contains(r'implements\s+TfArg<String>')) {
        violations.add(
          '$path:${_lineOf(node)}: generated-enum RegExp parsing must not be '
          'duplicated outside `tool/leftover_example_generator.dart` — reuse '
          '`parseGeneratedEnums` from `tool/leftover_example_generator.dart`',
        );
      }
    }
    if (!_releaseNotesExemptPaths.contains(path) &&
        node.realTarget == null &&
        node.methodName.name == 'RegExp') {
      final first = node.argumentList.arguments.firstOrNull;
      if (first is SimpleStringLiteral &&
          first.value.contains('breaking(?! for maintainers)')) {
        violations.add(
          '$path:${_lineOf(node)}: CHANGELOG breaking-mark RegExp must not be '
          'duplicated outside `tool/release_notes.dart` — reuse '
          '`hasBreakingMark` from `tool/release_notes.dart`',
        );
      }
    }
    super.visitMethodInvocation(node);
  }
}

final class _ProcessRunnerBodyVisitor extends RecursiveAstVisitor<void> {
  bool hasProcessRun = false;
  bool hasCommandListProcessRun = false;

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final target = node.realTarget;
    final name = node.methodName.name;
    if ((name == 'run' || name == 'runSync') &&
        target is SimpleIdentifier &&
        target.name == 'Process') {
      hasProcessRun = true;
      final positional = node.argumentList.arguments
          .whereType<Expression>()
          .toList();
      if (positional.length >= 2 &&
          _isHeadElement(positional[0]) &&
          _isTailSlice(positional[1])) {
        hasCommandListProcessRun = true;
      }
    }
    super.visitMethodInvocation(node);
  }

  static bool _isHeadElement(Expression expr) => switch (expr) {
    PrefixedIdentifier(:final identifier) => identifier.name == 'first',
    PropertyAccess(:final propertyName) => propertyName.name == 'first',
    IndexExpression(:final index) =>
      index is IntegerLiteral && index.value == 0,
    _ => false,
  };

  static bool _isTailSlice(Expression expr) {
    if (expr is! MethodInvocation) return false;
    final name = expr.methodName.name;
    if (name == 'toList') {
      final receiver = expr.realTarget;
      return receiver != null && _isTailSlice(receiver);
    }
    if (name != 'sublist' && name != 'skip') return false;
    final positional = expr.argumentList.arguments
        .whereType<Expression>()
        .toList();
    return positional.length == 1 &&
        positional.single is IntegerLiteral &&
        (positional.single as IntegerLiteral).value == 1;
  }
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
        'tool/workflow_duplication_test.dart':
            'List<String> _needsOf(Object job) => const [];',
        'tool/cookbook_guard_test.dart':
            'List<String> cookbookWorkflowTriggerViolations(String y) => '
            'const [];',
        'tool/website_workflow_guard_test.dart':
            'List<String> websiteWorkflowTriggerViolations(String y) => '
            'const [];',
      });
      expect(violations, hasLength(6));
      expect(violations, [
        contains('tool/example_synth_gates.dart:1:'),
        contains('tool/migrate_fixture_gates.dart:1:'),
        contains('packages/terradart_migrate/lib/src/emit/expand.dart:1:'),
        contains('tool/workflow_duplication_test.dart:1:'),
        contains('tool/cookbook_guard_test.dart:1:'),
        contains('tool/website_workflow_guard_test.dart:1:'),
      ]);
    },
  );

  test('canonical helpers are defined only in their shared libraries', () {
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

  test('toolBoilerplateViolations catches inline pub get, export walking, and '
      'duplicated migrating_cells runners', () {
    final violations = toolBoilerplateViolations({
      'tool/some_gate.dart': '''
import 'dart:io';
Future<void> f() async {
  await Process.run('dart', ['pub', 'get', '--offline']);
}
void walk(Object d) {
  if (d is ExportDirective) {}
}
void scan(String md) {
  String? fenceChar;
  fenceChar = null;
}
void scanWithLang(String md) {
  final fence = RegExp(r'^\\s*```+\\s*(\\w*)');
  String? fenceLang;
  fenceLang = fence.firstMatch(md)?.group(1);
}
''',
      'tool/migrating_cells.dart': '''
void analyzeDiagnostics(String d) {}
void checkMigratingCells() { analyzeDiagnostics('.'); }
void checkMigratingAfterCells() { analyzeDiagnostics('.'); }
''',
      'tool/sandbox_pub.dart': '''
const args = ['pub', 'get', '--offline'];
''',
      'tool/dart_exports.dart': '''
void walk(Object d) { if (d is ExportDirective) {} }
''',
      'tool/code_spans.dart': '''
void scan() { String? fenceChar; fenceChar = null; }
''',
    });
    expect(violations, hasLength(6));
    expect(violations, [
      contains('tool/some_gate.dart:3:'),
      contains('tool/some_gate.dart:6:'),
      allOf(
        contains('tool/some_gate.dart:9:'),
        contains('tool/code_spans.dart'),
      ),
      allOf(
        contains('tool/some_gate.dart:13:'),
        contains('tool/code_spans.dart'),
      ),
      allOf(
        contains('tool/some_gate.dart:14:'),
        contains('tool/code_spans.dart'),
      ),
      contains('tool/migrating_cells.dart: multiple top-level functions'),
    ]);
  });

  test('toolBoilerplateViolations catches duplicated _run and command-list '
      'process-runner helpers', () {
    const oldDuplicatedRun = '''
import 'dart:io';
import 'package:path/path.dart' as p;
import 'validate_engine.dart' show kPluginCacheEnv;

Future<bool> _run(
  List<String> command,
  Directory cwd,
  List<String> errors,
) async {
  final r = await Process.run(
    command.first,
    command.sublist(1),
    workingDirectory: cwd.path,
    environment: kPluginCacheEnv,
  );
  if (r.exitCode == 0) return true;
  errors.add(
    '\${p.basename(cwd.path)}: \${command.join(' ')} exited \${r.exitCode}:\\n'
    '\${r.stdout}\${r.stderr}',
  );
  return false;
}
''';
    final violations = toolBoilerplateViolations({
      'tool/migrate_moved_gates.dart': oldDuplicatedRun,
      'tool/migrate_fixture_gates.dart': oldDuplicatedRun,
      'tool/migrate_extra_gates.dart': '''
import 'dart:io';
Future<bool> _exec(List<String> cmd, Directory cwd) async =>
    (await Process.run(cmd[0], cmd.skip(1).toList())).exitCode == 0;
Future<void> _directPlan(Directory dir) async {
  await Process.run('terraform', ['plan'], workingDirectory: dir.path);
}
''',
      'tool/gate_command.dart': '''
import 'dart:io';
Future<bool> runGateCommand(List<String> command, Directory cwd) async =>
    (await Process.run(command.first, command.sublist(1))).exitCode == 0;
''',
    });

    expect(violations, hasLength(3));
    expect(violations, [
      allOf(
        contains('tool/migrate_moved_gates.dart:5:'),
        contains('`_run`'),
        contains('tool/gate_command.dart'),
      ),
      allOf(
        contains('tool/migrate_fixture_gates.dart:5:'),
        contains('`_run`'),
        contains('tool/gate_command.dart'),
      ),
      allOf(
        contains('tool/migrate_extra_gates.dart:2:'),
        contains('`_exec`'),
        contains('tool/gate_command.dart'),
      ),
    ]);
  });

  test('toolBoilerplateViolations catches duplicated Go bracket matchers and '
      'go.mod parsing', () {
    final violations = toolBoilerplateViolations({
      'tool/provider_hints_demo.dart': '''
import 'extract_provider_hints.dart';

int _findClose(List<GoToken> t, int open) {
  var depth = 0;
  for (var k = open; k < t.length; k++) {
    if (t[k].text == '{') depth++;
    if (t[k].text == '}' && --depth == 0) return k;
  }
  return t.length - 1;
}

String _readMod(String goMod) =>
    RegExp(r'^module\\s+(\\S+)', multiLine: true).firstMatch(goMod)!.group(1)!;

int _stringBrace(String src, int open) {
  var depth = 0;
  for (var k = open; k < src.length; k++) {
    if (src[k] == '{') depth++;
    if (src[k] == '}' && --depth == 0) return k;
  }
  return src.length - 1;
}
''',
    });

    expect(violations, [
      allOf(
        contains('tool/provider_hints_demo.dart:3:'),
        contains('`_findClose`'),
        contains('matchGoBracket'),
      ),
      allOf(
        contains('tool/provider_hints_demo.dart:13:'),
        contains('parseGoModule'),
      ),
    ]);
  });

  test('toolBoilerplateViolations catches duplicated generated-enum regexes '
      'and hand-rolled _basename', () {
    final violations = toolBoilerplateViolations({
      'tool/custom_leftover.dart': r'''
final _enum = RegExp(
  r'extension\s+type\s+const\s+(\w+)\._\([^)]*\)\s+implements\s+TfArg<String>',
);

String _basename(String path) => path.substring(path.lastIndexOf('/') + 1);
''',
    });

    expect(violations, [
      allOf(
        contains('tool/custom_leftover.dart:1:'),
        contains('parseGeneratedEnums'),
      ),
      allOf(
        contains('tool/custom_leftover.dart:5:'),
        contains('`_basename`'),
        contains('p.basename'),
      ),
    ]);
  });

  test('toolBoilerplateViolations catches duplicated CHANGELOG breaking-mark '
      'detectors', () {
    final violations = toolBoilerplateViolations({
      'tool/custom_release.dart': r'''
final _breakingMark = RegExp(
  r'\*\*breaking(?! for maintainers)|\(breaking\)|^### breaking',
  caseSensitive: false,
  multiLine: true,
);
''',
    });

    expect(violations, [
      allOf(
        contains('tool/custom_release.dart:1:'),
        contains('`_breakingMark`'),
        contains('hasBreakingMark'),
      ),
      allOf(
        contains('tool/custom_release.dart:1:'),
        contains('hasBreakingMark'),
      ),
    ]);
  });

  test('tool/ does not duplicate offline pub get, process-runner helpers, AST '
      'export walking, or migrating_cells analysis loops', () {
    final toolSources = <String, String>{};
    final files =
        Directory('tool')
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) => f.path.endsWith('.dart'))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      toolSources[f.path.replaceAll(r'\', '/')] = f.readAsStringSync();
    }
    expect(toolBoilerplateViolations(toolSources), isEmpty);
  });
}
