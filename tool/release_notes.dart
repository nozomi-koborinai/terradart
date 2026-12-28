import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:pub_semver/pub_semver.dart';

import 'code_spans.dart' show markdownHeadings, scanFencedMarkdownLines;
import 'lane_surface.dart'
    show CatalogEntryView, parseCatalogEntries, workspacePackageNames;
import 'release_ledger_check.dart' show showAt;

const _repoUrl = 'https://github.com/nozomi-koborinai/terradart';
const _docsUrl = 'https://terradart.dev/docs';

/// A package with more new factories than this links its Coverage page
/// instead of listing them.
const _maxFactoryRows = 100;

typedef MergedPullRequest = ({int number, String title, String author});

class ReleaseNotesInput {
  ReleaseNotesInput({
    required this.version,
    required this.previous,
    required this.changelog,
    required this.packageChangelogs,
    required this.migrating,
    required this.packageVersions,
    required this.catalogs,
    required this.previousCatalogs,
    required this.examples,
    required this.previousExamples,
    required this.exampleClasses,
    required this.pullRequests,
  });

  final String version;

  /// The newest version below [version] that has a GitHub release.
  final String previous;
  final String changelog;

  /// The CHANGELOG of every package users depend on, so not the maintainers'
  /// terradart_codegen. The notes follow the root [changelog], the summary of
  /// these, and only check that it leaves out no breaking change.
  final Map<String, String> packageChangelogs;
  final String migrating;

  /// Every workspace package with its pubspec version, in workspace order.
  final Map<String, String?> packageVersions;
  final Map<String, List<CatalogEntryView>> catalogs;
  final Map<String, List<CatalogEntryView>> previousCatalogs;
  final Set<String> examples;
  final Set<String> previousExamples;

  /// The factories new since [previousCatalogs] that each example names.
  final Map<String, Set<String>> exampleClasses;
  final List<MergedPullRequest> pullRequests;
}

typedef ReleaseNotes = ({String body, List<String> problems});

ReleaseNotes buildReleaseNotes(ReleaseNotesInput input) =>
    _NotesBuilder(input).build();

typedef _Change = ({String group, String text});
typedef _ChangelogEntry = ({
  String version,
  String anchor,
  String intro,
  List<_Change> changes,
});

/// The CHANGELOG entries above [previous] up to [version], newest first.
List<_ChangelogEntry> _coveredEntries(
  String changelog,
  Version version,
  Version previous,
) {
  final lines = changelog.split('\n');
  final headings = markdownHeadings(changelog);
  final releases = headings.where((h) => h.level == 2).toList();
  final entries = <_ChangelogEntry>[];
  for (final (i, release) in releases.indexed) {
    final name = RegExp(
      r'^\[?(\d+\.\d+\.\d+[^\]\s]*)',
    ).firstMatch(release.title)?[1];
    if (name == null) continue;
    final parsed = Version.parse(name);
    if (parsed > version || parsed <= previous) continue;
    final end = i + 1 < releases.length
        ? releases[i + 1].line - 1
        : lines.length;
    final groups = headings
        .where((h) => h.level == 3 && h.line > release.line && h.line <= end)
        .toList();
    String slice(int from, int to) =>
        unwrapMarkdown(lines.sublist(from, to).join('\n')).trim();
    entries.add((
      version: name,
      anchor: release.anchor,
      intro: slice(release.line, groups.isEmpty ? end : groups.first.line - 1),
      changes: [
        for (final (j, group) in groups.indexed)
          for (final text in _blocks(
            slice(
              group.line,
              j + 1 < groups.length ? groups[j + 1].line - 1 : end,
            ),
          ))
            (group: group.title, text: text),
      ],
    ));
  }
  return entries;
}

/// Splits a CHANGELOG group into its top-level bullets and paragraphs.
List<String> _blocks(String text) {
  final blocks = <List<String>>[];
  var blank = true;
  for (final (:text, :fenceLang, lineNumber: _) in _allLines(text)) {
    final startsBlock =
        fenceLang == null &&
        (text.startsWith('- ') ||
            blank && text.isNotEmpty && !text.startsWith(' '));
    if (startsBlock) {
      blocks.add([text]);
    } else if (blocks.isNotEmpty) {
      blocks.last.add(text);
    }
    blank = text.trim().isEmpty;
  }
  return [for (final block in blocks) block.join('\n').trimRight()];
}

