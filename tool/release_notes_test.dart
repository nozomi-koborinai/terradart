import 'package:test/test.dart';

import 'lane_surface.dart' show CatalogEntryView;
import 'release_notes.dart';

const _wave =
    '- **`terradart_google`** — Wave 80 (Widgets): **2** curated factories — '
    '`google_widget` (sealed sizing), `google_widget_iam_member`. New `widget` '
    'service barrel. IAM is `*_iam_member` only. Catalog grows to '
    '**3 curated resource factories + 1 data source** '
    '(4 entries; 2 service barrels).';

const _noBreaking =
    'Lockstep release across the two packages. **No breaking changes** vs '
    '`0.9.0`.';

String _changelog(String intro, String changes, {String older = ''}) =>
    '''
# Changelog

## [0.10.0] - 2026-01-02

$intro

$changes
$older
## [0.9.0] - 2026-01-01

First.
''';

CatalogEntryView _entry(
  String tfType,
  String className, {
  String barrel = 'widget',
  String kind = 'resource',
}) => (tfType: tfType, className: className, barrel: barrel, kind: kind);

final _old = [
  _entry('google_topic', 'GoogleTopic', barrel: 'pubsub'),
  _entry('google_topic', 'DataGoogleTopic', barrel: 'data', kind: 'dataSource'),
];
final _new = [
  ..._old,
  _entry('google_widget', 'GoogleWidget'),
  _entry('google_widget_iam_member', 'GoogleWidgetIamMember'),
];

ReleaseNotes _build({
  String? changelog,
  String coreChangelog = '# Changelog\n',
  String migrating = '# Migrating\n',
  List<CatalogEntryView>? catalog,
  String googleVersion = '0.10.0',
  List<MergedPullRequest> pullRequests = const [
    (number: 7, title: 'Wave 80: Widgets', author: 'octocat'),
  ],
}) => buildReleaseNotes(
  ReleaseNotesInput(
    version: '0.10.0',
    previous: '0.9.0',
    changelog: changelog ?? _changelog(_noBreaking, '### Added\n\n$_wave'),
    packageChangelogs: {'terradart_core': coreChangelog},
    migrating: migrating,
    packageVersions: {
      'terradart_core': '0.10.0',
      'terradart_google': googleVersion,
    },
    catalogs: {'terradart_google': catalog ?? _new},
    previousCatalogs: {'terradart_google': _old},
    examples: {'topic_quickstart', 'widget_quickstart'},
    previousExamples: {'topic_quickstart'},
    exampleClasses: {
      'topic_quickstart': {'GoogleWidgetIamMember'},
      'widget_quickstart': {'GoogleWidget'},
    },
    pullRequests: pullRequests,
  ),
);

