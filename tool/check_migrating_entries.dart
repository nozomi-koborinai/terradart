/// Fails when the working tree breaks the generated Dart API since `--base`
/// and the unreleased section of MIGRATING.md does not name the break.
///
/// The break is the `tool/bump_api_surface.dart` diff of the migration
/// manifests, so only what a manifest records counts. A break counts against
/// the newest release on pub.dev: an API no release has can still change.
library;

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:pub_semver/pub_semver.dart';
import 'package:terradart_migrate/terradart_migrate.dart'
    show allMigrateManifests;

import 'bump_api_surface.dart';
import 'code_spans.dart';
import 'migrating_cells.dart'
    show beforeRelease, migratingPath, publishedVersions;
import 'sandbox_pub.dart' show pubGetOfflineFirst;

const _exitUsage = 64;

typedef ApiSurface = Map<String, Map<String, Object?>>;

/// A break the way a caller sees it. An entry records it when one block of
/// MIGRATING.md has a name of each set in [names].
typedef BrokenApi = ({
  String package,
  String label,
  List<Set<String>> names,
  Set<String> changes,
});

typedef _Key = ({String kind, String package, String type, String member});

_Key _parseKey(String key) {
  final [kind, package, rest] = key.split(':');
  final dot = rest.indexOf('.');
  return (
    kind: kind,
    package: package,
    type: dot < 0 ? rest : rest.substring(0, dot),
    member: dot < 0 ? '' : rest.substring(dot + 1),
  );
}

ApiSurface _ofPackages(ApiSurface surface, bool Function(String) want) => {
  for (final e in surface.entries)
    if (want(_parseKey(e.key).package)) e.key: e.value,
};

Set<String> _packages(ApiSurface surface) => {
  for (final key in surface.keys) _parseKey(key).package,
};

Set<String> _breakKeys(ApiSurface before, ApiSurface after) => {
  for (final b in compareApiSurface(before, after).breaking) b.key,
};