/// [scanFencedMarkdownLines] with the fence delimiters it leaves out.
Iterable<({String text, String? fenceLang, int lineNumber})> _allLines(
  String text,
) sync* {
  final scanned = {
    for (final line in scanFencedMarkdownLines(text)) line.lineNumber: line,
  };
  for (final (i, line) in text.split('\n').indexed) {
    yield scanned[i + 1] ?? (text: line, fenceLang: '', lineNumber: i + 1);
  }
}

/// Joins the wrapped lines of each paragraph and bullet: a GitHub release body
/// renders a single newline as a line break.
String unwrapMarkdown(String text) {
  final out = <String>[];
  var joinable = false;
  for (final (:text, :fenceLang, lineNumber: _) in _allLines(text)) {
    final trimmed = text.trim();
    final ownLine =
        fenceLang != null ||
        trimmed.isEmpty ||
        RegExp(r'^(?:[-*+] |\d+[.)] |#{1,6} |\||>)').hasMatch(trimmed);
    if (joinable && !ownLine) {
      out.last = '${out.last.trimRight()} $trimmed';
    } else {
      out.add(text);
    }
    joinable =
        fenceLang == null &&
        trimmed.isNotEmpty &&
        !RegExp(r'^(?:#{1,6} |\||>)').hasMatch(trimmed);
  }
  return out.join('\n');
}

class _NotesBuilder {
  _NotesBuilder(this.input);

  final ReleaseNotesInput input;
  final problems = <String>[];

  late final String version = input.version;
  late final List<_ChangelogEntry> entries = _covered(input.changelog);

  late final Map<String, List<CatalogEntryView>> newFactories = {
    for (final MapEntry(key: package, value: catalog) in input.catalogs.entries)
      package: _missingFrom(catalog, input.previousCatalogs[package]),
  };

  List<_ChangelogEntry> _covered(String changelog) => _coveredEntries(
    changelog,
    Version.parse(version),
    Version.parse(input.previous),
  );

  ReleaseNotes build() {
    if (entries.firstOrNull?.version != version) {
      problems.add('Opening: CHANGELOG.md has no `## [$version] - <date>`.');
      _upgrade();
      _whatsChanged();
      return (body: '', problems: problems);
    }
    final changes = [for (final entry in entries) ...entry.changes];
    final waves = [for (final change in changes) ?_wave(change.text)]
      ..sort((a, b) => a.number.compareTo(b.number));
    final tooling = changes.where(_isTooling).toList();
    final highlights = [
      for (final change in changes)
        if (!_waveLead.hasMatch(change.text) &&
            !_isTooling(change) &&
            !_isDocs(change))
          change,
    ];
    final sections = [
      _opening(changes),
      if (entries.length > 1 || waves.length > 1) _bundled(waves),
      _highlights(highlights),
      for (final wave in waves) _waveSection(wave),
      _otherFactories(waves),
      if (tooling.isNotEmpty)
        '## Tooling\n\n${tooling.map((c) => c.text).join('\n')}',
      _upgrade(),
      'Docs: [Coverage]($_docsUrl/coverage/google/) · '
          '[Getting started]($_docsUrl/getting-started/)',
      _whatsChanged(),
      '**Full Changelog**: '
          '$_repoUrl/compare/v${input.previous}...v$version',
    ];
    final body =
        '${sections.where((s) => s.isNotEmpty).map(_absoluteLinks).join('\n\n')}\n';
    return (body: body, problems: problems);
  }

  String _opening(List<_Change> changes) {
    final packages = _sentenceList([
      for (final name in input.packageVersions.keys) '`$name`',
    ]);
    var intro = entries.first.intro.replaceAll(_noBreakingSentence, '');
    final named = intro.replaceFirstMapped(
      _packageCount,
      (m) => m[1] == 'workspace' && m[2]!.isEmpty
          ? 'across the workspace ($packages)'
          : 'across $packages',
    );
    intro = named == intro
        ? 'Lockstep release across $packages.\n\n$intro'
        : named;
    intro = intro.trim();
    return [
      intro,
      _breakingStatement(changes),
    ].join(intro.contains('\n') ? '\n\n' : ' ').trim();
  }

