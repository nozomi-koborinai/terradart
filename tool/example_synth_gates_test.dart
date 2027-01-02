import 'dart:convert';
import 'dart:io';

import 'package:terradart_google/project.dart'
    show GoogleApi, requiredApiForTerraformType;

import 'example_synth_batch.dart';
import 'example_synth_gates.dart';

Future<void> main() async {
  _testRequiredApi();
  _testApiEnablementGraph();
  _testIamAdjunctDebt();
  _testAwaitingExampleDebt();
  _testGrouping();
  await _inTemp(_testSharedDriver);
  await _inTemp(_testFailuresStayIsolated);
  await _inTemp(_testUnownedCompileError);
  await _inTemp(_testPackageGroups);
  await _inTemp(_testCompilerFallback);
  await _inTemp(_testPoolWaitsAfterError);
  print('example_synth_gates_test: OK');
}

void _testRequiredApi() {
  assert(
    requiredApiForTerraformType('google_gke_backup_backup_plan') ==
        GoogleApi.gkebackup,
  );
  assert(requiredApiForTerraformType('google_project_service') == null);
  assert(
    requiredApiForTerraformType('google_gke_backup_backup_plan_iam_member') ==
        GoogleApi.gkebackup,
  );
  assert(
    requiredApiForTerraformType(
          'google_document_ai_processor_default_version',
        ) ==
        GoogleApi.documentai,
  );
}

void _testApiEnablementGraph() {
  final root = {
    'resource': {
      'google_project_service': {
        'api_gkebackup': {'service': 'gkebackup.googleapis.com'},
      },
      'google_gke_backup_backup_plan': {
        'main': {
          'depends_on': ['google_project_service.api_gkebackup'],
        },
      },
    },
  };
  final errors = <String>[];
  checkApiEnablement('fixture', root, errors);
  assert(errors.isEmpty);

  final bad = {
    'resource': {
      'google_project_service': {
        'api_gkebackup': {'service': 'gkebackup.googleapis.com'},
      },
      'google_gke_backup_backup_plan': {
        'main': {'name': 'x'},
      },
    },
  };
  final badErrors = <String>[];
  checkApiEnablement('fixture', bad, badErrors);
  assert(badErrors.isNotEmpty);

  final partial = {
    'resource': {
      'google_project_service': {
        'api_run': {'service': 'run.googleapis.com'},
      },
      'google_secret_manager_secret': {
        'db': {'secret_id': 'db'},
      },
    },
  };
  final partialErrors = <String>[];
  checkApiEnablement('fixture', partial, partialErrors);
  assert(
    partialErrors.any(
      (e) =>
          e.contains('requires secretmanager.googleapis.com') &&
          e.contains('does not'),
    ),
  );

  final debtErrors = <String>[];
  checkApiEnablement(
    'fixture',
    partial,
    debtErrors,
    apiDebt: {'fixture:secretmanager.googleapis.com': 'documented manual'},
  );
  assert(debtErrors.isEmpty);

  final manual = {
    'resource': {
      'google_secret_manager_secret': {
        'db': {'secret_id': 'db'},
      },
    },
  };
  final manualErrors = <String>[];
  checkApiEnablement('fixture', manual, manualErrors);
  assert(manualErrors.isEmpty);
}

