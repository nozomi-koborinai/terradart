import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/source/line_info.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'wrap_lanes.dart';

// The only code that may run `apply` or `destroy` is the user command
// (packages/terradart_cli), and its e2e test applies one local-state Stack
// without a cloud provider.
const _policy =
    'no workflow, tool or script may apply or destroy an example on a real '
    'cloud project; examples are only synthed and validated';

const _cliE2e = 'packages/terradart_cli/test/e2e_test.dart';

final _verb = RegExp(r'^(apply|destroy)$');
final _verbInText = RegExp(
  r'(?<!\bgit )(?<!\bgit stash )(?<!\.)\b(apply|destroy)\b',
  caseSensitive: false,
);
final _hashComment = RegExp(r'(^|\s)#.*');
final _slashComment = RegExp(r'(^|\s)//.*|^\s*/?\*.*');

/// Lines of [text] that name `apply` or `destroy` outside a [comment].
List<String> textViolations(
  String path,
  String text, {
  RegExp? comment,
  int firstLine = 1,
}) => [
  for (final (i, line) in text.split('\n').indexed)
    if (_verbInText.hasMatch(
      comment == null ? line : line.replaceAll(comment, ''),
    ))
      '$path:${firstLine + i}: `${line.trim()}`: $_policy',
];

/// Keys and values of a workflow or action that name `apply` or `destroy`;
/// a `name:` or `description:` is prose.
List<String> workflowViolations(String path, String source) {
  final violations = <String>[];
  void visit(YamlNode node) {
    switch (node) {
      case YamlMap():
        for (final MapEntry(:key, :value) in node.nodes.entries) {
          final name = '${(key as YamlNode).value}';
          if (name == 'name' || name == 'description') continue;
          visit(key);
          visit(value);
        }
      case YamlList():
        node.nodes.forEach(visit);
      case YamlScalar(:final String value):
        violations.addAll(
          textViolations(
            path,
            value,
            comment: _hashComment,
            firstLine:
                node.span.start.line +
                (node.style == ScalarStyle.LITERAL ||
                        node.style == ScalarStyle.FOLDED
                    ? 2
                    : 1),
          ),
        );
    }
  }

  visit(loadYamlNode(source));
  return violations;
}

/// String literals of Dart code that could make a process apply or destroy.
List<String> dartViolations(String path, String source) {
  final scan = _DartScan.of(source);
  return [
    for (final literal in [...scan.verbs, ...scan.processText])
      '$path:${scan.line(literal)}: `${literal.toSource()}`: $_policy',
  ];
}

/// What a test of the `terradart` command may do with `apply` and `destroy`:
/// run them on a fake runner, or, in the e2e test, on its local-state `qa`.
List<String> cliTestViolations(
  String path,
  String source, {
  required Iterable<String> providerPackages,
}) {
  final scan = _DartScan.of(source);
  final commands = [
    for (final literal in scan.processText)
      '$path:${scan.line(literal)}: `${literal.toSource()}`: $_policy',
  ];
  if (scan.verbs.isEmpty) return commands;
  if (path != _cliE2e) {
    return [
      ...commands,
      for (final node in scan.realRuns)
        '$path:${scan.line(node)}: this file runs `apply` or `destroy`, so '
            'pass a fake runner instead of a real process: $_policy',
    ];
  }
  return [
    ...commands,
    for (final verb in scan.verbs)
      if (!_targetsQa(verb.parent))
        '$path:${scan.line(verb)}: `${verb.toSource()}` must pass '
            "'--env', 'qa', the environment with a local state",
    for (final package in providerPackages)
      if (source.contains(package))
        '$path: names $package; the applied Stack uses no cloud provider',
  ];
}

bool _targetsQa(AstNode? list) {
  if (list is! ListLiteral) return false;
  final args = [
    for (final e in list.elements) e is StringLiteral ? e.stringValue : null,
  ];
  final env = args.indexOf('--env');
  return env >= 0 && args.elementAtOrNull(env + 1) == 'qa';
}

final class _DartScan extends RecursiveAstVisitor<void> {
  _DartScan(this._lines);