  String _breakingStatement(List<_Change> changes) {
    final intros = entries.map((e) => e.intro).join('\n\n');
    final breaking = changes.where(_isBreaking).toList();
    final saysNone = intros.contains('**No breaking changes**');
    final saysBreaking = hasBreakingMark(intros);
    if (saysNone && !saysBreaking && breaking.isNotEmpty) {
      problems.add(
        'Opening: the CHANGELOG intro says "No breaking changes", but a bullet '
        'is marked breaking: ${_firstLine(breaking.first.text)}',
      );
    }

    final sections = _migratingSections();
    final isBreaking = saysBreaking || breaking.isNotEmpty;
    if (!isBreaking) {
      for (final MapEntry(key: package, value: changelog)
          in input.packageChangelogs.entries) {
        for (final entry in _covered(changelog).where(_marksBreaking)) {
          problems.add(
            'Opening: packages/$package/CHANGELOG.md marks a breaking change '
            'in ${entry.version}, but CHANGELOG.md marks none.',
          );
        }
      }
    }
    if (isBreaking && sections.isEmpty) {
      final top = markdownHeadings(
        input.migrating,
      ).where((h) => h.level == 2).firstOrNull;
      problems.add(
        'Opening: CHANGELOG.md marks a breaking change, but MIGRATING.md has '
        'no `## … → $version` section to link'
        '${top?.title == 'Unreleased' ? ' (its top section is still `## Unreleased`)' : ''}.',
      );
    }
    final forMaintainers = changes.any(
      (c) => c.text.contains('**Breaking for maintainers'),
    );
    if (sections.isNotEmpty && !isBreaking && !forMaintainers) {
      problems.add(
        'Opening: MIGRATING.md has `## ${sections.first.title}`, but '
        'CHANGELOG.md marks nothing in $version as breaking.',
      );
    }

    final links = [
      for (final s in sections) '[${s.title}](MIGRATING.md#${s.anchor})',
    ];
    final link = links.isEmpty || intros.contains('](MIGRATING.md')
        ? null
        : 'Read MIGRATING.md ${_sentenceList(links)} before bumping.';
    final own = entries.first.intro.replaceAll(_noBreakingSentence, '');
    final brokeEarlier = entries.skip(1).any(_marksBreaking);
    final statement =
        hasBreakingMark(own) ||
            own.contains('**No breaking changes**') && !brokeEarlier
        ? null
        : isBreaking
        ? '**Breaking changes** vs `${input.previous}`.'
        : '**No breaking changes** vs `${input.previous}`.';
    return [?statement, ?link].join(' ');
  }

  /// The MIGRATING.md sections that upgrade to a version these notes cover.
  List<({String title, String anchor})> _migratingSections() {
    final covered = {for (final entry in entries) entry.version};
    return [
      for (final h in markdownHeadings(input.migrating))
        if (h.level == 2 && covered.contains(h.title.split('→').last.trim()))
          (title: h.title, anchor: h.anchor),
    ];
  }

  String _bundled(List<_Wave> waves) {
    final skipped = entries.skip(1).toList();
    final paragraphs = [
      if (waves.length > 1)
        'This release ships ${_sentenceList([for (final w in waves) '**Wave ${w.number}** (${w.title})'])} together.',
      for (final entry in skipped) ...[
        '`${entry.version}` has no GitHub release of its own, so these notes '
            'cover it too. Depend on `^$version`.',
        entry.intro
            .replaceFirst(_lockstepSentence, '')
            .replaceAll(_noBreakingSentence, '')
            .trim(),
      ],
    ].where((p) => p.isNotEmpty);
    return '## ${waves.length > 1 ? 'Bundled Waves' : 'Bundled versions'}\n\n'
        '${paragraphs.join('\n\n')}';
  }