/// What [head] breaks that [base] did not, for a user of [release].
///
/// A package outside [published] has no user, so nothing in it counts. One
/// that is published but that [release] lacks compares with [base]. A removed
/// type stands for its members, for the helper types only it takes, and for
/// the arguments that did nothing but follow its rename. An argument that
/// lost all its variants stands for them.
List<BrokenApi> brokenApis({
  required ApiSurface base,
  required ApiSurface head,
  required ApiSurface release,
  required Set<String> published,
}) {
  final here = _breakKeys(base, head);
  final tagged = _packages(release);
  final before = _ofPackages({
    ...release,
    ..._ofPackages(base, (package) => !tagged.contains(package)),
  }, published.contains);
  final breaks = compareApiSurface(before, head).breaking;
  final broken = {for (final b in breaks) b.key};

  String typeId(_Key k) => '${k.package}:${k.type}';
  final gone = {
    for (final key in before.keys) typeId(_parseKey(key)),
  }.difference({for (final key in head.keys) typeId(_parseKey(key))});

  final takers = <String, Set<String>>{};
  final variantTypes = <String>{};
  for (final MapEntry(:key, :value) in before.entries) {
    final k = _parseKey(key);
    if (k.kind != 'slot' && k.kind != 'variant') continue;
    for (final type in (value['sig'] as String).split('|')) {
      final id = '${k.package}:$type';
      if (!gone.contains(id)) continue;
      (takers[id] ??= {}).add(typeId(k));
      if (k.kind == 'variant') variantTypes.add(id);
    }
  }
  bool standsAlone(String id) =>
      !variantTypes.contains(id) &&
      (takers[id]?.any((t) => t == id || !gone.contains(t)) ?? true);

  bool followsRename(ApiBreak b, String package) {
    final sigs = b.detail.split(' → ');
    if (sigs.length != 2) return false;
    final [from, to] = [for (final sig in sigs) sig.split('|')];
    if (from.length != to.length) return false;
    final moved = [
      for (final (i, part) in from.indexed)
        if (part != to[i]) part,
    ];
    return moved.length == 1 &&
        gone.contains('$package:${moved.single}') &&
        before[b.key]!['required'] == head[b.key]!['required'];
  }

  final out = <(String, String), BrokenApi>{};
  void add(String package, List<Set<String>> names, String change) {
    final label = [for (final any in names) any.first].join('.');
    final known = out[(package, label)]?.changes ?? const {};
    out[(package, label)] = (
      package: package,
      label: label,
      names: names,
      changes: {...known, change},
    );
  }

  for (final b in breaks) {
    if (!here.contains(b.key)) continue;
    final k = _parseKey(b.key);
    if (gone.contains(typeId(k))) {
      if (standsAlone(typeId(k))) {
        add(k.package, [
          {k.type},
        ], 'type removed');
      }
      continue;
    }
    final how = '${b.change}${b.detail.isEmpty ? '' : ' ${_readable(b)}'}';
    switch (k.kind) {
      case 'class' || 'helper':
        add(k.package, [
          {k.type},
        ], 'type $how');
      case 'variant':
        final [slot, variant] = k.member.split('/');
        final slotKey = 'slot:${k.package}:${k.type}.$slot';
        final slotTells =
            here.contains(slotKey) &&
            broken.contains(slotKey) &&
            !head.values.any((entry) => entry['owner'] == slotKey);
        if (slotTells) continue;
        final type = before[b.key]!['sig'] as String;
        if (b.change == 'changed') {
          add(k.package, [
            {type},
          ], 'type $how');
        } else {
          add(k.package, [
            {k.type},
            {slot},
            {_camelCase(variant), type},
          ], 'variant $how');
        }
      case final kind:
        if (kind == 'slot' && followsRename(b, k.package)) continue;
        final what = switch (kind) {
          'slot' => 'argument',
          'enum' => 'enum member',
          _ => kind,
        };
        add(k.package, [
          {k.type},
          {k.member},
        ], '$what $how');
    }
  }
  return out.values.toList()..sort(
    (a, b) => '${a.package}:${a.label}'.compareTo('${b.package}:${b.label}'),
  );
}

String _readable(ApiBreak b) {
  final sigs = [
    for (final sig in b.detail.split(' → '))
      sig.split('|').where((part) => part.isNotEmpty).join(' '),
  ];
  return '(${sigs.join(' → ')})';
}

String _camelCase(String snake) => snake.replaceAllMapped(
  RegExp(r'_+([a-z0-9])'),
  (m) => m.group(1)!.toUpperCase(),
);

final _identifier = RegExp(r'[A-Za-z_]\w*');
final _string = RegExp(r"'[^']*'");
final _codeSpan = RegExp('`([^`]+)`');
final _callee = RegExp(r'[\w.]+$');
final _listItem = RegExp(r'^([-*+]|\d+[.)])\s');

Set<String> _identifiers(String code) => {
  for (final m in _identifier.allMatches(code.replaceAll(_string, ''))) m[0]!,
};

/// The names each block of a MIGRATING.md [section] has in code: a paragraph,
/// a list item with its nested items, or a table row.
///
/// An argument a Before / After row repeats unchanged is context, not a
/// record, so it is left out.
List<Set<String>> entryBlocks(String section) {
  final raw = section.split('\n');
  final scan = scanMarkdown(raw);
  final spans = <int, List<String>>{};
  for (final s in scan.spans) {
    (spans[s.line - 1] ??= []).add(s.code);
  }

  final out = <Set<String>>[];
  var block = <String>{};
  void close() {
    if (block.isNotEmpty) out.add(block);
    block = {};
  }

  List<String>? header;
  var inItem = false;
  for (final (i, line) in raw.indexed) {
    if (scan.lines[i].prose == null) continue;
    if (line.startsWith('|')) {
      close();
      final cells = markdownTableCells(line);
      if (header != null) out.add(_rowNames(header, cells));
      header ??= cells;
      continue;
    }
    header = null;
    if (line.trim().isEmpty) {
      if (!inItem) close();
      continue;
    }
    final item = _listItem.hasMatch(line);
    final starts = item || !line.startsWith(' ');
    final afterBlank = i > 0 && raw[i - 1].trim().isEmpty;
    if (item || line.startsWith('#') || (starts && afterBlank)) {
      close();
      inItem = item;
    }
    for (final code in spans[i] ?? const <String>[]) {
      block.addAll(_identifiers(code));
    }
  }
  close();
  return out;
}

