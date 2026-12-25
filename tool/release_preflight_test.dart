import 'dart:io';

import 'package:pub_semver/pub_semver.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'release_ledger_check.dart' show ReleaseLedgerReport;
import 'release_preflight.dart';

final _version = Version.parse('0.40.0');
final _previous = Version.parse('0.39.0');

void main() {
  group('checkoutCheck', () {
    test('passes on a clean origin/main', () {
      final item = checkoutCheck(status: '', head: 'abc', main: 'abc');
      expect(item.verdict, Verdict.ok);
    });

    test('names both a wrong commit and the uncommitted files', () {
      final item = checkoutCheck(
        status: ' M CHANGELOG.md',
        head: 'abc',
        main: 'def',
      );
      expect(item.verdict, Verdict.unmet);
      expect(item.toString(), contains('HEAD is abc, but origin/main is def'));
      expect(item.toString(), contains('M CHANGELOG.md'));
    });
  });

  group('ciChecks', () {
    const green = (name: ciGateJob, status: 'completed', conclusion: 'success');
    CiRun run(String workflow, {String conclusion = 'success', int id = 1}) => (
      workflow: workflow,
      id: id,
      status: 'completed',
      conclusion: conclusion,
      url: 'https://example.com/$id',
    );
    CiJob macOs(String status, String conclusion) =>
        (name: macOsJob, status: status, conclusion: conclusion);
    List<Verdict> verdicts(List<CheckItem> items) => [
      for (final item in items) item.verdict,
    ];

    test('a green gate and a green macOS job pass', () {
      final items = ciChecks(
        'abc',
        [run(ciWorkflow)],
        [green, macOs('completed', 'success')],
      );
      expect(verdicts(items), [Verdict.ok]);
    });

    test('a macOS job that got no runner is a warning', () {
      for (final job in [
        macOs('completed', 'cancelled'),
        macOs('queued', ''),
      ]) {
        final items = ciChecks(
          'abc',
          // GitHub reports the whole run as cancelled when one job is.
          [run(ciWorkflow, conclusion: 'cancelled')],
          [green, job],
        );
        expect(verdicts(items), [Verdict.ok, Verdict.warning]);
        expect(items.last.text, contains('nothing tested the CLI on macOS'));
      }
    });

    test('a macOS job that ran and failed is not met', () {
      final items = ciChecks(
        'abc',
        [run(ciWorkflow, conclusion: 'failure')],
        [green, macOs('completed', 'failure')],
      );
      expect(verdicts(items), [Verdict.ok, Verdict.unmet]);
    });

    test('a red gate names the jobs that failed', () {
      final items = ciChecks(
        'abc',
        [run(ciWorkflow, conclusion: 'failure')],
        [
          (name: ciGateJob, status: 'completed', conclusion: 'failure'),
          (name: 'tool tests', status: 'completed', conclusion: 'failure'),
          (name: 'override lint', status: 'completed', conclusion: 'success'),
          macOs('completed', 'success'),
        ],
      );
      expect(verdicts(items), [Verdict.unmet]);
      expect(items.single.details, contains('tool tests: failure'));
      expect(items.single.toString(), isNot(contains('override lint')));
    });

    test('a gate that has not finished is not met', () {
      final items = ciChecks(
        'abc',
        [run(ciWorkflow)],
        [
          (name: 'tool tests', status: 'in_progress', conclusion: ''),
          macOs('completed', 'success'),
        ],
      );
      expect(items.single.text, contains('`$ciGateJob` is missing'));
      expect(items.single.details, contains('tool tests: in_progress'));
    });

    test('a commit with no CI run is not met', () {
      expect(verdicts(ciChecks('abc', [run('Website')], const [])), [
        Verdict.unmet,
      ]);
    });

    test('only the newest run of another workflow counts', () {
      final jobs = [green, macOs('completed', 'success')];
      final old = run('Website', conclusion: 'failure', id: 2);
      final fixed = run('Website', id: 3);
      expect(verdicts(ciChecks('abc', [run(ciWorkflow), fixed, old], jobs)), [
        Verdict.ok,
      ]);
      final items = ciChecks('abc', [run(ciWorkflow), old, fixed], jobs);
      expect(items.last.text, contains('the Website workflow is failure'));
    });

    test('ci.yml has the names the check reads', () {
      final workflow =
          loadYaml(File('.github/workflows/ci.yml').readAsStringSync())
              as YamlMap;
      expect(workflow['name'], ciWorkflow);
      expect([
        for (final job in (workflow['jobs'] as YamlMap).values)
          (job as YamlMap)['name'],
      ], containsAll([ciGateJob, macOsJob]));
    });
  });

  group('ledgerChecks', () {
    ReleaseLedgerReport report({String sealed = ''}) =>
        ReleaseLedgerReport.from(
          since: 'v0.39.0',
          sealedNameDebt: sealed,
          exampleDebt:
              'OldThing: "awaiting-example: x"\n'
              'NewThing: "awaiting-example: x"\n',
          curationBacklog:
              '- resource: aws_new_thing\n'
              '- data_source: aws_new_thing\n',
          previousExampleDebt: 'OldThing: "awaiting-example: x"\n',
          previousCurationBacklog: '',
        );

    test('a new entry needs the release PR to name it', () {
      final without = ledgerChecks(report()).last;
      expect(without.verdict, Verdict.unmet);
      expect(
        without.text,
        contains('3 new since v0.39.0 and not in a release PR'),
      );
      expect(without.details, [
        'NewThing',
        'resource: aws_new_thing',
        'data_source: aws_new_thing',
      ]);

      final half = ledgerChecks(
        report(),
        releasePr:
            '- NewThing: awaiting-example\n'
            '- resource: aws_new_thing_policy (6.1.0)\n'
            '- data_source: aws_new_thing (6.1.0)\n',
      ).last;
      expect(half.details, ['resource: aws_new_thing']);

      final all = ledgerChecks(
        report(),
        releasePr:
            '- NewThing: awaiting-example\n'
            '- resource: aws_new_thing (6.1.0)\n'
            '- data_source: aws_new_thing (6.1.0)\n',
      ).last;
      expect(all.verdict, Verdict.ok);
    });

    test('a temporary `Or` name is not met', () {
      final item = ledgerChecks(
        report(sealed: 'aws_x:\n  "a, b": "awaiting-name: AOrB"\n'),
      ).first;
      expect(item.verdict, Verdict.unmet);
      expect(item.details.single, contains('aws_x'));
    });
  });

  group('versionsCheck', () {
    String pubspec(String version, {String? core}) =>
        'version: $version\n'
        'dependencies:\n'
        '  path: ^1.9.0\n'
        '${core == null ? '' : '  terradart_core: $core\n'}';

    test('passes when each package and caret is at the version', () {
      final item = versionsCheck(_version, {
        'terradart_core': pubspec('0.40.0'),
        'terradart_time': pubspec('0.40.0', core: '^0.40.0'),
      });
      expect(item.verdict, Verdict.ok);
    });

    test('names a package that was not bumped and a stale caret', () {
      final item = versionsCheck(_version, {
        'terradart_core': pubspec('0.39.0'),
        'terradart_time': pubspec('0.40.0', core: '^0.39.0'),
      });
      expect(item.verdict, Verdict.unmet);
      expect(item.details, [
        'At 0.39.0: terradart_core',
        'terradart_time depends on terradart_core ^0.39.0',
      ]);
    });
  });

  group('changelogCheck', () {
    test('needs a dated entry in the root and in each package', () {
      const root = '# Changelog\n\n## [0.40.0] - 2026-12-25\n';
      const package = '# Changelog\n\n## 0.40.0 - 2026-12-25\n';
      expect(
        changelogCheck(_version, root, {'terradart_core': package}).verdict,
        Verdict.ok,
      );
      final item = changelogCheck(_version, '## [0.40.0]\n', {
        'terradart_core': package,
        'terradart_time': '## 0.40.0\n',
        'terradart_cli': '## 0.40.0-dev - 2026-12-25\n',
      });
      expect(item.verdict, Verdict.unmet);
      expect(item.details.first, startsWith('CHANGELOG.md has no'));
      expect(item.details.last, endsWith('terradart_time, terradart_cli'));
    });
  });

  group('migratingCheck', () {
    CheckItem check(String heading, {String entry = '- Fix.'}) =>
        migratingCheck(
          version: _version,
          previous: _previous,
          migrating: '# Migrating terradart\n\n$heading\n',
          changelog:
              '# Changelog\n\n## [0.40.0] - 2026-12-25\n\n$entry\n\n'
              '## [0.39.0] - 2026-12-24\n\n- **Breaking: old**\n',
        );

    test('a section left as Unreleased is not met', () {
      final item = check('## Unreleased');
      expect(item.verdict, Verdict.unmet);
      expect(item.text, contains('`## 0.39.x → 0.40.0`'));
    });

    test('the renamed section must start from the previous series', () {
      expect(check('## 0.39.x → 0.40.0').verdict, Verdict.ok);
      expect(check('## 0.38.x → 0.40.0').verdict, Verdict.unmet);
    });

    test('a breaking release needs a section', () {
      expect(check('## 0.38.x → 0.39.0').verdict, Verdict.ok);
      expect(
        check('## 0.38.x → 0.39.0', entry: '- **Breaking: x**').verdict,
        Verdict.unmet,
      );
    });

    test('without a CHANGELOG entry nothing says whether it is breaking', () {
      final item = migratingCheck(
        version: _version,
        previous: _previous,
        migrating: '## 0.38.x → 0.39.0\n',
        changelog: '## [0.39.0] - 2026-12-24\n',
      );
      expect(item.verdict, Verdict.unmet);
    });
  });

  group('releaseStateCheck', () {
    CheckItem check(
      Map<String, List<String>> published, {
      required bool tagged,
      PublishRun? run,
    }) => releaseStateCheck(
      version: _version,
      tagged: tagged,
      published: published,
      publishRun: run,
    );

    test('passes before the tag', () {
      final item = check({
        'terradart_core': ['0.39.0'],
      }, tagged: false);
      expect(item.verdict, Verdict.ok);
    });

    test('a half-published release re-runs the failed jobs, with no bump', () {
      final item = check(
        {
          'terradart_core': ['0.39.0', '0.40.0'],
          'terradart_google': ['0.39.0'],
          'terradart_cli': ['0.39.0'],
        },
        tagged: true,
        run: (id: 42, status: 'completed'),
      );
      expect(item.verdict, Verdict.unmet);
      expect(item.text, contains('2 of 3 packages are not there'));
      expect(item.details, contains('terradart_google, terradart_cli'));
      expect(item.details, contains('  gh run rerun 42 --failed'));
      expect(item.toString(), contains('No version bump is needed'));
    });

    test('without the run id it says how to find it', () {
      final item = check({'terradart_core': const []}, tagged: true);
      expect(
        item.toString(),
        contains('gh run list --workflow publish.yml --branch v0.40.0'),
      );
    });

    test('a run that has not ended needs no re-run', () {
      final item = check(
        {
          'terradart_core': ['0.40.0'],
          'terradart_cli': const [],
        },
        tagged: true,
        run: (id: 42, status: 'in_progress'),
      );
      expect(item.verdict, Verdict.unmet);
      expect(item.text, contains('in_progress, with 1 of 2 packages there'));
      expect(item.toString(), isNot(contains('rerun')));
    });

    test('a complete release is not one to tag', () {
      final item = check({
        'terradart_core': ['0.40.0'],
      }, tagged: true);
      expect(item.verdict, Verdict.unmet);
      expect(item.text, contains('already released'));
    });
  });

  group('firstPublishCheck', () {
    FirstPublishSource source(
      String ref,
      String version, {
      Set<String> dependencies = const {'terradart_core'},
      bool hasChangelogEntry = true,
    }) => (
      ref: ref,
      version: version,
      dependencies: dependencies,
      hasChangelogEntry: hasChangelogEntry,
    );
    CheckItem check(
      List<FirstPublishSource> sources, {
      bool tagged = false,
      List<String> core = const ['0.39.0'],
    }) => firstPublishCheck(
      package: 'terradart_new',
      version: _version,
      tagged: tagged,
      sources: sources,
      published: {
        'terradart_core': core,
        'terradart_new': const [],
        'terradart_newer': const [],
      },
      publishRun: tagged ? (id: 42, status: 'completed') : null,
    );

    test('before the bump it publishes main at the current version', () {
      final item = check([source('main', '0.39.0')]);
      expect(item.verdict, Verdict.unmet);
      expect(item.details, [
        'Publish 0.39.0 by hand from main. `dart pub publish` asks you to '
            'sign in:',
        '  git switch main && git pull',
        '  tool/prepare_publish.sh v0.39.0 terradart_new',
        '  (cd packages/terradart_new && dart pub publish --dry-run)',
        '      # exits 65 with one warning, that pubspec.yaml is modified in '
            'git; stop on any other',
        '  (cd packages/terradart_new && dart pub publish)',
        '  git checkout packages/terradart_new/pubspec.yaml',
        '  dart pub get   # deletes the lock file that publishing left',
        'Then let publish.yml publish it from now on, at '
            'https://pub.dev/packages/terradart_new/admin:',
        '  Automated publishing > Enable publishing from GitHub Actions',
        '  repository nozomi-koborinai/terradart, tag pattern v{{version}}',
      ]);
    });

    test('after the bump it goes back to the commit before it', () {
      final item = check([source('main', '0.40.0'), source('abc', '0.39.0')]);
      expect(item.details, contains('  git switch --detach abc'));
      expect(
        item.details,
        contains('  tool/prepare_publish.sh v0.39.0 terradart_new'),
      );
    });

    test('with no usable commit the tag goes first', () {
      final item = check([source('main', '0.40.0')]);
      expect(item.toString(), contains('Push the tag once everything else'));
      expect(item.toString(), isNot(contains('dart pub publish')));
    });

    test('after the tag it publishes the tag, then re-runs the jobs', () {
      final item = check([source('v0.40.0', '0.40.0')], tagged: true);
      expect(
        item.details.first,
        'First wait until pub.dev has 0.40.0 of terradart_core.',
      );
      expect(item.details, contains('  git switch --detach v0.40.0'));
      expect(item.details, contains('  gh run rerun 42 --failed'));

      final ready = check(
        [source('v0.40.0', '0.40.0')],
        tagged: true,
        core: ['0.40.0'],
      );
      expect(ready.toString(), isNot(contains('First wait')));
    });

    test('a dependency that is new as well goes first', () {
      final item = check([
        source('main', '0.39.0', dependencies: {'terradart_newer'}),
      ]);
      expect(
        item.details.first,
        'First wait until pub.dev has 0.39.0 of terradart_newer.',
      );
      expect(item.details, contains('  git switch main && git pull'));
    });

    test('it says when prepare_publish.sh would reject the CHANGELOG', () {
      final onMain = check([
        source('main', '0.39.0', hasChangelogEntry: false),
      ]);
      expect(onMain.details.first, contains('First add `## 0.39.0 - '));

      final onTag = check([
        source('v0.40.0', '0.40.0', hasChangelogEntry: false),
      ], tagged: true);
      expect(onTag.details.single, contains('release the next version'));
    });
  });

  test('panaDeductions lists only the categories short of full marks', () {
    expect(
      panaDeductions(
        '## x Follow Dart file conventions (25 / 30)\n'
        '### [*] 5/5 points: Provide a valid `README.md`\n'
        '### [x] 0/5 points: Provide a valid `CHANGELOG.md`\n'
        '### [~] 5/10 points: Something partial\n',
      ),
      [
        '0/5 points: Provide a valid `CHANGELOG.md`',
        '5/10 points: Something partial',
      ],
    );
  });

  test('dryRunFindings keeps the findings, or the end of a failed run', () {
    expect(
      dryRunFindings(
        'Publishing x\n'
        'Package validation found the following potential issue:\n'
        '* 1 checked-in file is modified in git.\n'
        'The server may enforce additional checks.\n',
      ),
      'Package validation found the following potential issue:\n'
      '* 1 checked-in file is modified in git.',
    );
    expect(
      dryRunFindings('Resolving...\nversion solving failed.\n'),
      'Resolving...\nversion solving failed.',
    );
  });
}
