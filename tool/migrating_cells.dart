import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'code_spans.dart' show markdownTableCells;
import 'doc_snippets.dart' show AnalyzerDiagnostic, analyzeDiagnostics;
import 'http_retry.dart';
import 'lane_surface.dart';
import 'sandbox_pub.dart' show pubGetOfflineFirst;
import 'wrap_lanes.dart';

const migratingPath = 'MIGRATING.md';

typedef MigratingCell = ({int line, String section, bool before, String code});

final _typeSpan = RegExp(r'^[A-Z]\w*(<[\w<>, ?]*>)?\??$');
final _terraformSpan = RegExp(r'^[a-z0-9_]+$');
final _namedArgument = RegExp(r'^[a-z]\w*:\s');

({int line, String heading})? topMigratingHeading(String text) {
  for (final (i, line) in text.split('\n').indexed) {
    if (line.startsWith('## ')) return (line: i + 1, heading: line.trim());
  }
  return null;
}

List<MigratingCell> extractMigratingCells(String text) {
  final lines = text.split('\n');
  final out = <MigratingCell>[];
  var inTop = false;
  var section = '';
  List<String>? header;
  for (final (i, line) in lines.indexed) {
    if (line.startsWith('## ')) {
      if (inTop) break;
      inTop = true;
      continue;
    }
    if (!inTop) continue;
    if (line.startsWith('### ')) {
      section = line.substring(4).trim();
      header = null;
      continue;
    }
    if (!line.startsWith('|')) {
      if (line.trim().isEmpty) header = null;
      continue;
    }
    final cells = markdownTableCells(line);
    if (header == null) {
      header = cells;
      continue;
    }
    if (cells.every((c) => RegExp(r'^:?-+:?$').hasMatch(c))) continue;
    for (final (j, cell) in cells.indexed) {
      final column = j < header.length ? header[j] : '';
      if (column != 'Before' && column != 'After') continue;
      for (final m in RegExp(r'`([^`]+)`').allMatches(cell)) {
        final code = m.group(1)!.trim();
        if (_terraformSpan.hasMatch(code)) continue;
        out.add((
          line: i + 1,
          section: section,
          before: column == 'Before',
          code: code,
        ));
      }
    }
  }
  return out;
}

final _cellImport = RegExp(r"^\s*import\s+'[^']+'\s*;");

({List<String> imports, String code}) cellImports(String code) {
  final imports = <String>[];
  var rest = code;
  for (
    var m = _cellImport.firstMatch(rest);
    m != null;
    m = _cellImport.firstMatch(rest)
  ) {
    imports.add(m[0]!.trim());
    rest = rest.substring(m.end);
  }
  return (imports: imports, code: rest.trim());
}

String? cellShapeError(MigratingCell cell) {
  if (_namedArgument.hasMatch(cellImports(cell.code).code)) {
    return 'is a named-argument fragment; write the call that takes it';
  }
  return null;
}

final _releaseHeading = RegExp(r'^## (\d+\.\d+\.(?:\d+|x)) → \d+\.\d+\.\d+$');
final _stableVersion = RegExp(r'^\d+\.\d+\.\d+$');

String? beforeSeries(String heading) => heading == '## Unreleased'
    ? 'x'
    : _releaseHeading.firstMatch(heading)?.group(1);

Map<String, String> beforeRelease(
  String series,
  Map<String, List<String>> published,
) {
  final want = series.split('.');
  List<int>? parts(String version) {
    if (!_stableVersion.hasMatch(version)) return null;
    final have = version.split('.');
    for (final (i, w) in want.indexed) {
      if (w != 'x' && w != have[i]) return null;
    }
    return [for (final n in have) int.parse(n)];
  }

  int byParts(List<int> a, List<int> b) => [
    for (final (i, n) in a.indexed) n.compareTo(b[i]),
  ].firstWhere((c) => c != 0, orElse: () => 0);
  return {
    for (final MapEntry(key: pkg, value: versions) in published.entries)
      if (([
            for (final version in versions)
              if (parts(version) case final v?) (version: version, parts: v),
          ]..sort((a, b) => byParts(a.parts, b.parts))).lastOrNull
          case final newest?)
        pkg: newest.version,
  };
}