void _testIamAdjunctDebt() {
  const catalog = {
    'GoogleFooIamMember',
    'GoogleFooIamBinding',
    'GoogleFooIamPolicy',
    'GoogleBar',
  };
  const classToTf = {
    'GoogleFooIamMember': 'google_foo_iam_member',
    'GoogleFooIamBinding': 'google_foo_iam_binding',
    'GoogleFooIamPolicy': 'google_foo_iam_policy',
    'GoogleBar': 'google_bar',
  };
  const synthWithMember = {'google_foo_iam_member'};

  final ok = <String>[];
  checkIamAdjunctDebtEntry(
    className: 'GoogleFooIamBinding',
    reason: 'iam-adjunct-debt: sibling member in foo_quickstart',
    catalogClasses: catalog,
    classToTfType: classToTf,
    synthTfTypes: synthWithMember,
    errors: ok,
  );
  checkIamAdjunctDebtEntry(
    className: 'GoogleFooIamPolicy',
    reason: 'iam-adjunct-debt: sibling member in foo_quickstart',
    catalogClasses: catalog,
    classToTfType: classToTf,
    synthTfTypes: synthWithMember,
    errors: ok,
  );
  assert(ok.isEmpty);

  final ignored = <String>[];
  checkIamAdjunctDebtEntry(
    className: 'GoogleBar',
    reason: 'org-only; needs folder',
    catalogClasses: catalog,
    classToTfType: classToTf,
    synthTfTypes: synthWithMember,
    errors: ignored,
  );
  assert(ignored.isEmpty);

  final wrongClass = <String>[];
  checkIamAdjunctDebtEntry(
    className: 'GoogleBar',
    reason: 'iam-adjunct-debt: misuse',
    catalogClasses: catalog,
    classToTfType: classToTf,
    synthTfTypes: synthWithMember,
    errors: wrongClass,
  );
  assert(wrongClass.any((e) => e.contains('not *IamBinding/*IamPolicy')));

  final noSibling = <String>[];
  checkIamAdjunctDebtEntry(
    className: 'GoogleFooIamBinding',
    reason: 'iam-adjunct-debt: missing member',
    catalogClasses: {'GoogleFooIamBinding'},
    classToTfType: classToTf,
    synthTfTypes: synthWithMember,
    errors: noSibling,
  );
  assert(noSibling.any((e) => e.contains('not in the catalog')));

  final notInSynth = <String>[];
  checkIamAdjunctDebtEntry(
    className: 'GoogleFooIamBinding',
    reason: 'iam-adjunct-debt: member not exercised',
    catalogClasses: catalog,
    classToTfType: classToTf,
    synthTfTypes: const {},
    errors: notInSynth,
  );
  assert(notInSynth.any((e) => e.contains('not in any quickstart synth')));
}

void _testAwaitingExampleDebt() {
  final backlog = backlogKeys('''
entries:
  - resource: google_new
    detected_at: 2026-10-04
    provider_version: 7.47.0
  - data_source: aws_new
    detected_at: 2026-10-05
    provider_version: 6.67.0
''');
  assert(backlog.containsAll({'resource:google_new', 'dataSource:aws_new'}));

  final ok = <String>[];
  checkAwaitingExampleEntry(
    className: 'GoogleNew',
    reason: 'awaiting-example: google_new added in hashicorp/google 7.47.0',
    catalogKey: 'resource:google_new',
    backlogTypes: backlog,
    errors: ok,
  );
  checkAwaitingExampleEntry(
    className: 'GoogleOld',
    reason: 'org-only; needs folder',
    catalogKey: 'resource:google_old',
    backlogTypes: backlog,
    errors: ok,
  );
  assert(ok.isEmpty);

  final missing = <String>[];
  checkAwaitingExampleEntry(
    className: 'AwsNew',
    reason: 'awaiting-example: aws_new added in hashicorp/aws 6.67.0',
    catalogKey: 'resource:aws_new',
    backlogTypes: backlog,
    errors: missing,
  );
  assert(missing.single.contains('aws_new has no tool/curation_backlog.yaml'));
}

void _testGrouping() {
  const weights = {'core': 2, 'time': 1, 'aws': 100, 'google': 90, 'beta': 5};
  final groups = groupByHeaviestPackage({
    'a': {'core', 'google', 'time'},
    'b': {'core', 'aws'},
    'c': {'core', 'beta', 'google'},
    'd': {'core', 'google'},
    'e': <String>{},
    'f': <String>{},
  }, (package) => weights[package]!);
  assert(
    groups.map((g) => g.join()).join(' ') == 'acd b ef',
    'unexpected groups $groups',
  );
}

Future<void> _inTemp(Future<void> Function(String root) body) async {
  final root = Directory(
    Directory.systemTemp
        .createTempSync('example_synth_test_')
        .resolveSymbolicLinksSync(),
  );
  try {
    await body(root.path);
  } finally {
    root.deleteSync(recursive: true);
  }
}

void _write(String path, String content) {
  File(path)
    ..createSync(recursive: true)
    ..writeAsStringSync(content);
}

/// A stand-in for `runStack` that records how the entry point ran.
const _fixturePrelude = r"""
import 'dart:async';
import 'dart:convert';
import 'dart:io';

Future<void> runStack([List<String> args = const []]) async {
  await Directory('tf-out').create();
  await File('tf-out/main.tf.json').writeAsString(jsonEncode({
    'cwd': Directory.current.path,
    'project': Platform.environment['GCP_PROJECT_ID'],
    'args': args.length,
    'pid': pid,
    'shared': !Platform.script.path.endsWith('bin/infra.dart'),
  }));
}
""";

