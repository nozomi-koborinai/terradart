typedef CodeSpan = ({String code, int line});

typedef ScannedLine = ({String? prose, String? fence});

final _open = RegExp(r'^\s*(`{3,}|~{3,})(.*)$');
final _quote = RegExp(r'^(?: {0,3}> ?)+');
final _heading = RegExp(r'^ {0,3}#{1,6}(\s|$)');
final _bullet = RegExp(r'^\s*[-*+]\s');
final _ordered = RegExp(r'^\s*(\d{1,9})[.)]\s');
final _delimiterRow = RegExp(r'^\s*\|?\s*:?-+:?\s*(\|\s*:?-+:?\s*)*\|?\s*$');

({List<ScannedLine> lines, List<CodeSpan> spans}) scanMarkdown(
  List<String?> raw,
) {
  final lines = [
    for (final l in raw)
      l?.replaceFirst(RegExp(r'\r$'), '').replaceFirst(_quote, ''),
  ];
  final out = <ScannedLine>[];
  final spans = <CodeSpan>[];
  final block = <int>[];
  final prose = <int, List<String>>{};

  void flush() {
    if (block.isEmpty) return;
    _scanBlock([for (final i in block) (i, lines[i]!)], spans, prose);
    block.clear();
  }

  String? fence;
  String? info;
  var list = false;
  var table = false;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    if (line == null) {
      flush();
      fence = null;
      list = table = false;
      out.add((prose: null, fence: null));
      continue;
    }
    if (fence != null) {
      final close = RegExp(
        '^\\s*${RegExp.escape(fence[0])}{${fence.length},}\\s*\$',
      );
      if (close.hasMatch(line)) {
        fence = null;
        out.add((prose: null, fence: null));
      } else {
        out.add((prose: null, fence: info));
      }
      continue;
    }
    final m = _open.firstMatch(line);
    if (m != null &&
        !(m.group(1)!.startsWith('`') && m.group(2)!.contains('`'))) {
      flush();
      fence = m.group(1);
      info = m.group(2)!.trim();
      out.add((prose: null, fence: null));
      continue;
    }
    if (line.trim().isEmpty) {
      flush();
      table = false;
      out.add((prose: line, fence: null));
      continue;
    }
    final next = i + 1 < lines.length ? lines[i + 1] : null;
    table =
        line.contains('|') &&
        (table || (next != null && _delimiterRow.hasMatch(next)));
    final item =
        _bullet.hasMatch(line) ||
        switch (_ordered.firstMatch(line)) {
          final m? => list || m.group(1) == '1',
          null => false,
        };
    if (item) list = true;
    if (!item &&
        !line.startsWith(' ') &&
        i > 0 &&
        (lines[i - 1]?.trim().isEmpty ?? true)) {
      list = false;
    }
    final single = table || _heading.hasMatch(line);
    if (item || single) flush();
    out.add((prose: line, fence: null));
    block.add(i);
    if (single) flush();
  }
  flush();
  return (
    lines: [
      for (var i = 0; i < out.length; i++)
        if (prose[i] case final chars?)
          (prose: chars.join(), fence: null)
        else
          out[i],
    ],
    spans: spans,
  );
}

void _scanBlock(
  List<(int, String)> block,
  List<CodeSpan> spans,
  Map<int, List<String>> prose,
) {
  final chars = <(int, int, String)>[];
  for (final (b, (i, line)) in block.indexed) {
    for (var c = 0; c < line.length; c++) {
      chars.add((i, c, line[c]));
    }
    if (b < block.length - 1) chars.add((i, line.length, '\n'));
  }
  for (final (i, line) in block) {
    prose[i] = line.split('');
  }
  int run(int at) {
    var n = 0;
    while (at + n < chars.length && chars[at + n].$3 == '`') {
      n++;
    }
    return n;
  }

  var at = 0;
  while (at < chars.length) {
    if (chars[at].$3 != '`') {
      at++;
      continue;
    }
    final n = run(at);
    var close = at + n;
    while (close < chars.length) {
      if (chars[close].$3 != '`') {
        close++;
        continue;
      }
      final m = run(close);
      if (m == n) break;
      close += m;
    }
    if (close >= chars.length) {
      at += n;
      continue;
    }
    var code = [
      for (final c in chars.sublist(at + n, close)) c.$3 == '\n' ? ' ' : c.$3,
    ].join();
    if (code.length > 1 &&
        code.startsWith(' ') &&
        code.endsWith(' ') &&
        code.trim().isNotEmpty) {
      code = code.substring(1, code.length - 1);
    }
    spans.add((code: code, line: chars[at].$1 + 1));
    for (final (i, c, ch) in chars.sublist(at, close + n)) {
      if (ch != '\n') prose[i]![c] = ' ';
    }
    at = close + n;
  }
}

final _docComment = RegExp(r'^\s*/// ?(.*)$');

