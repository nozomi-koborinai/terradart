import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

const _labelerPath = '.github/labeler.yml';

const _changedFilesGlobKeys = {
  'any-glob-to-any-file',
  'any-glob-to-all-files',
  'all-globs-to-any-file',
  'all-globs-to-all-files',
};

final _globMetaPattern = RegExp(r'[*?\[\]{}]|[@+!?*]\(');

/// Returns whether [pattern] is an exact file or directory path rather than a
/// glob, negation, or wildcard pattern.
bool isExactLabelerPath(String pattern) {
  if (pattern.isEmpty || pattern.startsWith('!')) return false;
  return !_globMetaPattern.hasMatch(pattern);
}

/// Extracts `(label, pattern)` entries from every `changed-files` rule in a
/// `actions/labeler` YAML document.
List<({String label, String pattern})> extractLabelerChangedFilePatterns(
  YamlMap doc,
) {
  final entries = <({String label, String pattern})>[];
  for (final MapEntry(:key, :value) in doc.entries) {
    final label = key.toString();
    final patterns = <String>[];
    _collectChangedFilePatterns(value, patterns);
    for (final pattern in patterns) {
      entries.add((label: label, pattern: pattern));
    }
  }
  return entries;
}

void _collectChangedFilePatterns(Object? node, List<String> out) {
  if (node is YamlList) {
    for (final item in node) {
      _collectChangedFilePatterns(item, out);
    }
    return;
  }
  if (node is! YamlMap) return;

  for (final combinator in const ['any', 'all']) {
    if (node.containsKey(combinator)) {
      _collectChangedFilePatterns(node[combinator], out);
    }
  }

  if (node.containsKey('changed-files')) {
    _collectChangedFilesSection(node['changed-files'], out);
  }
}

void _collectChangedFilesSection(Object? node, List<String> out) {
  if (node is YamlList) {
    for (final item in node) {
      _collectChangedFilesSection(item, out);
    }
    return;
  }
  if (node is! YamlMap) return;

  for (final key in _changedFilesGlobKeys) {
    if (!node.containsKey(key)) continue;
    final value = node[key];
    if (value is String) {
      out.add(value);
    } else if (value is YamlList) {
      for (final item in value) {
        if (item is String) out.add(item);
      }
    }
  }
}

/// Returns violations for every exact (non-glob / non-wildcard) file or
/// directory path in [labelerYaml] that does not exist under [repoRoot].
List<String> labelerExactPathViolations(
  String labelerYaml, {
  String repoRoot = '.',
}) {
  final Object? doc;
  try {
    doc = loadYaml(labelerYaml);
  } on YamlException catch (e) {
    return ['$_labelerPath: invalid YAML: ${e.message}'];
  }
  if (doc is! YamlMap) {
    return ['$_labelerPath: expected top-level YAML mapping'];
  }

  final violations = <String>[];
  for (final (:label, :pattern) in extractLabelerChangedFilePatterns(doc)) {
    if (!isExactLabelerPath(pattern)) continue;
    final fullPath = p.join(repoRoot, pattern);
    if (FileSystemEntity.typeSync(fullPath) == FileSystemEntityType.notFound) {
      violations.add(
        '$_labelerPath: label `$label` references missing path `$pattern`',
      );
    }
  }
  return violations;
}

void main() {
  test('labelerExactPathViolations catches stale area:agent path and passes '
      'once updated', () {
    const staleConfig = '''
'area:agent':
  - changed-files:
      - any-glob-to-any-file:
          - '.agents/skills/**'
          - 'website/src/content/docs/docs/agents.md'
''';
    final violations = labelerExactPathViolations(staleConfig);
    expect(violations, hasLength(1));
    expect(
      violations.single,
      allOf(
        contains('`area:agent`'),
        contains('`website/src/content/docs/docs/agents.md`'),
      ),
    );

    const updatedConfig = '''
'area:agent':
  - changed-files:
      - any-glob-to-any-file:
          - '.agents/skills/**'
          - 'website/src/content/docs/docs/start/ai-agent.md'
''';
    expect(labelerExactPathViolations(updatedConfig), isEmpty);
  });

  test('labelerExactPathViolations checks exact file and directory paths '
      'across rule shapes and ignores globs and branch matchers', () {
    final tmp = Directory.systemTemp.createTempSync('labeler_guard_');
    addTearDown(() => tmp.deleteSync(recursive: true));

    File(p.join(tmp.path, 'README.md')).writeAsStringSync('# demo\n');
    Directory(p.join(tmp.path, 'docs', 'sub')).createSync(recursive: true);

    const config = '''
'area:ok':
  - all:
      - changed-files:
          - any-glob-to-any-file: 'README.md'
          - any-glob-to-all-files:
              - 'docs/sub'
              - 'docs/**'
              - 'missing/*.md'
              - 'docs/[a-z].md'
              - 'docs/{a,b}.md'
              - '!missing.md'
      - head-branch:
          - '^feat/nonexistent-path'
'area:missing':
  - any:
      - changed-files:
          - all-globs-to-all-files:
              - 'docs/missing.md'
''';
    final violations = labelerExactPathViolations(config, repoRoot: tmp.path);
    expect(violations, hasLength(1));
    expect(
      violations.single,
      allOf(contains('`area:missing`'), contains('`docs/missing.md`')),
    );
  });

  test(
    'every exact file or directory path in $_labelerPath exists in the repo',
    () {
      final raw = File(_labelerPath).readAsStringSync();
      final doc = loadYaml(raw) as YamlMap;
      final exactPaths = [
        for (final entry in extractLabelerChangedFilePatterns(doc))
          if (isExactLabelerPath(entry.pattern)) entry.pattern,
      ];
      expect(
        exactPaths,
        containsAll([
          'website/src/content/docs/docs/start/ai-agent.md',
          'AGENTS.md',
        ]),
      );
      expect(labelerExactPathViolations(raw), isEmpty);
    },
  );
}
