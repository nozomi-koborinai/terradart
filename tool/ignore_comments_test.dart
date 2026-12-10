import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:terradart_codegen/src/codegen/barrels/barrel_emitter.dart';
import 'package:terradart_codegen/src/codegen/generated_file_header.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'wrap_lanes.dart';

const _allowlistPath = 'tool/ignore_comments_allow.yaml';
const _scanRoots = ['packages', 'tool', 'examples', 'cookbook'];
const _skipDirSegments = {'.dart_tool', 'build', 'node_modules'};

final _quickIgnorePattern = RegExp(r'//\s*ignore(?:_for_file)?:');
final _ignoreDirective = RegExp(r'^//\s*(ignore(?:_for_file)?)\s*:\s*(.*)$');
final _diagnosticCode = RegExp(r'^[A-Za-z0-9_=-]+');

const _generatedHeaders = <String, String>{
  'wrap': '// GENERATED FILE - DO NOT EDIT',
  'app_exports': '// GENERATED CODE - DO NOT MODIFY BY HAND',
  'coverage_stack': '// GENERATED — dart tool/coverage_stack.dart',
};

typedef IgnoreOccurrence = ({
  String path,
  int line,
  String directive,
  String code,
  String? generatedKind,
});

typedef IgnoreAllowlist = ({
  Map<String, Map<String, String>> files,
  Map<String, Map<String, String>> generated,
});

final _wrapGeneratedPath = RegExp(
  r'^packages/terradart_[^/]+/lib/src/.+\.dart$',
);
final _appExportsPath = RegExp(r'/lib/generated/[^/]+\.app\.dart$');
final _coverageStackPath = RegExp(
  r'^examples/[^/]+_leftover_quickstart/lib/main\.dart$',
);

/// Identifies a file's generated-file category strictly from both its path
/// shape and its first line, or returns `null` for hand-written files.
String? generatedKindOf(String path, String source) {
  final newline = source.indexOf('\n');
  final firstLine = (newline == -1 ? source : source.substring(0, newline))
      .trimRight();
  if (_wrapGeneratedPath.hasMatch(path) &&
      firstLine.startsWith(_generatedHeaders['wrap']!)) {
    return 'wrap';
  }
  if (_appExportsPath.hasMatch(path) &&
      firstLine.startsWith(_generatedHeaders['app_exports']!)) {
    return 'app_exports';
  }
  if (_coverageStackPath.hasMatch(path) &&
      firstLine.startsWith(_generatedHeaders['coverage_stack']!)) {
    return 'coverage_stack';
  }
  return null;
}

/// Parses `tool/ignore_comments_allow.yaml` into structured file and generated
/// allowlists, throwing a [FormatException] on missing or blank reasons.
IgnoreAllowlist parseIgnoreAllowlist(String yamlText) {
  final doc = loadYaml(yamlText);
  if (doc == null) {
    return (files: const {}, generated: const {});
  }
  if (doc is! YamlMap) {
    throw const FormatException('$_allowlistPath must be a YAML map');
  }
  for (final key in doc.keys) {
    if (key != 'files' && key != 'generated') {
      throw FormatException('$_allowlistPath: unknown top-level key "$key"');
    }
  }

  Map<String, Map<String, String>> parseSection(String section) {
    final raw = doc[section];
    if (raw == null) return const {};
    if (raw is! YamlMap) {
      throw FormatException('$_allowlistPath: "$section" must be a YAML map');
    }
    final out = <String, Map<String, String>>{};
    for (final MapEntry(:key, :value) in raw.entries) {
      final scope = '$key';
      if (section == 'generated' && !_generatedHeaders.containsKey(scope)) {
        throw FormatException(
          '$_allowlistPath: unknown generated category "$scope" '
          '(known: ${_generatedHeaders.keys.join(', ')})',
        );
      }
      if (value is! YamlMap || value.isEmpty) {
        throw FormatException(
          '$_allowlistPath: $section.$scope must map diagnostic codes to '
          'reasons',
        );
      }
      final codes = <String, String>{};
      for (final MapEntry(key: codeKey, value: reasonVal) in value.entries) {
        final code = '$codeKey'.trim();
        final reason = reasonVal is String ? reasonVal.trim() : '';
        if (code.isEmpty) {
          throw FormatException(
            '$_allowlistPath: empty diagnostic code under $section.$scope',
          );
        }
        if (reason.isEmpty) {
          throw FormatException(
            '$_allowlistPath: $section.$scope.$code must have a non-empty '
            'reason',
          );
        }
        codes[code] = reason;
      }
      out[scope] = codes;
    }
    return out;
  }

  return (files: parseSection('files'), generated: parseSection('generated'));
}

