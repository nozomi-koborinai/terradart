/// Checks what `RELEASE.md` asks a human to check before tagging a release,
/// lists each item that is not met and exits 1 when there is one.
///
/// When pub.dev lacks a package, or a release stopped half way, it prints the
/// commands to run by hand. It never tags, publishes or creates a release.
library;

import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:path/path.dart' as p;
import 'package:pub_semver/pub_semver.dart';
import 'package:yaml/yaml.dart';

import 'bump_new_factories.dart' show curationBacklogPath, exampleDebtPath;
import 'migrating_cells.dart'
    show migratingPath, publishedVersions, topMigratingHeading;
import 'release_ledger_check.dart'
    show ReleaseLedgerReport, packagesPublishedBy, publishWorkflowPath, showAt;
import 'workspace_pub_server.dart';
import 'wrap_lanes.dart' show sealedNameDebtPath;

const _repository = 'nozomi-koborinai/terradart';

/// The names in `ci.yml` that [ciChecks] reads.
const ciWorkflow = 'CI';
const ciGateJob = 'ci gate';
const macOsJob = 'terradart cli e2e (macos-latest)';

enum Verdict { ok, warning, unmet }

class CheckItem {
  const CheckItem.ok(this.text) : verdict = Verdict.ok, details = const [];
  const CheckItem.warning(this.text, [this.details = const []])
    : verdict = Verdict.warning;
  const CheckItem.unmet(this.text, [this.details = const []])
    : verdict = Verdict.unmet;

  final Verdict verdict;
  final String text;
  final List<String> details;

  @override
  String toString() => [
    '${switch (verdict) {
      Verdict.ok => 'ok     ',
      Verdict.warning => 'WARNING',
      Verdict.unmet => 'UNMET  ',
    }} $text',
    for (final detail in details)
      for (final line in detail.split('\n')) '          $line'.trimRight(),
  ].join('\n');
}

CheckItem checkoutCheck({
  required String status,
  required String head,
  required String main,
}) {
  final changed = status.split('\n').where((l) => l.trim().isNotEmpty);
  final problems = [
    if (head != main)
      'HEAD is ${_short(head)}, but origin/main is ${_short(main)}. Tag only '
          'what is on main: merge the release PR, then '
          '`git switch main && git pull`.',
    if (changed.isNotEmpty)
      'Uncommitted changes, which the tag would not have:\n${changed.join('\n')}',
  ];
  return problems.isEmpty
      ? CheckItem.ok('Checkout: clean, at origin/main ${_short(head)}')
      : CheckItem.unmet('Checkout: not a clean origin/main', problems);
}

typedef CiRun = ({
  String workflow,
  int id,
  String status,
  String conclusion,
  String url,
});
typedef CiJob = ({String name, String status, String conclusion});

/// [runs] are the push runs of one commit on main, newest first, and
/// [ciJobs] the jobs of its newest [ciWorkflow] run.
List<CheckItem> ciChecks(String sha, List<CiRun> runs, List<CiJob> ciJobs) {
  final at = _short(sha);
  final newest = <String, CiRun>{};
  for (final run in runs) {
    newest.putIfAbsent(run.workflow, () => run);
  }
  final ci = newest.remove(ciWorkflow);
  if (ci == null) {
    return [CheckItem.unmet('CI: no $ciWorkflow run for $at on main')];
  }

  String state(({String status, String conclusion}) of) =>
      of.status == 'completed' ? of.conclusion : of.status;
  bool succeeded(String state) => state == 'success' || state == 'skipped';

  final jobs = {
    for (final job in ciJobs)
      job.name: state((status: job.status, conclusion: job.conclusion)),
  };
  final macOs = jobs.remove(macOsJob);
  final gate = jobs[ciGateJob];
  final red = [
    for (final MapEntry(key: name, value: state) in jobs.entries)
      if (name != ciGateJob && !succeeded(state)) '$name: $state',
  ];
  return [
    if (gate == 'success' && red.isEmpty)
      CheckItem.ok('CI: `$ciGateJob` is green on $at')
    else
      CheckItem.unmet('CI: `$ciGateJob` is ${gate ?? 'missing'} on $at', [
        ...red,
        ci.url,
      ]),
    // GitHub often assigns no macOS runner and cancels the job with no step
    // run, which is why ci.yml keeps it out of the gate. A failure is a test
    // that ran.
    if (macOs == 'failure' || macOs == 'timed_out')
      CheckItem.unmet('CI: `$macOsJob` is $macOs on $at', [ci.url])
    else if (macOs != 'success')
      CheckItem.warning(
        'CI: `$macOsJob` is ${macOs ?? 'missing'} on $at, so nothing tested '
        'the CLI on macOS',
        [ci.url],
      ),
    for (final run in newest.values)
      if (state((status: run.status, conclusion: run.conclusion))
          case final state when !succeeded(state))
        CheckItem.unmet('CI: the ${run.workflow} workflow is $state on $at', [
          run.url,
        ]),
  ];
}

