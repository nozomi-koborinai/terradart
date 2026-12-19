import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'plugin_cache_key.dart';

const _lockFileOptInKey = 'TF_PLUGIN_CACHE_MAY_BREAK_DEPENDENCY_LOCK_FILE';

/// Non-test `tool/*.dart` files that invoke Terraform/OpenTofu `init` without
/// passing `kPluginCacheEnv` (or setting [_lockFileOptInKey]).
({List<String> offenders, Set<String> cacheSafeScripts})
auditToolInitPluginCacheOptIn(Map<String, String> toolSources) {
  final parsedUnits = <String, CompilationUnit>{};
  for (final MapEntry(key: rawPath, value: source) in toolSources.entries) {
    final path = rawPath.replaceAll(r'\', '/');
    if (path.endsWith('_test.dart')) continue;
    parsedUnits[path] = parseString(content: source).unit;
  }

  final cacheSafeHelpers = <String, Set<String>>{
    for (final MapEntry(key: path, value: unit) in parsedUnits.entries)
      path: _cacheSafeHelpersIn(unit),
  };

  final offenders = <String>[];
  final cacheSafeScripts = <String>{};
  for (final MapEntry(key: path, value: unit) in parsedUnits.entries) {
    if (path == 'tool/validate_engine.dart') continue;
    final importedHelpers = _importedCacheSafeHelpers(
      path,
      unit,
      cacheSafeHelpers,
    );
    final visitor = _InitCallVisitor(importedHelpers: importedHelpers);
    unit.accept(visitor);
    if (!visitor.runsInit) continue;
    if (visitor.initCallsMissingEnv.isNotEmpty) {
      offenders.add(
        '$path: init call without kPluginCacheEnv '
        '(pass `environment: kPluginCacheEnv` from tool/validate_engine.dart)',
      );
      continue;
    }
    if (!visitor.hasOptedInInitCall) {
      offenders.add(
        '$path: invokes init without kPluginCacheEnv '
        '(pass `environment: kPluginCacheEnv` from tool/validate_engine.dart)',
      );
      continue;
    }
    cacheSafeScripts.add(path);
  }
  return (offenders: offenders, cacheSafeScripts: cacheSafeScripts);
}

Set<String> _cacheSafeHelpersIn(CompilationUnit unit) {
  final helpers = <String>{};
  for (final decl in unit.declarations.whereType<FunctionDeclaration>()) {
    final name = decl.name.lexeme;
    if (name.startsWith('_') || decl.isGetter || decl.isSetter) continue;
    var defaultsToOptIn = false;
    final params =
        decl.functionExpression.parameters?.parameters ??
        const <FormalParameter>[];
    for (final param in params) {
      if (param.isNamed && param.name?.lexeme == 'environment') {
        final src = param.defaultClause?.value.toSource() ?? '';
        defaultsToOptIn =
            src.contains('kPluginCacheEnv') || src.contains(_lockFileOptInKey);
      }
    }
    final collector = _HelperProcessCallVisitor();
    decl.functionExpression.body.accept(collector);
    if (collector.engineCalls.isEmpty) continue;
    final allOptedIn = collector.engineCalls.every(
      (call) =>
          _InitCallVisitor._passesPluginCacheOptIn(call) ||
          (defaultsToOptIn && _InitCallVisitor._forwardsEnvironment(call)),
    );
    if (allOptedIn) helpers.add(name);
  }
  return helpers;
}

final class _HelperProcessCallVisitor extends RecursiveAstVisitor<void> {
  final List<MethodInvocation> engineCalls = [];

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (_InitCallVisitor._isProcessRun(node)) {
      final positional = node.argumentList.arguments
          .whereType<Expression>()
          .toList();
      final executable = positional.isNotEmpty ? positional[0] : null;
      if (!_InitCallVisitor._isNonEngineExecutable(executable)) {
        engineCalls.add(node);
      }
    }
    super.visitMethodInvocation(node);
  }
}