  factory _DartScan.of(String source) {
    final parsed = parseString(
      content: source,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    );
    final scan = _DartScan(parsed.lineInfo);
    parsed.unit.visitChildren(scan);
    return scan;
  }

  final LineInfo _lines;

  /// Literals that are exactly `apply` or `destroy`.
  final verbs = <AstNode>[];

  /// Longer literals in the arguments of a `Process` call that name one.
  final processText = <AstNode>[];

  /// Calls that start a real process.
  final realRuns = <AstNode>[];

  var _inProcessCall = false;

  int line(AstNode node) => _lines.getLocation(node.offset).lineNumber;

  void _check(AstNode node, String? value) {
    if (value == null) return;
    if (_verb.hasMatch(value)) {
      verbs.add(node);
    } else if (_inProcessCall && _verbInText.hasMatch(value)) {
      processText.add(node);
    }
  }

  @override
  void visitImportDirective(ImportDirective node) {
    if (node.uri.stringValue == 'init_support.dart') realRuns.add(node);
  }

  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) =>
      _check(node, node.value);

  @override
  void visitAdjacentStrings(AdjacentStrings node) {
    if (node.stringValue case final value?) {
      _check(node, value);
    } else {
      super.visitAdjacentStrings(node);
    }
  }

  @override
  void visitInterpolationString(InterpolationString node) =>
      _check(node, node.value.trim());

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final name = node.methodName.name;
    final isProcess =
        (node.target?.toSource().endsWith('Process') ?? false) &&
        const {'run', 'runSync', 'start'}.contains(name);
    final hasRunner = node.argumentList.arguments.any(
      (a) => a is NamedArgument && a.name.lexeme == 'runner',
    );
    if (isProcess ||
        name == 'IoProcessRunner' ||
        name == 'runTerradart' ||
        (name == 'runTerradartWith' && !hasRunner)) {
      realRuns.add(node);
    }
    final outer = _inProcessCall;
    _inProcessCall = outer || isProcess;
    super.visitMethodInvocation(node);
    _inProcessCall = outer;
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'IoProcessRunner') {
      realRuns.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }
}

List<String> _trackedFiles() {
  final result = Process.runSync('git', [
    'ls-files',
    '--cached',
    '--others',
    '--exclude-standard',
  ]);
  expect(result.exitCode, 0, reason: '${result.stderr}');
  return [
    for (final path in '${result.stdout}'.trim().split('\n'))
      if (File(path).existsSync()) path,
  ];
}

const _hashScripts = {'.sh', '.bash', '.py', '.rb', '.ps1'};
const _slashScripts = {'.js', '.mjs', '.cjs', '.ts'};
const _scriptNames = {'Dockerfile', 'Makefile', 'justfile'};

/// The violations of one repository file, or null for a file that runs
/// nothing.
List<String>? _fileViolations(String path, List<String> providerPackages) {
  final file = File(path);
  final ext = p.extension(path);
  if (path.startsWith('.github/') && (ext == '.yml' || ext == '.yaml')) {
    return workflowViolations(path, file.readAsStringSync());
  }
  if (ext == '.dart') {
    if (path.startsWith('packages/terradart_cli/lib/')) return null;
    final source = file.readAsStringSync();
    if (source.startsWith('// GENERATED')) return null;
    if (!_verbInText.hasMatch(source)) return const [];
    return path.startsWith('packages/terradart_cli/test/')
        ? cliTestViolations(path, source, providerPackages: providerPackages)
        : dartViolations(path, source);
  }
  if (_slashScripts.contains(ext) && !path.startsWith('website/src/')) {
    return textViolations(
      path,
      file.readAsStringSync(),
      comment: _slashComment,
    );
  }
  if (_hashScripts.contains(ext) || _scriptNames.contains(p.basename(path))) {
    return textViolations(path, file.readAsStringSync(), comment: _hashComment);
  }
  if (p.basename(path) == 'package.json' ||
      (path.startsWith('.cursor/') && ext == '.json')) {
    return textViolations(path, file.readAsStringSync());
  }
  return null;
}