/// [releasePr] is the body of the pull request that bumped the version.
List<CheckItem> ledgerChecks(ReleaseLedgerReport report, {String? releasePr}) {
  final added = [...report.newAwaiting, ...report.newBacklog];
  final unaccepted = [
    for (final name in added)
      if (releasePr == null ||
          !RegExp('\\b${RegExp.escape(name)}\\b').hasMatch(releasePr))
        name,
  ];
  return [
    if (report.sealed.isEmpty)
      const CheckItem.ok('Ledgers: no temporary `Or` name')
    else
      CheckItem.unmet(
        'Ledgers: $sealedNameDebtPath holds temporary `Or` names; name each '
        'with a `sealedNames` entry in its override and re-run wrap',
        report.sealed,
      ),
    if (added.isEmpty)
      CheckItem.ok('Ledgers: nothing new since ${report.since}')
    else if (unaccepted.isEmpty)
      CheckItem.ok(
        'Ledgers: ${added.length} new since ${report.since}, all in the '
        'release PR',
      )
    else
      CheckItem.unmet(
        'Ledgers: ${unaccepted.length} new since ${report.since} and not in '
        '${releasePr == null ? 'a release PR' : 'the release PR'}; pay them '
        'down, or paste the output of `dart tool/release_ledger_check.dart '
        '--since ${report.since}` into its body',
        unaccepted,
      ),
  ];
}

/// [pubspecs] maps each package to the source of its pubspec.
CheckItem versionsCheck(Version version, Map<String, String> pubspecs) {
  final behind = <String, List<String>>{};
  final carets = <String>[];
  for (final MapEntry(key: package, value: source) in pubspecs.entries) {
    final pubspec = loadYaml(source) as YamlMap;
    if (pubspec['version'] != '$version') {
      behind.putIfAbsent('${pubspec['version']}', () => []).add(package);
      continue;
    }
    for (final MapEntry(key: name, value: constraint) in _workspaceDependencies(
      pubspec,
    ).entries) {
      if (constraint != '^$version') {
        carets.add('$package depends on $name $constraint');
      }
    }
  }
  return behind.isEmpty && carets.isEmpty
      ? CheckItem.ok('Versions: all ${pubspecs.length} packages at $version')
      : CheckItem.unmet('Versions: run `tool/bump_version.sh $version`', [
          for (final MapEntry(key: at, value: names) in behind.entries)
            'At $at: ${names.join(', ')}',
          ...carets,
        ]);
}

Map<String, Object?> _workspaceDependencies(YamlMap pubspec) => {
  for (final section in ['dependencies', 'dev_dependencies'])
    for (final MapEntry(:key, :value)
        in ((pubspec[section] as YamlMap?) ?? const {}).entries)
      if ('$key'.startsWith('terradart_')) '$key': value,
};

/// [changelogs] maps each package to its CHANGELOG, and [root] is the
/// repository's.
CheckItem changelogCheck(
  Version version,
  String root,
  Map<String, String> changelogs,
) {
  final v = RegExp.escape('$version');
  final rootEntry = RegExp(
    '^## \\[$v\\] - \\d{4}-\\d{2}-\\d{2}\\s*\$',
    multiLine: true,
  );
  final packageEntry = RegExp(
    '^## $v - \\d{4}-\\d{2}-\\d{2}\\s*\$',
    multiLine: true,
  );
  final missing = [
    for (final MapEntry(key: package, value: changelog) in changelogs.entries)
      if (!packageEntry.hasMatch(changelog)) package,
  ];
  final problems = [
    if (!rootEntry.hasMatch(root))
      'CHANGELOG.md has no `## [$version] - YYYY-MM-DD`',
    if (missing.isNotEmpty)
      'packages/<package>/CHANGELOG.md has no `## $version - YYYY-MM-DD` in: '
          '${missing.join(', ')}',
  ];
  return problems.isEmpty
      ? CheckItem.ok(
          'CHANGELOGs: a dated $version entry in the root and in all '
          '${changelogs.length} packages',
        )
      : CheckItem.unmet('CHANGELOGs: no dated $version entry', problems);
}

