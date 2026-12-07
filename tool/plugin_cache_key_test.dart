import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'plugin_cache_key.dart';

const _lockFileOptInKey = 'TF_PLUGIN_CACHE_MAY_BREAK_DEPENDENCY_LOCK_FILE';

/// Non-test `tool/*.dart` files that invoke Terraform/OpenTofu `init` without
/// passing `kPluginCacheEnv` (or setting [_lockFileOptInKey]).
({List<String> offenders, Set<String> cacheSafeScripts})
auditToolInitPluginCacheOptIn(Map<String, String> toolSources) {
  final offenders = <String>[];
  final cacheSafeScripts = <String>{};
  for (final MapEntry(key: rawPath, value: source) in toolSources.entries) {
    final path = rawPath.replaceAll(r'\', '/');
    if (path.endsWith('_test.dart') || path == 'tool/validate_engine.dart') {
      continue;
    }
    final unit = parseString(content: source).unit;
    final visitor = _InitCallVisitor();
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

final class _InitCallVisitor extends RecursiveAstVisitor<void> {
  static const _nonEngineExecutables = {
    'dart',
    'git',
    'which',
    'bash',
    'sh',
    'tar',
    'chmod',
  };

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
    }
    super.visitMethodInvocation(node);
  }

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
