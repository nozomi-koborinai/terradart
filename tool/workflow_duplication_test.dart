import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'lane_surface.dart';
import 'wrap_lanes.dart';

const String _syncPrLabelsPath = '.github/scripts/sync-pr-labels.mjs';
const String _publishActionUses = './.github/actions/publish-package';
const String _publishActionPath = '.github/actions/publish-package/action.yml';

List<String> _needsOf(YamlMap job) {
  final needs = job['needs'];
  if (needs is String) return [needs];
  if (needs is YamlList) return [for (final n in needs) n.toString()];
  return const [];
}

Set<String> _transitiveNeeds(String jobId, Map<String, List<String>> graph) {
  final visited = <String>{};
  final queue = <String>[...?graph[jobId]];
  while (queue.isNotEmpty) {
    final current = queue.removeLast();
    if (!visited.add(current)) continue;
    queue.addAll(graph[current] ?? const []);
  }
  return visited;
}

/// Checks `.github/workflows/pr-labeler.yml` against duplicated inline
/// `syncPrLabels` logic and ensures both labeling jobs check out the repo
/// before importing `$_syncPrLabelsPath`.
List<String> prLabelerViolations(
  String workflowYaml, {
  required bool scriptExists,
}) {
  final violations = <String>[];
  if (!scriptExists) {
    violations.add(
      '$_syncPrLabelsPath is missing — extract syncPrLabels from '
      '.github/workflows/pr-labeler.yml into $_syncPrLabelsPath',
    );
  }
  if (RegExp(r'\bfunction\s+syncPrLabels\b').hasMatch(workflowYaml)) {
    violations.add(
      '.github/workflows/pr-labeler.yml defines syncPrLabels inline — '
      'import it from $_syncPrLabelsPath instead',
    );
  }

  final doc = loadYaml(workflowYaml) as YamlMap;
  final jobs = doc['jobs'] as YamlMap;
  for (final jobId in const ['type', 'backfill']) {
    final job = jobs[jobId] as YamlMap?;
    if (job == null) {
      violations.add(
        '.github/workflows/pr-labeler.yml is missing job `$jobId`',
      );
      continue;
    }
    final steps = (job['steps'] as YamlList).cast<YamlMap>().toList();
    final checkoutIndex = steps.indexWhere((s) {
      final uses = s['uses'];
      return uses is String && uses.startsWith('actions/checkout@');
    });
    final scriptIndex = steps.indexWhere((s) {
      final uses = s['uses'];
      final withMap = s['with'];
      if (uses is! String || !uses.startsWith('actions/github-script@')) {
        return false;
      }
      if (withMap is! YamlMap) return false;
      final script = withMap['script'];
      return script is String && script.contains(_syncPrLabelsPath);
    });
    if (scriptIndex < 0) {
      violations.add(
        '.github/workflows/pr-labeler.yml job `$jobId` does not import '
        '$_syncPrLabelsPath',
      );
    } else if (checkoutIndex < 0 || checkoutIndex > scriptIndex) {
      violations.add(
        '.github/workflows/pr-labeler.yml job `$jobId` must run '
        'actions/checkout before importing $_syncPrLabelsPath',
      );
    }
  }
  return violations;
}