  String _highlights(List<_Change> changes) {
    final google = input.catalogs['terradart_google'];
    if (google == null || google.isEmpty) {
      problems.add('Highlights: terradart_google has no catalog to count.');
    }
    final lines = <String>[];
    for (final MapEntry(key: package, value: catalog)
        in input.catalogs.entries) {
      final previous = input.previousCatalogs[package] ?? const [];
      final added = newFactories[package]!;
      final removed = _missingFrom(previous, catalog);
      if (package != 'terradart_google' && added.isEmpty && removed.isEmpty) {
        continue;
      }
      final (resources, dataSources) = _countPair(previous);
      final was = previous.isEmpty ? 'new' : 'was $resources + $dataSources';
      final barrels = {for (final e in catalog) e.barrel}..remove('data');
      lines.add(
        '- **`$package` catalog:** **${_counts(catalog)}** '
        '(**${catalog.length} entries**; **${barrels.length} service barrels**; '
        '${added.isEmpty && removed.isEmpty ? 'unchanged' : was})',
      );
      if (added.isNotEmpty) {
        lines.add(
          '- **${_plural(added.length, 'new curated factory', 'new curated factories')}** '
          'in `$package`',
        );
      }
      if (removed.isNotEmpty) {
        lines.add(
          '- **${_plural(removed.length, 'factory', 'factories')} removed** '
          'from `$package`',
        );
      }
    }
    _checkCatalogClaims();

    final examples = input.examples.difference(input.previousExamples);
    if (examples.isNotEmpty) {
      lines.add(
        '- **New ${examples.length == 1 ? 'example' : 'examples'}:** '
        '${examples.map(_exampleLink).join(' · ')}',
      );
    }
    for (final MapEntry(key: slug, value: classes)
        in input.exampleClasses.entries) {
      if (!input.previousExamples.contains(slug)) continue;
      lines.add(
        '- **Extended example:** ${_exampleLink(slug)} — '
        '${classes.length > 5 ? '${classes.length} new factories' : classes.map((c) => '`$c`').join(', ')}',
      );
    }

    final groups = {for (final name in _groupOrder) name: <String>[]};
    for (final change in changes) {
      (groups[change.group] ??= []).add(change.text);
    }
    final entry = entries.first;
    return [
      '## Highlights',
      lines.join('\n'),
      for (final MapEntry(key: group, value: texts) in groups.entries)
        if (texts.isNotEmpty) '### $group\n\n${texts.join('\n')}',
      'Every change, docs included: '
          '[CHANGELOG](CHANGELOG.md#${entry.anchor}).',
    ].join('\n\n');
  }

  /// A count the CHANGELOG states for this release has to be a catalog's.
  void _checkCatalogClaims() {
    final entry = entries.first;
    final text = [entry.intro, for (final c in entry.changes) c.text].join(' ');
    final actual = {for (final c in input.catalogs.values) _countPair(c)};
    for (final claim in _catalogClaim.allMatches(text)) {
      if (!actual.contains((int.parse(claim[1]!), int.parse(claim[2]!)))) {
        problems.add(
          'Highlights: CHANGELOG.md says "${claim[0]}", which no catalog at '
          'this version has. The catalogs: '
          '${[for (final e in input.catalogs.entries) '${e.key} ${_counts(e.value)}'].join('; ')}.',
        );
      }
    }
  }