void main() {
  test('writes every section of a Wave release in order', () {
    final notes = _build();
    expect(notes.problems, isEmpty);
    expect(notes.body, '''
Lockstep release across `terradart_core` and `terradart_google`. **No breaking changes** vs `0.9.0`.

## Highlights

- **`terradart_google` catalog:** **3 curated resource factories + 1 data source** (**4 entries**; **2 service barrels**; was 1 + 1)
- **2 new curated factories** in `terradart_google`
- **New example:** [`widget_quickstart`](https://github.com/nozomi-koborinai/terradart/tree/v0.10.0/examples/widget_quickstart/)
- **Extended example:** [`topic_quickstart`](https://github.com/nozomi-koborinai/terradart/tree/v0.10.0/examples/topic_quickstart/) — `GoogleWidgetIamMember`

Every change, docs included: [CHANGELOG](https://github.com/nozomi-koborinai/terradart/blob/v0.10.0/CHANGELOG.md#0100---2026-01-02).

## Wave 80 — Widgets (`widget` barrel)

2 curated factories:

| Terraform type | Dart factory |
| --- | --- |
| `google_widget` | `GoogleWidget` (sealed sizing) |
| `google_widget_iam_member` | `GoogleWidgetIamMember` |

IAM is `*_iam_member` only.

## Upgrade

```yaml
dependencies:
  terradart_core: ^0.10.0
  terradart_google: ^0.10.0
```

Every other `terradart_*` package takes the same constraint.

Docs: [Coverage](https://terradart.dev/docs/coverage/google/) · [Getting started](https://terradart.dev/docs/getting-started/)

## What's Changed

* Wave 80: Widgets by @octocat in https://github.com/nozomi-koborinai/terradart/pull/7

**Full Changelog**: https://github.com/nozomi-koborinai/terradart/compare/v0.9.0...v0.10.0
''');
  });

  test('sorts bullets into Highlights and Tooling, and tables the factories '
      'no Wave names', () {
    final notes = _build(
      changelog: _changelog(
        _noBreaking,
        '### Added\n\n'
        '- **Widgets** (`terradart_google`, #7). A bullet the CHANGELOG\n'
        '  wraps.\n'
        '- **Release tooling** (`tool/`, #8). A new check.\n\n'
        '### Docs\n\n- A page.',
      ),
    );
    expect(notes.problems, isEmpty);
    expect(
      notes.body,
      allOf(
        contains(
          '### Added\n\n- **Widgets** (`terradart_google`, #7). A bullet the '
          'CHANGELOG wraps.\n\n',
        ),
        contains('## Tooling\n\n- **Release tooling** (`tool/`, #8).'),
        contains('## New factories\n\n### `terradart_google`\n\n| Terraform'),
        isNot(contains('A page.')),
      ),
    );
  });

  test('covers a version that has no GitHub release of its own', () {
    final notes = _build(
      changelog: _changelog(
        'Lockstep recovery release.',
        '### Fixed\n\n- The workflow.',
        older:
            '\n## [0.9.1] - 2026-01-01\n\n'
            '**Breaking** for `terradart_google`. Read '
            '[MIGRATING.md](MIGRATING.md#09x--091).\n\n'
            '### Changed\n\n- **Breaking: widgets**.\n',
      ),
      migrating: '# Migrating\n\n## 0.9.x → 0.9.1\n',
    );
    expect(notes.problems, isEmpty);
    expect(
      notes.body,
      allOf(
        contains('**Breaking changes** vs `0.9.0`.'),
        contains('`0.9.1` has no GitHub release of its own'),
        contains('### Changed\n\n- **Breaking: widgets**.'),
        contains('blob/v0.10.0/MIGRATING.md#09x--091'),
      ),
    );
  });

  test('says breaking when only a bundled earlier version is', () {
    final notes = _build(
      changelog: _changelog(
        'Lockstep release across the two packages. **No breaking changes** '
            'since 0.9.1.',
        '### Fixed\n\n- The workflow.',
        older:
            '\n## [0.9.1] - 2026-01-01\n\n**Breaking** for '
            '`terradart_google`.\n\n### Changed\n\n- Widgets.\n',
      ),
      migrating: '# Migrating\n\n## 0.9.x → 0.9.1\n',
    );
    expect(notes.problems, isEmpty);
    expect(notes.body, contains('**Breaking changes** vs `0.9.0`.'));
  });

  test('names the packages once when the lockstep sentence goes on', () {
    final notes = _build(
      changelog: _changelog(
        'Lockstep release across the workspace, which grows to two packages.',
        '### Fixed\n\n- A bug.',
      ),
    );
    expect(notes.problems, isEmpty);
    expect(
      notes.body,
      startsWith(
        'Lockstep release across the workspace (`terradart_core` and '
        '`terradart_google`), which grows to two packages. **No breaking '
        'changes** vs `0.9.0`.\n',
      ),
    );
  });

  test('links MIGRATING.md when only a bullet says breaking', () {
    final notes = _build(
      changelog: _changelog(
        'Lockstep release across the two packages.',
        '### Changed\n\n- **Breaking: widgets**.',
      ),
      migrating: '# Migrating\n\n## 0.9.x → 0.10.0\n',
    );
    expect(notes.problems, isEmpty);
    expect(
      notes.body,
      contains(
        '**Breaking changes** vs `0.9.0`. Read MIGRATING.md [0.9.x → 0.10.0]'
        '(https://github.com/nozomi-koborinai/terradart/blob/v0.10.0/'
        'MIGRATING.md#09x--0100) before bumping.',
      ),
    );
  });

  group('reports a section it cannot build:', () {
    final breaking = _changelog(
      '**Breaking** for `terradart_google`.',
      '### Changed\n\n- **Breaking: widgets**.',
    );
    final cases = <String, (ReleaseNotes Function(), String)>{
      'no CHANGELOG entry': (
        () => _build(changelog: '# Changelog\n\n## [0.9.0] - 2026-01-01\n'),
        'Opening: CHANGELOG.md has no `## [0.10.0] - <date>`.',
      ),
      'a breaking change with MIGRATING.md still unreleased': (
        () => _build(
          changelog: breaking,
          migrating: '# Migrating\n\n## Unreleased\n',
        ),
        'no `## … → 0.10.0` section to link (its top section is still '
            '`## Unreleased`).',
      ),
      'a MIGRATING.md section nothing in the CHANGELOG calls breaking': (
        () => _build(migrating: '# Migrating\n\n## 0.9.x → 0.10.0\n'),
        'marks nothing in 0.10.0 as breaking',
      ),
      'an intro that contradicts a breaking bullet': (
        () => _build(
          changelog: _changelog(
            _noBreaking,
            '### Changed\n\n- **Breaking: widgets**.',
          ),
          migrating: '# Migrating\n\n## 0.9.x → 0.10.0\n',
        ),
        'says "No breaking changes", but a bullet is marked breaking: '
            '- **Breaking: widgets**.',
      ),
      'a breaking change only a package CHANGELOG marks': (
        () => _build(
          coreChangelog:
              '# Changelog\n\n## 0.10.0 - 2026-01-02\n\n'
              '- **Breaking:** `Stack` moves.\n\n'
              '## 0.9.0 - 2026-01-01\n\n- First.\n',
        ),
        'packages/terradart_core/CHANGELOG.md marks a breaking change in '
            '0.10.0, but CHANGELOG.md marks none.',
      ),
      'a link to a heading that does not exist': (
        () => _build(
          changelog: _changelog(
            '$_noBreaking See [x](MIGRATING.md#gone).',
            '### Fixed\n\n- A bug.',
          ),
        ),
        'link: MIGRATING.md has no heading for `#gone`.',
      ),
      'no google catalog': (
        () => _build(catalog: []),
        'Highlights: terradart_google has no catalog to count.',
      ),
      'a count no catalog has': (
        () => _build(catalog: _new.sublist(1)),
        'says "**3 curated resource factories + 1 data source**", which no '
            'catalog at this version has. The catalogs: terradart_google '
            '2 curated resource factories + 1 data source.',
      ),
      'a Wave type outside the catalog': (
        () => _build(catalog: _new.sublist(0, 3)),
        'Wave 80: `google_widget_iam_member` is not in the terradart_google '
            'catalog.',
      ),
      'a Wave that names fewer factories than it counts': (
        () => _build(
          changelog: _changelog(
            _noBreaking,
            '### Added\n\n${_wave.replaceFirst('**2**', '**3**')}',
          ),
        ),
        'Wave 80: CHANGELOG.md says 3 factories and names 2.',
      ),
      'a Wave bullet in another form': (
        () => _build(
          changelog: _changelog(
            _noBreaking,
            '### Added\n\n- **`terradart_google`** — Wave 80 Widgets.',
          ),
        ),
        'Wave: this bullet is not in the form',
      ),
      'a package at another version': (
        () => _build(googleVersion: '0.9.0'),
        'Upgrade: the pubspec is not at 0.10.0 in terradart_google (0.9.0).',
      ),
      'no merged pull request': (
        () => _build(pullRequests: []),
        "What's Changed: no pull request was merged between v0.9.0 and "
            'v0.10.0.',
      ),
    };
    cases.forEach((name, spec) {
      final (build, problem) = spec;
      test(name, () => expect(build().problems, contains(contains(problem))));
    });
  });

  test('unwrapMarkdown joins paragraphs and bullets, not lists or fences', () {
    expect(
      unwrapMarkdown(
        'A paragraph\nthat wraps:\n- one\n  item\n- two\n\n'
        '```text\na\nb\n```\n| a |\n| - |',
      ),
      'A paragraph that wraps:\n- one item\n- two\n\n'
      '```text\na\nb\n```\n| a |\n| - |',
    );
  });

  test(
    'hasBreakingMark matches user-facing markers and skips maintainer notes',
    () {
      expect(hasBreakingMark('**Breaking changes** vs `v0.39.0`.'), isTrue);
      expect(hasBreakingMark('- Renamed foo (breaking).'), isTrue);
      expect(hasBreakingMark('### Breaking Changes\n- Dropped bar.'), isTrue);
      expect(
        hasBreakingMark('- **Breaking for maintainers**: renamed script.'),
        isFalse,
      );
      expect(hasBreakingMark('**No breaking changes** vs `v0.39.0`.'), isFalse);
    },
  );
}
