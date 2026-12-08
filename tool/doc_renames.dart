import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import 'code_spans.dart';
import 'doc_snippets.dart' show docCommentPackages, snippetDocuments;
import 'migrating_cells.dart'
    show PublishedVersionsLookup, previousRelease, publishedVersions;

const migratingPath = 'MIGRATING.md';
const allowPath = 'tool/doc_renames_allow.yaml';

/// Symbols that remain declared for low-level or codegen use, so [PublicApi]
/// still sees them, but are superseded in user-facing Stacks, docs, skills,
/// and examples (unless explicitly allowlisted in [allowPath]).
const supersededSymbols = <String, String>{
  'TfArg.variable':
      'use the handle from Stack.variable<T>() (or .variable(...) where needed)',
  'TfRef.resource': 'pass the Resource directly instead',
};

const _note = r'(?: *\([^()|]*\))?';
final _version = RegExp(r'^\d+\.\d+(\.(\d+|x))?$');
final _beforeLabel = RegExp(
  '^(Before|Old|Removed( [a-z]+)?)$_note\$',
  caseSensitive: false,
);
final _afterLabel = RegExp(
  '^(After|New|Move to|Instead|Replacement)$_note\$',
  caseSensitive: false,
);
final _separator = RegExp(r'^\s*\|[-: |]+\|\s*$');
final _type = RegExp(r'(?<![\w$.*…])[A-Z][A-Z0-9]*[a-z][A-Za-z0-9]*(?![\w$*])');
final _token = RegExp(
  r'(?<![\w$.*…])([A-Z][A-Z0-9]*[a-z][A-Za-z0-9]*)(?:\.([a-z][A-Za-z0-9]*))?'
  r'(?![\w$*])|(?<![\w$.])([a-z][a-z0-9]*[A-Z][A-Za-z0-9]*)(?![\w$])',
);
final _label = RegExp(r'^[A-Z][a-z0-9]+:');
final _quoted = RegExp(r'''\'[^']*'|"[^"]*"''');
final _template = RegExp(r'[>}][A-Za-z]');
final _memberSpan = RegExp(r'^([A-Z]\w*\.[a-z]\w*|[a-z][a-zA-Z0-9]*[A-Z]\w*)$');
final _words = RegExp(r'^[\w-]+(\s+[\w-]+)+:?$');
final _word = RegExp(r'^[A-Z][a-z0-9]+$');
final _docComment = RegExp(r'^\s*/// ?(.*)$');
final _prefix = RegExp(r'(?<![\w$.])[a-z][a-z0-9_]*\.(?=[A-Za-z])');
final _lowercase = RegExp(r'(?<![\w$.])[a-z][a-z0-9_]*(?![\w$])');
final _splitMember = RegExp(r'\.\s+(?=[a-z])');

List<String> _cells(String row) {
  final inner = row.trim();
  return inner
      .substring(1, inner.endsWith('|') ? inner.length - 1 : inner.length)
      .split('|')
      .map((c) => c.trim())
      .toList();
}

(int, int?)? renameColumns(List<String> header) {
  for (var i = 0; i < header.length; i++) {
    final cell = header[i];
    final versioned = _version.hasMatch(cell);
    if (!versioned && !_beforeLabel.hasMatch(cell)) continue;
    for (var j = i + 1; j < header.length; j++) {
      final after = header[j];
      if (versioned ? _version.hasMatch(after) : _afterLabel.hasMatch(after)) {
        return (i, j);
      }
    }
    return versioned ? null : (i, null);
  }
  return null;
}

Map<int, int> beforeColumns(String md) {
  final lines = md.split('\n');
  final out = <int, int>{};
  int? column;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i].trimLeft();
    if (!line.startsWith('|')) {
      column = null;
      continue;
    }
    if (i > 0 && lines[i - 1].trimLeft().startsWith('|')) {
      if (column != null && !_separator.hasMatch(line)) out[i + 1] = column;
      continue;
    }
    column = i + 1 < lines.length && _separator.hasMatch(lines[i + 1])
        ? renameColumns(_cells(line))?.$1
        : null;
  }
  return out;
}

Set<String> spanSymbols(String span) {
  final code = span.trim();
  if (_memberSpan.hasMatch(code)) return {code};
  if (_template.hasMatch(code) || _words.hasMatch(code)) return const {};
  final stripped = code.replaceAll(_quoted, "''");
  return {
    for (final m in _token.allMatches(stripped))
      if (m.group(1) != null && !_isLabel(stripped, m)) ...[
        m.group(1)!,
        if (m.group(2) != null) '${m.group(1)}.${m.group(2)}',
      ],
    for (final m in _type.allMatches(stripped))
      if (!_label.hasMatch(stripped.substring(m.start))) m.group(0)!,
  };
}

bool _isLabel(String code, RegExpMatch m) =>
    m.group(2) == null && _label.hasMatch(code.substring(m.start));

Map<String, int> migratingSymbols(String md) {
  final out = <String, int>{};
  for (final (:code, :line) in scanMarkdown(md.split('\n')).spans) {
    for (final s in spanSymbols(code.replaceAll(_splitMember, '.'))) {
      out.putIfAbsent(s, () => line);
    }
  }
  return out;
}

final class PublicApi {
  PublicApi._(
    this.types,
    this.members,
    this.supertypes,
    this.names,
    this.topLevel,
    this._declaredTypes, {
    this.internal = const {},
    this.exported = const {},
  });