final _breakingMark = RegExp(
  r'\*\*breaking(?! for maintainers)|\(breaking\)|^### breaking',
  caseSensitive: false,
  multiLine: true,
);

CheckItem migratingCheck({
  required Version version,
  required Version previous,
  required String migrating,
  required String changelog,
}) {
  final series = '${previous.major}.${previous.minor}';
  final wanted = '## $series.x → $version';
  final top = topMigratingHeading(migrating);
  final heading = top?.heading ?? '';
  if (heading == '## Unreleased') {
    return CheckItem.unmet(
      '$migratingPath: line ${top!.line} is still `## Unreleased`; rename it '
      'to `$wanted`',
    );
  }
  if (heading.endsWith(' → $version')) {
    return heading.startsWith('## $series.')
        ? CheckItem.ok('$migratingPath: the top section is `$heading`')
        : CheckItem.unmet(
            '$migratingPath: the top section is `$heading`, but the previous '
            'release is $previous; rename it to `$wanted`',
          );
  }
  final start = changelog.indexOf('## [$version]');
  if (start < 0) {
    return CheckItem.unmet(
      '$migratingPath: no section for $version, and no CHANGELOG.md entry to '
      'say whether the release is breaking and needs one',
    );
  }
  final end = changelog.indexOf('\n## [', start);
  return _breakingMark.hasMatch(
        changelog.substring(start, end < 0 ? null : end),
      )
      ? CheckItem.unmet(
          '$migratingPath: CHANGELOG.md marks $version as breaking, but there '
          'is no `$wanted` section',
        )
      : CheckItem.ok(
          '$migratingPath: no section for $version, and CHANGELOG.md marks '
          'nothing in it as breaking',
        );
}

/// The run of publish.yml that the tag started.
typedef PublishRun = ({int id, String status});

/// What pub.dev has of a release, and how to finish one that stopped half way.
CheckItem releaseStateCheck({
  required Version version,
  required bool tagged,
  required Map<String, List<String>> published,
  PublishRun? publishRun,
}) {
  final there = [
    for (final MapEntry(key: package, value: versions) in published.entries)
      if (versions.contains('$version')) package,
  ];
  final lacking = published.keys.where((p) => !there.contains(p)).toList();
  if (lacking.isEmpty) {
    return CheckItem.unmet(
      'pub.dev: $version is already released, with all ${there.length} '
      'packages; the next release needs a newer version',
    );
  }
  if (!tagged) {
    return there.isEmpty
        ? CheckItem.ok('pub.dev: no package at $version yet')
        : CheckItem.warning(
            'pub.dev: already has $version of packages that no v$version tag '
            'published; the tag run will skip them',
            there,
          );
  }
  if (publishRun case (:final id, :final status) when status != 'completed') {
    return CheckItem.unmet(
      'pub.dev: run $id of publish.yml is $status, with ${there.length} of '
      '${published.length} packages there; run this again when it ends',
    );
  }
  return CheckItem.unmet(
    'pub.dev: v$version is tagged, but ${lacking.length} of '
    '${published.length} packages are not there',
    [
      lacking.join(', '),
      '',
      'publish.yml skips a package that pub.dev already has at $version, so '
          're-run only the failed\njobs of the run that the tag started. No '
          'version bump is needed:',
      ..._rerunSteps(version, publishRun),
      '',
      'A re-run uses the tagged commit again, publish.yml included. When the '
          'log shows that this commit\nis wrong, fix it on main and release '
          'the next version instead. Do not start publish.yml by hand:\nit '
          'checks out the ref you pick, not the tag.',
    ],
  );
}

List<String> _rerunSteps(Version version, PublishRun? run) {
  final id = run?.id ?? '<run id>';
  return [
    if (run == null)
      '  gh run list --workflow publish.yml --branch v$version   # the run id',
    '  gh run view $id --log-failed',
    '  gh run rerun $id --failed',
  ];
}

/// A commit that a first publish can run from, and what it holds of the
/// package.
typedef FirstPublishSource = ({
  String ref,
  String version,
  Set<String> dependencies,
  bool hasChangelogEntry,
});