void _fixture(String root, String slug, String body, {String imports = ''}) =>
    _write('$root/$slug/bin/infra.dart', '$imports\n$_fixturePrelude\n$body');

const _ok = 'Future<void> main(List<String> args) => runStack(args);';

Future<void> _testSharedDriver(String root) async {
  _fixture(root, 'a', _ok);
  _fixture(root, 'b', 'void main() { runStack(); }');
  _fixture(root, 'c', 'Future<void> main() async { await runStack(); }');
  final results = await synthExamples(['a', 'b', 'c'], examplesDir: root);
  assert(results.keys.join() == 'abc');
  final pids = <Object?>{};
  for (final MapEntry(key: slug, value: r) in results.entries) {
    assert(r.errors.isEmpty, '${r.errors}');
    final json = r.json!;
    assert(json['shared'] == true, '$slug ran alone');
    assert(json['cwd'] == '$root/$slug', '$slug ran in ${json['cwd']}');
    assert(json['project'] == 'ci-test-project-id');
    assert(json['args'] == 0);
    pids.add(json['pid']);
  }
  assert(pids.length == 1, 'expected one driver process, got $pids');
  assert((await synthExamples([], examplesDir: root)).isEmpty);
}

Future<void> _testFailuresStayIsolated(String root) async {
  final bodies = {
    'a_ok': _ok,
    'b_compile': "void main() { int x = 'nope'; runStack(); }",
    'c_throw':
        "Future<void> main() async { await runStack(); throw 'thrown here'; }",
    'd_exit':
        "void main() { stderr.writeln('set MISSING'); if (pid > 0) exit(64); runStack(); }",
    'e_code':
        "Future<void> main() async { await runStack(); stderr.writeln('bad code'); exitCode = 3; }",
    'f_after_code':
        'Future<void> main() async { if (exitCode == 0) await runStack(); }',
    'g_silent': 'void main() { if (pid < 0) runStack(); }',
    'h_async':
        "void main() { runStack(); Timer(Duration.zero, () => throw 'late'); }",
    'i_nomain': 'void other() { runStack(); }',
    'j_ok': _ok,
    'k_ok': _ok,
  };
  for (final MapEntry(key: slug, value: body) in bodies.entries) {
    _fixture(root, slug, body);
    _write('$root/$slug/tf-out/main.tf.json', '{"stale": true}');
  }
  Directory('$root/l_absent').createSync();

  final results = await synthExamples([
    ...bodies.keys,
    'l_absent',
  ], examplesDir: root);
  for (final slug in ['a_ok', 'f_after_code', 'j_ok', 'k_ok']) {
    final r = results[slug]!;
    assert(r.errors.isEmpty, '${r.errors}');
    assert(r.json!['shared'] == true, '$slug ran alone');
    assert(r.json!['cwd'] == '$root/$slug');
  }
  const expected = {
    'b_compile': ['synth failed (exit ', "'nope'"],
    'c_throw': ['synth failed (exit ', 'thrown here'],
    'd_exit': ['synth failed (exit 64)', 'set MISSING'],
    'e_code': ['synth failed (exit 3)', 'bad code'],
    'g_silent': ['missing tf-out/main.tf.json after synth'],
    'h_async': ['synth failed (exit ', 'late'],
    'i_nomain': ['synth failed (exit ', 'main'],
    'l_absent': ['missing bin/infra.dart'],
  };
  for (final MapEntry(key: slug, value: parts) in expected.entries) {
    final r = results[slug]!;
    assert(r.json == null, '$slug succeeded');
    assert(r.errors.length == 1, '$slug: ${r.errors}');
    final error = r.errors.single;
    assert(error.startsWith('$root/$slug: '), error);
    for (final part in parts) {
      assert(error.contains(part), 'expected "$part" in: $error');
    }
  }
  assert(!File('$root/g_silent/tf-out/main.tf.json').existsSync());
}

Future<void> _testUnownedCompileError(String root) async {
  _write('$root/outside.dart', "int broken = 'text';");
  _fixture(
    root,
    'a',
    'void main() { print(broken); runStack(); }',
    imports: "import '../../outside.dart';",
  );
  for (final slug in ['b', 'c', 'd']) {
    _fixture(root, slug, _ok);
  }
  final results = await synthExamples(['a', 'b', 'c', 'd'], examplesDir: root);
  assert(results['a']!.errors.single.contains('outside.dart'));
  for (final slug in ['b', 'c', 'd']) {
    assert(results[slug]!.json!['shared'] == true, '$slug ran alone');
  }
}