  final Set<String> types;
  final Map<String, Set<String>> members;
  final Map<String, Set<String>> supertypes;
  final Set<String> names;
  final Set<String> topLevel;
  final Set<String> _declaredTypes;
  final Set<String> internal;
  final Set<(String, String)> exported;

  factory PublicApi.read(Iterable<String> dirs) =>
      (_Declarations()..readAll(dirs)).api;

  static Future<PublicApi> workspace(String root) =>
      _workspaces[root] ??= _readWorkspace(root);

  static final _workspaces = <String, Future<PublicApi>>{};

  static Future<PublicApi> _readWorkspace(String root) async {
    final packages = [
      for (final pkg in Directory(p.join(root, 'packages')).listSync())
        if (pkg is Directory && p.basename(pkg.path) != 'terradart_codegen')
          pkg.path,
    ];
    final parsedUnits = <String, CompilationUnit>{};
    final exported = _exported(root, packages, parsedUnits);
    return (_Declarations(parsedUnits)
          ..readAll(_sdkLibraries())
          ..readPackages(packages, exported))
        .api
        ._withExports(exported);
  }

  PublicApi _withExports(Set<(String, String)> exported) => PublicApi._(
    types,
    members,
    supertypes,
    names,
    topLevel,
    _declaredTypes,
    internal: internal,
    exported: exported,
  );

  Map<String, String> get internalSymbols {
    const reason = 'not exported by any package entrypoint';
    return {
      for (final s in internal)
        if (!declares(s)) s: reason,
      for (final t in internal)
        if (t.startsWith(RegExp('[A-Z]')))
          for (final m in members[t] ?? const <String>{})
            if (!m.startsWith('_') && !declares('$t.$m')) '$t.$m': reason,
    };
  }

  static Future<({String version, PublicApi api})> released(
    String migrating, {
    PublishedVersionsLookup? lookupPublished,
    Map<String, String>? pathOverrides,
  }) async => readReleased(
    previousRelease(
      migrating,
      await (lookupPublished ?? publishedVersions)(docCommentPackages),
    ),
    pathOverrides: pathOverrides,
  );

  static Future<({String version, PublicApi api})> readReleased(
    Map<String, String> pins, {
    Map<String, String>? pathOverrides,
  }) {
    if (pathOverrides != null) {
      return _readReleased(pins, pathOverrides: pathOverrides);
    }
    return _releases[pins.entries.join(',')] ??= _readReleased(pins);
  }

  static final _releases =
      <String, Future<({String version, PublicApi api})>>{};

  static Future<({String version, PublicApi api})> _readReleased(
    Map<String, String> pins, {
    Map<String, String>? pathOverrides,
  }) async {
    final release = (
      version: (pins.values.toSet().toList()..sort()).join(' / '),
      packages: pins.keys.toSet(),
    );
    final dir = Directory.systemTemp.createTempSync('doc_renames_release_');
    try {
      File(p.join(dir.path, 'pubspec.yaml')).writeAsStringSync(
        [
          'name: doc_renames_release',
          'publish_to: none',
          'environment:',
          '  sdk: ^3.12.0',
          'dependencies:',
          for (final MapEntry(key: pkg, value: version) in pins.entries)
            '  $pkg: ${pathOverrides != null ? 'any' : version}',
          if (pathOverrides != null && pathOverrides.isNotEmpty) ...[
            'dependency_overrides:',
            for (final MapEntry(key: pkg, value: path)
                in pathOverrides.entries) ...['  $pkg:', '    path: $path'],
          ],
        ].join('\n'),
      );
      var get = Process.runSync('dart', [
        'pub',
        'get',
        '--offline',
      ], workingDirectory: dir.path);
      if (get.exitCode != 0) {
        get = Process.runSync('dart', [
          'pub',
          'get',
        ], workingDirectory: dir.path);
      }
      if (get.exitCode != 0) {
        throw StateError(
          'dart pub get of ${release.version} failed:\n'
          '${get.stdout}${get.stderr}',
        );
      }
      final config =
          jsonDecode(
                File(
                  p.join(dir.path, '.dart_tool', 'package_config.json'),
                ).readAsStringSync(),
              )
              as Map<String, dynamic>;
      final packages = [
        for (final pkg in config['packages'] as List)
          if (release.packages.contains((pkg as Map)['name']))
            Uri.parse(pkg['rootUri'] as String).toFilePath(),
      ];
      final parsedUnits = <String, CompilationUnit>{};
      final exported = _exported(dir.path, packages, parsedUnits);
      return (
        version: release.version,
        api: (_Declarations(parsedUnits)..readPackages(packages, exported)).api,
      );
    } finally {
      dir.deleteSync(recursive: true);
    }
  }

  bool declares(String symbol) {
    final dot = symbol.indexOf('.');
    if (dot < 0) {
      return symbol.startsWith(RegExp('[A-Z]'))
          ? types.contains(symbol)
          : names.contains(symbol);
    }
    final member = symbol.substring(dot + 1);
    final seen = <String>{};
    final queue = [symbol.substring(0, dot)];
    while (queue.isNotEmpty) {
      final type = queue.removeLast();
      if (!seen.add(type)) continue;
      if (seen.length == 1 && !types.contains(type)) return type == 'Object';
      if (members[type]?.contains(member) ?? false) return true;
      queue.addAll(supertypes[type] ?? const {});
    }
    return members['Object']?.contains(member) ?? false;
  }