Set<String> _rowNames(List<String> header, List<String> cells) {
  final before = header.indexOf('Before');
  final after = header.indexOf('After');
  final pair = before >= 0 && after >= 0;
  final code = [
    for (final c in cells) _codeSpan.allMatches(c).map((m) => m[1]).join(' '),
  ];
  if (!pair || code.length <= before || code.length <= after) {
    return {for (final c in code) ..._identifiers(c)};
  }
  final b = _parseCell(code[before]);
  final a = _parseCell(code[after]);
  return {
    for (final (i, c) in code.indexed)
      if (i != before && i != after) ..._identifiers(c),
    ...b.names,
    ...a.names,
    for (final MapEntry(key: arg, :value) in {...b.args, ...a.args}.entries)
      if (b.args[arg]?.count != a.args[arg]?.count) ...value.names,
  };
}

typedef _Arguments =
    Map<({String call, String text}), ({int count, Set<String> names})>;

/// The names outside every bracket of [cell], and those each argument at any
/// depth has outside its own brackets. An argument is keyed by the call it is
/// passed to, so moving it to another type is a change, and counted, so an
/// unchanged copy does not hide a changed one.
({Set<String> names, _Arguments args}) _parseCell(String cell) {
  final code = cell.replaceAllMapped(_string, (m) => '"' * m[0]!.length);
  final _Arguments args = {};
  final outer = <({String call, int start, StringBuffer own})>[];
  var own = StringBuffer();
  var call = '';
  var start = 0;
  void closeArgument(int end) {
    final text = cell.substring(start, end).trim();
    if (text.isNotEmpty) {
      final arg = (call: call, text: text);
      args[arg] = (
        count: (args[arg]?.count ?? 0) + 1,
        names: _identifiers('$own'),
      );
    }
    own = StringBuffer();
    start = end + 1;
  }

  for (var i = 0; i < code.length; i++) {
    final char = code[i];
    if ('([{'.contains(char)) {
      outer.add((call: call, start: start, own: own));
      call = _callee.firstMatch('$own')?[0] ?? '';
      own = StringBuffer();
      start = i + 1;
    } else if (')]}'.contains(char) && outer.isNotEmpty) {
      closeArgument(i);
      (:call, :start, :own) = outer.removeLast();
      own.write(' ');
    } else if (char == ',' && outer.isNotEmpty) {
      closeArgument(i);
    } else {
      own.write(char);
    }
  }
  return (names: _identifiers('$own'), args: args);
}

/// The breaks no block of [section] records.
List<BrokenApi> unrecorded(List<BrokenApi> broken, String section) {
  final blocks = entryBlocks(section);
  return [
    for (final api in broken)
      if (!blocks.any(
        (names) => api.names.every((any) => any.any(names.contains)),
      ))
        api,
  ];
}

/// The top section of [migrating] when its changes are in no release yet:
/// `## Unreleased`, or `## <from> → <to>` before pub.dev has `<to>`.
String unreleasedSection(String migrating, Iterable<String> published) {
  final sections = migrating.split(RegExp('^(?=## )', multiLine: true));
  if (sections.length < 2) return '';
  final top = sections[1];
  final to = RegExp(r'^## \S+ → (\S+)').firstMatch(top)?.group(1);
  if (to == null) return top.startsWith('## Unreleased') ? top : '';
  final target = Version.parse(to);
  return published.any((v) => Version.parse(v) >= target) ? '' : top;
}