/// Checks `.github/actions/publish-package/action.yml` for required composite
/// structure, explicit bash shells, env-safe input handling, and gate ordering.
List<String> publishActionViolations(String? actionYaml) {
  if (actionYaml == null) {
    return [
      '$_publishActionPath is missing — extract the shared publish sequence '
          'from .github/workflows/publish.yml into $_publishActionPath',
    ];
  }
  final violations = <String>[];
  final doc = loadYaml(actionYaml) as YamlMap;
  final runs = doc['runs'] as YamlMap?;
  if (runs == null || runs['using'] != 'composite') {
    violations.add('$_publishActionPath must declare `runs.using: composite`');
    return violations;
  }

  final steps = (runs['steps'] as YamlList).cast<YamlMap>().toList();
  var wrapIndex = -1;
  var prepareIndex = -1;
  var skipIndex = -1;
  var publishIndex = -1;

  for (var i = 0; i < steps.length; i++) {
    final step = steps[i];
    final run = step['run'];
    if (run is! String) continue;
    if (step['shell'] != 'bash') {
      final name = step['name'] ?? 'step #${i + 1}';
      violations.add(
        '$_publishActionPath ($name): composite run step must declare '
        '`shell: bash`',
      );
    }
    if (RegExp(r'\$\{\{\s*inputs\.').hasMatch(run)) {
      final name = step['name'] ?? 'step #${i + 1}';
      violations.add(
        '$_publishActionPath ($name): pass inputs via `env:` instead of '
        'interpolating `\${{ inputs.* }}` directly inside `run:`',
      );
    }
    if (run.contains('dart tool/wrap_lanes.dart --gate wrap --lane')) {
      wrapIndex = i;
    }
    if (run.contains('tool/prepare_publish.sh')) {
      prepareIndex = i;
    }
    if (run.contains('tool/skip_if_published.sh')) {
      skipIndex = i;
    }
    if (run.contains('dart pub publish --force')) {
      publishIndex = i;
    }
  }

  if (publishIndex < 0) {
    violations.add('$_publishActionPath is missing `dart pub publish --force`');
  }
  if (wrapIndex < 0 || (publishIndex >= 0 && wrapIndex >= publishIndex)) {
    violations.add(
      '$_publishActionPath must run `dart tool/wrap_lanes.dart --gate wrap '
      '--lane` before `dart pub publish --force`',
    );
  }
  if (prepareIndex < 0 || (publishIndex >= 0 && prepareIndex >= publishIndex)) {
    violations.add(
      '$_publishActionPath must run `tool/prepare_publish.sh` before '
      '`dart pub publish --force`',
    );
  }
  if (skipIndex < 0 || (publishIndex >= 0 && skipIndex >= publishIndex)) {
    violations.add(
      '$_publishActionPath must run `tool/skip_if_published.sh` before '
      '`dart pub publish --force`',
    );
  }
  return violations;
}