  bool declaresWith(String symbol, PublicApi other) {
    final dot = symbol.indexOf('.');
    if (dot < 0) {
      return symbol.startsWith(RegExp('[A-Z]'))
          ? types.contains(symbol) || other.types.contains(symbol)
          : names.contains(symbol) || other.names.contains(symbol);
    }
    final member = symbol.substring(dot + 1);
    final seen = <String>{};
    final queue = [symbol.substring(0, dot)];
    while (queue.isNotEmpty) {
      final type = queue.removeLast();
      if (!seen.add(type)) continue;
      if (seen.length == 1 &&
          !types.contains(type) &&
          !other.types.contains(type)) {
        return type == 'Object';
      }
      if ((members[type]?.contains(member) ?? false) ||
          (other.members[type]?.contains(member) ?? false)) {
        return true;
      }
      if (supertypes[type] case final s?) queue.addAll(s);
      if (other.supertypes[type] case final s?) queue.addAll(s);
    }
    return (members['Object']?.contains(member) ?? false) ||
        (other.members['Object']?.contains(member) ?? false);
  }

  Set<String> get symbols => {
    for (final n in topLevel)
      if (!n.startsWith('_')) n,
    for (final t in types)
      if (!t.startsWith('_')) ...[
        t,
        for (final m in _inherited(t))
          if (!m.startsWith('_')) '$t.$m',
      ],
  };

  Set<String> _inherited(String type) {
    final out = <String>{};
    final seen = <String>{};
    final queue = [type];
    while (queue.isNotEmpty) {
      final t = queue.removeLast();
      if (!seen.add(t)) continue;
      out.addAll(members[t] ?? const {});
      queue.addAll(supertypes[t] ?? const {});
    }
    return out;
  }
}

List<String> _sdkLibraries() {
  final sdk = p.join(
    File(Platform.resolvedExecutable).parent.parent.path,
    'lib',
  );
  return [
    for (final lib in [
      'core',
      'async',
      'collection',
      'convert',
      'io',
      'math',
      'typed_data',
    ])
      p.join(sdk, lib),
  ];
}

Iterable<String> _entrypoints(String package) sync* {
  final lib = Directory(p.join(package, 'lib'));
  if (!lib.existsSync()) return;
  for (final f in lib.listSync(recursive: true).whereType<File>()) {
    if (!f.path.endsWith('.dart')) continue;
    if (p.split(p.relative(f.path, from: lib.path)).first == 'src') continue;
    yield p.normalize(p.absolute(f.path));
  }
}

Map<String, String> _packageRoots(String contextRoot) {
  final cfgFile = File(
    p.join(contextRoot, '.dart_tool', 'package_config.json'),
  );
  if (!cfgFile.existsSync()) return const {};
  final cfg = jsonDecode(cfgFile.readAsStringSync()) as Map<String, dynamic>;
  final cfgDir = p.join(contextRoot, '.dart_tool');
  final out = <String, String>{};
  for (final pkg in cfg['packages'] as List) {
    final m = pkg as Map<String, dynamic>;
    final name = m['name'] as String;
    final rootUri = m['rootUri'] as String;
    final pkgUri = (m['packageUri'] as String?) ?? '';
    final base = Uri.directory(cfgDir).resolve(rootUri);
    final resolved = pkgUri.isEmpty ? base : base.resolve(pkgUri);
    out[name] = p.normalize(resolved.toFilePath());
  }
  return out;
}

String? _resolveDartUri(
  String fromFile,
  String uriStr,
  Map<String, String> pkgRoots,
) {
  if (uriStr.startsWith('dart:')) return null;
  if (uriStr.startsWith('package:')) {
    final rest = uriStr.substring('package:'.length);
    final slash = rest.indexOf('/');
    if (slash < 0) return null;
    final root = pkgRoots[rest.substring(0, slash)];
    if (root == null) return null;
    return p.normalize(p.join(root, rest.substring(slash + 1)));
  }
  return p.normalize(p.join(p.dirname(fromFile), uriStr));
}

CompilationUnit _parseCached(
  String path,
  Map<String, CompilationUnit> parsedUnits,
) => parsedUnits.putIfAbsent(
  path,
  () => parseString(
    content: File(path).readAsStringSync(),
    throwIfDiagnostics: false,
  ).unit,
);