String _git(List<String> args, {bool orEmpty = false}) {
  final r = Process.runSync('git', args);
  if (r.exitCode == 0) return (r.stdout as String).trim();
  if (orEmpty) return '';
  throw StateError('git ${args.join(' ')} failed:\n${r.stderr}');
}

/// The API surface at [commit], written by this checkout's dump so that both
/// sides of a diff spell a signature the same way.
Future<ApiSurface> _surfaceAt(String commit) async {
  final temp = Directory.systemTemp.createTempSync('migrating_entries_');
  final tree = p.join(temp.path, 'tree');
  try {
    _git(['worktree', 'add', '--quiet', '--detach', tree, commit]);
    const dump = 'tool/bump_api_surface.dart';
    File(dump).copySync(p.join(tree, dump));
    final out = p.join(temp.path, 'surface.json');
    for (final run in [
      () => pubGetOfflineFirst(tree),
      () => Process.run('dart', [
        dump,
        'dump',
        '--lanes=all',
        '--out=$out',
      ], workingDirectory: tree),
    ]) {
      final r = await run();
      if (r.exitCode != 0) {
        throw StateError('no API surface at $commit:\n${r.stdout}${r.stderr}');
      }
    }
    return readSurface(out);
  } finally {
    _git(['worktree', 'remove', '--force', tree], orEmpty: true);
    temp.deleteSync(recursive: true);
  }
}

Future<void> main(List<String> args) async {
  if (args.length != 1 || !args.single.startsWith('--base=')) {
    stderr.writeln(
      'Usage: dart tool/check_migrating_entries.dart --base=<rev>',
    );
    exit(_exitUsage);
  }
  final base = _git([
    'merge-base',
    args.single.substring('--base='.length),
    'HEAD',
  ]);
  void ok(String why) => print('check_migrating_entries: OK ($why)');

  final changed = _git(['diff', '--name-only', base]).split('\n');
  final packages = {
    for (final m in allMigrateManifests)
      if (changed.any((f) => f.startsWith('packages/${m.package}/lib/')))
        m.package,
  };
  if (packages.isEmpty) return ok('no provider package changed since $base');

  final head = _ofPackages(apiSurface(allMigrateManifests), packages.contains);
  final baseSurface = _ofPackages(await _surfaceAt(base), packages.contains);
  final touched = {
    for (final key in _breakKeys(baseSurface, head)) _parseKey(key).package,
  };
  if (touched.isEmpty) return ok('no breaking change since $base');

  final published = await publishedVersions([...touched, 'terradart_core']);
  final newest = beforeRelease('x', published);
  final release = <String, Map<String, Object?>>{};
  for (final version in {for (final pkg in touched) ?newest[pkg]}) {
    final tag = _git([
      'rev-parse',
      '--verify',
      '--quiet',
      'refs/tags/v$version^{commit}',
    ], orEmpty: true);
    if (tag.isEmpty) {
      print('no tag v$version here: comparing with $base alone');
      continue;
    }
    release.addAll(
      _ofPackages(
        await _surfaceAt(tag),
        (pkg) => touched.contains(pkg) && newest[pkg] == version,
      ),
    );
  }

  final broken = brokenApis(
    base: baseSurface,
    head: head,
    release: release,
    published: newest.keys.toSet(),
  );
  final missing = unrecorded(
    broken,
    unreleasedSection(
      File(migratingPath).readAsStringSync(),
      published.values.expand((versions) => versions),
    ),
  );
  if (missing.isEmpty) {
    return ok('$migratingPath names all ${broken.length} breaking change(s)');
  }
  stderr.writeln(
    'check_migrating_entries: FAILED. ${missing.length} breaking change(s) '
    'since $base have no $migratingPath entry:',
  );
  for (final api in missing) {
    stderr.writeln(
      '  - ${api.package}: ${api.label}: ${api.changes.join(', ')}',
    );
  }
  stderr.writeln(
    'Under `## Unreleased`, at the top of $migratingPath, name the type and '
    'the member in code in one paragraph, list item or table row.',
  );
  exit(1);
}
