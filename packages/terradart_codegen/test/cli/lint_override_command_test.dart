import 'dart:io';
import 'dart:isolate';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/cli/lint_override_command.dart';
import 'package:test/test.dart';

void main() {
  late Directory snapshotDir;
  late String snapshotPath;
  late String packageConfigPath;

  setUpAll(() async {
    packageConfigPath = (await Isolate.packageConfig)!.toFilePath();
    snapshotDir = Directory.systemTemp.createTempSync('a5lint_dill_');
    snapshotPath = p.join(snapshotDir.path, 'terradart.dill');
    final compile = Process.runSync(Platform.resolvedExecutable, [
      'compile',
      'kernel',
      'bin/terradart.dart',
      '-o',
      snapshotPath,
    ], workingDirectory: Directory.current.path);
    expect(
      compile.exitCode,
      0,
      reason: 'stdout:\n${compile.stdout}\nstderr:\n${compile.stderr}',
    );
  });

  tearDownAll(() {
    if (snapshotDir.existsSync()) snapshotDir.deleteSync(recursive: true);
  });

  ProcessResult runCli(List<String> args) => Process.runSync(
    Platform.resolvedExecutable,
    ['--packages=$packageConfigPath', snapshotPath, ...args],
    workingDirectory: Directory.current.path,
  );

  test('lint-override exits 0 on the clean committed registry', () {
    final result = runCli([
      'lint-override',
      '--generated',
      '../terradart_google/lib/src',
    ]);
    expect(
      result.exitCode,
      0,
      reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
    );
    expect(result.stdout, contains('lint-override:'));
  });

  test('lint-override is a registered subcommand in --help', () {
    final result = runCli(['--help']);
    expect('${result.stdout}${result.stderr}', contains('lint-override'));
  });

  test('lint-override exits 65 and lists violations on a dead config', () {
    final dir = Directory.systemTemp.createTempSync('a5lint');
    addTearDown(() => dir.deleteSync(recursive: true));
    File('${dir.path}/google_bad.yaml').writeAsStringSync(
      'outputDir: x\ncuratedDoc: |-\n  /// dead (deriveClassDoc is off)\n',
    );
    final result = runCli(['lint-override', '--dir', dir.path]);
    expect(
      result.exitCode,
      65,
      reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
    );
    expect(result.stderr, contains('curated-doc-without-derive-class-doc'));
  });

  test('lint-override exits 65 with a clean message on a missing --dir', () {
    final missing = '${Directory.systemTemp.path}/a5-does-not-exist-xyz';
    final result = runCli(['lint-override', '--dir', missing]);
    expect(
      result.exitCode,
      65,
      reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
    );
    expect(result.stderr, contains('terradart lint-override:'));
  });

  test('lint-override exits 65 on an underivable migration shape', () {
    final dir = Directory.systemTemp.createTempSync('a5lint_migrate');
    addTearDown(() => dir.deleteSync(recursive: true));
    File('${dir.path}/google_bad.yaml').writeAsStringSync('''
outputDir: x
prelude: |
  class Fanout {
    const Fanout({required this.protocol, this.additionalRules});
    final TfArg<String> protocol;
    final List<Fanout>? additionalRules;
    List<Map<String, Object?>> encode() => [
      {'protocol': protocol.toTfJson()},
      ...?additionalRules?.map((r) => r.encode().single),
    ];
  }
''');
    final result = runCli(['lint-override', '--dir', dir.path]);
    expect(
      result.exitCode,
      65,
      reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
    );
    expect(result.stderr, contains('migrate-shape-underivable'));
    expect(result.stderr, contains('`Fanout`'));
  });

  test('migrate ledger resolves beside the exactly-one ledger', () {
    const root =
        '/repo/packages/terradart_codegen/lib/src/codegen/'
        'wrapper_overrides/yaml';
    expect(
      migrateManifestDebtPathForOverrideRoot(root),
      '/repo/tool/migrate_manifest_debt.yaml',
    );
    expect(
      exactlyOneLintDebtPathForOverrideRoot(root),
      '/repo/tool/exactly_one_lint_debt.yaml',
    );
    expect(
      curationBacklogPathForOverrideRoot(root),
      '/repo/tool/curation_backlog.yaml',
    );
  });

  test('a lane directory resolves the same shared ledgers', () {
    const lane =
        '/repo/packages/terradart_codegen/lib/src/codegen/'
        'wrapper_overrides/cloudflare/yaml';
    expect(lintDebtToolDirForOverrideRoot(lane), '/repo/tool');
    expect(
      migrateManifestDebtPathForOverrideRoot(lane),
      '/repo/tool/migrate_manifest_debt.yaml',
    );
  });

  test('an override dir outside wrapper_overrides reads no ledger', () {
    expect(lintDebtToolDirForOverrideRoot('/tmp/overrides/yaml'), isNull);
    expect(exactlyOneLintDebtPathForOverrideRoot('/tmp/overrides'), isNull);
  });

  test(
    'laneLedgerEntries keeps only the entries naming the lane overrides',
    () {
      expect(
        laneLedgerEntries(
          {'aws_thing': 'a', 'google_other': 'b'},
          ['aws_thing', 'aws_else'],
        ),
        {'aws_thing': 'a'},
      );
    },
  );

  group('a lane reads the shared ledgers', () {
    late Directory repo;
    late String laneDir;

    setUp(() {
      repo = Directory.systemTemp.createTempSync('lint_lane_ledger');
      laneDir =
          '${repo.path}/packages/terradart_codegen/lib/src/codegen/'
          'wrapper_overrides/aws/yaml';
      Directory(laneDir).createSync(recursive: true);
      File('$laneDir/aws_thing.yaml').writeAsStringSync('outputDir: x\n');
      Directory('${repo.path}/tool').createSync();
    });
    tearDown(() => repo.deleteSync(recursive: true));

    ProcessResult lint() => runCli(['lint-override', '--dir', laneDir]);

    test('a planted migrate_manifest_debt.yaml entry for a clean lane '
        'override is stale', () {
      File(
        '${repo.path}/tool/migrate_manifest_debt.yaml',
      ).writeAsStringSync('aws_thing: planted\n');
      final result = lint();
      expect(
        result.exitCode,
        65,
        reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
      );
      expect(
        result.stderr,
        contains('stale tool/migrate_manifest_debt.yaml entries'),
      );
      expect(
        result.stderr,
        contains(
          'aws_thing (override no longer violates migrate-shape-underivable)',
        ),
      );
    });

    test('any exactly_one_lint_debt.yaml entry fails', () {
      File(
        '${repo.path}/tool/exactly_one_lint_debt.yaml',
      ).writeAsStringSync('aws_thing: a reasoned line put back\n');
      final result = lint();
      expect(
        result.exitCode,
        65,
        reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
      );
      expect(
        result.stderr,
        contains('tool/exactly_one_lint_debt.yaml must stay empty'),
      );
      expect(result.stderr, contains('  aws_thing (seal it with'));
    });

    test('entries naming another lane are left to wrap_lanes', () {
      for (final ledger in lintDebtLedgerFileNames) {
        File(
          '${repo.path}/tool/$ledger',
        ).writeAsStringSync('google_elsewhere: owned by another lane\n');
      }
      final result = lint();
      expect(
        result.exitCode,
        0,
        reason: 'stdout:\n${result.stdout}\nstderr:\n${result.stderr}',
      );
      expect(result.stdout, contains('lint-override: 1 overrides clean.'));
    });

    test(
      'leftover TODO(wrap-init) fails unless listed in curation_backlog.yaml',
      () {
        File('$laneDir/aws_thing.yaml').writeAsStringSync(
          '# Auto-generated by `terradart wrap-init` on 2026-08-19.\n'
          '# Review every TODO before committing.\n'
          'outputDir: x\n'
          '# TODO(wrap-init): polish this override\n',
        );
        final rejected = lint();
        expect(
          rejected.exitCode,
          65,
          reason: 'stdout:\n${rejected.stdout}\nstderr:\n${rejected.stderr}',
        );
        expect(
          rejected.stderr,
          contains('aws_thing: [leftover-wrap-init-todo]'),
        );

        File('${repo.path}/tool/curation_backlog.yaml').writeAsStringSync('''
entries:
  - resource: aws_thing
    detected_at: 2026-12-10
    provider_version: 6.75.0
''');
        final allowed = lint();
        expect(
          allowed.exitCode,
          0,
          reason: 'stdout:\n${allowed.stdout}\nstderr:\n${allowed.stderr}',
        );
      },
    );

    test('backlog matching distinguishes resource and data_source kinds', () {
      File('$laneDir/data_aws_thing.yaml').writeAsStringSync(
        'kind: data_source\n'
        'outputDir: data\n'
        '# TODO(wrap-init): review data source\n',
      );
      File('${repo.path}/tool/curation_backlog.yaml').writeAsStringSync('''
entries:
  - resource: aws_thing
    detected_at: 2026-12-10
    provider_version: 6.75.0
''');
      final rejected = lint();
      expect(
        rejected.exitCode,
        65,
        reason: 'stdout:\n${rejected.stdout}\nstderr:\n${rejected.stderr}',
      );
      expect(
        rejected.stderr,
        contains('data.aws_thing: [leftover-wrap-init-todo]'),
      );

      File('${repo.path}/tool/curation_backlog.yaml').writeAsStringSync('''
entries:
  - resource: aws_thing
    detected_at: 2026-12-10
    provider_version: 6.75.0
  - data_source: aws_thing
    detected_at: 2026-12-10
    provider_version: 6.75.0
''');
      final allowed = lint();
      expect(
        allowed.exitCode,
        0,
        reason: 'stdout:\n${allowed.stdout}\nstderr:\n${allowed.stderr}',
      );
    });
  });

  test(
    'loadLintDebtLedger parses name: reason lines and rejects bare names',
    () {
      final dir = Directory.systemTemp.createTempSync('a5lint_ledger');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = File('${dir.path}/migrate_manifest_debt.yaml')
        ..writeAsStringSync(
          '# comment\n\ngoogle_a: reason a\ngoogle_b:   reason b  \n',
        );
      expect(loadLintDebtLedger(file.path), {
        'google_a': 'reason a',
        'google_b': 'reason b',
      });
      expect(loadLintDebtLedger('${dir.path}/missing.yaml'), isEmpty);
      file.writeAsStringSync('google_c:\n');
      expect(
        () => loadLintDebtLedger(file.path),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            contains(
              'tool/migrate_manifest_debt.yaml: google_c needs a reason',
            ),
          ),
        ),
      );
    },
  );
}