Map<String, String> _exportNamespace(
  String file,
  Map<String, String> pkgRoots,
  Map<String, CompilationUnit> parsedUnits,
  Map<String, Map<String, String>> cache,
  Set<String> visiting,
) {
  final norm = p.normalize(p.absolute(file));
  if (cache.containsKey(norm)) return cache[norm]!;
  if (!visiting.add(norm)) return const {};
  if (!File(norm).existsSync()) {
    visiting.remove(norm);
    return const {};
  }
  final unit = _parseCached(norm, parsedUnits);
  final own = <String, String>{};
  void collectUnit(CompilationUnit u, String uPath) {
    for (final d in u.declarations) {
      switch (d) {
        case ClassDeclaration(:final namePart):
          final n = namePart.typeName.lexeme;
          if (!n.startsWith('_')) own[n] = uPath;
        case MixinDeclaration(:final name):
          if (!name.lexeme.startsWith('_')) own[name.lexeme] = uPath;
        case EnumDeclaration(:final namePart):
          final n = namePart.typeName.lexeme;
          if (!n.startsWith('_')) own[n] = uPath;
        case ExtensionTypeDeclaration(:final namePart):
          final n = namePart.typeName.lexeme;
          if (!n.startsWith('_')) own[n] = uPath;
        case ExtensionDeclaration(:final name):
          if (name != null && !name.lexeme.startsWith('_')) {
            own[name.lexeme] = uPath;
          }
        case ClassTypeAlias(:final name):
          if (!name.lexeme.startsWith('_')) own[name.lexeme] = uPath;
        case GenericTypeAlias(:final name):
          if (!name.lexeme.startsWith('_')) own[name.lexeme] = uPath;
        case FunctionTypeAlias(:final name):
          if (!name.lexeme.startsWith('_')) own[name.lexeme] = uPath;
        case FunctionDeclaration(:final name):
          if (!name.lexeme.startsWith('_')) own[name.lexeme] = uPath;
        case TopLevelVariableDeclaration(:final variables):
          for (final v in variables.variables) {
            if (!v.name.lexeme.startsWith('_')) own[v.name.lexeme] = uPath;
          }
        default:
          break;
      }
    }
  }

  collectUnit(unit, norm);
  for (final dir in unit.directives) {
    if (dir is PartDirective) {
      final uri = dir.uri.stringValue;
      if (uri == null) continue;
      final partPath = _resolveDartUri(norm, uri, pkgRoots);
      if (partPath != null && File(partPath).existsSync()) {
        collectUnit(_parseCached(partPath, parsedUnits), partPath);
      }
    }
  }

  final out = <String, String>{};
  for (final dir in unit.directives) {
    if (dir is ExportDirective) {
      final uri = dir.uri.stringValue;
      if (uri == null) continue;
      final target = _resolveDartUri(norm, uri, pkgRoots);
      if (target == null) continue;
      final exported = _exportNamespace(
        target,
        pkgRoots,
        parsedUnits,
        cache,
        visiting,
      );
      for (final e in exported.entries) {
        var keep = true;
        for (final c in dir.combinators) {
          if (c is ShowCombinator) {
            if (!c.shownNames.any((id) => id.name == e.key)) keep = false;
          } else if (c is HideCombinator) {
            if (c.hiddenNames.any((id) => id.name == e.key)) keep = false;
          }
        }
        if (keep) out[e.key] = e.value;
      }
    }
  }
  out.addAll(own);
  visiting.remove(norm);
  return cache[norm] = out;
}

/// Entrypoint path → public name → the file declaring it, for every public
/// library of [packages].
Map<String, Map<String, String>> entrypointNamespaces(
  String contextRoot,
  List<String> packages, [
  Map<String, CompilationUnit>? parsedUnits,
]) {
  final pkgRoots = _packageRoots(p.normalize(p.absolute(contextRoot)));
  final units = parsedUnits ?? {};
  final cache = <String, Map<String, String>>{};
  return {
    for (final package in packages)
      for (final path in _entrypoints(package))
        path: _exportNamespace(path, pkgRoots, units, cache, {}),
  };
}

Set<(String, String)> _exported(
  String contextRoot,
  List<String> packages,
  Map<String, CompilationUnit> parsedUnits,
) => {
  for (final ns in entrypointNamespaces(
    contextRoot,
    packages,
    parsedUnits,
  ).values)
    for (final e in ns.entries) (e.value, e.key),
};

final class _Declarations extends RecursiveAstVisitor<void> {
  _Declarations([Map<String, CompilationUnit>? parsedUnits])
    : _parsedUnits = parsedUnits ?? {};

  final Map<String, CompilationUnit> _parsedUnits;
  final types = <String>{};
  final declaredTypes = <String>{};
  final members = <String, Set<String>>{};
  final supertypes = <String, Set<String>>{};
  final names = <String>{};
  final topLevel = <String>{};
  final internal = <String>{};

  Set<(String, String)>? _exported;
  Set<String> _entrypointFiles = const {};
  String _file = '';
  bool _public = true;

  PublicApi get api => PublicApi._(
    types,
    members,
    supertypes,
    names,
    topLevel,
    declaredTypes,
    internal: {
      for (final n in internal)
        if (!n.startsWith('_') && !types.contains(n) && !topLevel.contains(n))
          n,
    },
  );

  void readAll(Iterable<String> dirs) {
    _exported = null;
    for (final dir in dirs) {
      final d = Directory(dir);
      if (!d.existsSync()) continue;
      for (final f in d.listSync(recursive: true).whereType<File>()) {
        if (f.path.endsWith('.dart')) _read(f);
      }
    }
  }

  void readPackages(List<String> packages, Set<(String, String)> exported) {
    _exported = exported;
    _entrypointFiles = {for (final pkg in packages) ..._entrypoints(pkg)};
    for (final pkg in packages) {
      final lib = Directory(p.join(pkg, 'lib'));
      if (!lib.existsSync()) continue;
      for (final f in lib.listSync(recursive: true).whereType<File>()) {
        if (f.path.endsWith('.dart')) _read(f);
      }
    }
  }

  void _read(File f) {
    _file = p.normalize(p.absolute(f.path));
    final unit = _parsedUnits[_file];
    if (unit != null) {
      unit.accept(this);
      return;
    }
    parseString(
      content: f.readAsStringSync(),
      throwIfDiagnostics: false,
    ).unit.accept(this);
  }

  bool _exports(String name) =>
      _exported == null || _exported!.contains((_file, name));

  void _topLevel(bool public, void Function() visit) {
    final was = _public;
    _public = public;
    visit();
    _public = was;
  }