void main() {
  test('a workflow step cannot apply or destroy', () {
    List<String> violations(String steps) =>
        workflowViolations('.github/workflows/a.yml', '''
on: push
jobs:
  a:
    steps:
$steps''');

    expect(
      violations('''
      - run: |
          cd examples/pubsub_quickstart/tf-out
          terraform apply -auto-approve
'''),
      [startsWith('.github/workflows/a.yml:7: `terraform apply')],
    );
    expect(violations('      - run: terradart destroy --env dev\n'), [
      startsWith('.github/workflows/a.yml:5:'),
    ]);
    expect(violations('      - uses: acme/terraform-apply@v1\n'), hasLength(1));
    expect(
      violations('      - {uses: acme/tf@v1, with: {command: apply}}\n'),
      hasLength(1),
    );
    expect(
      violations('''
      - name: Validate, never apply
        run: |
          tofu validate # apply needs a real project
          git apply fix.patch
'''),
      isEmpty,
    );
  });

  test('a script cannot apply or destroy', () {
    expect(
      textViolations(
        'tool/a.sh',
        '# never apply\n"\$tofu" destroy -auto-approve\n',
        comment: _hashComment,
      ),
      [startsWith('tool/a.sh:2:')],
    );
    expect(
      textViolations(
        '.github/scripts/a.mjs',
        "// apply labels\nfn.apply(null, args);\nexec('tofu apply');\n",
        comment: _slashComment,
      ),
      [startsWith('.github/scripts/a.mjs:3:')],
    );
  });

  test('Dart code outside the CLI cannot apply or destroy', () {
    List<String> violations(String body) =>
        dartViolations('tool/a.dart', 'void main() {\n$body\n}\n');

    expect(violations("Process.run(tofu, ['apply', '-auto-approve']);"), [
      startsWith("tool/a.dart:2: `'apply'`"),
    ]);
    expect(
      violations("final args = ['destroy']; run(args);"),
      hasLength(1),
      reason: 'the arguments may be built away from the call',
    );
    expect(
      violations(r"Process.start('sh', ['-c', '$tofu apply -auto-approve']);"),
      hasLength(1),
    );
    expect(
      violations("Process.run(tofu, ['validate']); print('never apply');"),
      isEmpty,
    );
  });

  test('a CLI test applies on a fake runner, or the local-state qa', () {
    List<String> violations(String path, String body) => cliTestViolations(
      path,
      "import 'support.dart';\nvoid main() {\n$body\n}\n",
      providerPackages: ['terradart_google'],
    );
    const unit = 'packages/terradart_cli/test/commands_test.dart';

    expect(violations(unit, "project.run(['apply'], FakeRunner());"), isEmpty);
    expect(
      violations(unit, "runTerradartWith(['apply'], runner: fake);"),
      isEmpty,
    );
    expect(violations(unit, "runTerradartWith(['apply']);"), hasLength(1));
    expect(violations(unit, "runTerradartWith(['validate']);"), isEmpty);
    for (final path in [unit, _cliE2e]) {
      expect(
        violations(path, "Process.run('sh', ['-c', 'tofu apply']);"),
        hasLength(1),
      );
    }
    expect(
      violations(_cliE2e, "terradart(['apply', '--env', 'qa']);"),
      isEmpty,
    );
    expect(
      violations(_cliE2e, "terradart(['apply', '--env', 'prd']);"),
      hasLength(1),
    );
    expect(
      violations(
        _cliE2e,
        "terradart(['apply', '--env', 'qa']); use('terradart_google');",
      ),
      hasLength(1),
    );
  });

  test('nothing in this repository applies an example', () {
    final providerPackages = [
      for (final lane in parseWrapLanes(File(providersPath).readAsStringSync()))
        p.basename(lane.outputPackage),
    ];
    final scanned = <String>{};
    final violations = <String>[];
    for (final path in _trackedFiles()) {
      final found = _fileViolations(path, providerPackages);
      if (found == null) continue;
      scanned.add(path);
      violations.addAll(found);
    }
    expect(
      scanned,
      containsAll([
        '.github/workflows/ci.yml',
        'tool/agent_verify.sh',
        'tool/example_synth_gates.dart',
        'examples/pubsub_quickstart/bin/infra.dart',
        'packages/terradart_cli/test/commands_test.dart',
        _cliE2e,
      ]),
    );
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
