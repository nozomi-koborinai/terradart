import 'dart:async';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:path/path.dart' as p;
import 'package:terradart_cli/src/cli.dart';
import 'package:terradart_cli/src/workflow.dart' show Console;
import 'package:terradart_codegen/src/cli/cli_runner.dart';
import 'package:test/test.dart';

import 'code_spans.dart';
import 'doc_snippets.dart' show agentDocuments;
import 'test_support.dart' show loadStringLedger;
import 'wrap_lanes.dart';

typedef MarkdownLink = ({int line, String target, bool inMarkdownFence});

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
List<String> docLinkTargets(String repoRoot) => [
  'README.md',
  ...agentDocuments(repoRoot),
];

/// Extracts markdown links (`[text](target)`, reference definitions, and bare
/// `terradart.dev/docs/...` URLs) from prose and `markdown`/`md` code fences.
List<MarkdownLink> extractMarkdownLinks(String text) {
  final out = <MarkdownLink>[];
  for (final (:lineNumber, text: line, :fenceLang) in scanFencedMarkdownLines(
    text,
  )) {
    if (fenceLang == null) {
      _scanMarkdownLine(line, lineNumber, inMarkdownFence: false, out: out);
    } else if (fenceLang == 'markdown' || fenceLang == 'md') {
      _scanMarkdownLine(line, lineNumber, inMarkdownFence: true, out: out);
    }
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
    // Link text that opened on an earlier line of the paragraph.
    if (text.startsWith('](', i)) {
      if (_parseDestination(text, i + 2, end) case final parsed?
          when parsed.target.isNotEmpty) {
        covered.add((i, parsed.afterClose));
        out.add((
          line: lineNumber,
          target: parsed.target,
          inMarkdownFence: inMarkdownFence,
        ));
        i = parsed.afterClose;
        continue;
      }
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
  for (final entry in scanFencedMarkdownLines(text, startLine: start)) {
    if (entry.fenceLang != null) continue;
    final heading = _atxHeading.firstMatch(entry.text);
    if (heading == null) continue;
    final slug = _slugifyHeading(heading.group(1)!);
    if (slug.isEmpty) continue;
    final seen = counts[slug] ?? 0;
    counts[slug] = seen + 1;
    anchors.add(seen == 0 ? slug : '$slug-$seen');
  }
  return anchors;
}

String _slugifyHeading(String raw) {
  final plain = raw
      .replaceAllMapped(RegExp(r'\[([^\]]+)\]\([^)]+\)'), (m) => m.group(1)!)
      .replaceAll('`', '')
      .replaceAll('*', '')
      .trim()
      .toLowerCase();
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

typedef DocCommand = ({int line, String command});

/// The commands of the `bash` / `sh` / `shell` fences of [source]: backslash
/// continuations joined, blank and comment lines left out.
List<DocCommand> shellCommands(String source) {
  final out = <DocCommand>[];
  final buf = StringBuffer();
  var start = 0;
  void flush() {
    final command = '$buf'.trim();
    buf.clear();
    if (command.isNotEmpty) out.add((line: start, command: command));
  }

  var previous = -1;
  for (final (:lineNumber, text: line, :fenceLang) in scanFencedMarkdownLines(
    source,
  )) {
    if (!const {'bash', 'sh', 'shell'}.contains(fenceLang)) {
      flush();
      previous = -1;
      continue;
    }
    if (previous != -1 && lineNumber != previous + 1) flush();
    previous = lineNumber;
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) {
      flush();
      continue;
    }
    if (buf.isEmpty) start = lineNumber;
    if (trimmed.endsWith(r'\')) {
      buf.write('${trimmed.substring(0, trimmed.length - 1)} ');
    } else {
      buf.write(trimmed);
      flush();
    }
  }
  flush();
  return out;
}

/// Checks the shell fences of [docs] (default: [agentDocuments]) for raw
/// `terradart wrap --provider <source>` invocations that omit lane flags
/// declared in `tool/providers.yaml`.
List<String> checkRawWrapCommands(String repoRoot, {List<String>? docs}) {
  final normRoot = p.normalize(p.absolute(repoRoot));
  final lanesBySource = {
    for (final lane in parseWrapLanes(
      File(p.join(normRoot, providersPath)).readAsStringSync(),
    ))
      lane.source: lane,
  };
  final violations = <String>[];

  for (final doc in docs ?? agentDocuments(normRoot)) {
    final source = File(p.join(normRoot, doc)).readAsStringSync();
    for (final (:line, :command) in shellCommands(source)) {
      for (final segment in command.split(RegExp(r'\s*(?:&&|\|\||;)\s*'))) {
        final cmd = segment.trim();
        if (cmd.isEmpty || !_rawWrapInvocation.hasMatch(cmd)) continue;
        final providerMatch = RegExp(
          r"""--provider(?:\s+|=)['"]?([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+)['"]?""",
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
            '$doc:$line: raw `wrap --provider ${lane.source}` '
            'command omits required lane flags (${missing.join(', ')}); use '
            '`dart tool/wrap_lanes.dart --lane ${lane.name} --gate regen|wrap`',
          );
        }
      }
    }
  }
  return violations;
}

const docLinksAllowPath = 'tool/doc_links_allow.yaml';

final _url = RegExp(r'[a-z][a-z0-9+.-]*://[^\s`<>)\]]+|\]\([^)\s]*\)');
final _pathToken = RegExp(
  r'(?<![\w./<>*$#:-])(?:[\w.*$-]|<[\w -]+>)(?:[\w.*$/-]|<[\w -]+>)*',
);
final _fileName = RegExp(
  r'[\w>*-]\.(?:dart|golden|hcl|json|mdc?|mdx|mjs|sh|tf|toml|ts|txt|ya?ml)$',
);
final _placeholder = RegExp(r'<[^>]*>|\$\w*|\*+/?');

/// Every file of the checkout git does not ignore, so a gate's local output
/// never makes a path look committed.
List<String> repositoryFiles(String repoRoot) {
  final r = Process.runSync('git', [
    'ls-files',
    '-z',
    '--cached',
    '--others',
    '--exclude-standard',
  ], workingDirectory: repoRoot);
  if (r.exitCode != 0) throw StateError('git ls-files failed: ${r.stderr}');
  return [
    for (final f in (r.stdout as String).split('\x00'))
      if (f.isNotEmpty && File(p.join(repoRoot, f)).existsSync()) f,
  ];
}

/// Fails on a path in [docs] that no file or directory of [files] has.
///
/// A path that starts at a top-level directory names it from the root. Any
/// other one is read only when it ends in `/` or in a file extension, and may
/// be the end of a path (`yaml_loader_test.dart`, `hints/`). Outside code every
/// path needs one of the two, since "examples/docs" there is two words.
/// `<name>`, `$name` and `*` stand for any name. [allow] maps a path the
/// repository does not hold to the reason; an entry no document needs fails.
List<String> checkDocPaths(
  String repoRoot, {
  required List<String> docs,
  required List<String> files,
  Map<String, String> allow = const {},
}) {
  final paths = <String>{};
  for (final f in files) {
    for (var at = f; at != '.'; at = p.posix.dirname(at)) {
      if (!paths.add(at)) break;
    }
  }
  final topLevel = {
    for (final f in files)
      if (f.contains('/')) f.substring(0, f.indexOf('/')),
  };
  final ends = {
    for (final path in paths)
      for (var i = 0; i >= 0; i = path.indexOf('/', i + 1))
        path.substring(i == 0 ? 0 : i + 1),
  };

  bool exists(String path) {
    final anchored = topLevel.contains(path.split('/').first);
    if (!path.contains(_placeholder)) {
      return (anchored ? paths : ends).contains(path);
    }
    final pattern = StringBuffer('^');
    var from = 0;
    for (final m in _placeholder.allMatches(path)) {
      pattern
        ..write(RegExp.escape(path.substring(from, m.start)))
        ..write(switch (m.group(0)!) {
          '**/' => '(?:.*/)?',
          '**' => '.*',
          '*/' => '[^/]*/',
          _ => '[^/]*',
        });
      from = m.end;
    }
    pattern.write('${RegExp.escape(path.substring(from))}\$');
    return (anchored ? paths : ends).any(RegExp('$pattern').hasMatch);
  }

  final known = <String, bool>{};
  final used = <String>{};
  final violations = <String>{};
  for (final doc in docs) {
    final raw = File(p.join(repoRoot, doc)).readAsStringSync().split('\n');
    final (:lines, :spans) = scanMarkdown(raw);
    for (final (line, text, code) in [
      for (final (i, (:prose, :fence)) in lines.indexed)
        if (prose != null || fence != null)
          (i + 1, prose ?? raw[i], fence != null),
      for (final (:line, :code) in spans) (line, code, true),
    ]) {
      for (final m in _pathToken.allMatches(text.replaceAll(_url, ' '))) {
        final token = m
            .group(0)!
            .replaceFirst(RegExp(r'^(?:\.\.?/)+'), '')
            .replaceFirst(RegExp(r'[.-]+$'), '');
        final directory = token.endsWith('/');
        final path = directory ? token.substring(0, token.length - 1) : token;
        final read =
            directory ||
            _fileName.hasMatch(path) ||
            code && topLevel.contains(path.split('/').first);
        if (path.isEmpty || !read) continue;
        final package = RegExp(r'^(terradart_\w+)/(.+)$').firstMatch(path);
        if (known[path] ??=
            exists(path) ||
            package != null &&
                exists('packages/${package[1]}/lib/${package[2]}')) {
          continue;
        }
        if (allow.containsKey(path)) {
          used.add(path);
        } else {
          violations.add('$doc:$line: `$path` is not in the repository');
        }
      }
    }
  }
  return [
    ...violations,
    for (final path in allow.keys)
      if (!used.contains(path))
        '$docLinksAllowPath: no guide names `$path`, or it exists; delete the '
            'entry',
  ];
}

final _flag = RegExp(r'^--([a-z][\w-]*)');

/// The flags [source], a `tool/*.dart` script, compares its arguments with.
Set<String> dartScriptFlags(String source) {
  final visitor = _FlagVisitor();
  parseString(content: source, throwIfDiagnostics: false).unit.accept(visitor);
  return {
    ...visitor.flags,
    for (final (map, key) in visitor.reads)
      if (visitor.splits.contains(map) ||
          visitor.splits.contains(visitor.calls[map]))
        key,
  };
}

final class _FlagVisitor extends RecursiveAstVisitor<void> {
  final flags = <String>{};

  /// Every `map['key']` read of a variable.
  final reads = <(String, String)>{};

  /// The variables and functions that split each `--name=value` into a map,
  /// whose keys are flags.
  final splits = <String>{};

  /// Variables to the function that returns their value.
  final calls = <String, String>{};

  void _add(AstNode? node) {
    if (node is! SimpleStringLiteral) return;
    final flag = RegExp(r'^--([a-z][\w-]*)=?$').firstMatch(node.value);
    if (flag != null) flags.add(flag[1]!);
  }

  @override
  void visitConstantPattern(ConstantPattern node) {
    _add(node.expression);
    super.visitConstantPattern(node);
  }

  @override
  void visitBinaryExpression(BinaryExpression node) {
    if (node.operator.type == TokenType.EQ_EQ) _add(node.rightOperand);
    super.visitBinaryExpression(node);
  }

  @override
  void visitIndexExpression(IndexExpression node) {
    if ((node.target, node.index) case (
      SimpleIdentifier(name: final map),
      SimpleStringLiteral(value: final key),
    )) {
      reads.add((map, key));
    }
    super.visitIndexExpression(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    if (node.initializer case MethodInvocation(
      target: null,
      :final methodName,
    )) {
      calls[node.name.lexeme] = methodName.name;
    }
    super.visitVariableDeclaration(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final first = node.argumentList.arguments.firstOrNull;
    switch (node.methodName.name) {
      case 'contains' || 'indexOf' || 'startsWith':
        _add(first);
        if (first case SimpleStringLiteral(value: '--')) {
          final holder =
              node.thisOrAncestorOfType<VariableDeclaration>()?.name ??
              node.thisOrAncestorOfType<FunctionDeclaration>()?.name;
          if (holder != null) splits.add(holder.lexeme);
        }
      case 'addFlag' || 'addMultiOption' || 'addOption':
        if (first case SimpleStringLiteral(:final value)) flags.add(value);
    }
    super.visitMethodInvocation(node);
  }
}

/// The flags the `case` labels of [source], a `tool/*.sh` script, name.
Set<String> shellScriptFlags(String source) => {
  for (final label in RegExp(
    r'^\s*(-[^()#]*)\)',
    multiLine: true,
  ).allMatches(source))
    for (final flag in RegExp(r'--([a-z][\w-]*)').allMatches(label[1]!))
      flag[1]!,
};

/// The flags of each command of `terradart-codegen` and of `terradart`, by
/// command path (`wrap`, `state migrate`), with `''` for the global ones.
///
/// The maintainer guides call both `terradart`, so one map holds both.
Future<Map<String, Set<String>>> terradartCommands() async {
  final codegen = buildCliRunner();
  final out = <String, Set<String>>{
    '': codegen.argParser.options.keys.toSet(),
    for (final MapEntry(key: name, value: command) in codegen.commands.entries)
      name: command.argParser.options.keys.toSet(),
    // `terradart` answers it before the parser, so no usage text names it.
    'help': {'list'},
  };
  Future<void> read(List<String> path) async {
    final usage = StringBuffer();
    final code = await runZoned(
      () => runTerradartWith(
        [...path, '--help'],
        console: Console(out: usage.writeln, err: usage.writeln),
        environment: const {},
      ),
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, line) => usage.writeln(line),
      ),
    );
    if (code != 0) throw StateError('terradart ${path.join(' ')}: $usage');
    final options = '$usage'.split('\nExamples:\n').first;
    (out[path.join(' ')] ??= {}).addAll([
      for (final m in RegExp(
        r'^ *(?:-\w, )?--(?:\[no-\])?([a-z][\w-]*)',
        multiLine: true,
      ).allMatches(options))
        m[1]!,
    ]);
    final subcommands = RegExp(
      r'^Available (?:sub)?commands:\n((?:  .*\n)+)',
      multiLine: true,
    ).firstMatch(options);
    for (final m in RegExp(
      r'^  ([a-z][\w-]*)',
      multiLine: true,
    ).allMatches(subcommands?[1] ?? '')) {
      if (m[1] != 'help') await read([...path, m[1]!]);
    }
  }

  await read(const []);
  return out;
}

final _commandBreak = RegExp(r'&&|\|\||\$\(|[;|()]');
final _toolScript = RegExp(r'^(?:\./)?(?:tool/)?(\w+)(\.dart|\.sh)?$');
const _executables = {'terradart', 'terradart-codegen', 'terradart-migrate'};

/// Fails on a `terradart` command, or a `--flag` of one or of a `tool/`
/// script, that does not exist, in the code spans and shell fences of [docs].
///
/// The flags of other programs are not read. A span that is only a flag
/// passes when a command of this repository, or another program the same
/// document runs, takes it.
List<String> checkDocCommands(
  String repoRoot, {
  required List<String> docs,
  required Map<String, Set<String>> commands,
}) {
  final scripts = <String, Set<String>?>{};
  Set<String>? scriptFlags(String name, String extension) =>
      scripts.putIfAbsent('$name$extension', () {
        final file = File(p.join(repoRoot, 'tool', '$name$extension'));
        if (!file.existsSync()) return null;
        final source = file.readAsStringSync();
        return extension == '.sh'
            ? shellScriptFlags(source)
            : dartScriptFlags(source);
      });

  Set<String>? toolFlags(String word) {
    final m = _toolScript.firstMatch(word);
    if (m == null) return null;
    return m[2] != null
        ? scriptFlags(m[1]!, m[2]!)
        : scriptFlags(m[1]!, '.dart') ?? scriptFlags(m[1]!, '.sh');
  }

  late final own = {
    for (final flags in commands.values) ...flags,
    for (final f in Directory(p.join(repoRoot, 'tool')).listSync())
      ...?toolFlags(p.basename(f.path)),
  };

  bool takes(Set<String> flags, String flag) =>
      flags.contains(flag) ||
      flag.startsWith('no-') && flags.contains(flag.substring(3));

  final violations = <String>[];
  for (final doc in docs) {
    final source = File(p.join(repoRoot, doc)).readAsStringSync();
    final bare = <({int line, String flag})>[];
    final foreign = <String>{};

    void check(int line, String text) {
      final words = [
        for (final w in text.replaceFirst(RegExp(r'(^|\s)#.*$'), '').split(' '))
          if (w.replaceAll(RegExp('[\'"]'), '') case final word
              when word.isNotEmpty)
            word,
      ];
      while (words.isNotEmpty && RegExp(r'^\w+=').hasMatch(words.first)) {
        words.removeAt(0);
      }
      if (words.isEmpty) return;
      final flags = [
        for (final w in words)
          if (_flag.firstMatch(w) case final m?) m[1]!,
      ];
      if (words.first.startsWith('--')) {
        bare.addAll([for (final flag in flags) (line: line, flag: flag)]);
        return;
      }

      var at = 0;
      if (words[at] == 'dart' && words.length > 1) at++;
      if (words[at] == 'run' && words.length > at + 1) at++;
      final program = words[at].split(':').last;
      final rest = words.sublist(at + 1);
      final String name;
      final Set<String> known;
      if (_executables.contains(program) ||
          program.endsWith('bin/terradart.dart') ||
          commands.containsKey(program) && flags.isNotEmpty && at == 0) {
        final path = [
          if (program == 'terradart-migrate')
            'migrate'
          else if (commands.containsKey(program))
            program,
          ...rest.skipWhile((w) => w.startsWith('-')),
        ];
        var depth = path.length;
        while (depth > 0 && !commands.containsKey(path.take(depth).join(' '))) {
          depth--;
        }
        final command = path.take(depth).join(' ');
        final takesCommand =
            depth == 0 || commands.keys.any((c) => c.startsWith('$command '));
        if (takesCommand &&
            depth < path.length &&
            RegExp(r'^[a-z][\w-]*$').hasMatch(path[depth])) {
          final given = path.take(depth + 1).join(' ');
          violations.add('$doc:$line: `terradart $given` is no command');
          return;
        }
        name = ['terradart', ...path.take(depth)].join(' ');
        known = {...commands['']!, ...commands[command]!};
      } else if (toolFlags(program) case final script?
          when flags.isNotEmpty || program.contains('.')) {
        name = p.basename(program);
        known = script;
      } else {
        foreign.addAll(flags);
        return;
      }
      for (final flag in flags) {
        if (flag == 'help' || takes(known, flag)) continue;
        violations.add('$doc:$line: `$name` has no flag `--$flag`');
      }
    }

    for (final (:line, code: command) in [
      ...scanMarkdown(source.split('\n')).spans,
      for (final (:line, :command) in shellCommands(source))
        (line: line, code: command),
    ]) {
      for (final segment in command.split(_commandBreak)) {
        check(line, segment.trim());
      }
    }
    for (final (:line, :flag) in bare) {
      if (!takes(own, flag) && !foreign.contains(flag)) {
        violations.add(
          '$doc:$line: no command or tool/ script has a flag `--$flag`',
        );
      }
    }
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
      'keeps leading, trailing, and doubled underscores and dedupes with -1/-2',
      () {
        final md = [
          '# _catalog',
          '## `_catalog`',
          '## _catalog',
          '## trailing_',
          '## __name__',
          '## foo__bar',
          '## Hello, World! (v2)',
        ].join('\n');
        expect(headingAnchors(md), {
          '_catalog',
          '_catalog-1',
          '_catalog-2',
          'trailing_',
          '__name__',
          'foo__bar',
          'hello-world-v2',
        });
      },
    );
  });

  test('a link whose text wraps across lines is read', () {
    expect(
      extractMarkdownLinks('See [the release\nguide](RELEASE.md) first.\n'),
      [(line: 2, target: 'RELEASE.md', inMarkdownFence: false)],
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

  group('checkRawWrapCommands', () {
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
      final violations = checkRawWrapCommands(
        tmp.path,
        docs: ['.agents/skills/s/SKILL.md'],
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

  group('checkDocPaths', () {
    const files = [
      '.gitignore',
      'examples/kms_quickstart/bin/infra.dart',
      'packages/terradart_google/lib/provider.dart',
      'tool/agent_verify.sh',
      'tool/providers.yaml',
    ];

    List<String> check(String text, {Map<String, String> allow = const {}}) {
      final tmp = Directory.systemTemp.createTempSync('doc_paths_test_');
      addTearDown(() => tmp.deleteSync(recursive: true));
      File(p.join(tmp.path, 'GUIDE.md')).writeAsStringSync(text);
      return checkDocPaths(
        tmp.path,
        docs: ['GUIDE.md'],
        files: files,
        allow: allow,
      );
    }

    test('passes on a path from the root, the end of one, a pattern and a '
        'package library', () {
      expect(
        check('''
Run `tool/agent_verify.sh`, read providers.yaml and `./tool/providers.yaml:12`.
`examples/<name>/bin/infra.dart`, `examples/*_quickstart/`, `tool/**`, `bin/`,
`packages/terradart_<provider>`, `terradart_google/provider.dart`.
'''),
        isEmpty,
      );
    });

    test('fails with file and line on a path that does not exist', () {
      expect(
        check('''
Prose names tool/gone.sh.

`tool/providers.yml`, `examples/<name>/lib/`, `gone_test.dart`,
`packages/terradart_gone`

```bash
cd packages/gone && dart run bin/gone.dart
```
'''),
        unorderedEquals([
          'GUIDE.md:1: `tool/gone.sh` is not in the repository',
          'GUIDE.md:3: `tool/providers.yml` is not in the repository',
          'GUIDE.md:3: `examples/<name>/lib` is not in the repository',
          'GUIDE.md:3: `gone_test.dart` is not in the repository',
          'GUIDE.md:4: `packages/terradart_gone` is not in the repository',
          'GUIDE.md:7: `packages/gone` is not in the repository',
          'GUIDE.md:7: `bin/gone.dart` is not in the repository',
        ]),
      );
    });

    test('leaves names that are no path of the repository alone', () {
      expect(
        check('''
The examples/docs debt, `hashicorp/google`, `roles/viewer`, `package:my_app/x`,
https://example.com/tool/gone.sh, (#80/#659), `Stack.synth`, e.g. this.
'''),
        isEmpty,
      );
    });

    test('an allow-list entry passes its path and fails when stale', () {
      expect(
        check('Writes `out/a.json`.', allow: {'out/a.json': 'output'}),
        isEmpty,
      );
      expect(check('Nothing.', allow: {'out/a.json': 'output'}), [
        startsWith('$docLinksAllowPath: no guide names `out/a.json`'),
      ]);
    });
  });

  group('checkDocCommands', () {
    const commands = {
      '': {'verbose'},
      'plan': {'env'},
      'state': <String>{},
      'state migrate': {'force'},
      'wrap': {'check', 'format'},
    };

    List<String> check(String text) {
      final tmp = Directory.systemTemp.createTempSync('doc_commands_test_');
      addTearDown(() => tmp.deleteSync(recursive: true));
      File(p.join(tmp.path, 'GUIDE.md')).writeAsStringSync(text);
      File(p.join(tmp.path, 'tool', 'lanes.dart'))
        ..createSync(recursive: true)
        ..writeAsStringSync(
          "void main(List<String> a) => a.contains('--gate');",
        );
      File(
        p.join(tmp.path, 'tool', 'verify.sh'),
      ).writeAsStringSync('case "\$1" in\n  --quick) quick=1 ;;\nesac\n');
      return checkDocCommands(tmp.path, docs: ['GUIDE.md'], commands: commands);
    }

    test('passes on commands and flags that exist', () {
      expect(
        check('''
`terradart plan --env <name>`, `terradart state migrate --force --verbose`,
`wrap --check`, `--no-format`, `dart tool/lanes.dart --gate wrap`,
`verify.sh --quick`, `terradart <command>`, `--other`, `terradart state`,
`terradart state <subcommand>`, `terradart plan prod --env x`

```bash
cd x && dart run terradart_codegen:terradart wrap \\
  --check # --not-a-flag
some_tool --other
tool/verify.sh --quick
```
'''),
        isEmpty,
      );
    });

    test('fails with file and line on a command or flag that is gone', () {
      expect(
        check('''
`terradart codegen`, `terradart --env <name>`, `wrap --gone`,
`dart tool/lanes.dart --lane`, `--nowhere`, `terradart state nope`

```bash
cd x && dart run bin/terradart.dart wrap \\
  --stale
tool/verify.sh --full
```
'''),
        unorderedEquals([
          'GUIDE.md:1: `terradart codegen` is no command',
          'GUIDE.md:1: `terradart` has no flag `--env`',
          'GUIDE.md:1: `terradart wrap` has no flag `--gone`',
          'GUIDE.md:2: `lanes.dart` has no flag `--lane`',
          'GUIDE.md:2: `terradart state nope` is no command',
          'GUIDE.md:2: no command or tool/ script has a flag `--nowhere`',
          'GUIDE.md:5: `terradart wrap` has no flag `--stale`',
          'GUIDE.md:7: `verify.sh` has no flag `--full`',
        ]),
      );
    });

    test('reads the flags a script compares, not the ones it passes on', () {
      expect(
        dartScriptFlags(r'''
void main(List<String> args) {
  if (args.contains('--fix')) run(['build', '--release']);
  for (final a in args) {
    if (a == '--all' || a.startsWith('--lane=')) {}
    switch (a) {
      case '--gate':
    }
  }
  ArgParser().addOption('output');
}
'''),
        {'fix', 'all', 'lane', 'gate', 'output'},
      );
    });

    test('reads the flags a script splits into a map, not the keys of its '
        'other maps', () {
      const split = "{for (final a in args) if (a.startsWith('--')) a: a}";
      expect(
        dartScriptFlags('''
void main(List<String> args) {
  final flags = $split;
  final doc = loadYaml(flags['base']);
  print(doc['providers']);
}
'''),
        {'base'},
      );
      expect(
        dartScriptFlags('''
void main(List<String> args) {
  final given = _split(args);
  print(jsonDecode(given['base'])['added']);
}

Map<String, String> _split(List<String> args) => $split;
'''),
        {'base'},
      );
    });

    test('reads the commands and flags of both CLIs', () async {
      final commands = await terradartCommands();
      expect(commands['wrap'], containsAll(['check', 'provider']));
      expect(commands['plan'], contains('env'));
      expect(commands, contains('state migrate'));
      expect(commands['help'], contains('list'));
      expect(commands, isNot(contains('codegen')));
    });
  });

  test('every root guide, skill and rule is checked, a new one with no '
      'edit', () {
    expect(
      agentDocuments(Directory.current.path),
      containsAll([
        '.agents/skills/terradart-ship-wave/SKILL.md',
        '.cursor/rules/terradart.mdc',
        'AGENTS.md',
        'CONTEXT.md',
        'CONTRIBUTING.md',
        'RELEASE.md',
      ]),
    );
    final tmp = Directory.systemTemp.createTempSync('agent_documents_test_');
    addTearDown(() => tmp.deleteSync(recursive: true));
    for (final f in [
      '.agents/skills/new/SKILL.md',
      '.agents/skills/new/references/more.md',
      '.cursor/rules/new.mdc',
      'CHANGELOG.md',
      'NEW.md',
      'README.md',
    ]) {
      File(p.join(tmp.path, f))
        ..createSync(recursive: true)
        ..writeAsStringSync('');
    }
    expect(agentDocuments(tmp.path), [
      '.agents/skills/new/SKILL.md',
      '.agents/skills/new/references/more.md',
      '.cursor/rules/new.mdc',
      'NEW.md',
    ]);
  });

  test('all local links and terradart.dev/docs URLs across README.md and every '
      'agent or maintainer guide resolve', () {
    final violations = checkDocLinks(Directory.current.path);
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test(
    'guide shell snippets do not omit required lane flags on raw wrap commands',
    () {
      final violations = checkRawWrapCommands(Directory.current.path);
      expect(violations, isEmpty, reason: violations.join('\n'));
    },
  );

  test('every path an agent or maintainer guide names exists', () {
    final root = Directory.current.path;
    final violations = checkDocPaths(
      root,
      docs: agentDocuments(root),
      files: repositoryFiles(root),
      allow: loadStringLedger(docLinksAllowPath),
    );
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('every command and flag an agent or maintainer guide names '
      'exists', () async {
    final root = Directory.current.path;
    final violations = checkDocCommands(
      root,
      docs: agentDocuments(root),
      commands: await terradartCommands(),
    );
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