Map<String, String> previousRelease(
  String migrating,
  Map<String, List<String>> published,
) {
  final top = topMigratingHeading(migrating);
  final series = top == null ? null : beforeSeries(top.heading);
  if (series == null) {
    throw StateError(
      '$migratingPath: the top section is neither `## Unreleased` nor '
      '`## <from> → <to>`',
    );
  }
  return beforeRelease(series, published);
}

typedef PublishedVersionsLookup =
    Future<Map<String, List<String>>> Function(List<String> packages);

Future<Map<String, List<String>>> publishedVersions(
  List<String> packages, {
  Uri? pubHostedUrl,
  HttpClient? client,
}) async {
  final base = pubHostedUrl ?? Uri.https('pub.dev');
  final owned = client == null;
  final http = client ?? HttpClient();
  final versions = <String, List<String>>{};
  try {
    for (final pkg in packages) {
      final url = base.resolve('/api/packages/$pkg');
      final response = await getRetryingTransient(http, url);
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode == HttpStatus.notFound) {
        versions[pkg] = [];
        continue;
      }
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException('${response.statusCode} $body', uri: url);
      }
      versions[pkg] = [
        for (final v in (jsonDecode(body) as Map)['versions'] as List)
          (v as Map)['version'] as String,
      ];
    }
  } finally {
    if (owned) http.close();
  }
  return versions;
}

final _elidedArgument = RegExp(r'(,\s*)?\.\.\.(?=\s*[)\]])');
final _elidedValue = RegExp(r'(?<=:\s*)\.\.\.');

({String code, bool elided}) resolveElisions(String code) {
  final values = code.replaceAll(_elidedValue, '_elided');
  final args = values.replaceAllMapped(_elidedArgument, (m) => '');
  return (code: args, elided: code.contains('...'));
}

final _memberSpan = RegExp(r'^[A-Z]\w*\.[a-z]\w*$');

const elisionCodes = {
  'MISSING_REQUIRED_ARGUMENT',
  'NOT_ENOUGH_POSITIONAL_ARGUMENTS',
};

const _ignores =
    '// ignore_for_file: unused_import, unused_local_variable, '
    'unused_element, unused_field, dead_code, no_leading_underscores_for_local_identifiers';

typedef RenderedCells = ({
  String name,
  String contents,
  List<int?> docLines,
  List<MigratingCell?> cells,
  bool standIns,
});

List<RenderedCells> renderCells(
  List<MigratingCell> cells,
  List<String> imports,
) {
  RenderedCells render(
    String name,
    List<String> imports,
    List<MigratingCell> cells, {
    required bool standIns,
  }) {
    final owner = standIns ? null : cells.single;
    final lines = <String>[_ignores, ...imports, 'dynamic _elided;'];
    final docLines = <int?>[null, for (final _ in imports) owner?.line, null];
    final owners = <MigratingCell?>[null, for (final _ in imports) owner, null];
    for (final (i, cell) in cells.indexed) {
      final code = cellImports(cell.code).code;
      final text = _typeSpan.hasMatch(code)
          ? 'typedef _T$i = $code;'
          : 'void _c$i() { final _ = ${resolveElisions(code).code}; }';
      for (final l in text.split('\n')) {
        lines.add(l);
        docLines.add(cell.line);
        owners.add(cell);
      }
    }
    return (
      name: name,
      contents: '${lines.join('\n')}\n',
      docLines: docLines,
      cells: owners,
      standIns: standIns,
    );
  }

  final own = [
    for (final c in cells)
      if (cellImports(c.code).imports.isNotEmpty) c,
  ];
  return [
    render('cells.dart', imports, [
      for (final c in cells)
        if (!own.contains(c)) c,
    ], standIns: true),
    for (final (i, c) in own.indexed)
      render('cell_$i.dart', cellImports(c.code).imports, [c], standIns: false),
  ];
}