/// Extracts all diagnostic codes from a single `// ignore:` or
/// `// ignore_for_file:` comment lexeme. Returns `null` if [commentText] is
/// not an ignore directive.
({String directive, List<String> codes})? parseIgnoreComment(
  String commentText,
) {
  final trimmed = commentText.trim();
  if (trimmed.startsWith('///')) return null;
  final match = _ignoreDirective.firstMatch(trimmed);
  if (match == null) return null;
  final directive = match.group(1)!;
  var payload = match.group(2)!;
  final trailingComment = payload.indexOf('//');
  if (trailingComment != -1) {
    payload = payload.substring(0, trailingComment);
  }
  final codes = <String>[];
  for (final rawPart in payload.split(',')) {
    final part = rawPart.trim();
    if (part.isEmpty) continue;
    final codeMatch = _diagnosticCode.firstMatch(part);
    codes.add(codeMatch?.group(0) ?? part);
  }
  if (codes.isEmpty) {
    codes.add('<empty>');
  }
  return (directive: directive, codes: codes);
}

/// Extracts all real `// ignore:` / `// ignore_for_file:` occurrences from
/// [source] using the Dart analyzer's token stream (ignoring string literals
/// and doc comments).
List<IgnoreOccurrence> extractIgnoreComments(String path, String source) {
  if (!_quickIgnorePattern.hasMatch(source)) return const [];
  final kind = generatedKindOf(path, source);
  final parsed = parseString(
    content: source,
    featureSet: FeatureSet.latestLanguageVersion(),
    throwIfDiagnostics: false,
  );
  final out = <IgnoreOccurrence>[];
  Token? token = parsed.unit.beginToken;
  while (token != null) {
    Token? comment = token.precedingComments;
    while (comment != null) {
      final parsedComment = parseIgnoreComment(comment.lexeme);
      if (parsedComment != null) {
        final line = parsed.lineInfo.getLocation(comment.offset).lineNumber;
        for (final code in parsedComment.codes) {
          out.add((
            path: path,
            line: line,
            directive: parsedComment.directive,
            code: code,
            generatedKind: kind,
          ));
        }
      }
      comment = comment.next;
    }
    if (token.isEof) break;
    token = token.next;
  }
  return out;
}

/// Fast path for `wrap`-generated files: if every line matching an ignore
/// comment is already allowlisted under `generated.wrap` or `files[path]`,
/// avoids parsing thousands of large generated ASTs. Falls back to
/// [extractIgnoreComments] on any unallowlisted match so string literals never
/// cause false positives.
List<IgnoreOccurrence> _extractForScan(
  String path,
  String source,
  IgnoreAllowlist allowlist,
) {
  if (!_quickIgnorePattern.hasMatch(source)) return const [];
  final kind = generatedKindOf(path, source);
  if (kind != 'wrap') {
    return extractIgnoreComments(path, source);
  }
  final wrapAllowed = allowlist.generated['wrap'] ?? const {};
  final fileAllowed = allowlist.files[path] ?? const {};
  final lines = source.split('\n');
  final fastMatches = <IgnoreOccurrence>[];
  for (var i = 0; i < lines.length; i++) {
    final lineText = lines[i];
    final match = _quickIgnorePattern.firstMatch(lineText);
    if (match == null) continue;
    final commentSlice = lineText.substring(match.start);
    final parsed = parseIgnoreComment(commentSlice);
    if (parsed == null) continue;
    for (final code in parsed.codes) {
      if (!wrapAllowed.containsKey(code) && !fileAllowed.containsKey(code)) {
        return extractIgnoreComments(path, source);
      }
      fastMatches.add((
        path: path,
        line: i + 1,
        directive: parsed.directive,
        code: code,
        generatedKind: kind,
      ));
    }
  }
  return fastMatches;
}