/// Checks `.github/workflows/publish.yml` to prevent duplicated publish steps,
/// missing dependency edges, missing index-propagation waits, or unnecessary
/// serialization of `terradart_core`-only provider lanes.
List<String> publishWorkflowViolations(
  String publishYaml, {
  required Set<String> workspacePackages,
  required Map<String, Set<String>> packageInternalDeps,
  required Map<String, String> lanePackageToName,
}) {
  final violations = <String>[];
  final doc = loadYaml(publishYaml) as YamlMap;
  final jobs = doc['jobs'] as YamlMap;

  final jobNeeds = <String, List<String>>{};
  final jobWaitSeconds = <String, int>{};
  final packageToJob = <String, String>{};
  final packageToLaneInput = <String, String?>{};

  for (final entry in jobs.entries) {
    final jobId = entry.key.toString();
    final job = entry.value as YamlMap;
    jobNeeds[jobId] = _needsOf(job);

    final steps = (job['steps'] as YamlList).cast<YamlMap>().toList();
    for (final step in steps) {
      final run = step['run'];
      if (run is String &&
          (run.contains('dart pub publish') ||
              run.contains('tool/prepare_publish.sh') ||
              run.contains('tool/skip_if_published.sh'))) {
        violations.add(
          '.github/workflows/publish.yml job `$jobId` duplicates publish '
          'steps inline — delegate to `$_publishActionUses` instead',
        );
        break;
      }
    }

    final checkoutIndex = steps.indexWhere((s) {
      final uses = s['uses'];
      return uses is String && uses.startsWith('actions/checkout@');
    });
    final actionIndex = steps.indexWhere(
      (s) => s['uses'] == _publishActionUses,
    );
    if (actionIndex < 0) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` must use '
        '`$_publishActionUses`',
      );
      continue;
    }
    if (checkoutIndex < 0 || checkoutIndex > actionIndex) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` must run '
        'actions/checkout before `$_publishActionUses`',
      );
    }

    final withMap = steps[actionIndex]['with'] as YamlMap?;
    final pkg = withMap?['package']?.toString();
    if (pkg == null || pkg.isEmpty) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` must pass `with.package` '
        'to `$_publishActionUses`',
      );
      continue;
    }
    if (withMap?['tag'] == null || withMap!['tag'].toString().isEmpty) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` must pass `with.tag` '
        'to `$_publishActionUses`',
      );
    }
    if (packageToJob.containsKey(pkg)) {
      violations.add(
        '.github/workflows/publish.yml publishes `$pkg` in multiple jobs: '
        '`${packageToJob[pkg]}` and `$jobId`',
      );
    }
    packageToJob[pkg] = jobId;
    packageToLaneInput[pkg] = withMap?['lane']?.toString();

    final rawWait = withMap?['wait-seconds']?.toString() ?? '0';
    final wait = int.tryParse(rawWait);
    if (wait == null || wait < 0) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` has invalid '
        '`wait-seconds`: "$rawWait"',
      );
    } else {
      jobWaitSeconds[jobId] = wait;
    }
  }

  final missingPkgs =
      workspacePackages.difference(packageToJob.keys.toSet()).toList()..sort();
  if (missingPkgs.isNotEmpty) {
    violations.add(
      '.github/workflows/publish.yml is missing publish job(s) for: '
      '${missingPkgs.join(', ')}',
    );
  }
  final unknownPkgs =
      packageToJob.keys.toSet().difference(workspacePackages).toList()..sort();
  if (unknownPkgs.isNotEmpty) {
    violations.add(
      '.github/workflows/publish.yml names unknown package(s): '
      '${unknownPkgs.join(', ')}',
    );
  }

  for (final MapEntry(key: pkg, value: expectedLane)
      in lanePackageToName.entries) {
    final jobId = packageToJob[pkg];
    if (jobId == null) continue;
    final actualLane = packageToLaneInput[pkg];
    if (actualLane != expectedLane) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` ($pkg) must pass '
        '`lane: $expectedLane` (got: $actualLane)',
      );
    }
  }

  for (final MapEntry(key: pkg, value: deps) in packageInternalDeps.entries) {
    final jobId = packageToJob[pkg];
    if (jobId == null) continue;
    final ancestors = _transitiveNeeds(jobId, jobNeeds);
    for (final dep in deps.toList()..sort()) {
      final depJobId = packageToJob[dep];
      if (depJobId == null) continue;
      if (!ancestors.contains(depJobId)) {
        violations.add(
          '.github/workflows/publish.yml job `$jobId` ($pkg) must depend on '
          '`$depJobId` ($dep) because packages/$pkg/pubspec.yaml depends on '
          '$dep',
        );
      }
    }
    if (deps.isNotEmpty && (jobWaitSeconds[jobId] ?? 0) <= 0) {
      violations.add(
        '.github/workflows/publish.yml job `$jobId` ($pkg) has terradart_* '
        'dependencies (${(deps.toList()..sort()).join(', ')}) and must set '
        'positive `wait-seconds` for pub.dev index propagation',
      );
    }
  }

  final coreJobId = packageToJob['terradart_core'];
  if (coreJobId != null) {
    for (final pkg in lanePackageToName.keys.toList()..sort()) {
      final deps = packageInternalDeps[pkg] ?? const <String>{};
      if (deps.length == 1 && deps.contains('terradart_core')) {
        final jobId = packageToJob[pkg];
        if (jobId == null) continue;
        final directNeeds = jobNeeds[jobId] ?? const <String>[];
        if (directNeeds.length != 1 || directNeeds.single != coreJobId) {
          violations.add(
            '.github/workflows/publish.yml job `$jobId` ($pkg) depends only '
            'on terradart_core — set `needs: $coreJobId` so it runs in '
            'parallel instead of serializing behind ${directNeeds.join(', ')}',
          );
        }
      }
    }
  }

  return violations;
}