String _workspacePubspec(String root, List<String> packages) {
  final b = StringBuffer(_pubspecHead)..writeln('dependencies:');
  for (final pkg in packages) {
    b.writeln('  $pkg: any');
  }
  b.writeln('dependency_overrides:');
  for (final pkg in packages) {
    b
      ..writeln('  $pkg:')
      ..writeln('    path: ${p.join(root, 'packages', pkg)}');
  }
  return b.toString();
}

String _hostedPubspec(
  Map<String, String> versions, {
  Map<String, String>? pathOverrides,
}) {
  final b = StringBuffer(_pubspecHead)..writeln('dependencies:');
  for (final MapEntry(key: pkg, value: version) in versions.entries) {
    b.writeln('  $pkg: ${pathOverrides != null ? 'any' : version}');
  }
  if (pathOverrides != null && pathOverrides.isNotEmpty) {
    b.writeln('dependency_overrides:');
    for (final MapEntry(key: pkg, value: dir) in pathOverrides.entries) {
      b
        ..writeln('  $pkg:')
        ..writeln('    path: $dir');
    }
  }
  return b.toString();
}

const _pubspecHead = '''
name: migrating_cells
publish_to: none
environment:
  sdk: ^3.12.0
''';

typedef MigratingReport = ({
  List<String> failures,
  Map<String, String> before,
  int beforeCompiled,
  int beforeFailed,
});

/// The packages a cell compiles against: the doc-snippet packages, and
/// `terradart_cli`, whose `runTerradart` a row can name.
List<String> cellPackages(String root) => [
  ...docSnippetPackages(File(p.join(root, 'pubspec.yaml')).readAsStringSync()),
  'terradart_cli',
];

/// The imports of a cell that opens with none of its own: the doc-snippet
/// barrels and `terradart_cli`.
List<String> cellBarrels(String root) => [
  ...docSnippetBarrels(
    parseWrapLanes(File(p.join(root, providersPath)).readAsStringSync()),
  ),
  "import 'package:terradart_cli/terradart_cli.dart';",
];

const migratingTitle = '# Migrating terradart';

const _undefinedNameCodes = {
  'UNDEFINED_CLASS',
  'UNDEFINED_FUNCTION',
  'UNDEFINED_IDENTIFIER',
};

typedef _CellGroup = ({
  String name,
  List<MigratingCell> cells,
  List<String> imports,
  String pubspec,
});

typedef _CompileCellsResult = ({
  List<String> failures,
  Set<int> failingLines,
  Set<MigratingCell> failedBefore,
  bool pubGetFailed,
});