  _Wave? _wave(String text) {
    if (!_waveLead.hasMatch(text)) return null;
    final match = _waveBullet.firstMatch(text);
    if (match == null) {
      problems.add(
        'Wave: this bullet is not in the form "- **`terradart_google`** — '
        'Wave N (Title): **K** curated factories — `google_…`, …": '
        '${_firstLine(text)}',
      );
      return null;
    }
    final (package, title) = (match[1]!, match[3]!);
    final number = int.parse(match[2]!);
    final sentences = match[5]!.split(RegExp(r'(?<=\.)\s+'));
    final catalog = input.catalogs[package] ?? const [];
    final prefixes = {for (final e in catalog) '${e.tfType.split('_').first}_'};
    final factories = <({CatalogEntryView entry, String note})>[];
    var named = 0;
    for (final type in _codeWithNote.allMatches(sentences.first)) {
      if (!prefixes.any(type[1]!.startsWith)) continue;
      named++;
      final entry =
          catalog
              .where((e) => e.tfType == type[1] && e.kind == 'resource')
              .firstOrNull ??
          catalog.where((e) => e.tfType == type[1]).firstOrNull;
      if (entry == null) {
        problems.add(
          'Wave $number: `${type[1]}` is not in the $package catalog.',
        );
      } else {
        factories.add((entry: entry, note: type[2] ?? ''));
      }
    }
    if (named != int.parse(match[4]!)) {
      problems.add(
        'Wave $number: CHANGELOG.md says ${match[4]} factories and names '
        '$named.',
      );
    }
    return (
      package: package,
      number: number,
      title: title,
      factories: factories,
      notes: sentences
          .skip(1)
          .where((s) => !RegExp(r'^(?:Catalog|New `)').hasMatch(s))
          .join(' '),
    );
  }

  String _waveSection(_Wave wave) {
    final barrels = {for (final f in wave.factories) f.entry.barrel};
    return [
      '## Wave ${wave.number} — ${wave.title} '
          '(${barrels.map((b) => '`$b`').join(', ')} '
          '${barrels.length == 1 ? 'barrel' : 'barrels'})',
      '${_plural(wave.factories.length, 'curated factory', 'curated factories')}:',
      _factoryTable(wave.factories),
      if (wave.notes.isNotEmpty) wave.notes,
    ].join('\n\n');
  }

  String _otherFactories(List<_Wave> waves) {
    final inWave = {
      for (final w in waves)
        for (final f in w.factories) f.entry.className,
    };
    final parts = <String>[];
    for (final MapEntry(key: package, value: added) in newFactories.entries) {
      final rest = [
        for (final e in added)
          if (!inWave.contains(e.className)) (entry: e, note: ''),
      ];
      if (rest.isEmpty) continue;
      final page = package.replaceFirst('terradart_', '').replaceAll('_', '-');
      parts.add(
        '### `$package`\n\n'
        '${rest.length > _maxFactoryRows ? '${rest.length} new factories, listed on [Coverage]($_docsUrl/coverage/$page/).' : _factoryTable(rest)}',
      );
    }
    return parts.isEmpty ? '' : '## New factories\n\n${parts.join('\n\n')}';
  }

  String _upgrade() {
    final stale = [
      for (final MapEntry(key: name, value: actual)
          in input.packageVersions.entries)
        if (actual != version) '$name (${actual ?? 'no version'})',
    ];
    if (stale.isNotEmpty) {
      problems.add(
        'Upgrade: the pubspec is not at $version in ${stale.join(', ')}.',
      );
    }
    return '## Upgrade\n\n'
        '```yaml\n'
        'dependencies:\n'
        '  terradart_core: ^$version\n'
        '  terradart_google: ^$version\n'
        '```\n\n'
        'Every other `terradart_*` package takes the same constraint.';
  }

  String _whatsChanged() {
    if (input.pullRequests.isEmpty) {
      problems.add(
        "What's Changed: no pull request was merged between "
        'v${input.previous} and v$version.',
      );
    }
    return "## What's Changed\n\n${[for (final pr in input.pullRequests) '* ${pr.title} by @${pr.author} in $_repoUrl/pull/${pr.number}'].join('\n')}";
  }

  String _exampleLink(String slug) => '[`$slug`](examples/$slug/)';

  /// Points relative links at the release tag, and fails on a MIGRATING.md or
  /// CHANGELOG.md anchor that does not exist.
  String _absoluteLinks(String markdown) => markdown.replaceAllMapped(
    RegExp(r'\]\((?![a-z][a-z0-9+.-]*:)([^)\s]*)\)'),
    (match) {
      final target = match[1]!;
      final [path, ...rest] = target.split('#');
      final file = path.isEmpty ? 'CHANGELOG.md' : path;
      final source = switch (file) {
        'CHANGELOG.md' => input.changelog,
        'MIGRATING.md' => input.migrating,
        _ => null,
      };
      final anchor = rest.isEmpty ? null : rest.join('#');
      if (source != null &&
          anchor != null &&
          !markdownHeadings(source).any((h) => h.anchor == anchor)) {
        problems.add('link: $file has no heading for `#$anchor`.');
      }
      final kind = file.split('/').last.contains('.') ? 'blob' : 'tree';
      return ']($_repoUrl/$kind/v$version/$file'
          '${anchor == null ? '' : '#$anchor'})';
    },
  );
}