Future<void> _testPackageGroups(String root) async {
  final packages = <Map<String, String>>[];
  final graph = <Map<String, Object>>[];
  void package(String name, String dir, List<String> deps) {
    _write('$root/$dir/pubspec.yaml', 'name: $name\n');
    packages.add({'name': name, 'rootUri': '../$dir', 'packageUri': 'lib/'});
    graph.add({'name': name, 'dependencies': deps});
  }

  package('core', 'pkgs/core', []);
  _write('$root/pkgs/core/lib/core.dart', 'const core = 1;');
  for (final name in ['one', 'two']) {
    package(name, 'pkgs/$name', ['core']);
    _write(
      '$root/pkgs/$name/lib/$name.dart',
      "export 'package:core/core.dart';\n// ${'x' * 500}\n",
    );
  }
  package('ext', 'pkgs/ext', ['one']);
  _write('$root/pkgs/ext/lib/ext.dart', "export 'package:one/one.dart';");

  const uses = {'a': 'one', 'b': 'ext', 'c': 'two', 'd': 'two'};
  for (final MapEntry(key: slug, value: dep) in uses.entries) {
    package('ex_$slug', 'ex/$slug', [dep]);
    _write('$root/ex/$slug/lib/main.dart', "import 'package:$dep/$dep.dart';");
    _fixture(
      root,
      'ex/$slug',
      _ok,
      imports: "import 'package:ex_$slug/main.dart';",
    );
  }
  _write(
    '$root/.dart_tool/package_config.json',
    jsonEncode({'configVersion': 2, 'packages': packages}),
  );
  _write(
    '$root/.dart_tool/package_graph.json',
    jsonEncode({'configVersion': 1, 'roots': <String>[], 'packages': graph}),
  );

  final results = await synthExamples(uses.keys, examplesDir: '$root/ex');
  Object? pidOf(String slug) {
    final r = results[slug]!;
    assert(r.errors.isEmpty, '${r.errors}');
    assert(r.json!['shared'] == true, '$slug ran alone');
    return r.json!['pid'];
  }

  assert(pidOf('a') == pidOf('b'), 'a and b share package one');
  assert(pidOf('c') == pidOf('d'), 'c and d share package two');
  assert(pidOf('a') != pidOf('c'), 'core alone must not join groups');
}

Future<void> _testCompilerFallback(String root) async {
  _fixture(root, 'a', _ok);
  _fixture(root, 'b', _ok);
  final calls = <String>[];
  final runs = await runExamples(
    ['$root/a', '$root/b'],
    runProcess: (exe, args, {workingDirectory, environment}) async {
      calls.add(args.first);
      if (exe != 'dart') return ProcessResult(0, 255, '', 'unknown flag');
      return Process.run(
        exe,
        args,
        workingDirectory: workingDirectory,
        environment: environment,
      );
    },
  );
  assert(calls.contains('compile'), '$calls');
  assert(!calls.contains('run'), '$calls');
  assert(runs.values.every((r) => r.result.exitCode == 0));
}

Future<void> _testPoolWaitsAfterError(String root) async {
  _fixture(root, 'a', _ok);
  Directory('$root/b').createSync();
  Directory('$root/c').createSync();
  String? workDir;
  var siblingSawWorkDir = false;
  final started = <String?>[];
  Object? thrown;
  try {
    await runExamples(
      ['$root/a', '$root/b', '$root/c'],
      workers: 2,
      runProcess: (exe, args, {workingDirectory, environment}) async {
        if (args.first != 'run') {
          workDir = workingDirectory;
          throw StateError('cannot start');
        }
        started.add(workingDirectory);
        await Future<void>.delayed(const Duration(milliseconds: 50));
        siblingSawWorkDir = Directory(workDir!).existsSync();
        throw StateError('second failure');
      },
    );
  } on StateError catch (e) {
    thrown = e.message;
  }
  assert(thrown == 'cannot start', 'expected the first error, got $thrown');
  assert(siblingSawWorkDir, 'work directory deleted under a running task');
  assert(started.length == 1, 'queued task started after an error: $started');
  assert(!Directory(workDir!).existsSync());
}