Set<({String? prefix, String name})> _importedCacheSafeHelpers(
  String path,
  CompilationUnit unit,
  Map<String, Set<String>> cacheSafeHelpers,
) {
  final localFunctions = <String>{
    for (final decl in unit.declarations.whereType<FunctionDeclaration>())
      decl.name.lexeme,
  };
  final imported = <({String? prefix, String name})>{};
  for (final directive in unit.directives.whereType<ImportDirective>()) {
    final uri = directive.uri.stringValue;
    if (uri == null || uri.contains(':')) continue;
    final resolved = p.posix.normalize(
      p.posix.join(p.posix.dirname(path), uri),
    );
    final helpers = cacheSafeHelpers[resolved];
    if (helpers == null || helpers.isEmpty) continue;
    final prefix = directive.prefix?.name;
    for (final name in helpers) {
      if (prefix == null && localFunctions.contains(name)) continue;
      if (_importAllows(directive, name)) {
        imported.add((prefix: prefix, name: name));
      }
    }
  }
  return imported;
}

bool _importAllows(ImportDirective directive, String name) {
  for (final combinator in directive.combinators) {
    final ids = {
      for (final id in combinator.childEntities.whereType<SimpleIdentifier>())
        id.name,
    };
    if (combinator.keyword.lexeme == 'show' && !ids.contains(name)) {
      return false;
    }
    if (combinator.keyword.lexeme == 'hide' && ids.contains(name)) {
      return false;
    }
  }
  return true;
}

final class _InitCallVisitor extends RecursiveAstVisitor<void> {
  _InitCallVisitor({this.importedHelpers = const {}});

  static const _nonEngineExecutables = {
    'dart',
    'git',
    'which',
    'bash',
    'sh',
    'tar',
    'chmod',
  };

  final Set<({String? prefix, String name})> importedHelpers;
  bool runsInit = false;
  bool hasOptedInInitCall = false;
  final List<MethodInvocation> initCallsMissingEnv = [];

