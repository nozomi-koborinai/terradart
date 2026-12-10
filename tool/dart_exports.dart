import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:path/path.dart' as p;

/// Public top-level declaration names declared directly in [unit].
Set<String> declaredPublicNames(CompilationUnit unit) {
  final names = <String>{};
  for (final d in unit.declarations) {
    switch (d) {
      case ClassDeclaration(:final namePart):
        final n = namePart.typeName.lexeme;
        if (!n.startsWith('_')) names.add(n);
      case MixinDeclaration(:final name):
        if (!name.lexeme.startsWith('_')) names.add(name.lexeme);
      case EnumDeclaration(:final namePart):
        final n = namePart.typeName.lexeme;
        if (!n.startsWith('_')) names.add(n);
      case ExtensionTypeDeclaration(:final namePart):
        final n = namePart.typeName.lexeme;
        if (!n.startsWith('_')) names.add(n);
      case ExtensionDeclaration(:final name):
        if (name != null && !name.lexeme.startsWith('_')) {
          names.add(name.lexeme);
        }
      case ClassTypeAlias(:final name):
        if (!name.lexeme.startsWith('_')) names.add(name.lexeme);
      case GenericTypeAlias(:final name):
        if (!name.lexeme.startsWith('_')) names.add(name.lexeme);
      case FunctionTypeAlias(:final name):
        if (!name.lexeme.startsWith('_')) names.add(name.lexeme);
      case FunctionDeclaration(:final name):
        if (!name.lexeme.startsWith('_')) names.add(name.lexeme);
      case TopLevelVariableDeclaration(:final variables):
        for (final v in variables.variables) {
          if (!v.name.lexeme.startsWith('_')) names.add(v.name.lexeme);
        }
      default:
        break;
    }
  }
  return names;
}

/// Public library entrypoint files of [package] (`lib/**/*.dart` outside
/// `lib/src/`).
Iterable<String> packageEntrypoints(String package) sync* {
  final lib = Directory(p.join(package, 'lib'));
  if (!lib.existsSync()) return;
  for (final f in lib.listSync(recursive: true).whereType<File>()) {
    if (!f.path.endsWith('.dart')) continue;
    if (p.split(p.relative(f.path, from: lib.path)).first == 'src') continue;
    yield p.normalize(p.absolute(f.path));
  }
}

/// Resolves package names to their `lib/` directories from
/// `<contextRoot>/.dart_tool/package_config.json`.
Map<String, String> packageRoots(String contextRoot) {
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

/// Public name → declaring file path exported by [file], walking `part` and
/// `export` directives (including `show` / `hide` combinators).
///
/// `package:` exports are followed only when [pkgRoots] maps their package
/// name; `dart:` exports are skipped.
Map<String, String> exportNamespace(
  String file, {
  Map<String, String> pkgRoots = const {},
  Map<String, CompilationUnit>? parsedUnits,
  Map<String, Map<String, String>>? cache,
}) => _walkExports(
  file,
  pkgRoots: pkgRoots,
  parsedUnits: parsedUnits ?? {},
  cache: cache ?? {},
  visiting: {},
  resolveShownTargets: true,
);

/// Public names exported by [file]. When an `export` directive lists `show`
/// combinators, the shown names are taken directly without parsing the target.
Set<String> exportedNames(
  String file, {
  Map<String, String> pkgRoots = const {},
  Map<String, CompilationUnit>? parsedUnits,
}) => _walkExports(
  file,
  pkgRoots: pkgRoots,
  parsedUnits: parsedUnits ?? {},
  cache: {},
  visiting: {},
  resolveShownTargets: false,
).keys.toSet();

/// Entrypoint path → public name → the file declaring it, for every public
/// library of [packages].
Map<String, Map<String, String>> entrypointNamespaces(
  String contextRoot,
  List<String> packages, [
  Map<String, CompilationUnit>? parsedUnits,
]) {
  final roots = packageRoots(p.normalize(p.absolute(contextRoot)));
  final units = parsedUnits ?? {};
  final cache = <String, Map<String, String>>{};
  return {
    for (final package in packages)
      for (final path in packageEntrypoints(package))
        path: exportNamespace(
          path,
          pkgRoots: roots,
          parsedUnits: units,
          cache: cache,
        ),
  };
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

Map<String, String> _walkExports(
  String file, {
  required Map<String, String> pkgRoots,
  required Map<String, CompilationUnit> parsedUnits,
  required Map<String, Map<String, String>> cache,
  required Set<String> visiting,
  required bool resolveShownTargets,
}) {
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
    for (final name in declaredPublicNames(u)) {
      own[name] = uPath;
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
      final shown = [
        for (final c in dir.combinators)
          if (c is ShowCombinator) c,
      ];
      final hidden = {
        for (final c in dir.combinators)
          if (c is HideCombinator)
            for (final id in c.hiddenNames) id.name,
      };
      Set<String>? allowed;
      if (shown.isNotEmpty) {
        allowed = {for (final id in shown.first.shownNames) id.name};
        for (final extra in shown.skip(1)) {
          allowed.retainAll({for (final id in extra.shownNames) id.name});
        }
        allowed.removeAll(hidden);
      }
      if (!resolveShownTargets && allowed != null) {
        if (File(target).existsSync()) {
          for (final name in allowed) {
            out[name] = target;
          }
        }
        continue;
      }
      final exported = _walkExports(
        target,
        pkgRoots: pkgRoots,
        parsedUnits: parsedUnits,
        cache: cache,
        visiting: visiting,
        resolveShownTargets: resolveShownTargets,
      );
      for (final e in exported.entries) {
        final keep = allowed != null
            ? allowed.contains(e.key)
            : !hidden.contains(e.key);
        if (keep) out[e.key] = e.value;
      }
    }
  }
  out.addAll(own);
  visiting.remove(norm);
  return cache[norm] = out;
}