  void _type(
    String name,
    Iterable<NamedType> supers,
    Iterable<ClassMember> body, {
    Iterable<String> extra = const [],
  }) {
    declaredTypes.add(name);
    if (_public) types.add(name);
    if (!_public && _exported != null) internal.add(name);
    supertypes.putIfAbsent(name, () => {}).addAll([
      for (final s in supers) s.name.lexeme,
    ]);
    final declared = members.putIfAbsent(name, () => {})..addAll(extra);
    final own = [for (final m in body) ..._memberNames(m)];
    declared.addAll(own);
    if (_public) names.addAll([...extra, ...own]);
  }

  static Iterable<String> _memberNames(ClassMember m) => switch (m) {
    ConstructorDeclaration(:final name) => [name?.lexeme ?? 'new'],
    FieldDeclaration(:final fields) => [
      for (final v in fields.variables) v.name.lexeme,
    ],
    MethodDeclaration(:final name) => [name.lexeme],
    _ => const [],
  };

  static List<NamedType> _supers(
    ExtendsClause? e,
    WithClause? w,
    ImplementsClause? i,
  ) => [?e?.superclass, ...?w?.mixinTypes, ...?i?.interfaces];

  @override
  void visitClassDeclaration(ClassDeclaration node) {
    final name = node.namePart.typeName.lexeme;
    _topLevel(_exports(name), () {
      _type(
        name,
        _supers(node.extendsClause, node.withClause, node.implementsClause),
        node.body.members,
        extra: [
          if (node.namePart case PrimaryConstructorDeclaration(
            :final constructorName,
          ))
            constructorName?.name.lexeme ?? 'new',
        ],
      );
      super.visitClassDeclaration(node);
    });
  }

  @override
  void visitMixinDeclaration(MixinDeclaration node) {
    _topLevel(_exports(node.name.lexeme), () {
      _type(node.name.lexeme, [
        ...?node.onClause?.superclassConstraints,
        ...?node.implementsClause?.interfaces,
      ], node.body.members);
      super.visitMixinDeclaration(node);
    });
  }

  @override
  void visitEnumDeclaration(EnumDeclaration node) {
    final name = node.namePart.typeName.lexeme;
    _topLevel(_exports(name), () {
      _type(
        name,
        [
          ...?node.withClause?.mixinTypes,
          ...?node.implementsClause?.interfaces,
        ],
        node.body.members,
        extra: [
          for (final c in node.body.constants) c.name.lexeme,
          'values',
          'name',
          'index',
        ],
      );
      super.visitEnumDeclaration(node);
    });
  }

  @override
  void visitExtensionTypeDeclaration(ExtensionTypeDeclaration node) {
    final ctor = node.namePart;
    if (ctor is! PrimaryConstructorDeclaration) return;
    _topLevel(_exports(ctor.typeName.lexeme), () {
      _type(
        ctor.typeName.lexeme,
        [...?node.implementsClause?.interfaces],
        node.body.members,
        extra: [
          ctor.constructorName?.name.lexeme ?? 'new',
          for (final f in ctor.formalParameters.parameters)
            if (f.name case final n?) n.lexeme,
        ],
      );
      super.visitExtensionTypeDeclaration(node);
    });
  }

  // Dart's exportNamespace omits unnamed extensions; treat those declared in entrypoints as public.
  @override
  void visitExtensionDeclaration(ExtensionDeclaration node) {
    final name = node.name?.lexeme;
    final public = name != null
        ? _exports(name)
        : _exported == null || _entrypointFiles.contains(_file);
    _topLevel(public, () {
      final on = node.onClause?.extendedType;
      final declared = [for (final m in node.body.members) ..._memberNames(m)];
      if (public) names.addAll(declared);
      if (name != null) {
        declaredTypes.add(name);
        if (public) types.add(name);
        members.putIfAbsent(name, () => {}).addAll(declared);
      }
      if (public && on is NamedType) {
        members.putIfAbsent(on.name.lexeme, () => {}).addAll(declared);
      }
      super.visitExtensionDeclaration(node);
    });
  }

  @override
  void visitClassTypeAlias(ClassTypeAlias node) {
    _topLevel(_exports(node.name.lexeme), () {
      _type(node.name.lexeme, [
        node.superclass,
        ...node.withClause.mixinTypes,
        ...?node.implementsClause?.interfaces,
      ], const []);
    });
  }

  @override
  void visitGenericTypeAlias(GenericTypeAlias node) {
    final aliased = node.type;
    _topLevel(_exports(node.name.lexeme), () {
      _type(node.name.lexeme, [if (aliased is NamedType) aliased], const []);
    });
  }

  @override
  void visitFunctionTypeAlias(FunctionTypeAlias node) {
    declaredTypes.add(node.name.lexeme);
    if (_exports(node.name.lexeme)) types.add(node.name.lexeme);
  }

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    if (node.parent is! CompilationUnit) {
      super.visitFunctionDeclaration(node);
      return;
    }
    final public = _exports(node.name.lexeme);
    if (!public && _exported != null) internal.add(node.name.lexeme);
    _topLevel(public, () {
      if (public) {
        names.add(node.name.lexeme);
        topLevel.add(node.name.lexeme);
      }
      super.visitFunctionDeclaration(node);
    });
  }

  @override
  void visitTopLevelVariableDeclaration(TopLevelVariableDeclaration node) {
    final declared = [
      for (final v in node.variables.variables)
        if (_exports(v.name.lexeme)) v.name.lexeme,
    ];
    if (_exported != null) {
      internal.addAll([
        for (final v in node.variables.variables)
          if (!_exports(v.name.lexeme)) v.name.lexeme,
      ]);
    }
    names.addAll(declared);
    topLevel.addAll(declared);
    _topLevel(declared.isNotEmpty, () {
      super.visitTopLevelVariableDeclaration(node);
    });
  }

  @override
  void visitFormalParameterList(FormalParameterList node) {
    if (_public) {
      names.addAll([
        for (final f in node.parameters)
          if (f.name case final n?) n.lexeme,
      ]);
    }
    super.visitFormalParameterList(node);
  }
}