  @override
  void visitListLiteral(ListLiteral node) {
    if (_isInitArgList(node)) runsInit = true;
    super.visitListLiteral(node);
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (node.name == 'kValidateLeg') runsInit = true;
    super.visitSimpleIdentifier(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (_isProcessRun(node)) {
      final positional = node.argumentList.arguments
          .whereType<Expression>()
          .toList();
      final executable = positional.isNotEmpty ? positional[0] : null;
      final argsExpr = positional.length >= 2 ? positional[1] : null;

      if (!_isNonEngineExecutable(executable) && !_forwardsEnvironment(node)) {
        final hasOptIn = _passesPluginCacheOptIn(node);
        final isDirectInit =
            argsExpr is ListLiteral && _isInitArgList(argsExpr);
        final isKnownNonInit =
            argsExpr is ListLiteral && !_isInitArgList(argsExpr);
        if (isDirectInit) runsInit = true;
        if (isDirectInit || !isKnownNonInit) {
          if (hasOptIn) {
            hasOptedInInitCall = true;
          } else {
            initCallsMissingEnv.add(node);
          }
        }
      }
    } else if (_isImportedCacheSafeHelper(node)) {
      final positional = node.argumentList.arguments
          .whereType<Expression>()
          .toList();
      final cmdExpr = positional.isNotEmpty ? positional[0] : null;
      final isDirectInit = cmdExpr is ListLiteral && _isInitArgList(cmdExpr);
      final isKnownNonInit = cmdExpr is ListLiteral && !_isInitArgList(cmdExpr);
      if (isDirectInit) runsInit = true;
      if (isDirectInit || !isKnownNonInit) {
        final overridesEnv = _hasNamedArgument(node, 'environment');
        final hasOptIn = !overridesEnv || _passesPluginCacheOptIn(node);
        if (hasOptIn) {
          hasOptedInInitCall = true;
        } else {
          initCallsMissingEnv.add(node);
        }
      }
    }
    super.visitMethodInvocation(node);
  }

  bool _isImportedCacheSafeHelper(MethodInvocation node) {
    final target = node.realTarget;
    final prefix = switch (target) {
      null => null,
      SimpleIdentifier() => target.name,
      _ => '',
    };
    if (prefix == '') return false;
    return importedHelpers.contains((
      prefix: prefix,
      name: node.methodName.name,
    ));
  }

  static bool _hasNamedArgument(MethodInvocation node, String name) => node
      .argumentList
      .arguments
      .whereType<NamedArgument>()
      .any((arg) => arg.name.lexeme == name);

  static bool _isNonEngineExecutable(Expression? expr) {
    if (expr == null) return false;
    if (expr is SimpleStringLiteral) {
      return _nonEngineExecutables.contains(expr.value);
    }
    return expr.toSource() == 'Platform.resolvedExecutable';
  }

  static bool _forwardsEnvironment(MethodInvocation node) {
    for (final arg in node.argumentList.arguments.whereType<NamedArgument>()) {
      if (arg.name.lexeme == 'environment' &&
          arg.argumentExpression is SimpleIdentifier &&
          (arg.argumentExpression as SimpleIdentifier).name == 'environment') {
        return true;
      }
    }
    return false;
  }

  static bool _isInitArgList(ListLiteral node) {
    final strings = <String>[];
    for (final e in node.elements.take(2)) {
      if (e is SimpleStringLiteral) strings.add(e.value);
    }
    if (strings.isEmpty) return false;
    return strings.first == 'init' ||
        (strings.length >= 2 &&
            (strings.first == 'terraform' || strings.first == 'tofu') &&
            strings[1] == 'init');
  }

  static bool _isProcessRun(MethodInvocation node) {
    final name = node.methodName.name;
    if (name == 'runProcess') return true;
    final target = node.realTarget;
    return (name == 'run' || name == 'runSync') &&
        target is SimpleIdentifier &&
        target.name == 'Process';
  }

  static bool _passesPluginCacheOptIn(MethodInvocation node) {
    for (final arg in node.argumentList.arguments.whereType<NamedArgument>()) {
      if (arg.name.lexeme == 'environment') {
        final src = arg.argumentExpression.toSource();
        return src.contains('kPluginCacheEnv') ||
            src.contains(_lockFileOptInKey);
      }
    }
    return false;
  }
}

/// Workflow jobs that set `TF_PLUGIN_CACHE_DIR` without either setting
/// [_lockFileOptInKey]=1 or delegating `init` to a verified Dart tool script.
List<String> ciJobsMissingPluginCacheOptIn(
  String workflowYaml, {
  required Set<String> cacheSafeScripts,
}) {
  final doc = loadYaml(workflowYaml) as YamlMap;
  final jobs = doc['jobs'] as YamlMap? ?? YamlMap();
  final offenders = <String>[];
  final bareInit = RegExp(
    r'(?:^|[;&|(\s])(?:"?\$?\w*(?:terraform|tofu|engine)\w*"?\s+)init\b',
    multiLine: true,
  );
  final dartTool = RegExp(r'\bdart\s+(tool/[A-Za-z0-9_]+\.dart)\b');

  for (final MapEntry(key: jobId, value: rawJob) in jobs.entries) {
    if (rawJob is! YamlMap) continue;
    final jobEnv = rawJob['env'] as YamlMap?;
    final usesCache = jobEnv?.containsKey('TF_PLUGIN_CACHE_DIR') ?? false;
    if (!usesCache) continue;
    if (jobEnv?[_lockFileOptInKey]?.toString() == '1') continue;

    final steps = rawJob['steps'] as YamlList? ?? YamlList();
    var delegatesToSafeScript = false;
    for (final step in steps.whereType<YamlMap>()) {
      final run = step['run'];
      if (run is! String) continue;
      final stepEnv = step['env'] as YamlMap?;
      final stepHasOptIn =
          stepEnv?[_lockFileOptInKey]?.toString() == '1' ||
          run.contains('$_lockFileOptInKey=1');
      if (bareInit.hasMatch(run) && !stepHasOptIn) {
        offenders.add(
          '$jobId: sets TF_PLUGIN_CACHE_DIR and runs init without '
          '$_lockFileOptInKey=1',
        );
      }
      for (final m in dartTool.allMatches(run)) {
        if (cacheSafeScripts.contains(m.group(1)!)) {
          delegatesToSafeScript = true;
        }
      }
    }
    if (!delegatesToSafeScript &&
        !offenders.any((e) => e.startsWith('$jobId:'))) {
      offenders.add(
        '$jobId: sets TF_PLUGIN_CACHE_DIR without $_lockFileOptInKey=1 '
        'or a verified cache-safe tool script',
      );
    }
  }
  return offenders;
}

void main() {
  test('~> 8.0 selects the newest stable release below 9', () {
    expect(
      selectVersion('~> 8.0', [
        '7.9.0',
        '8.0.0',
        '8.8.1',
        '8.9.0-beta.1',
        '9.0.0',
      ]),
      '8.8.1',
    );
  });

  test('~> 0.12 stays below 1.0', () {
    expect(
      selectVersion('~> 0.12', ['0.11.2', '0.12.0', '0.13.1', '1.0.0']),
      '0.13.1',
    );
  });

  test('~> 1.2.3 stays in the 1.2 line', () {
    expect(
      selectVersion('~> 1.2.3', ['1.2.2', '1.2.3', '1.2.9', '1.3.0']),
      '1.2.9',
    );
  });

  test('an exact pin does not float', () {
    expect(selectVersion('6.69.1', ['6.69.0', '6.69.1', '6.70.0']), '6.69.1');
  });

  test('linux_amd64 filter keeps a release with no platform list', () {
    expect(
      linuxAmd64Versions({
        'versions': [
          {
            'version': '1.0.0',
            'platforms': [
              {'os': 'darwin', 'arch': 'arm64'},
            ],
          },
          {
            'version': '1.2.0',
            'platforms': [
              {'os': 'linux', 'arch': 'amd64'},
            ],
          },
          {'version': '1.3.0'},
        ],
      }),
      ['1.2.0', '1.3.0'],
    );
  });

  test(
    'resolution hashes the sorted registry host, source, and version',
    () async {
      final resolved = await resolvePins(
        registry: PluginRegistry.opentofu,
        pins: const [
          ProviderPin('hashicorp/google', '~> 8.0'),
          ProviderPin('hashicorp/aws', '6.69.1'),
        ],
        versions: (host, source) async {
          expect(host, 'registry.opentofu.org');
          return switch (source) {
            'hashicorp/google' => ['8.7.0', '8.8.1', '9.0.0'],
            'hashicorp/aws' => ['6.69.1', '6.70.0'],
            _ => throw StateError(source),
          };
        },
      );
      final material = cacheKeyMaterial(resolved);
      expect(
        material,
        'registry.opentofu.org hashicorp/aws 6.69.1\n'
        'registry.opentofu.org hashicorp/google 8.8.1\n',
      );
      expect(cacheKeyHash(material), hasLength(64));
      expect(material, isNot(contains('run_id')));
      expect(requiredProvidersJson(resolved), contains('"version": "8.8.1"'));
    },
  );

  test('a constraint with no matching release fails', () {
    expect(
      resolvePins(
        registry: PluginRegistry.terraform,
        pins: const [ProviderPin('hashicorp/aws', '6.69.1')],
        versions: (_, _) async => ['6.68.0'],
      ),
      throwsA(isA<StateError>()),
    );
  });

  test('OpenTofu omits providers its registry does not serve', () {
    final tofu = pinsFor(PluginRegistry.opentofu).map((pin) => pin.source);
    final terraform = pinsFor(
      PluginRegistry.terraform,
    ).map((pin) => pin.source);
    expect(tofu, isNot(contains('appwrite/appwrite')));
    expect(terraform, contains('appwrite/appwrite'));
    expect(terraform, contains('hashicorp/time'));
  });

  test('every providers.yaml source has a pin', () {
    final doc =
        loadYaml(File('tool/providers.yaml').readAsStringSync()) as YamlMap;
    final providers = doc['providers'] as YamlMap;
    final pinned = providerPins.map((pin) => pin.source).toSet();
    for (final entry in providers.entries) {
      final source = (entry.value as YamlMap)['source'] as String;
      expect(pinned, contains(source), reason: '${entry.key} has no pin');
    }
  });

  test(
    'ci.yml keys plugin caches on the resolved hash and saves once each',
    () {
      final ci = File('.github/workflows/ci.yml').readAsStringSync();
      final keyLines = [
        for (final line in ci.split('\n'))
          if (line.contains('tfplugins-') || line.contains('tofuplugins-'))
            line.trim(),
      ];
      expect(keyLines, isNotEmpty);
      for (final line in keyLines) {
        expect(line, isNot(contains('run_id')));
        expect(line, isNot(contains('github.sha')));
      }
      expect(
        RegExp(r'uses: actions/cache/save@v\d+').allMatches(ci).length,
        2,
        reason: 'one save for tofuplugins and one for tfplugins',
      );
    },
  );

  test('auditToolInitPluginCacheOptIn catches missing opt-in', () {
    final result = auditToolInitPluginCacheOptIn({
      'tool/direct_bad.dart': '''
import 'dart:io';
Future<void> f() async {
  await Process.run('terraform', ['init', '-backend=false']);
}
''',
      'tool/helper_bad.dart': '''
import 'dart:io';
Future<void> run(List<String> cmd) => Process.run(cmd.first, cmd.sublist(1));
Future<void> f() => run(['terraform', 'init', '-input=false']);
''',
      'tool/unrelated_optin_bad.dart': '''
import 'dart:io';
import 'validate_engine.dart' show kPluginCacheEnv, kValidateLeg;
Future<void> f(String engine) async {
  await Process.run(engine, ['version'], environment: kPluginCacheEnv);
  for (final args in kValidateLeg) {
    await Process.run(engine, args);
  }
}
''',
      r'tool\validate_engine.dart': '''
const kValidateLeg = [['init']];
''',
      r'tool\good.dart': '''
import 'dart:io';
import 'validate_engine.dart' show kPluginCacheEnv;
Future<void> f() => Process.run('tofu', ['init', '-backend=false'], environment: kPluginCacheEnv);
''',
    });
    expect(result.offenders, hasLength(3));
    expect(result.offenders[0], contains('tool/direct_bad.dart'));
    expect(result.offenders[1], contains('tool/helper_bad.dart'));
    expect(result.offenders[2], contains('tool/unrelated_optin_bad.dart'));
    expect(result.cacheSafeScripts, {'tool/good.dart'});
  });

  test('auditToolInitPluginCacheOptIn validates imported command helpers and '
      'rejects missing or overridden opt-in', () {
    final result = auditToolInitPluginCacheOptIn({
      'tool/safe_helper.dart': '''
import 'dart:io';
import 'validate_engine.dart' show kPluginCacheEnv;
Future<bool> runGateCommand(
  List<String> command,
  Directory cwd,
  List<String> errors, {
  Map<String, String>? environment = kPluginCacheEnv,
}) async {
  final r = await Process.run(
    command.first,
    command.sublist(1),
    workingDirectory: cwd.path,
    environment: environment,
  );
  return r.exitCode == 0;
}
''',
      'tool/unsafe_helper.dart': '''
import 'dart:io';
Future<bool> runUnchecked(
  List<String> command,
  Directory cwd,
  List<String> errors, {
  Map<String, String>? environment,
}) async {
  final r = await Process.run(
    command.first,
    command.sublist(1),
    workingDirectory: cwd.path,
    environment: environment,
  );
  return r.exitCode == 0;
}
''',
      'tool/good_via_helper.dart': '''
import 'dart:io';
import 'safe_helper.dart' show runGateCommand;
Future<bool> f(Directory d, List<String> e) =>
    runGateCommand(['terraform', 'init', '-input=false'], d, e);
''',
      'tool/good_via_prefix.dart': '''
import 'dart:io';
import 'safe_helper.dart' as gc;
const _init = ['terraform', 'init', '-backend=false'];
Future<bool> f(Directory d, List<String> e) => gc.runGateCommand(_init, d, e);
''',
      'tool/bad_unsafe_helper.dart': '''
import 'dart:io';
import 'unsafe_helper.dart' show runUnchecked;
Future<bool> f(Directory d, List<String> e) =>
    runUnchecked(['terraform', 'init', '-input=false'], d, e);
''',
      'tool/bad_env_override.dart': '''
import 'dart:io';
import 'safe_helper.dart' show runGateCommand;
Future<bool> f(Directory d, List<String> e) => runGateCommand(
  ['terraform', 'init', '-input=false'],
  d,
  e,
  environment: const {'OTHER': '1'},
);
''',
      'tool/bad_hidden_helper.dart': '''
import 'dart:io';
import 'safe_helper.dart' hide runGateCommand;
Future<bool> runGateCommand(List<String> c, Directory d, List<String> e) async =>
    (await Process.run(c.first, c.sublist(1))).exitCode == 0;
Future<bool> f(Directory d, List<String> e) =>
    runGateCommand(['terraform', 'init'], d, e);
''',
    });

    expect(result.cacheSafeScripts, {
      'tool/good_via_helper.dart',
      'tool/good_via_prefix.dart',
    });
    expect(result.offenders, hasLength(3));
    expect(result.offenders, [
      contains('tool/bad_unsafe_helper.dart'),
      contains('tool/bad_env_override.dart'),
      contains('tool/bad_hidden_helper.dart'),
    ]);
  });

  test('ciJobsMissingPluginCacheOptIn catches cache job without opt-in', () {
    const workflow = '''
jobs:
  bad_bare:
    env:
      TF_PLUGIN_CACHE_DIR: /tmp/cache
    steps:
      - run: terraform init -backend=false
  bad_tool:
    env:
      TF_PLUGIN_CACHE_DIR: /tmp/cache
    steps:
      - run: dart tool/unchecked_gate.dart
  good_env:
    env:
      TF_PLUGIN_CACHE_DIR: /tmp/cache
      TF_PLUGIN_CACHE_MAY_BREAK_DEPENDENCY_LOCK_FILE: "1"
    steps:
      - run: tofu init -backend=false
  good_tool:
    env:
      TF_PLUGIN_CACHE_DIR: /tmp/cache
    steps:
      - run: dart tool/checked_gate.dart
''';
    final offenders = ciJobsMissingPluginCacheOptIn(
      workflow,
      cacheSafeScripts: const {'tool/checked_gate.dart'},
    );
    expect(offenders, hasLength(2));
    expect(offenders[0], startsWith('bad_bare:'));
    expect(offenders[1], startsWith('bad_tool:'));
  });

  test(
    'every tool init runner and cached CI job sets the plugin cache opt-in',
    () {
      final toolSources = <String, String>{
        for (final f
            in Directory('tool')
                .listSync()
                .whereType<File>()
                .where((f) => f.path.endsWith('.dart'))
                .toList()
              ..sort((a, b) => a.path.compareTo(b.path)))
          f.path.replaceAll(r'\', '/'): f.readAsStringSync(),
      };
      final toolAudit = auditToolInitPluginCacheOptIn(toolSources);
      expect(toolAudit.offenders, isEmpty);
      expect(
        toolAudit.cacheSafeScripts,
        containsAll([
          'tool/example_synth_gates.dart',
          'tool/validate_example_shard.dart',
          'tool/coverage_stack.dart',
          'tool/migrate_fixture_gates.dart',
          'tool/migrate_moved_gates.dart',
          'tool/extract_schema_subset.dart',
        ]),
      );

      for (final f
          in Directory('.github/workflows')
              .listSync()
              .whereType<File>()
              .where((f) => f.path.endsWith('.yml'))
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path))) {
        expect(
          ciJobsMissingPluginCacheOptIn(
            f.readAsStringSync(),
            cacheSafeScripts: toolAudit.cacheSafeScripts,
          ),
          isEmpty,
          reason: f.path,
        );
      }
    },
  );
}