Future<_CompileCellsResult> _compileCellGroups(
  List<_CellGroup> groups, {
  String notBelonging = '',
}) async {
  final active = [
    for (final g in groups)
      if (g.cells.isNotEmpty) g,
  ];
  if (active.isEmpty) {
    return (
      failures: const <String>[],
      failingLines: const <int>{},
      failedBefore: const <MigratingCell>{},
      pubGetFailed: false,
    );
  }
  final failures = <String>[];
  final failingLines = <int>{};
  final failedBefore = <MigratingCell>{};
  final sandbox = await Directory.systemTemp.createTemp('migrating_cells_');
  try {
    final rendered = <String, RenderedCells>{};
    final dirs = <String>[];
    for (final group in active) {
      final dir = p.join(sandbox.path, group.name);
      dirs.add(dir);
      Directory(p.join(dir, 'lib')).createSync(recursive: true);
      File(p.join(dir, 'pubspec.yaml')).writeAsStringSync(group.pubspec);
      for (final r in renderCells(group.cells, group.imports)) {
        final file = p.canonicalize(p.join(dir, 'lib', r.name));
        File(file).writeAsStringSync(r.contents);
        rendered[file] = r;
      }
    }
    final pubResults = await Future.wait([
      for (final dir in dirs)
        pubGetOfflineFirst(dir).then((result) => (dir: dir, result: result)),
    ]);
    for (final (:dir, :result) in pubResults) {
      if (result.exitCode != 0) {
        return (
          failures: ['dart pub get failed in $dir:\n${result.stderr}'],
          failingLines: failingLines,
          failedBefore: failedBefore,
          pubGetFailed: true,
        );
      }
    }

    Future<Map<String, List<AnalyzerDiagnostic>>> analyzeMany(
      List<String> targetDirs,
    ) async {
      final results = await Future.wait([
        for (final dir in targetDirs)
          analyzeDiagnostics(dir).then((d) => MapEntry(dir, d)),
      ]);
      return Map.fromEntries(results);
    }

    final diagByDir = await analyzeMany(dirs);
    var diagnostics = [for (final d in dirs) ...?diagByDir[d]];
    final undefined = <String, Set<String>>{};
    for (final d in diagnostics) {
      if (!(rendered[d.file]?.standIns ?? false)) continue;
      if (d.code != 'UNDEFINED_IDENTIFIER' && d.code != 'UNDEFINED_FUNCTION') {
        continue;
      }
      final name = RegExp(r"'([a-z]\w*)'").firstMatch(d.message)?.group(1);
      if (name != null) undefined.putIfAbsent(d.file, () => {}).add(name);
    }
    if (undefined.isNotEmpty) {
      final dirtyDirs = <String>[];
      for (final MapEntry(key: path, value: names) in undefined.entries) {
        final lines = File(path).readAsStringSync().split('\n');
        lines.add('dynamic ${(names.toList()..sort()).join(', ')};');
        File(path).writeAsStringSync(lines.join('\n'));
        final dir = p.dirname(p.dirname(path));
        if (dirs.contains(dir) && !dirtyDirs.contains(dir)) {
          dirtyDirs.add(dir);
        }
      }
      final updated = await analyzeMany(dirtyDirs.isEmpty ? dirs : dirtyDirs);
      diagByDir.addAll(updated);
      diagnostics = [for (final d in dirs) ...?diagByDir[d]];
    }

    for (final d in diagnostics) {
      if (d.severity != 'ERROR' && d.severity != 'WARNING') continue;
      final r = rendered[d.file];
      final inCell = r != null && d.line <= r.cells.length;
      final cell = inCell ? r.cells[d.line - 1] : null;
      if (cell != null &&
          elisionCodes.contains(d.code) &&
          resolveElisions(cell.code).elided) {
        continue;
      }
      if (cell != null &&
          d.code == 'STATIC_ACCESS_TO_INSTANCE_MEMBER' &&
          _memberSpan.hasMatch(cellImports(cell.code).code)) {
        continue;
      }
      if (cell != null && cell.before) failedBefore.add(cell);
      final docLine = inCell ? r.docLines[d.line - 1] : null;
      if (docLine != null) failingLines.add(docLine);
      failures.add(
        docLine == null || cell == null
            ? '${d.file}:${d.line}: ${d.message} (${d.code})'
            : '$migratingPath:$docLine: ${cell.before ? 'Before' : 'After'} '
                  '`${cell.code}`: ${d.message} (${d.code})'
                  '${cell.before && _undefinedNameCodes.contains(d.code) ? notBelonging : ''}',
      );
    }
  } finally {
    sandbox.deleteSync(recursive: true);
  }
  return (
    failures: failures,
    failingLines: failingLines,
    failedBefore: failedBefore,
    pubGetFailed: false,
  );
}