/// Checks [occurrences] against [allowlist], returning violations for:
/// 1. Any ignore comment not covered by `files:` or `generated:`, and
/// 2. Any allowlist entry that matched no live ignore comment (stale entry).
List<String> ignoreCommentViolations(
  Iterable<IgnoreOccurrence> occurrences,
  IgnoreAllowlist allowlist,
) {
  final violations = <String>[];
  final usedFileEntries = <(String, String)>{};
  final usedGeneratedEntries = <(String, String)>{};

  for (final occ in occurrences) {
    final fileMap = allowlist.files[occ.path];
    if (fileMap != null && fileMap.containsKey(occ.code)) {
      usedFileEntries.add((occ.path, occ.code));
      continue;
    }
    final kind = occ.generatedKind;
    if (kind != null) {
      final genMap = allowlist.generated[kind];
      if (genMap != null && genMap.containsKey(occ.code)) {
        usedGeneratedEntries.add((kind, occ.code));
        continue;
      }
    }
    violations.add(
      '${occ.path}:${occ.line}: unallowlisted `// ${occ.directive}: '
      '${occ.code}` — fix the underlying diagnostic, or document a justified '
      'exception with a reason in $_allowlistPath.',
    );
  }

  for (final MapEntry(key: path, value: codes) in allowlist.files.entries) {
    for (final code in codes.keys) {
      if (!usedFileEntries.contains((path, code))) {
        violations.add(
          '$_allowlistPath: stale files entry `$path` -> `$code` '
          '(no matching ignore comment found; remove it).',
        );
      }
    }
  }
  for (final MapEntry(key: kind, value: codes) in allowlist.generated.entries) {
    for (final code in codes.keys) {
      if (!usedGeneratedEntries.contains((kind, code))) {
        violations.add(
          '$_allowlistPath: stale generated entry `$kind` -> `$code` '
          '(no matching ignore comment found; remove it).',
        );
      }
    }
  }
  return violations;
}

List<File> _collectDartFiles() {
  final files = <File>[];
  for (final root in _scanRoots) {
    final dir = Directory(root);
    if (!dir.existsSync()) continue;
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final normalized = entity.path.replaceAll(r'\', '/');
      final segments = normalized.split('/');
      if (segments.any(_skipDirSegments.contains)) continue;
      files.add(entity);
    }
  }
  files.sort((a, b) => a.path.compareTo(b.path));
  return files;
}