Map<String, String> removedSymbols({
  required Map<String, int> migrating,
  required PublicApi current,
  ({String version, PublicApi api})? released,
}) {
  final out = <String, String>{};
  for (final MapEntry(key: s, value: line) in migrating.entries) {
    if (!current.declares(s)) out[s] = '$migratingPath:$line';
  }
  if (released != null) {
    for (final s in released.api.symbols) {
      final kept = released.api.topLevel.contains(s)
          ? current.topLevel.contains(s)
          : current.declares(s);
      if (!out.containsKey(s) && !kept) {
        out[s] = 'declared in ${released.version}';
      }
    }
  }
  return out;
}

typedef StaleMention = ({String file, int line, String symbol});

final _reference = RegExp(r'\[([A-Z][A-Za-z0-9]+(?:\.[a-z]\w*)?)\](?![(\[:])');

List<StaleMention> unresolvedReferences(
  String file,
  String text,
  bool Function(String symbol) declared,
) {
  final out = <StaleMention>[];
  final lines = text.split('\n');
  for (var i = 0; i < lines.length; i++) {
    final m = _docComment.firstMatch(lines[i]);
    if (m == null) continue;
    for (final r in _reference.allMatches(m.group(1)!)) {
      if (!declared(r.group(1)!)) {
        out.add((file: file, line: i + 1, symbol: r.group(1)!));
      }
    }
  }
  return out;
}

List<String> _siblingLibs(String root, String lib) {
  final parts = p.split(lib);
  if (parts.first == 'packages') return [p.join(root, lib)];
  if (parts.length < 3 || !{'examples', 'cookbook'}.contains(parts.first)) {
    return const [];
  }
  final project = Directory(p.join(root, parts[0], parts[1]));
  return [
    for (final d in project.listSync(recursive: true).whereType<Directory>())
      if (p.basename(d.path) == 'lib' &&
          !p.split(d.path).any((s) => s.startsWith('.')))
        d.path,
  ];
}

List<String?> dartCommentLines(String text) {
  final rawLines = text.split('\n');
  final out = List<String?>.filled(rawLines.length, null);
  final unit = parseString(content: text, throwIfDiagnostics: false).unit;

  void addLine(int index, String body) {
    if (index < 0 || index >= out.length) return;
    final existing = out[index];
    out[index] = existing == null ? body : '$existing $body';
  }

  Token? token = unit.beginToken;
  while (token != null) {
    for (Token? c = token.precedingComments; c != null; c = c.next) {
      final lexeme = c.lexeme;
      final start = unit.lineInfo.getLocation(c.offset).lineNumber - 1;
      if (lexeme.startsWith('///')) {
        addLine(
          start,
          lexeme.startsWith('/// ') ? lexeme.substring(4) : lexeme.substring(3),
        );
      } else if (lexeme.startsWith('//')) {
        addLine(
          start,
          lexeme.startsWith('// ') ? lexeme.substring(3) : lexeme.substring(2),
        );
      } else if (lexeme.startsWith('/*')) {
        var inner = lexeme.startsWith('/**')
            ? lexeme.substring(3)
            : lexeme.substring(2);
        if (inner.endsWith('*/')) {
          inner = inner.substring(0, inner.length - 2);
        }
        final parts = inner.split('\n');
        for (var i = 0; i < parts.length; i++) {
          final part = i == 0
              ? parts[i].trimLeft()
              : parts[i].replaceFirst(RegExp(r'^\s*\* ?'), '');
          addLine(start + i, part);
        }
      }
    }
    if (token.isEof) break;
    token = token.next;
  }
  return out;
}

List<StaleMention> staleMentions(
  String file,
  String text,
  Map<String, String> removed, {
  bool docComments = false,
  bool allComments = false,
}) {
  if (removed.isEmpty) return const [];
  final inDartComment = docComments || allComments;
  final List<String?> lines = allComments
      ? dartCommentLines(text)
      : docComments
      ? docCommentLines(text)
      : text.split('\n');
  if (!inDartComment) {
    for (final MapEntry(key: n, value: column) in beforeColumns(text).entries) {
      lines[n - 1] = (_cells(lines[n - 1]!)..removeAt(column)).join(' | ');
    }
  }
  final scan = scanMarkdown(lines);
  final spans = <int, List<String>>{};
  for (final (:code, :line) in scan.spans) {
    if (_words.hasMatch(code.trim())) continue;
    spans
        .putIfAbsent(line, () => [])
        .add(code.replaceAll(_quoted, "''").replaceAll(_splitMember, '.'));
  }
  final out = <StaleMention>[];
  for (var i = 0; i < scan.lines.length; i++) {
    final n = i + 1;
    final (:prose, :fence) = scan.lines[i];
    final List<(String, bool)> segments;
    if (prose != null) {
      segments = [
        (prose, false),
        for (final code in spans[n] ?? const <String>[]) (code, true),
      ];
    } else if (fence != null) {
      final dart = fence.isEmpty ? inDartComment : fence.startsWith('dart');
      final line = lines[i]!;
      segments = [(dart ? line.replaceAll(_quoted, "''") : line, dart)];
    } else {
      continue;
    }
    final seen = <String>{};
    for (final (raw, code) in segments) {
      final segment = raw.replaceAll(_prefix, '');
      if (code) {
        for (final m in _lowercase.allMatches(segment)) {
          final name = m.group(0)!;
          if (removed.containsKey(name) && seen.add(name)) {
            out.add((file: file, line: n, symbol: name));
          }
        }
      }
      for (final m in _token.allMatches(segment)) {
        if (m.group(1) != null &&
            ((!code && _word.hasMatch(m.group(1)!)) || _isLabel(segment, m))) {
          continue;
        }
        final type = m.group(1);
        final member = type != null && m.group(2) != null
            ? '$type.${m.group(2)}'
            : null;
        final symbol = [member, type ?? m.group(3)!].firstWhere(
          (s) => s != null && removed.containsKey(s),
          orElse: () => null,
        );
        if (symbol != null && seen.add(symbol)) {
          out.add((file: file, line: n, symbol: symbol));
        }
      }
    }
  }
  return out;
}