Future<MigratingReport> checkMigratingCells(
  String root, {
  String? migrating,
  PublishedVersionsLookup? lookupPublished,
  Map<String, String>? beforePathOverrides,
}) async {
  MigratingReport failed(List<String> failures) =>
      (failures: failures, before: {}, beforeCompiled: 0, beforeFailed: 0);
  final text =
      migrating ?? File(p.join(root, migratingPath)).readAsStringSync();
  if (text.split('\n').first.trim() != migratingTitle) {
    return failed(['$migratingPath:1: the title is not `$migratingTitle`']);
  }
  final top = topMigratingHeading(text);
  if (top == null) return failed(['$migratingPath: has no `##` section']);
  final at = '$migratingPath:${top.line}: `${top.heading}`';
  final cells = extractMigratingCells(text);
  if (cells.isEmpty) return failed(['$at has no Before or After cell']);
  final series = beforeSeries(top.heading);
  if (series == null) {
    return failed(['$at is neither `## Unreleased` nor `## <from> → <to>`']);
  }
  final packages = cellPackages(root);
  final release = previousRelease(
    text,
    await (lookupPublished ?? publishedVersions)(packages),
  );
  if (release.isEmpty) return failed(['$at: pub.dev has no $series release']);

  final failures = <String>[];
  final unreleased = [
    for (final pkg in packages)
      if (!release.containsKey(pkg)) pkg,
  ];
  final notBelonging = unreleased.isEmpty
      ? ''
      : '; ${unreleased.join(', ')} ${unreleased.length == 1 ? 'has' : 'have'} '
            'no ${series == 'x' ? '' : '$series '}release on pub.dev, so no '
            'upgrading user has its code, and a row about it does not belong '
            'in $migratingPath';

  final barrels = cellBarrels(root);
  bool releasedImport(String line) {
    final m = RegExp(r"package:(\w+)/").firstMatch(line);
    return m == null || release.containsKey(m.group(1));
  }

  final after = <MigratingCell>[];
  final before = <MigratingCell>[];
  final failedBefore = <MigratingCell>{};
  for (final cell in cells) {
    if (cellShapeError(cell) case final error?) {
      if (cell.before) failedBefore.add(cell);
      failures.add(
        '$migratingPath:${cell.line}: `${cell.code}` $error (${cell.section})',
      );
    } else {
      (cell.before ? before : after).add(cell);
    }
  }

  final compiled = await _compileCellGroups([
    (
      name: 'after',
      cells: after,
      imports: barrels,
      pubspec: _workspacePubspec(root, packages),
    ),
    (
      name: 'before',
      cells: before,
      imports: barrels.where(releasedImport).toList(),
      pubspec: _hostedPubspec(release, pathOverrides: beforePathOverrides),
    ),
  ], notBelonging: notBelonging);
  failures.addAll(compiled.failures);
  if (compiled.pubGetFailed) return failed(failures);
  failedBefore.addAll(compiled.failedBefore);
  return (
    failures: failures,
    before: release,
    beforeCompiled: before.where((c) => !failedBefore.contains(c)).length,
    beforeFailed: failedBefore.length,
  );
}

Future<({List<String> failures, Set<int> failingLines})>
checkMigratingAfterCells(String root, {String? migrating}) async {
  final text =
      migrating ?? File(p.join(root, migratingPath)).readAsStringSync();
  final cells = [
    for (final c in extractMigratingCells(text))
      if (!c.before) c,
  ];
  if (cells.isEmpty) {
    return (failures: const <String>[], failingLines: const <int>{});
  }
  final failures = <String>[];
  final failingLines = <int>{};
  final after = <MigratingCell>[];
  for (final cell in cells) {
    if (cellShapeError(cell) case final error?) {
      failingLines.add(cell.line);
      failures.add(
        '$migratingPath:${cell.line}: `${cell.code}` $error (${cell.section})',
      );
    } else {
      after.add(cell);
    }
  }
  final compiled = await _compileCellGroups([
    (
      name: 'after',
      cells: after,
      imports: cellBarrels(root),
      pubspec: _workspacePubspec(root, cellPackages(root)),
    ),
  ]);
  failures.addAll(compiled.failures);
  failingLines.addAll(compiled.failingLines);
  return (failures: failures, failingLines: failingLines);
}

Future<void> main() async {
  final report = await checkMigratingCells(Directory.current.path);
  print(
    'migrating_cells: Before cells: ${report.beforeCompiled} compiled against '
    '${report.before.values.toSet().join(', ')}, ${report.beforeFailed} '
    'failed',
  );
  if (report.failures.isEmpty) {
    print('migrating_cells: OK');
    return;
  }
  stderr.writeln('migrating_cells: FAILED');
  for (final f in report.failures) {
    stderr.writeln('  - $f');
  }
  exit(1);
}