Map<String, Set<String>> _readPackageInternalDeps(
  Set<String> workspacePackages,
) {
  final result = <String, Set<String>>{};
  for (final pkg in workspacePackages) {
    final pubspec =
        loadYaml(File('packages/$pkg/pubspec.yaml').readAsStringSync())
            as YamlMap;
    final deps = <String>{};
    for (final section in const ['dependencies', 'dev_dependencies']) {
      final map = pubspec[section];
      if (map is YamlMap) {
        for (final key in map.keys) {
          final dep = key.toString();
          if (workspacePackages.contains(dep)) {
            deps.add(dep);
          }
        }
      }
    }
    result[pkg] = deps;
  }
  return result;
}

void main() {
  test(
    'prLabelerViolations catches inline syncPrLabels and missing checkout',
    () {
      const inlineWorkflow = '''
jobs:
  type:
    steps:
      - uses: actions/github-script@v8
        with:
          script: |
            async function syncPrLabels() {}
  backfill:
    steps:
      - uses: actions/checkout@v6
      - uses: actions/github-script@v8
        with:
          script: |
            async function syncPrLabels() {}
''';
      final violations = prLabelerViolations(
        inlineWorkflow,
        scriptExists: false,
      );
      expect(
        violations,
        containsAll([
          contains(_syncPrLabelsPath),
          contains('defines syncPrLabels inline'),
          contains('job `type` does not import'),
          contains('job `backfill` does not import'),
        ]),
      );
    },
  );

  test(
    'publishActionViolations catches missing shell, raw input interpolation, '
    'and bad step order',
    () {
      const badAction = r'''
runs:
  using: composite
  steps:
    - name: Publish
      run: dart pub publish --force
    - name: Wrap
      shell: bash
      run: dart tool/wrap_lanes.dart --gate wrap --lane ${{ inputs.lane }}
''';
      final violations = publishActionViolations(badAction);
      expect(
        violations,
        containsAll([
          contains('must declare `shell: bash`'),
          contains('pass inputs via `env:`'),
          contains('before `dart pub publish --force`'),
          contains('tool/prepare_publish.sh'),
          contains('tool/skip_if_published.sh'),
        ]),
      );
    },
  );

  test(
    'publishWorkflowViolations catches inline publish, missing dep, and serialization',
    () {
      const badPublish = '''
jobs:
  publish-no-deps:
    steps:
      - uses: actions/checkout@v6
      - uses: ./.github/actions/publish-package
        with:
          package: terradart_core
          tag: v1.0.0
  publish-a:
    needs: publish-no-deps
    steps:
      - uses: actions/checkout@v6
      - run: dart pub publish --force
  publish-b:
    needs: publish-a
    steps:
      - uses: actions/checkout@v6
      - uses: ./.github/actions/publish-package
        with:
          package: terradart_b
          tag: v1.0.0
          lane: b
''';
      final violations = publishWorkflowViolations(
        badPublish,
        workspacePackages: const {
          'terradart_core',
          'terradart_a',
          'terradart_b',
        },
        packageInternalDeps: const {
          'terradart_core': {},
          'terradart_a': {'terradart_core'},
          'terradart_b': {'terradart_core'},
        },
        lanePackageToName: const {'terradart_a': 'a', 'terradart_b': 'b'},
      );
      expect(
        violations,
        containsAll([
          contains('job `publish-a` duplicates publish steps inline'),
          contains(
            'job `publish-b` (terradart_b) depends only on terradart_core',
          ),
          contains('must set positive `wait-seconds`'),
        ]),
      );
    },
  );

  test('pr-labeler.yml delegates syncPrLabels to $_syncPrLabelsPath', () {
    final workflow = File(
      '.github/workflows/pr-labeler.yml',
    ).readAsStringSync();
    final scriptExists = File(_syncPrLabelsPath).existsSync();
    expect(prLabelerViolations(workflow, scriptExists: scriptExists), isEmpty);
  });

  test('$_syncPrLabelsPath computes and syncs PR labels accurately', () {
    expect(
      File(_syncPrLabelsPath).existsSync(),
      isTrue,
      reason: 'missing $_syncPrLabelsPath',
    );
    final absRoot = p.canonicalize('.');
    const runner = r'''
const { pathToFileURL } = await import('node:url');
const { resolve } = await import('node:path');
const { syncPrLabels } = await import(
  pathToFileURL(
    resolve(process.env.GITHUB_WORKSPACE, '.github/scripts/sync-pr-labels.mjs'),
  ).href,
);

async function runCase(title, existingLabels) {
  const removed = [];
  const added = [];
  const github = {
    rest: {
      pulls: {
        get: async () => ({ data: { title } }),
      },
      issues: {
        get: async () => ({
          data: { labels: existingLabels.map((name) => ({ name })) },
        }),
        removeLabel: async ({ name }) => {
          removed.push(name);
        },
        addLabels: async ({ labels }) => {
          added.push(...labels);
        },
      },
    },
  };
  await syncPrLabels(github, 'owner', 'repo', 42);
  return { removed, added };
}

const results = {
  feat: await runCase('feat(aws): add s3', ['triage', 'bug', 'area:aws']),
  schema: await runCase('chore(schema): weekly bump', ['chore']),
  regen: await runCase('regen: update wrappers', []),
  breakingFix: await runCase('fix!: drop old slot', ['triage']),
  unmatched: await runCase('Merge branch main', ['enhancement', 'area:ci']),
};
console.log(JSON.stringify(results));
''';

    // Run inside an AsyncFunction, matching actions/github-script@v8 execution.
    final result = Process.runSync(
      'node',
      [
        '--input-type=commonjs',
        '-e',
        'const AsyncFunction = Object.getPrototypeOf(async function(){}).constructor;'
            'new AsyncFunction(process.env.TEST_SCRIPT)().catch(e => { console.error(e); process.exit(1); });',
      ],
      environment: {
        ...Platform.environment,
        'GITHUB_WORKSPACE': absRoot,
        'TEST_SCRIPT': runner,
      },
    );
    expect(
      result.exitCode,
      0,
      reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
    );
    final decoded = jsonDecode(result.stdout as String) as Map<String, dynamic>;
    expect(decoded['feat'], {
      'removed': ['triage', 'bug'],
      'added': ['enhancement'],
    });
    expect(decoded['schema'], {
      'removed': <String>[],
      'added': ['maintainer'],
    });
    expect(decoded['regen'], {
      'removed': <String>[],
      'added': ['maintainer'],
    });
    expect(decoded['breakingFix'], {
      'removed': ['triage'],
      'added': ['bug'],
    });
    expect(decoded['unmatched'], {
      'removed': ['enhancement'],
      'added': <String>[],
    });
  });

  test('$_publishActionPath defines the shared composite publish action', () {
    final file = File(_publishActionPath);
    final text = file.existsSync() ? file.readAsStringSync() : null;
    expect(publishActionViolations(text), isEmpty);
  });

  test(
    'publish.yml delegates to $_publishActionUses and respects pubspec DAG',
    () {
      final workspacePackages = workspacePackageNames(
        File('pubspec.yaml').readAsStringSync(),
      ).toSet();
      final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
      final lanePackageToName = {
        for (final lane in lanes) lane.outputPackage.split('/').last: lane.name,
      };
      final packageInternalDeps = _readPackageInternalDeps(workspacePackages);
      final publishYaml = File(
        '.github/workflows/publish.yml',
      ).readAsStringSync();

      expect(
        publishWorkflowViolations(
          publishYaml,
          workspacePackages: workspacePackages,
          packageInternalDeps: packageInternalDeps,
          lanePackageToName: lanePackageToName,
        ),
        isEmpty,
      );
    },
  );
}