/// How to publish [package], which pub.dev does not have, by hand.
///
/// [sources] are in order of preference: the first whose `terradart_*`
/// dependencies are on pub.dev at the same version is the one to use.
CheckItem firstPublishCheck({
  required String package,
  required Version version,
  required bool tagged,
  required List<FirstPublishSource> sources,
  required Map<String, List<String>> published,
  PublishRun? publishRun,
}) {
  final title =
      'First publish: pub.dev does not have $package, and the tag run cannot '
      'create a package';
  List<String> absent(FirstPublishSource source) => [
    for (final name in source.dependencies)
      if (!(published[name] ?? const []).contains(source.version)) name,
  ];
  bool isNew(String name) => published[name]?.isEmpty ?? false;

  final source = sources
      .where((s) => s.ref == 'main' || s.hasChangelogEntry)
      .where((s) => tagged || absent(s).every(isNew))
      .firstOrNull;
  if (source == null && tagged) {
    return CheckItem.unmet(title, [
      'prepare_publish.sh rejects v$version: packages/$package/CHANGELOG.md '
          'has no `## $version` there.\nAdd it on main and release the next '
          'version.',
    ]);
  }
  if (source == null) {
    return CheckItem.unmet(title, [
      'No commit on main has $package next to `terradart_*` versions that '
          'pub.dev already has, so it\ncannot go first. Push the tag once '
          'everything else here is met. The job of $package fails;\nthen run '
          'this script again for the steps.',
    ]);
  }

  final (:ref, version: at, dependencies: _, :hasChangelogEntry) = source;
  final waitsFor = absent(source);
  return CheckItem.unmet(title, [
    if (waitsFor.isNotEmpty)
      'First wait until pub.dev has $at of ${waitsFor.join(', ')}.',
    if (!hasChangelogEntry)
      'First add `## $at - YYYY-MM-DD` to packages/$package/CHANGELOG.md on '
          'main: prepare_publish.sh\nneeds it.',
    'Publish $at by hand from $ref. `dart pub publish` asks you to sign in:',
    if (ref == 'main')
      '  git switch main && git pull'
    else
      '  git switch --detach $ref',
    '  tool/prepare_publish.sh v$at $package',
    '  (cd packages/$package && dart pub publish --dry-run)',
    '      # exits 65 with one warning, that pubspec.yaml is modified in git; '
        'stop on any other',
    '  (cd packages/$package && dart pub publish)',
    '  git checkout packages/$package/pubspec.yaml',
    '  dart pub get   # deletes the lock file that publishing left',
    if (ref != 'main') '  git switch -',
    if (tagged) ...[
      'Then re-run the failed jobs of the run that the tag started. It skips '
          'the package you published:',
      ..._rerunSteps(version, publishRun),
    ],
    'Then let publish.yml publish it from now on, at '
        'https://pub.dev/packages/$package/admin:',
    '  Automated publishing > Enable publishing from GitHub Actions',
    '  repository $_repository, tag pattern v{{version}}',
  ]);
}

/// The categories in which a pana report grants less than full marks.
List<String> panaDeductions(String output) => [
  for (final match in RegExp(
    r'^### \[[x~]\] (.*)$',
    multiLine: true,
  ).allMatches(output))
    match[1]!,
];

/// What `dart pub publish --dry-run` objects to, or the end of its output
/// when it stopped before the validation.
String dryRunFindings(String output) {
  final start = output.indexOf('Package validation found');
  if (start < 0) {
    final lines = output.trimRight().split('\n');
    return lines.skip(lines.length > 15 ? lines.length - 15 : 0).join('\n');
  }
  final end = output.indexOf('The server may enforce', start);
  return output.substring(start, end < 0 ? null : end).trimRight();
}

String _short(String sha) => sha.length > 9 ? sha.substring(0, 9) : sha;