Set<int> publicDocLines(
  String path,
  String text,
  Set<(String, String)> exported, {
  required bool entrypoint,
}) {
  final unit = parseString(content: text, throwIfDiagnostics: false).unit;
  final out = <int>{};
  final file = p.normalize(p.absolute(path));
  void add(Comment? doc) {
    if (doc == null) return;
    final first = unit.lineInfo.getLocation(doc.offset).lineNumber;
    final last = unit.lineInfo.getLocation(doc.end).lineNumber;
    for (var l = first; l <= last; l++) {
      out.add(l);
    }
  }

  for (final directive in unit.directives) {
    if (entrypoint && directive is LibraryDirective) {
      add(directive.documentationComment);
    }
  }
  for (final d in unit.declarations) {
    final name = switch (d) {
      ClassDeclaration(:final namePart) => namePart.typeName.lexeme,
      EnumDeclaration(:final namePart) => namePart.typeName.lexeme,
      ExtensionTypeDeclaration(:final namePart) => namePart.typeName.lexeme,
      MixinDeclaration(:final name) => name.lexeme,
      FunctionDeclaration(:final name) => name.lexeme,
      TypeAlias(:final name) => name.lexeme,
      ExtensionDeclaration(:final name) => name?.lexeme,
      TopLevelVariableDeclaration(:final variables) =>
        variables.variables.first.name.lexeme,
      _ => null,
    };
    final public = name == null ? entrypoint : exported.contains((file, name));
    if (!public) continue;
    add(d.documentationComment);
    final (members, constants) = switch (d) {
      ClassDeclaration(:final body) => (body.members, const <AstNode>[]),
      MixinDeclaration(:final body) => (body.members, const <AstNode>[]),
      EnumDeclaration(:final body) => (body.members, body.constants),
      ExtensionTypeDeclaration(:final body) => (
        body.members,
        const <AstNode>[],
      ),
      ExtensionDeclaration(:final body) => (body.members, const <AstNode>[]),
      _ => (const <ClassMember>[], const <AstNode>[]),
    };
    for (final c in constants) {
      if (c is EnumConstantDeclaration) add(c.documentationComment);
    }
    for (final m in members) {
      final private = switch (m) {
        ConstructorDeclaration(:final name) =>
          name?.lexeme.startsWith('_') ?? false,
        MethodDeclaration(:final name) => name.lexeme.startsWith('_'),
        FieldDeclaration(:final fields) => fields.variables.every(
          (v) => v.name.lexeme.startsWith('_'),
        ),
        _ => true,
      };
      if (!private) add(m.documentationComment);
    }
  }
  return out;
}

({List<String> docs, List<String> libs}) renameScanTargets(String root) {
  final help = Directory(p.join(root, 'packages', 'terradart_cli', 'help'));
  final agentSkills = Directory(p.join(root, '.agents', 'skills'));
  final libs = <String>[
    for (final pkg in docCommentPackages) 'packages/$pkg/lib',
  ];
  for (final dir in ['examples', 'cookbook']) {
    final base = Directory(p.join(root, dir));
    if (!base.existsSync()) continue;
    for (final pubspec in base.listSync(recursive: true).whereType<File>()) {
      if (p.basename(pubspec.path) != 'pubspec.yaml' ||
          p.split(pubspec.path).any((s) => s.startsWith('.'))) {
        continue;
      }
      for (final sub in ['lib', 'bin']) {
        final target = p.join(p.dirname(pubspec.path), sub);
        if (Directory(target).existsSync()) {
          libs.add(p.relative(target, from: root));
        }
      }
    }
  }
  return (
    docs: [
      ...snippetDocuments(root),
      if (help.existsSync())
        for (final f in help.listSync().whereType<File>())
          if (f.path.endsWith('.md')) p.relative(f.path, from: root),
      if (agentSkills.existsSync())
        for (final f in agentSkills.listSync(recursive: true).whereType<File>())
          if (f.path.endsWith('.md')) p.relative(f.path, from: root),
    ]..sort(),
    libs: libs..sort(),
  );
}

typedef AllowList = ({
  Map<String, String> notApi,
  Map<String, Map<String, String>> mentions,
});