const _groupOrder = [
  'Breaking',
  'Added',
  'Changed',
  'Deprecated',
  'Removed',
  'Fixed',
  'Security',
];

typedef _Wave = ({
  String package,
  int number,
  String title,
  List<({CatalogEntryView entry, String note})> factories,
  String notes,
});

final _waveLead = RegExp(r'^- \*\*`?terradart_\w+`?\*\* — Waves? \d');
final _waveBullet = RegExp(
  r'^- \*\*`?(terradart_\w+)`?\*\* — Wave (\d+) \((.+?)\):\s+\*\*(\d+)\*\*\s+(.*)$',
  dotAll: true,
);
final _codeWithNote = RegExp(r'`([a-z][a-z0-9_]*)`(?: \(([^)]*)\))?');
final _lockstepSentence = RegExp(
  r'^Lockstep release across the (?:workspace|\w+ packages)\.\s*',
);
final _packageCount = RegExp(r'across the (\w+ packages|workspace)\b(?=(\.?))');
final _noBreakingSentence = RegExp(
  r'\*\*No breaking changes\*\* vs `[^`]+`\.\s*',
);

// "Breaking for maintainers" is about this repository's own commands.
final _breakingMark = RegExp(
  r'\*\*breaking(?! for maintainers)|\(breaking\)|^### breaking',
  caseSensitive: false,
  multiLine: true,
);

/// Whether [text] carries a user-facing breaking-change marker in CHANGELOG
/// prose (`**Breaking…**`, `(breaking)`, or `### Breaking…`), excluding
/// `**Breaking for maintainers**`.
bool hasBreakingMark(String text) => _breakingMark.hasMatch(text);

final _catalogClaim = RegExp(
  r'\*\*(\d+) (?:curated )?resource(?: factorie)?s \+ (\d+) data sources?\*\*',
);
final _toolingLead = RegExp(
  r'^- \*\*(?:CI|Release tooling|Tooling|Harness|Agent guide|Agent policy|Apply[- ]smoke)\b|^- \*\*[^*]+\*\* \([^)]*`tool/`',
);

bool _marksBreaking(_ChangelogEntry entry) =>
    hasBreakingMark(entry.intro) || entry.changes.any(_isBreaking);

bool _isBreaking(_Change change) =>
    hasBreakingMark('### ${change.group}\n${change.text}');

bool _isTooling(_Change change) =>
    _toolingLead.hasMatch(change.text) || change.group.contains('(maintainer)');

bool _isDocs(_Change change) =>
    change.group == 'Docs' || change.text.startsWith('- **Docs**');

String _factoryTable(
  List<({CatalogEntryView entry, String note})> factories,
) => [
  '| Terraform type | Dart factory |',
  '| --- | --- |',
  for (final (:entry, :note) in factories)
    '| `${entry.tfType}`${entry.kind == 'dataSource' ? ' (data source)' : ''} '
        '| `${entry.className}`${note.isEmpty ? '' : ' ($note)'} |',
].join('\n');

List<CatalogEntryView> _missingFrom(
  List<CatalogEntryView> entries,
  List<CatalogEntryView>? other,
) {
  final names = {for (final e in other ?? <CatalogEntryView>[]) e.className};
  return [
    for (final e in entries)
      if (!names.contains(e.className)) e,
  ];
}

(int, int) _countPair(List<CatalogEntryView> catalog) {
  final resources = catalog.where((e) => e.kind == 'resource').length;
  return (resources, catalog.length - resources);
}