Future<void> main(List<String> args) async {
  final parser = ArgParser()
    ..addFlag(
      'fast',
      negatable: false,
      help:
          'Skip the publish dry-runs and pana, which take most of the time. '
          'They count as not met.',
    )
    ..addFlag('help', abbr: 'h', negatable: false);
  const usage = 'usage: dart tool/release_preflight.dart <version> [--fast]';
  final Version version;
  final bool fast;
  try {
    final parsed = parser.parse(args);
    if (parsed.flag('help')) {
      print('$usage\n\n${parser.usage}');
      return;
    }
    if (parsed.rest case [final only]) {
      version = Version.parse(only);
      fast = parsed.flag('fast');
    } else {
      throw const FormatException('expected one version, such as 0.40.0');
    }
  } on FormatException catch (e) {
    stderr.writeln('${e.message}\n$usage\n\n${parser.usage}');
    exit(64);
  }

  final items = <CheckItem>[];
  try {
    await for (final item in _preflight(version, fast: fast)) {
      items.add(item);
      print(item);
    }
  } on Exception catch (e) {
    stderr.writeln('release_preflight: stopped before the last check: $e');
    exit(1);
  }
  int count(Verdict verdict) =>
      items.where((item) => item.verdict == verdict).length;
  final unmet = count(Verdict.unmet);
  final warnings = switch (count(Verdict.warning)) {
    0 => '',
    final n => ', $n warning${n == 1 ? '' : 's'}',
  };
  if (unmet > 0) {
    print('\n$unmet not met$warnings.');
    exit(1);
  }
  final head = await _output('git', ['rev-parse', 'HEAD']);
  print(
    '\nEverything is met$warnings. This script does not tag; to release:\n'
    '  git tag v$version $head\n'
    '  git push origin v$version',
  );
}

Stream<CheckItem> _preflight(Version version, {required bool fast}) async* {
  final tag = 'v$version';
  final packages = packagesPublishedBy(
    File(publishWorkflowPath).readAsStringSync(),
  );
  final released = [
    for (final line in (await _output('git', [
      ...['ls-remote', '--tags', '--refs', 'origin', 'v*'],
    ])).split('\n'))
      if (RegExp(r'refs/tags/v(\d+\.\d+\.\d+\S*)$').firstMatch(line)
          case final match?)
        Version.parse(match[1]!),
  ];
  final tagged = released.contains(version);
  if (released.where((v) => v > version).toList()..sort() case [..., final v]) {
    yield CheckItem.unmet('Version: v$v is out, so $version is too old');
    return;
  }
  final previous =
      (released.where((v) => v < version && !v.isPreRelease).toList()..sort())
          .last;
  final needed = 'refs/tags/${tagged ? tag : 'v$previous'}';
  await _output('git', [
    ...['fetch', '--quiet', 'origin', 'main', '$needed:$needed'],
  ]);
  yield tagged
      ? CheckItem.unmet('Version: $tag is already pushed')
      : CheckItem.ok('Version: $version is newer than v$previous');

  final published = await publishedVersions(packages);
  final run = tagged ? await _publishRun(tag) : null;
  for (final package in packages) {
    if (published[package]!.isNotEmpty) continue;
    yield firstPublishCheck(
      package: package,
      version: version,
      tagged: tagged,
      sources: await _firstPublishSources(package, version, tagged: tagged),
      published: published,
      publishRun: run,
    );
  }
  yield releaseStateCheck(
    version: version,
    tagged: tagged,
    published: published,
    publishRun: run,
  );
  if (tagged) return;

  final head = await _output('git', ['rev-parse', 'HEAD']);
  final main = await _output('git', ['rev-parse', 'origin/main']);
  yield checkoutCheck(
    status: await _output('git', ['status', '--porcelain']),
    head: head,
    main: main,
  );
  yield* _attempt('CI', () => _ciChecks(main));
  yield* _attempt('Ledgers', () => _ledgerChecks(version, 'v$previous'));

  final changelog = File('CHANGELOG.md').readAsStringSync();
  String read(String package, String file) =>
      File('packages/$package/$file').readAsStringSync();
  final versions = versionsCheck(version, {
    for (final package in packages) package: read(package, 'pubspec.yaml'),
  });
  yield versions;
  yield changelogCheck(version, changelog, {
    for (final package in packages) package: read(package, 'CHANGELOG.md'),
  });
  yield migratingCheck(
    version: version,
    previous: previous,
    migrating: File(migratingPath).readAsStringSync(),
    changelog: changelog,
  );

  const publishChecks = 'Publish dry-run and pana';
  if (fast) {
    yield const CheckItem.unmet('$publishChecks: not run (--fast)');
  } else if (versions.verdict != Verdict.ok) {
    yield CheckItem.unmet(
      '$publishChecks: not run, because the packages are not at $version',
    );
  } else {
    yield* _publishChecks(version, packages, head);
  }
}

