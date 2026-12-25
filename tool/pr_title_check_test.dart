import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

const _labelerPath = '.github/workflows/pr-labeler.yml';

/// The `actions/github-script` source of [jobId] in the labeler workflow.
String _jobScript(String jobId) {
  final workflow = loadYaml(File(_labelerPath).readAsStringSync()) as YamlMap;
  final job = (workflow['jobs'] as YamlMap)[jobId] as YamlMap;
  final step = (job['steps'] as YamlList).cast<YamlMap>().singleWhere(
    (s) => '${s['uses']}'.startsWith('actions/github-script@'),
  );
  return (step['with'] as YamlMap)['script'] as String;
}

/// Runs the workflow script of [jobId] once per title against a stub GitHub
/// API, and returns the message it failed with, or null, for each title.
Map<String, String?> _failures(String jobId, List<String> titles) {
  const runner = r'''
const AsyncFunction = Object.getPrototypeOf(async function () {}).constructor;
const script = new AsyncFunction(
  'github', 'context', 'core', process.env.JOB_SCRIPT,
);
(async () => {
  const failures = {};
  for (const title of JSON.parse(process.env.TITLES)) {
    const github = {
      rest: {
        pulls: { get: async () => ({ data: { title } }) },
        issues: {
          get: async () => ({ data: { labels: [] } }),
          addLabels: async () => {},
        },
      },
    };
    const context = {
      repo: { owner: 'owner', repo: 'repo' },
      payload: { pull_request: { number: 42 } },
    };
    failures[title] = null;
    const core = { setFailed: (message) => { failures[title] = message; } };
    await script(github, context, core);
  }
  console.log(JSON.stringify(failures));
})().catch((e) => { console.error(e); process.exit(1); });
''';
  final result = Process.runSync(
    'node',
    ['--input-type=commonjs', '-e', runner],
    environment: {
      'GITHUB_WORKSPACE': Directory.current.path,
      'JOB_SCRIPT': _jobScript(jobId),
      'TITLES': jsonEncode(titles),
      'PR_NUMBER': '42',
    },
  );
  expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
  return (jsonDecode(result.stdout as String) as Map).cast<String, String?>();
}

/// Every title a workflow gives `gh pr create`, shell variables filled in.
List<String> _automationTitles() => [
  for (final file in Directory(
    '.github/workflows',
  ).listSync().whereType<File>())
    for (final match in RegExp(
      r'--title "([^"]+)"',
    ).allMatches(file.readAsStringSync()))
      match[1]!.replaceAll(RegExp(r'\$\{?\w+\}?'), 'x'),
];

void main() {
  test('`type from title` passes a Conventional Commit title', () {
    final automation = _automationTitles();
    expect(automation, isNotEmpty);
    final titles = [
      'feat(google): curate Pub/Sub schemas',
      'fix(ci): keep the macOS e2e out of ci gate (#1103)',
      'docs: say when v0.39.0 shipped',
      'chore(schema): weekly google bump 2026-12-20',
      'test: cover the empty catalog',
      'ci(migrate, test): split the fixture gate',
      'refactor(codegen)!: drop the class doc axis',
      'perf(codegen): parse each schema once',
      'regen: update wrappers',
      'regen(google): update wrappers',
      ...automation,
    ];
    expect(_failures('type', titles), {for (final t in titles) t: isNull});
  });

  test('`type from title` fails any other title and says how to fix it', () {
    const titles = [
      'Wave 73: Cloud Bigtable (10 factories)',
      'Check PR titles',
      'release: v0.24.0',
      'Feat: add a factory',
      'feat add a factory',
      'feat:add a factory',
      'feat(): add a factory',
      'feat( ): add a factory',
      'feat: ',
      'feat: add a factory.',
      '[WIP] feat: add a factory',
      'Revert "feat(google): curate Pub/Sub schemas"',
    ];
    expect(_failures('type', titles), {
      for (final t in titles)
        t: allOf(contains('"$t"'), contains('type(scope)!: subject')),
    });
  });

  test('the label backfill does not fail on an old title', () {
    const title = 'Wave 73: Cloud Bigtable (10 factories)';
    expect(_failures('backfill', [title]), {title: isNull});
  });
}