String _counts(List<CatalogEntryView> catalog) {
  final (resources, dataSources) = _countPair(catalog);
  return '${_plural(resources, 'curated resource factory', 'curated resource factories')}'
      ' + ${_plural(dataSources, 'data source', 'data sources')}';
}

String _plural(int n, String one, String many) => '$n ${n == 1 ? one : many}';

String _sentenceList(List<String> items) => switch (items) {
  [] => '',
  [final only] => only,
  [final a, final b] => '$a and $b',
  [...final head, final last] => '${head.join(', ')}, and $last',
};

String _firstLine(String text) {
  final line = text.split('\n').first;
  return line.length <= 120 ? line : '${line.substring(0, 119)}…';
}

const _usage = '''
Writes the GitHub release body of a version to stdout. Exits 1, with nothing on
stdout, when a required section cannot be built. It creates no tag and no
release.

Usage: dart tool/release_notes.dart <version> [options] > notes.md
''';

Future<void> main(List<String> args) async {
  final parser = ArgParser()
    ..addOption(
      'since',
      help:
          'The previous release tag (default: the newest GitHub release '
          'below the version).',
    )
    ..addOption(
      'ref',
      help: 'The commit to read (default: the tag of the version, else HEAD).',
    )
    ..addFlag('help', abbr: 'h', negatable: false);
  final String version;
  final ArgResults options;
  try {
    options = parser.parse(args);
    if (options.flag('help')) {
      stdout.write('$_usage\n${parser.usage}\n');
      return;
    }
    if (options.rest.length != 1) {
      throw const FormatException('give exactly one version');
    }
    version = options.rest.single.replaceFirst(RegExp('^v'), '');
    Version.parse(version);
  } on FormatException catch (e) {
    stderr.write('${e.message}\n\n$_usage\n${parser.usage}\n');
    exitCode = 64;
    return;
  }

  try {
    final since = options.option('since') ?? _previousRelease(version);
    final ref =
        options.option('ref') ??
        (_git(['tag', '--list', 'v$version']).trim().isEmpty
            ? 'HEAD'
            : 'v$version');
    stderr.writeln('release_notes: v$version from $ref, since $since');
    final notes = buildReleaseNotes(_readInput(version, since, ref));
    if (notes.problems.isEmpty) {
      stdout.write(notes.body);
      return;
    }
    stderr.writeln('release_notes: ${notes.problems.length} problem(s):');
    for (final problem in notes.problems) {
      stderr.writeln('  - $problem');
    }
  } on ProcessException catch (e) {
    stderr.writeln(
      'release_notes: `${e.executable} ${e.arguments.join(' ')}` failed: '
      '${e.message}',
    );
  }
  exitCode = 1;
}

String _previousRelease(String version) {
  final target = Version.parse(version);
  final releases = jsonDecode(
    _capture('gh', [
      ...['release', 'list', '--limit', '1000'],
      ...['--json', 'tagName,isDraft'],
    ]),
  );
  Version? newest;
  for (final release in releases as List) {
    final {'tagName': String tag, 'isDraft': bool isDraft} = release as Map;
    if (isDraft || !RegExp(r'^v\d+\.\d+\.\d+$').hasMatch(tag)) continue;
    final candidate = Version.parse(tag.substring(1));
    if (candidate < target && (newest == null || candidate > newest)) {
      newest = candidate;
    }
  }
  if (newest == null) {
    throw ProcessException('gh', const [
      'release',
      'list',
    ], 'no release below v$version; pass --since');
  }
  return 'v$newest';
}