AllowList parseAllowList(String allowYaml) {
  final doc = loadYaml(allowYaml) as YamlMap?;
  Map<String, String> reasons(Object? m) => {
    for (final MapEntry(:key, :value) in ((m as YamlMap?) ?? YamlMap()).entries)
      key as String: value as String,
  };
  return (
    notApi: reasons(doc?['notApi']),
    mentions: {
      for (final MapEntry(:key, :value)
          in ((doc?['mentions'] as YamlMap?) ?? YamlMap()).entries)
        key as String: reasons(value),
    },
  );
}

Future<List<String>> checkDocRenames(
  String root, {
  String? migrating,
  List<String>? docs,
  List<String>? libs,
  AllowList? allow,
  bool released = true,
  PublishedVersionsLookup? lookupPublished,
  Map<String, String>? releasePathOverrides,
}) async {
  allow ??= parseAllowList(
    File(p.join(root, allowPath)).existsSync()
        ? File(p.join(root, allowPath)).readAsStringSync()
        : '',
  );
  final migratingText = File(
    migrating ?? p.join(root, migratingPath),
  ).readAsStringSync();
  final symbols = migratingSymbols(migratingText);
  if (symbols.isEmpty) {
    throw StateError(
      'MIGRATING.md names no symbol; tool/doc_renames.dart cannot check the '
      'docs',
    );
  }
  final current = await PublicApi.workspace(root);
  final removed = removedSymbols(
    migrating: symbols,
    current: current,
    released: released
        ? await PublicApi.released(
            migratingText,
            lookupPublished: lookupPublished,
            pathOverrides: releasePathOverrides,
          )
        : null,
  );
  final internal = current.internalSymbols;
  final out = <String>[];
  for (final MapEntry(key: s) in allow.notApi.entries) {
    if (removed.remove(s) == null) {
      out.add(
        '$allowPath: notApi `$s` is not a removed name MIGRATING.md spells; '
        'delete the entry',
      );
    }
  }
  final forbidden = {...internal, ...supersededSymbols, ...removed};
  final targets = docs != null && libs != null
      ? (docs: docs, libs: libs)
      : renameScanTargets(root);
  final mentions = <StaleMention>[];
  for (final doc in docs ?? targets.docs) {
    final file = File(p.isAbsolute(doc) ? doc : p.join(root, doc));
    mentions.addAll(staleMentions(doc, file.readAsStringSync(), forbidden));
  }
  final unresolved = <StaleMention>[];
  for (final dir in libs ?? targets.libs) {
    final lib = Directory(p.isAbsolute(dir) ? dir : p.join(root, dir));
    if (!lib.existsSync()) continue;
    final package = p.split(dir).first == 'packages';
    PublicApi? local;
    PublicApi loadLocal() => local ??= PublicApi.read(_siblingLibs(root, dir));
    final files = [
      for (final f in lib.listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart')) f,
    ]..sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      final rel = p.relative(f.path, from: root);
      final text = f.readAsStringSync();
      final fileMentions = staleMentions(
        rel,
        text,
        forbidden,
        docComments: package,
        allComments: !package,
      );
      final fileUnresolved = unresolvedReferences(rel, text, current.declares);
      if (fileMentions.isEmpty && fileUnresolved.isEmpty) continue;
      final public = package
          ? publicDocLines(
              f.path,
              text,
              current.exported,
              entrypoint:
                  p.split(p.relative(f.path, from: lib.path)).first != 'src',
            )
          : const <int>{};
      final sibling = loadLocal();
      mentions.addAll(
        fileMentions.where(
          (m) =>
              supersededSymbols.containsKey(m.symbol) ||
              public.contains(m.line) ||
              !current.declaresWith(m.symbol, sibling),
        ),
      );
      unresolved.addAll(
        fileUnresolved.where(
          (m) =>
              public.contains(m.line) ||
              !current.declaresWith(m.symbol, sibling),
        ),
      );
    }
  }
  final used = <(String, String)>{};
  for (final m in mentions) {
    final key = allow.mentions.keys.firstWhere(
      (k) =>
          (k == m.file || (k.endsWith('/') && m.file.startsWith(k))) &&
          allow!.mentions[k]!.containsKey(m.symbol),
      orElse: () => '',
    );
    if (key.isNotEmpty) {
      used.add((key, m.symbol));
      continue;
    }
    out.add(
      removed.containsKey(m.symbol)
          ? '${m.file}:${m.line}: `${m.symbol}` was removed or renamed '
                '(${removed[m.symbol]})'
          : supersededSymbols.containsKey(m.symbol)
          ? '${m.file}:${m.line}: `${m.symbol}` was superseded '
                '(${supersededSymbols[m.symbol]})'
          : '${m.file}:${m.line}: `${m.symbol}` is internal '
                '(${internal[m.symbol]}); name the public API',
    );
  }
  for (final m in unresolved) {
    if (mentions.any((s) => s.file == m.file && s.line == m.line)) continue;
    out.add('${m.file}:${m.line}: [${m.symbol}] names no declared symbol');
  }
  for (final MapEntry(key: file, value: symbols) in allow.mentions.entries) {
    for (final s in symbols.keys) {
      if (docs == null && libs == null && !used.contains((file, s))) {
        out.add(
          '$allowPath: $file no longer names `$s` as a removed symbol; '
          'delete the entry',
        );
      }
    }
  }
  return out;
}

Future<void> main() async {
  final failures = await checkDocRenames(Directory.current.path);
  if (failures.isEmpty) {
    print('doc_renames: OK');
    return;
  }
  stderr.writeln('doc_renames: FAILED (${failures.length})');
  for (final f in failures) {
    stderr.writeln('  - $f');
  }
  exit(1);
}
