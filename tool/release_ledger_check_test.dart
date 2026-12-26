import 'dart:io';

import 'package:test/test.dart';

import 'release_ledger_check.dart';

const _debt = '''
# header
GoogleOld: awaiting-example: google_old added in hashicorp/google 8.1.0
GoogleNew: awaiting-example: google_new added in hashicorp/google 8.4.0
GoogleReasoned: provider bug — validate always fails
''';

const _backlog = '''
entries:
  - resource: google_old
    detected_at: 2026-09-01
    provider_version: 8.1.0
  - data_source: cloudflare_new
    detected_at: 2026-09-28
    provider_version: 5.26.0
''';

const _sealed = '''
google_foo:
  "a,b": "awaiting-name: sealed as aOrB"
''';

void main() {
  test('awaitingExampleLines keeps only schema-bump lines', () {
    expect(awaitingExampleLines(_debt).keys, ['GoogleOld', 'GoogleNew']);
    expect(awaitingExampleLines('# only comments\n'), isEmpty);
  });

  test('backlogEntries keys resources and data sources apart', () {
    expect(backlogEntries(_backlog), {
      'resource: google_old': '(8.1.0, detected 2026-09-01)',
      'data_source: cloudflare_new': '(5.26.0, detected 2026-09-28)',
    });
    expect(backlogEntries('entries: []\n'), isEmpty);
  });

  test('backlogEntries reads an older ledger that is not valid YAML', () {
    const broken = '''
entries:
  - resource: google_chronicle_x
    detected_at: 2026-08-01
    provider_version: 7.40.0
    note: blocked on
      (apply_smoke_skip.yaml `chronicle_quickstart: needs a real tenant`)
''';
    expect(backlogEntries(broken), {
      'resource: google_chronicle_x': '(7.40.0, detected 2026-08-01)',
    });
  });

  test('sealedNameEntries lists type and group key', () {
    expect(sealedNameEntries('{}\n'), isEmpty);
    expect(sealedNameEntries(_sealed), ['google_foo [a,b]']);
  });

  test('entries absent at the previous tag are new', () {
    final report = ReleaseLedgerReport.from(
      since: 'v0.30.0',
      sealedNameDebt: '{}\n',
      exampleDebt: _debt,
      curationBacklog: _backlog,
      previousExampleDebt:
          'GoogleOld: awaiting-example: google_old added in 8.1.0\n',
      previousCurationBacklog: '''
entries:
  - resource: google_old
    detected_at: 2026-09-01
    provider_version: 8.1.0
''',
    );
    expect(report.blocked, isFalse);
    expect(report.newAwaiting, ['GoogleNew']);
    expect(report.newBacklog, ['data_source: cloudflare_new']);
    final text = report.render();
    expect(text, contains('since v0.30.0'));
    expect(
      text,
      contains('`awaiting-example:` lines: 2 (1 new since v0.30.0)'),
    );
    expect(text, contains('entries: 2 (1 new since v0.30.0)'));
    expect(text, contains('  - GoogleNew: awaiting-example: google_new'));
    expect(text, isNot(contains('  - GoogleOld')));
  });

  test('without a previous tag every entry is new', () {
    final report = ReleaseLedgerReport.from(
      since: null,
      sealedNameDebt: '{}\n',
      exampleDebt: _debt,
      curationBacklog: _backlog,
    );
    expect(report.newAwaiting, ['GoogleOld', 'GoogleNew']);
    expect(report.newBacklog, hasLength(2));
    expect(report.render(), contains('no previous v* tag'));
  });

  test('a sealed-name entry blocks the release, backlog does not', () {
    final report = ReleaseLedgerReport.from(
      since: 'v0.30.0',
      sealedNameDebt: _sealed,
      exampleDebt: '',
      curationBacklog: 'entries: []\n',
    );
    expect(report.blocked, isTrue);
    expect(report.render(), contains('blocks the release'));
    expect(report.render(), contains('  - google_foo [a,b]'));

    final clean = ReleaseLedgerReport.from(
      since: 'v0.30.0',
      sealedNameDebt: '{}\n',
      exampleDebt: _debt,
      curationBacklog: _backlog,
    );
    expect(clean.blocked, isFalse);
  });

  test('undecided dropped inputs are reported and do not block', () {
    ReleaseLedgerReport report(String? previous) => ReleaseLedgerReport.from(
      since: 'v0.30.0',
      sealedNameDebt: '{}\n',
      exampleDebt: '',
      curationBacklog: 'entries: []\n',
      droppedInputDebt: '''
# `awaiting-decision:` in the header is no line
google_a.new: awaiting-decision: not exposed at hashicorp/google 8.4.0
google_a.old: awaiting-decision: not exposed at hashicorp/google 8.1.0
google_b.kept_out: deprecated by the provider
''',
      previousDroppedInputDebt: previous,
    );

    final next = report('google_a.old: awaiting-decision: not exposed\n');
    expect(next.blocked, isFalse);
    expect(next.newDropped, ['google_a.new']);
    expect(
      next.render(),
      contains('`awaiting-decision:` lines: 2 (1 new since v0.30.0)'),
    );
    expect(next.render(), contains('  - google_a.new: awaiting-decision:'));

    final first = report(null).render();
    expect(first, contains('lines: 2 (no ledger at v0.30.0)'));
    expect(first, isNot(contains('google_a.new')));
  });

  test('unreviewed references are reported and do not block', () {
    ReleaseLedgerReport report(String? previous) => ReleaseLedgerReport.from(
      since: 'v0.30.0',
      sealedNameDebt: '{}\n',
      exampleDebt: '',
      curationBacklog: 'entries: []\n',
      referenceDebt: '''
# records a new one as `awaiting-review:`
google:
  google_a.new: "awaiting-review: is it a google_new?"
  google_b.name: "a free value"
''',
      previousReferenceDebt: previous,
    );

    final next = report('google:\n  google_b.name: "a free value"\n');
    expect(next.blocked, isFalse);
    expect(next.newReferences, ['google_a.new']);
    expect(
      report(null).render(),
      contains('`awaiting-review:` lines: 1 (no ledger at v0.30.0)'),
    );
  });

  test('a package pub.dev has no version of blocks the release', () {
    ReleaseLedgerReport report(List<String> unpublished) =>
        ReleaseLedgerReport.from(
          since: 'v0.30.0',
          sealedNameDebt: '{}\n',
          exampleDebt: '',
          curationBacklog: 'entries: []\n',
          unpublished: unpublished,
        );

    final blocked = report(['terradart_new', 'terradart_newer']);
    expect(blocked.blocked, isTrue);
    expect(
      blocked.render(),
      contains(
        '**Not on pub.dev yet — blocks the release:** '
        'terradart_new, terradart_newer.',
      ),
    );

    expect(report([]).blocked, isFalse);
    expect(report([]).render(), isNot(contains('Not on pub.dev')));
  });

  test('publish.yml ships every workspace package', () {
    final onDisk = [
      for (final dir in Directory('packages').listSync().whereType<Directory>())
        if (File('${dir.path}/pubspec.yaml').existsSync())
          dir.uri.pathSegments.lastWhere((s) => s.isNotEmpty),
    ];
    expect(
      packagesPublishedBy(File(publishWorkflowPath).readAsStringSync()),
      unorderedEquals(onDisk),
    );
  });

  test('the committed ledgers parse', () {
    final sealed = File('tool/sealed_name_debt.yaml').readAsStringSync();
    final debt = File('tool/example_debt.yaml').readAsStringSync();
    final backlog = File('tool/curation_backlog.yaml').readAsStringSync();
    expect(() => sealedNameEntries(sealed), returnsNormally);
    expect(
      awaitingExampleLines(debt).values,
      everyElement(contains('awaiting-example:')),
    );
    expect(() => backlogEntries(backlog), returnsNormally);
  });
}