ReleaseNotesInput _readInput(String version, String since, String ref) {
  String read(String at, String path) =>
      showAt(at, path) ??
      (throw ProcessException('git', ['show', '$at:$path'], 'no such file'));
  Map<String, List<CatalogEntryView>> catalogsAt(String at) => {
    for (final name in workspacePackageNames(read(at, 'pubspec.yaml')))
      if (showAt(at, 'packages/$name/lib/src/_catalog.g.dart')
          case final source?)
        name: parseCatalogEntries(source),
  };
  Set<String> examplesAt(String at) => {
    for (final path in const LineSplitter().convert(
      _git(['ls-tree', '-d', '--name-only', at, 'examples/']),
    ))
      path.split('/').last,
  };

  final packages = workspacePackageNames(read(ref, 'pubspec.yaml'));
  final catalogs = catalogsAt(ref);
  final previousCatalogs = catalogsAt(since);
  return ReleaseNotesInput(
    version: version,
    previous: since.replaceFirst(RegExp('^v'), ''),
    changelog: read(ref, 'CHANGELOG.md'),
    packageChangelogs: {
      for (final name in packages)
        if (name != 'terradart_codegen')
          name: read(ref, 'packages/$name/CHANGELOG.md'),
    },
    migrating: read(ref, 'MIGRATING.md'),
    packageVersions: {
      for (final name in packages)
        name: RegExp(
          r'^version: (\S+)',
          multiLine: true,
        ).firstMatch(read(ref, 'packages/$name/pubspec.yaml'))?[1],
    },
    catalogs: catalogs,
    previousCatalogs: previousCatalogs,
    examples: examplesAt(ref),
    previousExamples: examplesAt(since),
    exampleClasses: _exampleClasses(ref, {
      for (final MapEntry(key: name, value: catalog) in catalogs.entries)
        for (final e in _missingFrom(catalog, previousCatalogs[name]))
          e.className,
    }),
    pullRequests: _mergedBetween(since, ref),
  );
}

Map<String, Set<String>> _exampleClasses(String ref, Set<String> classes) {
  final out = <String, Set<String>>{};
  final files = _git([
    'grep',
    '-owE',
    r'(Data)?[A-Z][A-Za-z0-9]+',
    ref,
    '--',
    'examples/*.dart',
  ]);
  for (final line in const LineSplitter().convert(files)) {
    final [..., path, name] = line.split(':');
    if (classes.contains(name)) (out[path.split('/')[1]] ??= {}).add(name);
  }
  return out;
}

/// The pull requests whose commit is in [since]..[ref], in merge order. The
/// number in the commit subject counts besides the merge commit GitHub
/// records, because a rewrite of `main` changed the hashes before 0.32.0.
List<MergedPullRequest> _mergedBetween(String since, String ref) {
  final order = <String, int>{};
  final log = _git(['log', '--reverse', '--format=%H %s', '$since..$ref']);
  for (final (i, line) in const LineSplitter().convert(log).indexed) {
    order[line.split(' ').first] = i;
    final number = RegExp(r'\(#(\d+)\)$').firstMatch(line)?[1];
    if (number != null) order['#$number'] = i;
  }
  String day(String at, int shift) => DateTime.parse(
    _git(['log', '-1', '--format=%cI', at]).trim(),
  ).toUtc().add(Duration(days: shift)).toIso8601String().substring(0, 10);
  final found = jsonDecode(
    _capture('gh', [
      ...['pr', 'list', '--state', 'merged', '--limit', '1000'],
      ...['--search', 'merged:${day(since, -1)}..${day(ref, 1)}'],
      ...['--json', 'number,title,author,mergeCommit'],
    ]),
  );
  final merged = <(int, MergedPullRequest)>[];
  for (final pr in (found as List).cast<Map<String, dynamic>>()) {
    if (pr case {
      'number': final int number,
      'title': final String title,
      'author': {'login': final String login},
      'mergeCommit': {'oid': final String oid},
    }) {
      final at = order['#$number'] ?? order[oid];
      if (at == null) continue;
      final author = login.startsWith('app/')
          ? '${login.substring(4)}[bot]'
          : login;
      merged.add((at, (number: number, title: title, author: author)));
    }
  }
  merged.sort((a, b) => a.$1.compareTo(b.$1));
  return [for (final (_, pr) in merged) pr];
}

String _git(List<String> args) => _capture('git', args);

String _capture(String executable, List<String> args) {
  final result = Process.runSync(
    executable,
    args,
    stdoutEncoding: utf8,
    stderrEncoding: utf8,
  );
  if (result.exitCode != 0) {
    throw ProcessException(
      executable,
      args,
      (result.stderr as String).trim(),
      result.exitCode,
    );
  }
  return result.stdout as String;
}
