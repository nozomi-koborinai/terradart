import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'wrap_lanes.dart';

typedef MarkdownLink = ({int line, String target, bool inMarkdownFence});

final _fenceOpen = RegExp(r'^\s*(`{3,}|~{3,})(.*)$');
final _atxHeading = RegExp(r'^ {0,3}#{1,6}\s+(.+?)\s*#*\s*$');
final _refDefinition = RegExp(r'^\s*\[[^\]]+\]:\s*(?:<([^>\n]+)>|([^\s]+))');
final _scheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*:');
final _bareDocsUrl = RegExp(r'https?://terradart\.dev/docs(?:/[^\s<>)\]`]*)?');
final _trailingPunctuation = RegExp(r'[.,;:!?]+$');
final _rawWrapInvocation = RegExp(
  r'\b(?:terradart(?:-codegen)?|bin/terradart\.dart|'
  r'terradart_codegen:terradart)\s+wrap\b(?!-)',
);

/// Documents whose local markdown links and `terradart.dev/docs/...` URLs are
/// verified against the repository and `website/src/content/docs/docs/`.
List<String> docLinkTargets(String repoRoot) {
  final docs = <String>['AGENTS.md', 'README.md', 'RELEASE.md'];
  final skillsDir = Directory(p.join(repoRoot, '.agents', 'skills'));
  if (skillsDir.existsSync()) {
    docs.addAll(
      [
        for (final entity in skillsDir.listSync(recursive: true))
          if (entity is File && entity.path.endsWith('.md'))
            p.relative(entity.path, from: repoRoot).replaceAll(r'\', '/'),
      ]..sort(),
    );
  }
  return docs;
}

/// Extracts markdown links (`[text](target)`, reference definitions, and bare
/// `terradart.dev/docs/...` URLs) from prose and `markdown`/`md` code fences.
List<MarkdownLink> extractMarkdownLinks(String text) {
  final out = <MarkdownLink>[];
  final lines = text.split('\n');
  String? fenceChar;
  var fenceLen = 0;
  var fenceLang = '';

  for (var i = 0; i < lines.length; i++) {
    final line = lines[i].replaceFirst(RegExp(r'\r$'), '');
    final lineNumber = i + 1;
    if (fenceChar != null) {
      final close = RegExp(
        '^\\s*${RegExp.escape(fenceChar)}{$fenceLen,}\\s*\$',
      );
      if (close.hasMatch(line)) {
        fenceChar = null;
        fenceLen = 0;
        fenceLang = '';
        continue;
      }
      if (fenceLang == 'markdown' || fenceLang == 'md') {
        _scanMarkdownLine(line, lineNumber, inMarkdownFence: true, out: out);
      }
      continue;
    }

    final open = _fenceOpen.firstMatch(line);
    if (open != null) {
      final marker = open.group(1)!;
      final info = open.group(2)!;
      if (!(marker.startsWith('`') && info.contains('`'))) {
        fenceChar = marker[0];
        fenceLen = marker.length;
        final trimmed = info.trim();
        fenceLang = trimmed.isEmpty
            ? ''
            : trimmed.split(RegExp(r'\s+')).first.toLowerCase();
        continue;
      }
    }

    _scanMarkdownLine(line, lineNumber, inMarkdownFence: false, out: out);
  }
  return out;
}

void _scanMarkdownLine(
  String line,
  int lineNumber, {
  required bool inMarkdownFence,
  required List<MarkdownLink> out,
}) {
  final ref = _refDefinition.firstMatch(line);
  if (ref != null) {
    final target = (ref.group(1) ?? ref.group(2)!).trim();
    if (target.isNotEmpty) {
      out.add((
        line: lineNumber,
        target: target,
        inMarkdownFence: inMarkdownFence,
      ));
    }
    return;
  }

  final covered = <(int, int)>[];
  _scanInlineLinks(
    line,
    0,
    line.length,
    lineNumber,
    inMarkdownFence: inMarkdownFence,
    out: out,
    covered: covered,
  );

  for (final match in _bareDocsUrl.allMatches(line)) {
    final overlapsCovered = covered.any(
      (span) => match.start < span.$2 && match.end > span.$1,
    );
    if (overlapsCovered) continue;
    final cleaned = match.group(0)!.replaceFirst(_trailingPunctuation, '');
    out.add((
      line: lineNumber,
      target: cleaned,
      inMarkdownFence: inMarkdownFence,
    ));
  }
}

int _skipBackticks(String text, int start, int end) {
  var ticks = 0;
  while (start + ticks < end && text[start + ticks] == '`') {
    ticks++;
  }
  var j = start + ticks;
  while (j < end) {
    if (text[j] != '`') {
      j++;
      continue;
    }
    var run = 0;
    while (j + run < end && text[j + run] == '`') {
      run++;
    }
    if (run == ticks) return j + run;
    j += run;
  }
  return start + ticks;
}

void _scanInlineLinks(
  String text,
  int start,
  int end,
  int lineNumber, {
  required bool inMarkdownFence,
  required List<MarkdownLink> out,
  required List<(int, int)> covered,
}) {
  var i = start;
  while (i < end) {
    final ch = text[i];
    if (ch == '\\' && i + 1 < end) {
      i += 2;
      continue;
    }
    if (ch == '`') {
      final after = _skipBackticks(text, i, end);
      covered.add((i, after));
      i = after;
      continue;
    }
    if (ch != '[') {
      i++;
      continue;
    }

    var depth = 1;
    var j = i + 1;
    while (j < end && depth > 0) {
      final c = text[j];
      if (c == '\\' && j + 1 < end) {
        j += 2;
        continue;
      }
      if (c == '`') {
        j = _skipBackticks(text, j, end);
        continue;
      }
      if (c == '[') {
        depth++;
      } else if (c == ']') {
        depth--;
        if (depth == 0) break;
      }
      j++;
    }
    if (depth != 0 || j + 1 >= end || text[j + 1] != '(') {
      i++;
      continue;
    }

    final parsed = _parseDestination(text, j + 2, end);
    if (parsed == null) {
      i++;
      continue;
    }

    _scanInlineLinks(
      text,
      i + 1,
      j,
      lineNumber,
      inMarkdownFence: inMarkdownFence,
      out: out,
      covered: covered,
    );
    covered.add((j + 1, parsed.afterClose));
    if (parsed.target.isNotEmpty) {
      out.add((
        line: lineNumber,
        target: parsed.target,
        inMarkdownFence: inMarkdownFence,
      ));
    }
    i = parsed.afterClose;
  }
}

({String target, int afterClose})? _parseDestination(
  String text,
  int start,
  int end,
) {
  var i = start;
  while (i < end && (text[i] == ' ' || text[i] == '\t')) {
    i++;
  }
  if (i >= end) return null;

  String target;
  if (text[i] == '<') {
    final closeAngle = text.indexOf('>', i + 1);
    if (closeAngle < 0 || closeAngle >= end) return null;
    target = text.substring(i + 1, closeAngle).trim();
    i = closeAngle + 1;
  } else {
    final targetStart = i;
    var parenDepth = 0;
    while (i < end) {
      final c = text[i];
      if (c == '\\' && i + 1 < end) {
        i += 2;
        continue;
      }
      if (c == ' ' || c == '\t') break;
      if (c == '(') {
        parenDepth++;
      } else if (c == ')') {
        if (parenDepth == 0) break;
        parenDepth--;
      }
      i++;
    }
    target = text.substring(targetStart, i);
  }

  while (i < end && (text[i] == ' ' || text[i] == '\t')) {
    i++;
  }
  if (i < end && (text[i] == '"' || text[i] == "'")) {
    final quote = text[i];
    i++;
    while (i < end && text[i] != quote) {
      if (text[i] == '\\' && i + 1 < end) {
        i += 2;
        continue;
      }
      i++;
    }
    if (i >= end) return null;
    i++;
    while (i < end && (text[i] == ' ' || text[i] == '\t')) {
      i++;
    }
  }
  if (i >= end || text[i] != ')') return null;
  return (target: target, afterClose: i + 1);
}

/// Computes GitHub-style heading anchor slugs from a markdown document's prose.
Set<String> headingAnchors(String text) {
  final anchors = <String>{};
  final counts = <String, int>{};
  final lines = text.split('\n');
  var start = 0;
  if (lines.isNotEmpty && lines.first.trim() == '---') {
    for (var i = 1; i < lines.length; i++) {
      if (lines[i].trim() == '---') {
        start = i + 1;
        break;
      }
    }
  }
  String? fenceChar;
  var fenceLen = 0;

  for (var i = start; i < lines.length; i++) {
    final line = lines[i].replaceFirst(RegExp(r'\r$'), '');
    if (fenceChar != null) {
      final close = RegExp(
        '^\\s*${RegExp.escape(fenceChar)}{$fenceLen,}\\s*\$',
      );
      if (close.hasMatch(line)) {
        fenceChar = null;
        fenceLen = 0;
      }
      continue;
    }
    final open = _fenceOpen.firstMatch(line);
    if (open != null) {
      final marker = open.group(1)!;
      final info = open.group(2)!;
      if (!(marker.startsWith('`') && info.contains('`'))) {
        fenceChar = marker[0];
        fenceLen = marker.length;
        continue;
      }
    }
    final heading = _atxHeading.firstMatch(line);
    if (heading == null) continue;
    final slug = _slugifyHeading(heading.group(1)!);
    if (slug.isEmpty) continue;
    final seen = counts[slug] ?? 0;
    counts[slug] = seen + 1;
    anchors.add(seen == 0 ? slug : '$slug-$seen');
  }
  return anchors;
}

String _headingPlainText(String raw) {
  final out = StringBuffer();
  final nonCode = StringBuffer();

  void flushNonCode() {
    if (nonCode.isEmpty) return;
    out.write(
      nonCode
          .toString()
          .replaceAllMapped(
            RegExp(r'\*\*([^\s*](?:.*?[^\s*])?)\*\*'),
            (m) => m.group(1)!,
          )
          .replaceAllMapped(
            RegExp(r'\*([^\s*](?:[^*]*?[^\s*])?)\*'),
            (m) => m.group(1)!,
          )
          .replaceAllMapped(
            RegExp(r'(?<!\w)__([^\s](?:.*?[^\s])?)__(?!\w)'),
            (m) => m.group(1)!,
          )
          .replaceAllMapped(
            RegExp(r'(?<!\w)_([^\s_](?:[^_]*?[^\s_])?)_(?!\w)'),
            (m) => m.group(1)!,
          ),
    );
    nonCode.clear();
  }

  var i = 0;
  while (i < raw.length) {
    final ch = raw[i];
    if (ch == '\\' && i + 1 < raw.length) {
      flushNonCode();
      out.write(raw[i + 1]);
      i += 2;
      continue;
    }
    if (ch == '`') {
      final after = _skipBackticks(raw, i, raw.length);
      var ticks = 0;
      while (i + ticks < raw.length && raw[i + ticks] == '`') {
        ticks++;
      }
      if (after > i + ticks) {
        flushNonCode();
        out.write(raw.substring(i + ticks, after - ticks));
      } else {
        nonCode.write(raw.substring(i, after));
      }
      i = after;
      continue;
    }
    if (ch == '[') {
      var depth = 1;
      var j = i + 1;
      while (j < raw.length && depth > 0) {
        final c = raw[j];
        if (c == '\\' && j + 1 < raw.length) {
          j += 2;
          continue;
        }
        if (c == '`') {
          j = _skipBackticks(raw, j, raw.length);
          continue;
        }
        if (c == '[') {
          depth++;
        } else if (c == ']') {
          depth--;
          if (depth == 0) break;
        }
        j++;
      }
      if (depth == 0 && j + 1 < raw.length && raw[j + 1] == '(') {
        final parsed = _parseDestination(raw, j + 2, raw.length);
        if (parsed != null) {
          flushNonCode();
          out.write(_headingPlainText(raw.substring(i + 1, j)));
          i = parsed.afterClose;
          continue;
        }
      }
    }
    nonCode.write(ch);
    i++;
  }
  flushNonCode();
  return out.toString();
}

String _slugifyHeading(String raw) {
  final plain = _headingPlainText(raw).trim().toLowerCase();
  final buf = StringBuffer();
  for (final rune in plain.runes) {
    final ch = String.fromCharCode(rune);
    if (RegExp(r'[a-z0-9_-]').hasMatch(ch)) {
      buf.write(ch);
    } else if (ch == ' ') {
      buf.write('-');
    }
  }
  return buf.toString();
}

File? resolveDocsSitePage(String repoRoot, String urlPath) {
  final String decoded;
  try {
    decoded = Uri.decodeComponent(urlPath);
  } on ArgumentError {
    return null;
  }
  final trimmed = decoded.replaceFirst(RegExp(r'^/docs/?'), '');
  final clean = trimmed.replaceAll(RegExp(r'^/+|/+$'), '');
  if (clean.split('/').contains('..')) return null;

  final docsRoot = p.normalize(
    p.join(repoRoot, 'website', 'src', 'content', 'docs', 'docs'),
  );
  final candidates = clean.isEmpty
      ? ['index.md', 'index.mdx']
      : ['$clean.md', '$clean.mdx', '$clean/index.md', '$clean/index.mdx'];
  for (final rel in candidates) {
    final resolved = p.normalize(p.join(docsRoot, rel));
    if (!p.isWithin(docsRoot, resolved)) continue;
    final file = File(resolved);
    if (file.existsSync()) return file;
  }
  return null;
}

/// Validates every local markdown link, same-file `#anchor`, and
/// `https://terradart.dev/docs/...` URL in [docs] under [repoRoot].
List<String> checkDocLinks(String repoRoot, {List<String>? docs}) {
  final normRoot = p.normalize(p.absolute(repoRoot));
  final targets = docs ?? docLinkTargets(normRoot);
  final violations = <String>[];
  final anchorCache = <String, Set<String>>{};

  Set<String> anchorsOf(File file) {
    final key = p.normalize(file.absolute.path);
    return anchorCache.putIfAbsent(
      key,
      () => headingAnchors(file.readAsStringSync()),
    );
  }

  for (final doc in targets) {
    final file = File(p.isAbsolute(doc) ? doc : p.join(normRoot, doc));
    final displayPath = p.isAbsolute(doc)
        ? p.relative(doc, from: normRoot).replaceAll(r'\', '/')
        : doc;
    if (!file.existsSync()) {
      violations.add('$displayPath: target document does not exist');
      continue;
    }
    final text = file.readAsStringSync();
    final links = extractMarkdownLinks(text);
    for (final link in links) {
      final target = link.target;
      if (target.startsWith('#')) {
        if (link.inMarkdownFence) continue;
        final slug = target.substring(1).toLowerCase();
        if (!anchorsOf(file).contains(slug)) {
          violations.add(
            '$displayPath:${link.line}: broken anchor `$target` '
            '(no matching heading in $displayPath)',
          );
        }
        continue;
      }

      if (_scheme.hasMatch(target)) {
        final uri = Uri.tryParse(target);
        if (uri == null) continue;
        if ((uri.scheme == 'http' || uri.scheme == 'https') &&
            uri.host == 'terradart.dev' &&
            (uri.path == '/docs' || uri.path.startsWith('/docs/'))) {
          final page = resolveDocsSitePage(normRoot, uri.path);
          if (page == null) {
            violations.add(
              '$displayPath:${link.line}: dead site link `$target` '
              '(no matching page under website/src/content/docs/docs/)',
            );
          } else if (uri.fragment.isNotEmpty &&
              !anchorsOf(page).contains(uri.fragment.toLowerCase())) {
            violations.add(
              '$displayPath:${link.line}: broken site anchor `$target` '
              '(no matching heading in '
              '${p.relative(page.path, from: normRoot).replaceAll(r'\', '/')})',
            );
          }
        }
        continue;
      }

      final hashIndex = target.indexOf('#');
      final fragment = hashIndex >= 0 ? target.substring(hashIndex + 1) : '';
      final beforeFragment = hashIndex >= 0
          ? target.substring(0, hashIndex)
          : target;
      final stripped = beforeFragment.split('?').first;
      if (stripped.isEmpty) continue;
      if (stripped.startsWith('/')) {
        violations.add(
          '$displayPath:${link.line}: local link `$target` starts with `/` '
          '(use a relative path from $displayPath)',
        );
        continue;
      }
      final String decoded;
      try {
        decoded = Uri.decodeComponent(stripped);
      } on ArgumentError {
        violations.add(
          '$displayPath:${link.line}: malformed local link `$target`',
        );
        continue;
      }

      final resolved = p.normalize(p.join(p.dirname(file.path), decoded));
      if (resolved != normRoot && !p.isWithin(normRoot, resolved)) {
        violations.add(
          '$displayPath:${link.line}: local link `$target` escapes the '
          'repository root',
        );
        continue;
      }
      final expectsDir = decoded.endsWith('/');
      final exists = expectsDir
          ? Directory(resolved).existsSync()
          : FileSystemEntity.typeSync(resolved) !=
                FileSystemEntityType.notFound;
      if (!exists) {
        final relResolved = p
            .relative(resolved, from: normRoot)
            .replaceAll(r'\', '/');
        violations.add(
          '$displayPath:${link.line}: broken local link `$target` '
          '($relResolved does not exist)',
        );
      } else if (fragment.isNotEmpty &&
          !expectsDir &&
          (resolved.endsWith('.md') || resolved.endsWith('.mdx')) &&
          File(resolved).existsSync() &&
          !anchorsOf(File(resolved)).contains(fragment.toLowerCase())) {
        final relResolved = p
            .relative(resolved, from: normRoot)
            .replaceAll(r'\', '/');
        violations.add(
          '$displayPath:${link.line}: broken local anchor `$target` '
          '(no matching heading in $relResolved)',
        );
      }
    }
  }
  return violations;
}

bool _hasFlag(String command, String flag) =>
    RegExp('(?:^|\\s)${RegExp.escape(flag)}(?:\\s|=|\$)').hasMatch(command);

/// Checks shell code blocks in `.agents/skills/**/*.md` for raw
/// `terradart wrap --provider <source>` invocations that omit lane flags
/// declared in `tool/providers.yaml`.
List<String> checkSkillWrapCommands(String repoRoot, {List<String>? skills}) {
  final normRoot = p.normalize(p.absolute(repoRoot));
  final lanesBySource = {
    for (final lane in parseWrapLanes(
      File(p.join(normRoot, providersPath)).readAsStringSync(),
    ))
      lane.source: lane,
  };
  final skillFiles =
      skills ??
      [
        for (final doc in docLinkTargets(normRoot))
          if (doc.startsWith('.agents/skills/')) doc,
      ];
  final violations = <String>[];

  for (final doc in skillFiles) {
    final file = File(p.isAbsolute(doc) ? doc : p.join(normRoot, doc));
    if (!file.existsSync()) continue;
    final displayPath = p.isAbsolute(doc)
        ? p.relative(doc, from: normRoot).replaceAll(r'\', '/')
        : doc;
    final lines = file.readAsStringSync().split('\n');
    String? fenceChar;
    var fenceLen = 0;
    var inShellFence = false;
    final buf = StringBuffer();
    var cmdStartLine = 0;

    void inspectCommand() {
      final raw = buf.toString().trim();
      buf.clear();
      if (raw.isEmpty) return;
      for (final segment in raw.split(RegExp(r'\s*(?:&&|\|\||;)\s*'))) {
        final cmd = segment.trim();
        if (cmd.isEmpty || !_rawWrapInvocation.hasMatch(cmd)) continue;
        final providerMatch = RegExp(
          r'''--provider(?:\s+|=)['"]?([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+)['"]?''',
        ).firstMatch(cmd);
        if (providerMatch == null) continue;
        final lane = lanesBySource[providerMatch.group(1)!];
        if (lane == null) continue;

        final requiredFlags = [
          if (lane.providerEnums) '--provider-enums',
          if (lane.mmHints) '--mm-hints',
          if (lane.mmGroups) '--mm-groups',
          if (lane.discovery) '--discovery-enums',
          if (lane.references != null) '--reference-targets',
          if (lane.references == ReferenceMode.typed) '--typed-references',
          if (lane.referenceLane != null) '--reference-lane',
          if (lane.requiredApis != null) '--required-apis',
          if (lane.resourceProvider != null) '--resource-provider',
        ];
        final missing = [
          for (final flag in requiredFlags)
            if (!_hasFlag(cmd, flag)) flag,
        ];
        if (missing.isNotEmpty) {
          violations.add(
            '$displayPath:$cmdStartLine: raw `wrap --provider ${lane.source}` '
            'command omits required lane flags (${missing.join(', ')}); use '
            '`dart tool/wrap_lanes.dart --lane ${lane.name} --gate regen|wrap`',
          );
        }
      }
    }

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].replaceFirst(RegExp(r'\r$'), '');
      if (fenceChar != null) {
        final close = RegExp(
          '^\\s*${RegExp.escape(fenceChar)}{$fenceLen,}\\s*\$',
        );
        if (close.hasMatch(line)) {
          if (inShellFence) inspectCommand();
          fenceChar = null;
          fenceLen = 0;
          inShellFence = false;
          continue;
        }
        if (!inShellFence) continue;
        final trimmed = line.trim();
        if (trimmed.isEmpty || trimmed.startsWith('#')) {
          inspectCommand();
          continue;
        }
        if (buf.isEmpty) cmdStartLine = i + 1;
        if (trimmed.endsWith(r'\')) {
          buf.write('${trimmed.substring(0, trimmed.length - 1)} ');
        } else {
          buf.write(trimmed);
          inspectCommand();
        }
        continue;
      }

      final open = _fenceOpen.firstMatch(line);
      if (open != null) {
        final marker = open.group(1)!;
        final info = open.group(2)!;
        if (!(marker.startsWith('`') && info.contains('`'))) {
          fenceChar = marker[0];
          fenceLen = marker.length;
          final lang = info.trim().isEmpty
              ? ''
              : info.trim().split(RegExp(r'\s+')).first.toLowerCase();
          inShellFence = lang == 'bash' || lang == 'sh' || lang == 'shell';
        }
      }
    }
    if (inShellFence) inspectCommand();
  }
  return violations;
}

void main() {
  group('extractMarkdownLinks', () {
    test(
      'scans prose and markdown fences, skips non-markdown fences and inline code',
      () {
        final md = [
          'See [Guide](guide.md) and [`code`](sub/dir/).',
          'Ignore `[not a link](missing.md)` and `https://terradart.dev/docs/nope/`.',
          '[![badge](https://img.shields.io/badge/a-b.svg)](https://terradart.dev/docs/cli/)',
          'Bare: https://terradart.dev/docs/status/.',
          '',
          '```dart',
          '// [fake](missing.dart) https://terradart.dev/docs/fake/',
          '```',
          '',
          '```markdown',
          'Template link: [Waves](https://terradart.dev/docs/waves/)',
          'Example: [`foo`](examples/foo_quickstart/)',
          '```',
        ].join('\n');
        expect(extractMarkdownLinks(md).map((l) => (l.line, l.target)), [
          (1, 'guide.md'),
          (1, 'sub/dir/'),
          (3, 'https://img.shields.io/badge/a-b.svg'),
          (3, 'https://terradart.dev/docs/cli/'),
          (4, 'https://terradart.dev/docs/status/'),
          (11, 'https://terradart.dev/docs/waves/'),
          (12, 'examples/foo_quickstart/'),
        ]);
      },
    );
  });

  group('headingAnchors', () {
    test(
      'preserves literal and code-span underscores while unwrapping emphasis',
      () {
        final md = [
          '# _catalog',
          '## `_catalog`',
          '## `__name__`',
          '## __name__',
          '## _italic_',
          '## foo_bar_baz',
          '## [`_linked_code`](target.md)',
        ].join('\n');
        expect(headingAnchors(md), {
          '_catalog',
          '_catalog-1',
          '__name__',
          'name',
          'italic',
          'foo_bar_baz',
          '_linked_code',
        });
      },
    );
  });

  group('checkDocLinks', () {
    late Directory tmp;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('doc_links_test_');
      Directory(
        p.join(tmp.path, 'website', 'src', 'content', 'docs', 'docs'),
      ).createSync(recursive: true);
      File(
        p.join(tmp.path, 'website', 'src', 'content', 'docs', 'docs', 'cli.md'),
      ).writeAsStringSync('# CLI\n\n## Install\n');
      File(p.join(tmp.path, 'exists.md')).writeAsStringSync('# Exists\n');
    });

    tearDown(() => tmp.deleteSync(recursive: true));

    test('passes on valid local paths, anchors, and site URLs', () {
      File(p.join(tmp.path, 'doc.md')).writeAsStringSync(
        [
          '# Top',
          '',
          '## Real section',
          '',
          '- [Local](exists.md#exists)',
          '- [Anchor](#real-section)',
          '- [Site](https://terradart.dev/docs/cli/#install)',
          '- [External](https://github.com/nozomi-koborinai/terradart)',
        ].join('\n'),
      );
      expect(checkDocLinks(tmp.path, docs: ['doc.md']), isEmpty);
    });

    test('flags dead local links, dead site URLs, and broken anchors', () {
      File(p.join(tmp.path, 'doc.md')).writeAsStringSync(
        [
          '# Top',
          '',
          '- [Missing](nope.md)',
          '- [Dead site](https://terradart.dev/docs/waves/)',
          '- [Bad site anchor](https://terradart.dev/docs/cli/#missing-heading)',
          '- [Bad local anchor](#no-such-heading)',
          '- [Bad cross-file anchor](exists.md#missing)',
        ].join('\n'),
      );
      final violations = checkDocLinks(tmp.path, docs: ['doc.md']);
      expect(violations, [
        contains('doc.md:3: broken local link `nope.md`'),
        contains(
          'doc.md:4: dead site link `https://terradart.dev/docs/waves/`',
        ),
        contains(
          'doc.md:5: broken site anchor `https://terradart.dev/docs/cli/#missing-heading`',
        ),
        contains('doc.md:6: broken anchor `#no-such-heading`'),
        contains('doc.md:7: broken local anchor `exists.md#missing`'),
      ]);
    });
  });

  group('checkSkillWrapCommands', () {
    test('flags raw wrap --provider invocations missing lane flags', () {
      final tmp = Directory.systemTemp.createTempSync('skill_wrap_test_');
      addTearDown(() => tmp.deleteSync(recursive: true));
      File(p.join(tmp.path, 'tool', 'providers.yaml'))
        ..createSync(recursive: true)
        ..writeAsStringSync(File(providersPath).readAsStringSync());
      File(p.join(tmp.path, '.agents', 'skills', 's', 'SKILL.md'))
        ..createSync(recursive: true)
        ..writeAsStringSync(
          [
            '```bash',
            r'cd packages/terradart_codegen && dart run bin/terradart.dart wrap \',
            r'  --provider hashicorp/google \',
            r'  --source test/fixtures/wrap/source \',
            r'  --output ../terradart_google/lib/src \',
            '  --check',
            '```',
          ].join('\n'),
        );
      final violations = checkSkillWrapCommands(
        tmp.path,
        skills: ['.agents/skills/s/SKILL.md'],
      );
      expect(violations, [
        allOf(
          contains('.agents/skills/s/SKILL.md:2:'),
          contains('--mm-groups'),
          contains('--discovery-enums'),
          contains('dart tool/wrap_lanes.dart --lane google --gate regen|wrap'),
        ),
      ]);
    });
  });

  test(
    'all local links and terradart.dev/docs URLs across AGENTS.md, README.md, '
    'RELEASE.md, and .agents/skills/ resolve',
    () {
      final violations = checkDocLinks(Directory.current.path);
      expect(violations, isEmpty, reason: violations.join('\n'));
    },
  );

  test(
    'skill shell snippets do not omit required lane flags on raw wrap commands',
    () {
      final violations = checkSkillWrapCommands(Directory.current.path);
      expect(violations, isEmpty, reason: violations.join('\n'));
    },
  );
}