void main() {
  test('extractIgnoreComments parses inline, file-wide, and list ignores '
      'while skipping strings and doc comments', () {
    const source = '''
// ignore_for_file: unused_import, type=lint
/// Doc mentioning // ignore: avoid_print
void main() {
  const s = '// ignore: avoid_print';
  // ignore: invalid_use_of_protected_member // rationale
  final x = s;
}
''';
    final found = extractIgnoreComments('packages/foo/lib/a.dart', source);
    expect(found.map((o) => (o.line, o.directive, o.code, o.generatedKind)), [
      (1, 'ignore_for_file', 'unused_import', null),
      (1, 'ignore_for_file', 'type=lint', null),
      (5, 'ignore', 'invalid_use_of_protected_member', null),
    ]);
  });

  test(
    'parseIgnoreAllowlist rejects missing reasons and unknown categories',
    () {
      expect(
        () => parseIgnoreAllowlist('''
files:
  packages/a/lib/a.dart:
    avoid_print: ""
'''),
        throwsFormatException,
      );
      expect(
        () => parseIgnoreAllowlist('''
generated:
  bogus:
    avoid_print: some reason
'''),
        throwsFormatException,
      );
    },
  );

  test('ignoreCommentViolations flags unallowlisted and stale entries', () {
    final allowlist = parseIgnoreAllowlist('''
files:
  packages/a/lib/kept.dart:
    deprecated_member_use: kept with reason
  packages/a/lib/stale.dart:
    avoid_print: no longer present
generated:
  wrap:
    prefer_relative_imports: generated header
''');
    final occurrences = [
      ...extractIgnoreComments(
        'packages/a/lib/kept.dart',
        '// ignore: deprecated_member_use\nvoid f() {}\n',
      ),
      ...extractIgnoreComments(
        'packages/a/lib/new_offender.dart',
        '// ignore_for_file: avoid_print\nvoid g() {}\n',
      ),
      ...extractIgnoreComments(
        'packages/terradart_google/lib/src/x.dart',
        '// GENERATED FILE - DO NOT EDIT\n'
            '// ignore_for_file: prefer_relative_imports\n'
            'void h() {}\n',
      ),
    ];

    final violations = ignoreCommentViolations(occurrences, allowlist);
    expect(violations, [
      contains('packages/a/lib/new_offender.dart:1: unallowlisted'),
      contains(
        'stale files entry `packages/a/lib/stale.dart` -> `avoid_print`',
      ),
    ]);
  });

  test('hand-written file cannot match a generated allowlist entry', () {
    final allowlist = parseIgnoreAllowlist('''
generated:
  wrap:
    prefer_relative_imports: generated header
''');
    final occurrences = extractIgnoreComments(
      'packages/terradart_google/lib/hand.dart',
      '// ignore_for_file: prefer_relative_imports\nvoid f() {}\n',
    );
    final violations = ignoreCommentViolations(occurrences, allowlist);
    expect(violations, hasLength(2));
    expect(violations[0], contains('unallowlisted'));
    expect(violations[1], contains('stale generated entry'));
  });

  test('generatedFileHeader and barrelFileHeader carry no ignore comments', () {
    expect(
      extractIgnoreComments(
        'packages/terradart_codegen/lib/src/codegen/generated_file_header.dart',
        generatedFileHeader,
      ),
      isEmpty,
      reason:
          'Generated wrappers must satisfy prefer_relative_imports and other '
          'lints directly instead of suppressing them in the file header.',
    );
    expect(
      extractIgnoreComments(
        'packages/terradart_codegen/lib/src/codegen/barrels/barrel_emitter.dart',
        barrelFileHeader,
      ),
      isEmpty,
    );
  });

  test('every ignore comment across the repository is allowlisted with a '
      'reason and no allowlist entry is stale', () {
    final allowlist = parseIgnoreAllowlist(
      File(_allowlistPath).readAsStringSync(),
    );
    final occurrences = <IgnoreOccurrence>[];
    for (final file in _collectDartFiles()) {
      final path = file.path.replaceAll(r'\', '/');
      occurrences.addAll(
        _extractForScan(path, file.readAsStringSync(), allowlist),
      );
    }
    expect(ignoreCommentViolations(occurrences, allowlist), isEmpty);
  });

  test('no provider package lib/ file uses a self-package import', () {
    final lanePackages = {
      for (final lane in parseWrapLanes(File(providersPath).readAsStringSync()))
        lane.outputPackage.split('/').last,
    };
    final selfImports = <String>[];
    final selfImportPattern = RegExp(
      r'''^\s*import\s+['"]package:(terradart_[^/'"]+)/''',
      multiLine: true,
    );
    for (final file in _collectDartFiles()) {
      final path = file.path.replaceAll(r'\', '/');
      final match = RegExp(
        r'^packages/(terradart_[^/]+)/lib/',
      ).firstMatch(path);
      if (match == null) continue;
      final pkg = match.group(1)!;
      if (!lanePackages.contains(pkg)) continue;
      final content = file.readAsStringSync();
      for (final imp in selfImportPattern.allMatches(content)) {
        if (imp.group(1) == pkg) {
          selfImports.add('$path: ${imp.group(0)!.trim()}');
        }
      }
    }
    expect(
      selfImports,
      isEmpty,
      reason:
          'Use relative imports inside lib/ so prefer_relative_imports passes '
          'on both hand-written and generated code.',
    );
  });
}