Stream<CheckItem> _attempt(
  String subject,
  Future<List<CheckItem>> Function() check,
) async* {
  try {
    yield* Stream.fromIterable(await check());
  } on Exception catch (e) {
    yield CheckItem.unmet('$subject: could not be checked', ['$e']);
  }
}

Future<List<CheckItem>> _ciChecks(String sha) async {
  final runs = [
    for (final run in await _ghList([
      ...['run', 'list', '--commit', sha, '--branch', 'main'],
      ...['--event', 'push', '--limit', '50'],
      ...['--json', 'workflowName,databaseId,status,conclusion,url'],
    ]))
      (
        workflow: run['workflowName'] as String,
        id: run['databaseId'] as int,
        status: run['status'] as String,
        conclusion: run['conclusion'] as String,
        url: run['url'] as String,
      ),
  ];
  final ci = runs.where((run) => run.workflow == ciWorkflow).firstOrNull;
  return ciChecks(sha, runs, [
    if (ci != null)
      for (final job in await _ghList([
        ...['run', 'view', '${ci.id}', '--json', 'jobs', '--jq', '.jobs'],
      ]))
        (
          name: job['name'] as String,
          status: job['status'] as String,
          conclusion: job['conclusion'] as String,
        ),
  ]);
}

Future<List<CheckItem>> _ledgerChecks(Version version, String since) async {
  final report = ReleaseLedgerReport.from(
    since: since,
    sealedNameDebt: File(sealedNameDebtPath).readAsStringSync(),
    exampleDebt: File(exampleDebtPath).readAsStringSync(),
    curationBacklog: File(curationBacklogPath).readAsStringSync(),
    previousExampleDebt: showAt(since, exampleDebtPath),
    previousCurationBacklog: showAt(since, curationBacklogPath),
  );
  final needsPr = report.newAwaiting.isNotEmpty || report.newBacklog.isNotEmpty;
  final bump = needsPr ? await _bumpCommit(version, 'HEAD') : null;
  final pulls = bump == null
      ? const <Map<String, Object?>>[]
      : await _ghList(['api', 'repos/{owner}/{repo}/commits/$bump/pulls']);
  return ledgerChecks(
    report,
    releasePr: pulls.isEmpty
        ? null
        : pulls.map((pull) => pull['body'] ?? '').join('\n'),
  );
}

Future<String?> _bumpCommit(Version version, String from) async {
  final commit = await _output('git', [
    ...['log', '-1', '--format=%H', '-S', 'version: $version', from, '--'],
    'packages/terradart_core/pubspec.yaml',
  ]);
  return commit.isEmpty ? null : commit;
}

Future<PublishRun?> _publishRun(String tag) async {
  final runs = await _ghList([
    ...['run', 'list', '--workflow', p.basename(publishWorkflowPath)],
    ...['--branch', tag, '--event', 'push', '--limit', '1'],
    ...['--json', 'databaseId,status'],
  ]);
  return switch (runs) {
    [final run, ...] => (
      id: run['databaseId'] as int,
      status: run['status'] as String,
    ),
    _ => null,
  };
}

Future<List<FirstPublishSource>> _firstPublishSources(
  String package,
  Version version, {
  required bool tagged,
}) async {
  final bump = tagged ? null : await _bumpCommit(version, 'origin/main');
  final refs = [
    if (tagged) 'v$version' else 'main',
    if (bump != null) await _output('git', ['rev-parse', '--short', '$bump~1']),
  ];
  final sources = <FirstPublishSource>[];
  for (final ref in refs) {
    final commit = ref == 'main' ? 'origin/main' : ref;
    final source = showAt(commit, 'packages/$package/pubspec.yaml');
    if (source == null) continue;
    final pubspec = loadYaml(source) as YamlMap;
    final at = '${pubspec['version']}';
    final changelog = showAt(commit, 'packages/$package/CHANGELOG.md') ?? '';
    sources.add((
      ref: ref,
      version: at,
      dependencies: _workspaceDependencies(pubspec).keys.toSet(),
      hasChangelogEntry: RegExp(
        '^## ${RegExp.escape(at)}( |\$)',
        multiLine: true,
      ).hasMatch(changelog),
    ));
  }
  return sources;
}