List<String?> docCommentLines(String text) => [
  for (final line in text.split('\n')) _docComment.firstMatch(line)?.group(1),
];

typedef TableCellSlice = ({int start, int end, String text});

/// Splits a GitHub-Flavored Markdown table [row] into cell slices, preserving
/// escaped pipes (`\|`) and pipes inside inline backtick code spans.
List<TableCellSlice> markdownTableCellSlices(String row) {
  var i = 0;
  while (i < row.length && (row[i] == ' ' || row[i] == '\t')) {
    i++;
  }
  if (i < row.length && row[i] == '|') i++;
  final out = <TableCellSlice>[];
  var start = i;
  var codeTicks = 0;

  bool isEscaped(int at) {
    var backslashes = 0;
    for (var k = at - 1; k >= start && row[k] == r'\'; k--) {
      backslashes++;
    }
    return backslashes.isOdd;
  }

  int tickRun(int at) {
    var n = 0;
    while (at + n < row.length && row[at + n] == '`') {
      n++;
    }
    return n;
  }

  bool hasClosingTicks(int from, int count) {
    var j = from;
    while (j < row.length) {
      if (row[j] != '`') {
        j++;
        continue;
      }
      final n = tickRun(j);
      if (n == count) return true;
      j += n;
    }
    return false;
  }

  while (i < row.length) {
    final c = row[i];
    if (c == '`') {
      final n = tickRun(i);
      if (codeTicks == 0) {
        if (!isEscaped(i) && hasClosingTicks(i + n, n)) {
          codeTicks = n;
        }
      } else if (n == codeTicks) {
        codeTicks = 0;
      }
      i += n;
      continue;
    }
    if (c == '|' && codeTicks == 0 && !isEscaped(i)) {
      out.add((start: start, end: i, text: row.substring(start, i)));
      start = i + 1;
    }
    i++;
  }
  if (start < row.length && row.substring(start).trim().isNotEmpty) {
    out.add((start: start, end: row.length, text: row.substring(start)));
  }
  return out;
}

/// Splits a GitHub-Flavored Markdown table [row] into trimmed cell strings.
List<String> markdownTableCells(String row) => [
  for (final slice in markdownTableCellSlices(row)) slice.text.trim(),
];

typedef FencedMarkdownLine = ({int lineNumber, String text, String? fenceLang});

/// Yields non-delimiter lines of [text] starting at 0-based [startLine] with
/// 1-based [lineNumber]. Lines inside a fenced code block carry the fence's
/// lowercase language identifier (`''` for an unlabeled fence); prose lines
/// outside fences carry `null`.
Iterable<FencedMarkdownLine> scanFencedMarkdownLines(
  String text, {
  int startLine = 0,
}) sync* {
  final lines = text.split('\n');
  String? fenceChar;
  var fenceLen = 0;
  var fenceLang = '';

  for (var i = startLine; i < lines.length; i++) {
    final line = lines[i].replaceFirst(RegExp(r'\r$'), '');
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
      yield (lineNumber: i + 1, text: line, fenceLang: fenceLang);
      continue;
    }

    final open = _open.firstMatch(line);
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

    yield (lineNumber: i + 1, text: line, fenceLang: null);
  }
}

typedef MarkdownHeading = ({int line, int level, String title, String anchor});

final _atxHeading = RegExp(r'^ {0,3}(#{1,6})\s+(.+?)\s*#*\s*$');

/// Lists the ATX headings of a markdown document's prose, each with its
/// 1-based line and the anchor GitHub gives it (`-1`, `-2` on repeats).
List<MarkdownHeading> markdownHeadings(String text) {
  final headings = <MarkdownHeading>[];
  final counts = <String, int>{};
  final lines = text.split('\n');
  var start = 0;
  if (lines.first.trim() == '---') {
    final end = lines.indexWhere((l) => l.trim() == '---', 1);
    if (end > 0) start = end + 1;
  }
  for (final entry in scanFencedMarkdownLines(text, startLine: start)) {
    if (entry.fenceLang != null) continue;
    final match = _atxHeading.firstMatch(entry.text);
    if (match == null) continue;
    final title = match.group(2)!;
    final slug = _headingSlug(title);
    final seen = counts[slug] ?? 0;
    counts[slug] = seen + 1;
    headings.add((
      line: entry.lineNumber,
      level: match.group(1)!.length,
      title: title,
      anchor: seen == 0 || slug.isEmpty ? slug : '$slug-$seen',
    ));
  }
  return headings;
}

String _headingSlug(String title) => title
    .replaceAllMapped(RegExp(r'\[([^\]]+)\]\([^)]+\)'), (m) => m.group(1)!)
    .replaceAll(RegExp('[`*]'), '')
    .trim()
    .toLowerCase()
    .replaceAll(RegExp('[^a-z0-9_ -]'), '')
    .replaceAll(' ', '-');