/// Runs what pub.dev will do with each package at [head], in a clone, so that
/// the checkout stays as it is. `prepare_publish.sh` is committed there, so
/// the dry-run has no warning to expect.
Stream<CheckItem> _publishChecks(
  Version version,
  List<String> packages,
  String head,
) async* {
  // Resolved, because the temporary directory of macOS is behind a symlink,
  // and pub compares its paths with the ones git reports.
  final work = Directory(
    Directory.systemTemp.resolveSymbolicLinksSync(),
  ).createTempSync('terradart_preflight_');
  final repo = Directory(p.join(work.path, 'repo'));
  final cache = Directory(p.join(work.path, 'pub-cache'));
  WorkspacePubServer? server;
  try {
    await _output('git', ['clone', '--quiet', '.', repo.path]);
    await _output('git', ['checkout', '--quiet', '--detach', head], repo: repo);
    final findings = {for (final package in packages) package: <String>[]};
    for (final package in packages) {
      final prepared = await Process.run('tool/prepare_publish.sh', [
        'v$version',
        package,
      ], workingDirectory: repo.path);
      if (prepared.exitCode != 0) {
        final error = '${prepared.stdout}'.replaceFirst('::error::', '').trim();
        findings[package]!.add('prepare_publish.sh: $error');
      }
    }
    await _output('git', [
      ...['-c', 'user.name=release_preflight', '-c', 'user.email=none'],
      ...['-c', 'commit.gpgsign=false', '-c', 'core.hooksPath=/dev/null'],
      ...['commit', '--quiet', '--all', '--allow-empty'],
      ...['--message', 'Prepare publishing'],
    ], repo: repo);

    server = await WorkspacePubServer.start(
      repo: repo.path,
      packages: packages.toSet(),
    );
    final dart = Platform.resolvedExecutable;
    final pubCache = {'PUB_CACHE': cache.path};
    final activated = await Process.run(dart, const [
      ...['pub', 'global', 'activate', 'pana'],
    ], environment: pubCache);
    if (activated.exitCode != 0) {
      throw ProcessException(dart, const [
        ...['pub', 'global', 'activate', 'pana'],
      ], '${activated.stderr}');
    }

    for (final (i, package) in packages.indexed) {
      stderr.writeln('[${i + 1}/${packages.length}] $package ...');
      Future<ProcessResult> pub(List<String> args) => Process.run(
        dart,
        ['pub', ...args],
        workingDirectory: p.join(repo.path, 'packages', package),
        environment: {...pubCache, 'PUB_HOSTED_URL': '${server!.url}'},
        stdoutEncoding: utf8,
        stderrEncoding: utf8,
      );
      if (findings[package]!.isEmpty) {
        final dryRun = await pub(const ['publish', '--dry-run']);
        if (dryRun.exitCode != 0) {
          findings[package]!.add(
            'dart pub publish --dry-run exits ${dryRun.exitCode}:\n'
            '${dryRunFindings('${dryRun.stdout}${dryRun.stderr}')}',
          );
        }
      }
      final pana = await pub([
        ...['global', 'run', 'pana', '--exit-code-threshold', '0'],
        ...['--hosted-url', '${server.url}'],
      ]);
      if (pana.exitCode != 0) {
        final report = File(p.join(work.path, 'pana-$package.txt'))
          ..writeAsStringSync('${pana.stdout}${pana.stderr}');
        findings[package]!.add(
          [
            'pana does not grant full marks (${report.path}):',
            ...panaDeductions('${pana.stdout}'),
          ].join('\n'),
        );
      }
      yield findings[package]!.isEmpty
          ? CheckItem.ok('$package: clean publish dry-run, full pana marks')
          : CheckItem.unmet('$package: not ready to publish', [
              ...findings[package]!,
            ]);
    }
  } finally {
    await server?.close();
    for (final directory in [repo, cache]) {
      if (directory.existsSync()) directory.deleteSync(recursive: true);
    }
    if (work.listSync().isEmpty) work.deleteSync();
  }
}

Future<List<Map<String, Object?>>> _ghList(List<String> args) async =>
    (jsonDecode(await _output('gh', args)) as List<Object?>).cast();

Future<String> _output(
  String executable,
  List<String> args, {
  Directory? repo,
}) async {
  final result = await Process.run(
    executable,
    args,
    workingDirectory: repo?.path,
    stdoutEncoding: utf8,
    stderrEncoding: utf8,
  );
  if (result.exitCode != 0) {
    throw ProcessException(
      executable,
      args,
      '${result.stderr}'.trim(),
      result.exitCode,
    );
  }
  return (result.stdout as String).trimRight();
}
