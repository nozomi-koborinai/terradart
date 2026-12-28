import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/exclusive_groups.dart';
import 'package:terradart_codegen/src/codegen/naming.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';

import 'extract_provider_hints.dart';
import 'provider_hints_aws.dart';

const _commonSchemaPackage =
    'github.com/hashicorp/go-azure-helpers/resourcemanager/commonschema';

bool isAzurermProviderSource(Directory root) =>
    File(
      p.join(root.path, 'internal', 'provider', 'provider.go'),
    ).existsSync() &&
    Directory(p.join(root.path, 'internal', 'services')).existsSync() &&
    Directory(
      p.join(root.path, 'vendor', 'github.com', 'hashicorp', 'go-azure-sdk'),
    ).existsSync();

AwsHintsScan scanAzurermProvider(Directory root) {
  final module = readGoModule(root);
  final index = _PackageIndex(root, module);
  final indexed = _indexSchemaFuncs(root, module);
  final funcs = indexed.funcs;
  final structFields = indexed.structFields;
  final embeddedTypes = indexed.embeddedTypes;
  final byKey = <String, _FuncRef?>{};
  for (final ref in funcs) {
    final key = '${ref.file.packagePath} ${ref.name}';
    byKey[key] = byKey.containsKey(key) ? null : ref;
  }
  _FuncRef? samePackage(_FuncRef from, String name) =>
      byKey['${from.file.packagePath} $name'];
  _FuncRef? resolve(_FuncRef from, String? base, String? field, String name) {
    if (base == null) return samePackage(from, name);
    if (field != null) {
      if (from.receiverVar == null ||
          base != from.receiverVar ||
          from.receiver == null) {
        return null;
      }
      final targetType =
          structFields['${from.file.packagePath} ${from.receiver}.$field'];
      if (targetType == null) return null;
      return byKey['${targetType.importPath} ${targetType.type}.$name'];
    }
    if (from.receiverVar != null &&
        base == from.receiverVar &&
        from.receiver != null) {
      final direct = samePackage(from, '${from.receiver}.$name');
      if (direct != null) return direct;
      final embedded =
          embeddedTypes['${from.file.packagePath} ${from.receiver}'];
      if (embedded != null) {
        for (final targetType in embedded) {
          final found =
              byKey['${targetType.importPath} ${targetType.type}.$name'];
          if (found != null) return found;
        }
      }
      return null;
    }
    final importPath = from.file.imports[base];
    return importPath == null ? null : byKey['$importPath $name'];
  }

  final result = AwsHintsScan({});
  final schemas = byKind((_) => <String, List<_FuncRef>>{});

  for (final ref in funcs) {
    if (!ref.name.endsWith('.ResourceType')) continue;
    final type = _returnedAzurerm(ref, index);
    final arguments = samePackage(ref, '${ref.receiver}.Arguments');
    if (type == null || arguments == null) continue;
    final kind = _isDataSchema(arguments)
        ? WrapperOverrideKind.dataSource
        : WrapperOverrideKind.resource;
    (schemas.of(kind)[type] ??= []).add(arguments);
  }
  for (final ref in funcs) {
    final WrapperOverrideKind kind;
    if (ref.name.endsWith('.SupportedResources')) {
      kind = WrapperOverrideKind.resource;
    } else if (ref.name.endsWith('.SupportedDataSources')) {
      kind = WrapperOverrideKind.dataSource;
    } else {
      continue;
    }
    final tokens = ref.file.tokens;
    for (var i = ref.bodyStart; i + 4 < ref.bodyEnd; i++) {
      if (tokens[i].kind != GoTok.string ||
          !tokens[i].text.startsWith('azurerm_')) {
        continue;
      }
      if (tokens[i + 1].text != ':') continue;
      final target = _registeredSchema(ref, i + 2, samePackage, byKey);
      if (target == null) continue;
      _preferSchema(schemas.of(kind), tokens[i].text, target);
    }
  }

  for (final kind in WrapperOverrideKind.values) {
    _collect(
      kind,
      schemas.of(kind),
      switch (kind) {
        WrapperOverrideKind.resource => result.byType,
        WrapperOverrideKind.dataSource => result.dataSourcesByType,
      },
      result,
      index,
      resolve,
    );
  }
  return result;
}

void _collect(
  WrapperOverrideKind kind,
  Map<String, List<_FuncRef>> schemas,
  Map<String, AwsTypeHints> out,
  AwsHintsScan result,
  _PackageIndex index,
  _SchemaCall resolve,
) {
  for (final type in schemas.keys.toList()..sort()) {
    final hints = <String, GoEnumHint>{};
    final exactly = <List<String>>[];
    final atLeast = <List<String>>[];
    final conflicts = <(String, String)>[];
    String? sourcePath;
    for (final ref in schemas[type]!) {
      sourcePath ??= ref.file.rel;
      final found = _scanBody(ref, index, resolve);
      result.validators += found.validators;
      result.unresolved += found.unresolved;
      for (final path in found.unresolvedPaths) {
        result.unresolvedSites.add(
          '${kind == WrapperOverrideKind.dataSource ? 'data.' : ''}$type $path',
        );
      }
      result.groupValidators += found.relations;
      result.unresolvedGroups += found.unresolvedRelations;
      for (final hint in found.hints) {
        hints.putIfAbsent(hint.dotted, () => hint);
      }
      exactly.addAll(found.exactly);
      atLeast.addAll(found.atLeast);
      conflicts.addAll(found.conflicts);
    }
    final combined = exclusiveGroups(
      exactlyOne: exactly,
      atLeastOne: atLeast,
      conflicts: conflicts,
    );
    List<List<List<String>>> split(List<List<String>> groups) => [
      for (final group in groups)
        ([...group]..sort()).map((member) => member.split('.')).toList(),
    ];
    if (hints.isEmpty &&
        combined.exactlyOne.isEmpty &&
        combined.atMostOne.isEmpty &&
        combined.unsealed.isEmpty) {
      continue;
    }
    out[type] = (
      sourcePath: sourcePath!,
      hints: hints.values.toList(),
      groups: split(combined.exactlyOne),
      atMostOne: split(combined.atMostOne),
    );
    for (final line in combined.unsealed) {
      result.unsealed.add('${kind.label(type)} $line');
    }
  }
}

void _preferSchema(
  Map<String, List<_FuncRef>> schemas,
  String type,
  _FuncRef target,
) {
  final existing = schemas[type];
  if (existing == null) {
    schemas[type] = [target];
    return;
  }
  if (existing.any((e) => !_isDataSchema(e))) return;
  if (!_isDataSchema(target)) schemas[type] = [target];
}

bool _isDataSchema(_FuncRef ref) {
  final leaf = ref.name.split('.').last;
  final fileName = p.basename(ref.file.rel);
  return fileName == 'data_source.go' ||
      fileName.endsWith('_data_source.go') ||
      (ref.receiver?.contains('DataSource') ?? false) ||
      leaf.startsWith('dataSource');
}

_FuncRef? _registeredSchema(
  _FuncRef from,
  int at,
  _FuncRef? Function(_FuncRef from, String name) samePackage,
  Map<String, _FuncRef?> byKey,
) {
  final t = from.file.tokens;
  final end = from.bodyEnd;
  if (at >= end || t[at].kind != GoTok.ident) return null;
  if (at + 2 < end && t[at + 1].text == '(' && t[at + 2].text == ')') {
    return samePackage(from, t[at].text);
  }
  if (at + 4 < end &&
      t[at + 1].text == '.' &&
      t[at + 2].kind == GoTok.ident &&
      t[at + 3].text == '(' &&
      t[at + 4].text == ')') {
    final importPath = from.file.imports[t[at].text];
    if (importPath == null) return null;
    return byKey['$importPath ${t[at + 2].text}'];
  }
  return null;
}

final class _FileTok {
  _FileTok(this.rel, this.tokens, this.imports, this.packagePath);

  final String rel;
  final List<GoToken> tokens;
  final Map<String, String> imports;
  final String packagePath;
}

final class _FuncRef {
  _FuncRef(
    this.file,
    this.name,
    this.receiver,
    this.receiverVar,
    this.params,
    this.bodyStart,
    this.bodyEnd,
  );

  final _FileTok file;
  final String name;
  final String? receiver;
  final String? receiverVar;
  final List<String> params;
  final int bodyStart;
  final int bodyEnd;
}

typedef _TypeRef = ({String importPath, String type});

({
  List<_FuncRef> funcs,
  Map<String, _TypeRef> structFields,
  Map<String, List<_TypeRef>> embeddedTypes,
})
_indexSchemaFuncs(Directory root, String module) {
  final out = <_FuncRef>[];
  final structFields = <String, _TypeRef>{};
  final embeddedTypes = <String, List<_TypeRef>>{};
  void scanDir(
    Directory dir,
    String Function(Directory parent) packagePathOf, {
    required bool scanStructs,
  }) {
    if (!dir.existsSync()) return;
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is! File) continue;
      if (!entity.path.endsWith('.go') || entity.path.endsWith('_test.go')) {
        continue;
      }
      final src = entity.readAsStringSync();
      final tokens = tokenizeGo(src);
      final imports = parseGoImports(src);
      final packagePath = packagePathOf(entity.parent);
      final file = _FileTok(
        p.relative(entity.path, from: root.path),
        tokens,
        imports,
        packagePath,
      );
      if (scanStructs) {
        _readStructFields(
          src,
          packagePath,
          imports,
          structFields,
          embeddedTypes,
        );
      }
      for (final ref in _funcs(file)) {
        final leaf = ref.name.split('.').last;
        final keep =
            leaf == 'ResourceType' ||
            leaf == 'Arguments' ||
            leaf == 'SupportedResources' ||
            leaf == 'SupportedDataSources' ||
            !ref.name.contains('.') ||
            scanStructs;
        if (keep) out.add(ref);
      }
    }
  }

  scanDir(
    Directory(p.join(root.path, 'internal', 'services')),
    (parent) => '$module/${p.relative(parent.path, from: root.path)}',
    scanStructs: true,
  );
  scanDir(
    Directory(p.join(root.path, 'vendor', _commonSchemaPackage)),
    (_) => _commonSchemaPackage,
    scanStructs: false,
  );
  return (funcs: out, structFields: structFields, embeddedTypes: embeddedTypes);
}

final _structDeclPattern = RegExp(r'\btype\s+([A-Za-z_]\w*)\s+struct\s*\{');
final _identPattern = RegExp(r'^[A-Za-z_]\w*$');
final _typeNamePattern = RegExp(r'^\*?(?:([A-Za-z_]\w*)\.)?([A-Za-z_]\w*)$');

void _readStructFields(
  String src,
  String packagePath,
  Map<String, String> imports,
  Map<String, _TypeRef> structFields,
  Map<String, List<_TypeRef>> embeddedTypes,
) {
  final stripped = src
      .replaceAll(RegExp(r'/\*[\s\S]*?\*/'), '')
      .replaceAll(RegExp(r'//[^\n]*'), '');
  for (final match in _structDeclPattern.allMatches(stripped)) {
    final structName = match.group(1)!;
    final open = match.end - 1;
    var depth = 0;
    var close = -1;
    for (var i = open; i < stripped.length; i++) {
      final ch = stripped.codeUnitAt(i);
      if (ch == 0x7b) depth++;
      if (ch == 0x7d) {
        depth--;
        if (depth == 0) {
          close = i;
          break;
        }
      }
    }
    if (close < 0) continue;
    final body = stripped.substring(open + 1, close);
    for (final rawLine in body.split(RegExp(r'[\n;]'))) {
      final line = rawLine.replaceAll(RegExp(r'`[^`]*`'), '').trim();
      if (line.isEmpty) continue;
      final parts = line.split(RegExp(r'\s+'));
      if (parts.length == 1) {
        final target = _resolveStructType(parts[0], packagePath, imports);
        if (target != null) {
          structFields['$packagePath $structName.${target.type}'] = target;
          (embeddedTypes['$packagePath $structName'] ??= []).add(target);
        }
      } else if (parts.length >= 2 && _identPattern.hasMatch(parts[0])) {
        final target = _resolveStructType(parts[1], packagePath, imports);
        if (target != null) {
          structFields['$packagePath $structName.${parts[0]}'] = target;
        }
      }
    }
  }
}

_TypeRef? _resolveStructType(
  String raw,
  String packagePath,
  Map<String, String> imports,
) {
  final m = _typeNamePattern.firstMatch(raw);
  if (m == null) return null;
  final pkg = m.group(1);
  final type = m.group(2)!;
  if (pkg == null) return (importPath: packagePath, type: type);
  final importPath = imports[pkg];
  return importPath == null ? null : (importPath: importPath, type: type);
}

List<_FuncRef> _funcs(_FileTok file) {
  final t = file.tokens;
  final out = <_FuncRef>[];
  for (var i = 0; i < t.length; i++) {
    if (t[i].kind != GoTok.ident || t[i].text != 'func') continue;
    var j = i + 1;
    String? receiver;
    String? receiverVar;
    if (j < t.length && t[j].text == '(') {
      final idents = <String>[];
      j++;
      while (j < t.length && t[j].text != ')') {
        if (t[j].kind == GoTok.ident) idents.add(t[j].text);
        j++;
      }
      if (idents.isNotEmpty) {
        receiver = idents.last;
        if (idents.length >= 2) receiverVar = idents.first;
      }
      j++;
    }
    if (j >= t.length || t[j].kind != GoTok.ident) continue;
    final funcName = t[j].text;
    j++;
    var params = const <String>[];
    if (j < t.length && t[j].text == '(') {
      final paramsClose = matchGoBracket(t, j, unclosed: t.length - 1);
      params = _parseParamNames(t, j + 1, paramsClose);
      j = paramsClose + 1;
    }
    var paren = 0;
    while (j < t.length) {
      if (t[j].text == '(') paren++;
      if (t[j].text == ')') paren--;
      if (t[j].text == '{' && paren == 0) break;
      j++;
    }
    if (j >= t.length || t[j].text != '{') continue;
    final close = matchGoBracket(t, j, unclosed: t.length - 1);
    final name = receiver == null ? funcName : '$receiver.$funcName';
    out.add(_FuncRef(file, name, receiver, receiverVar, params, j + 1, close));
    i = close;
  }
  return out;
}

List<String> _parseParamNames(List<GoToken> t, int start, int end) {
  if (start >= end) return const [];
  final segments = <(int, int)>[];
  var segStart = start;
  var depth = 0;
  for (var k = start; k < end; k++) {
    if (t[k].kind != GoTok.punct) continue;
    final text = t[k].text;
    if (text == '(' || text == '[' || text == '{') depth++;
    if (text == ')' || text == ']' || text == '}') depth--;
    if (depth == 0 && text == ',') {
      segments.add((segStart, k));
      segStart = k + 1;
    }
  }
  segments.add((segStart, end));
  if (segments.every((s) => s.$2 - s.$1 <= 1)) return const [];
  final out = <String>[];
  for (final (a, b) in segments) {
    if (a < b && t[a].kind == GoTok.ident) {
      out.add(t[a].text);
    } else {
      return const [];
    }
  }
  return out;
}

String? _returnedAzurerm(_FuncRef ref, _PackageIndex index) {
  final t = ref.file.tokens;
  for (var i = ref.bodyStart; i < ref.bodyEnd; i++) {
    if (t[i].kind == GoTok.string && t[i].text.startsWith('azurerm_')) {
      return t[i].text;
    }
  }
  for (var i = ref.bodyStart; i < ref.bodyEnd; i++) {
    if (t[i].text != 'return' ||
        i + 1 >= ref.bodyEnd ||
        t[i + 1].kind != GoTok.ident) {
      continue;
    }
    final value = index.constant(ref.file.packagePath, t[i + 1].text);
    if (value != null && value.startsWith('azurerm_')) return value;
  }
  return null;
}

final class _BodyScan {
  final hints = <GoEnumHint>[];
  final exactly = <List<String>>[];
  final atLeast = <List<String>>[];
  final conflicts = <(String, String)>[];
  var validators = 0;
  var unresolved = 0;
  var relations = 0;
  var unresolvedRelations = 0;
  final unresolvedPaths = <String>[];
}

typedef _SchemaCall =
    _FuncRef? Function(_FuncRef from, String? base, String? field, String name);

typedef _FollowFn =
    void Function(
      _FuncRef current,
      List<String> path, {
      bool expectSchemaMap,
      Map<String, List<String>> paramSlices,
      Set<String> skipTopKeys,
    });

final class _SchemaVar {
  _SchemaVar({required this.resolved, Set<String>? keys})
    : keys = keys ?? <String>{};

  bool resolved;
  final Set<String> keys;
}

final class _LocalValidator {
  const _LocalValidator({required this.values, required this.caseInsensitive});

  final List<String>? values;
  final bool caseInsensitive;
}

final class _WalkContext {
  _WalkContext({
    required this.expectSchemaMap,
    this.paramSlices = const {},
    this.skipTopKeys = const {},
  });

  final bool expectSchemaMap;
  final Map<String, List<String>> paramSlices;
  final Set<String> skipTopKeys;
  final schemaVars = <String, _SchemaVar>{};
  final localValidators = <String, _LocalValidator>{};
  var sawResolvedReturn = false;
  var sawUnresolvedReturn = false;
}

_BodyScan _scanBody(_FuncRef ref, _PackageIndex index, _SchemaCall lookup) {
  final found = _BodyScan();
  final seen = <String>{};
  void scan(
    _FuncRef current,
    List<String> path, {
    bool expectSchemaMap = false,
    Map<String, List<String>> paramSlices = const {},
    Set<String> skipTopKeys = const {},
  }) {
    final id = '${current.file.rel}:${current.bodyStart} ${path.join('.')}';
    if (!seen.add(id)) return;
    final target = _schemaTarget(current, expectSchemaMap: expectSchemaMap);
    final ctx = _WalkContext(
      expectSchemaMap: expectSchemaMap && !target.schemaMap,
      paramSlices: paramSlices,
      skipTopKeys: skipTopKeys,
    );
    _walk(
      current.file.tokens,
      target.start,
      target.end,
      path,
      found,
      index,
      current,
      lookup,
      scan,
      ctx,
      schemaMap: target.schemaMap,
    );
    if (ctx.expectSchemaMap &&
        (ctx.sawUnresolvedReturn || !ctx.sawResolvedReturn)) {
      if (!found.unresolvedPaths.contains('Arguments')) {
        found.unresolved++;
        found.unresolvedPaths.add('Arguments');
      }
    }
  }

  scan(ref, const [], expectSchemaMap: ref.name.endsWith('.Arguments'));
  return found;
}

({int start, int end, bool schemaMap}) _schemaTarget(
  _FuncRef ref, {
  required bool expectSchemaMap,
}) {
  final t = ref.file.tokens;
  if (expectSchemaMap || ref.name.endsWith('.Arguments')) {
    for (var i = ref.bodyStart; i < ref.bodyEnd; i++) {
      if (t[i].text != 'return') continue;
      final open = _mapOpen(t, i, ref.bodyEnd);
      if (open != null) {
        return (
          start: open + 1,
          end: matchGoBracket(t, open, unclosed: t.length - 1),
          schemaMap: true,
        );
      }
    }
  }
  return (start: ref.bodyStart, end: ref.bodyEnd, schemaMap: false);
}

int? _mapOpen(List<GoToken> t, int from, int end) {
  var depth = 0;
  var sawMap = false;
  final stop = end < from + 30 ? end : from + 30;
  for (var j = from; j < stop; j++) {
    final text = t[j].text;
    if (t[j].kind == GoTok.ident && text == 'map') {
      sawMap = true;
      continue;
    }
    if (t[j].kind != GoTok.punct) continue;
    if (text == '(' || text == '[') depth++;
    if (text == ')' || text == ']') {
      if (depth == 0) return null;
      depth--;
    }
    if (depth == 0 && text == ',') return null;
    if (text == '{' && depth == 0) return sawMap ? j : null;
  }
  return null;
}

int? _schemaMapOpen(List<GoToken> t, int at, int end) {
  if (at + 6 >= end ||
      t[at].text != 'map' ||
      t[at + 1].text != '[' ||
      t[at + 2].text != 'string' ||
      t[at + 3].text != ']' ||
      t[at + 4].text != '*') {
    return null;
  }
  if (t[at + 5].text == 'Schema' && t[at + 6].text == '{') return at + 6;
  if (at + 8 < end &&
      t[at + 5].kind == GoTok.ident &&
      t[at + 6].text == '.' &&
      t[at + 7].text == 'Schema' &&
      t[at + 8].text == '{') {
    return at + 8;
  }
  return null;
}

int? _schemaStructOpen(List<GoToken> t, int at, int end) {
  if (at >= end) return null;
  if (t[at].text == '{') return at;
  var j = at;
  if (t[j].text == '&') j++;
  if (j < end && t[j].kind == GoTok.ident) {
    if (j + 2 < end && t[j + 1].text == '.' && t[j + 2].text == 'Schema') {
      j += 3;
    } else if (t[j].text == 'Schema') {
      j++;
    }
  }
  if (j < end && t[j].text == '{') return j;
  return null;
}

Set<String> _topLevelMapKeys(List<GoToken> t, int start, int end) {
  final keys = <String>{};
  var i = start;
  while (i < end) {
    if (t[i].kind == GoTok.string && i + 1 < end && t[i + 1].text == ':') {
      keys.add(t[i].text);
      i += 2;
      if (i < end && t[i].text == '{') {
        i = matchGoBracket(t, i, unclosed: t.length - 1) + 1;
      } else {
        i = _skipExpr(t, i, end);
      }
      if (i < end && t[i].text == ',') i++;
      continue;
    }
    i++;
  }
  return keys;
}

typedef _CallExpr = ({
  String? base,
  String? field,
  String name,
  int openParen,
  int closeParen,
});

_CallExpr? _callExprAt(List<GoToken> t, int i, int end) {
  if (i >= end || t[i].kind != GoTok.ident) return null;
  if (i + 1 < end && t[i + 1].text == '(') {
    final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
    if (close >= end) return null;
    return (
      base: null,
      field: null,
      name: t[i].text,
      openParen: i + 1,
      closeParen: close,
    );
  }
  if (i + 3 < end &&
      t[i + 1].text == '.' &&
      t[i + 2].kind == GoTok.ident &&
      t[i + 3].text == '(') {
    final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
    if (close >= end) return null;
    return (
      base: t[i].text,
      field: null,
      name: t[i + 2].text,
      openParen: i + 3,
      closeParen: close,
    );
  }
  if (i + 5 < end &&
      t[i + 1].text == '.' &&
      t[i + 2].kind == GoTok.ident &&
      t[i + 3].text == '.' &&
      t[i + 4].kind == GoTok.ident &&
      t[i + 5].text == '(') {
    final close = matchGoBracket(t, i + 5, unclosed: t.length - 1);
    if (close >= end) return null;
    return (
      base: t[i].text,
      field: t[i + 2].text,
      name: t[i + 4].text,
      openParen: i + 5,
      closeParen: close,
    );
  }
  return null;
}

List<(int, int)> _callArgRanges(
  List<GoToken> t,
  int openParen,
  int closeParen,
) {
  final start = openParen + 1;
  if (start >= closeParen) return const [];
  final out = <(int, int)>[];
  var argStart = start;
  var depth = 0;
  for (var k = start; k < closeParen; k++) {
    if (t[k].kind != GoTok.punct) continue;
    final text = t[k].text;
    if (text == '(' || text == '[' || text == '{') depth++;
    if (text == ')' || text == ']' || text == '}') depth--;
    if (depth == 0 && text == ',') {
      out.add((argStart, k));
      argStart = k + 1;
    }
  }
  if (argStart < closeParen) out.add((argStart, closeParen));
  return out;
}

Set<String> _passedSchemaVarKeys(
  List<GoToken> t,
  _CallExpr call,
  _WalkContext ctx,
) {
  final keys = <String>{};
  for (final (a, b) in _callArgRanges(t, call.openParen, call.closeParen)) {
    if (b == a + 1 && t[a].kind == GoTok.ident) {
      final info = ctx.schemaVars[t[a].text];
      if (info != null) keys.addAll(info.keys);
    }
  }
  return keys;
}

void _walk(
  List<GoToken> t,
  int start,
  int end,
  List<String> path,
  _BodyScan found,
  _PackageIndex index,
  _FuncRef ref,
  _SchemaCall lookup,
  _FollowFn follow,
  _WalkContext ctx, {
  required bool schemaMap,
}) {
  var i = start;
  while (i < end) {
    final tok = t[i];
    if (schemaMap &&
        tok.kind == GoTok.string &&
        i + 1 < end &&
        t[i + 1].text == ':') {
      final key = tok.text;
      i += 2;
      if (path.isEmpty && ctx.skipTopKeys.contains(key)) {
        if (i < end && t[i].text == '{') {
          i = matchGoBracket(t, i, unclosed: t.length - 1) + 1;
        } else {
          i = _skipExpr(t, i, end);
        }
        continue;
      }
      if (i < end && t[i].text == '{') {
        final close = matchGoBracket(t, i, unclosed: t.length - 1);
        _walk(
          t,
          i + 1,
          close,
          [...path, key],
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: false,
        );
        i = close + 1;
        continue;
      }
      final call = _schemaCallAt(t, i, end);
      if (call != null) {
        _followFieldHelper(
          ref,
          call.qualifier,
          call.name,
          call.openParen,
          call.closeParen,
          [...path, key],
          found,
          index,
          lookup,
          follow,
        );
        i = call.next;
        continue;
      }
      i = _skipValue(t, i, end);
      continue;
    }
    if (!schemaMap &&
        tok.kind == GoTok.ident &&
        tok.text == 'if' &&
        i + 6 < end &&
        t[i + 1].text == 'len' &&
        t[i + 2].text == '(' &&
        t[i + 3].kind == GoTok.ident &&
        t[i + 4].text == ')' &&
        t[i + 5].text == '>' &&
        t[i + 6].text == '{' &&
        ctx.paramSlices.containsKey(t[i + 3].text)) {
      final close = matchGoBracket(t, i + 6, unclosed: t.length - 1);
      if (ctx.paramSlices[t[i + 3].text]!.isNotEmpty) {
        _walk(
          t,
          i + 7,
          close,
          path,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: false,
        );
      }
      i = close + 1;
      continue;
    }
    if (!schemaMap &&
        path.isNotEmpty &&
        tok.kind == GoTok.ident &&
        ref.file.imports[tok.text] == _commonSchemaPackage &&
        i + 4 < end &&
        t[i + 1].text == '.' &&
        t[i + 2].kind == GoTok.ident &&
        t[i + 3].text == '(') {
      final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
      if (close < end) {
        _followFieldHelper(
          ref,
          tok.text,
          t[i + 2].text,
          i + 3,
          close,
          path,
          found,
          index,
          lookup,
          follow,
        );
        i = close + 1;
        continue;
      }
    }
    if (!schemaMap &&
        tok.kind == GoTok.ident &&
        i + 6 < end &&
        t[i + 1].text == '[' &&
        t[i + 2].kind == GoTok.string &&
        t[i + 3].text == ']' &&
        t[i + 4].text == '.' &&
        t[i + 5].kind == GoTok.ident &&
        t[i + 6].text == '=') {
      final fieldPath = [...path, t[i + 2].text];
      final prop = t[i + 5].text;
      final isSchemaVar = ctx.schemaVars.containsKey(tok.text);
      final rhsStart = i + 7;
      final rhsEnd = _skipExpr(t, rhsStart, end);
      if (prop == 'ValidateFunc' && (tok.text == 'Schema' || isSchemaVar)) {
        _walk(
          t,
          rhsStart,
          rhsEnd,
          fieldPath,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: false,
        );
        i = rhsEnd;
        continue;
      }
      if (isSchemaVar && _relations.contains(prop)) {
        _walk(
          t,
          i + 5,
          rhsEnd,
          fieldPath,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: false,
        );
        i = rhsEnd;
        continue;
      }
    }
    if (!schemaMap &&
        tok.kind == GoTok.ident &&
        ctx.schemaVars.containsKey(tok.text) &&
        i + 4 < end &&
        t[i + 1].text == '[' &&
        t[i + 2].kind == GoTok.string &&
        t[i + 3].text == ']' &&
        t[i + 4].text == '=') {
      final key = t[i + 2].text;
      final fieldPath = [...path, key];
      ctx.schemaVars[tok.text]?.keys.add(key);
      final rhsStart = i + 5;
      final open = _schemaStructOpen(t, rhsStart, end);
      if (open != null) {
        final close = matchGoBracket(t, open, unclosed: t.length - 1);
        _walk(
          t,
          open + 1,
          close,
          fieldPath,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: false,
        );
        i = close + 1;
        continue;
      }
      final call = _callExprAt(t, rhsStart, end);
      if (call != null && call.field == null) {
        _followFieldHelper(
          ref,
          call.base,
          call.name,
          call.openParen,
          call.closeParen,
          fieldPath,
          found,
          index,
          lookup,
          follow,
        );
        i = call.closeParen + 1;
        continue;
      }
    }
    if (!schemaMap &&
        tok.kind == GoTok.ident &&
        (i == start || t[i - 1].text != '.') &&
        i + 2 < end) {
      var rhs = -1;
      if (t[i + 1].text == ':' && t[i + 2].text == '=') {
        rhs = i + 3;
      } else if (t[i + 1].text == '=' &&
          (i + 2 >= end || t[i + 2].text != '=')) {
        rhs = i + 2;
      }
      if (rhs > 0 && rhs < end) {
        final sliceAt = _stringInSliceCallAt(t, rhs, end);
        if (sliceAt != null) {
          final close = matchGoBracket(
            t,
            sliceAt.openParen,
            unclosed: t.length - 1,
          );
          final values = _sliceValues(
            t,
            sliceAt.at,
            close + 1,
            index,
            ref,
            ctx.paramSlices,
          );
          ctx.localValidators[tok.text] = _LocalValidator(
            values: values,
            caseInsensitive: _ignoreCase(t, sliceAt.at, close + 1),
          );
          i = close + 1;
          continue;
        }
        if (ctx.expectSchemaMap && path.isEmpty) {
          final open = _schemaMapOpen(t, rhs, end);
          if (open != null) {
            final close = matchGoBracket(t, open, unclosed: t.length - 1);
            ctx.schemaVars[tok.text] = _SchemaVar(
              resolved: true,
              keys: _topLevelMapKeys(t, open + 1, close),
            );
            _walk(
              t,
              open + 1,
              close,
              path,
              found,
              index,
              ref,
              lookup,
              follow,
              ctx,
              schemaMap: true,
            );
            i = close + 1;
            continue;
          }
          final call = _callExprAt(t, rhs, end);
          if (call != null) {
            final target = lookup(ref, call.base, call.field, call.name);
            if (target != null) {
              ctx.schemaVars[tok.text] = _SchemaVar(resolved: true);
              follow(
                target,
                path,
                expectSchemaMap: true,
                skipTopKeys: _passedSchemaVarKeys(t, call, ctx),
              );
            } else {
              ctx.schemaVars[tok.text] = _SchemaVar(resolved: false);
            }
            i = call.closeParen + 1;
            continue;
          }
        }
      }
    }
    if (!schemaMap &&
        path.isNotEmpty &&
        tok.kind == GoTok.ident &&
        tok.text == 'ValidateFunc' &&
        i + 2 < end &&
        t[i + 1].text == ':' &&
        t[i + 2].kind == GoTok.ident &&
        ctx.localValidators.containsKey(t[i + 2].text)) {
      found.validators++;
      final local = ctx.localValidators[t[i + 2].text]!;
      final values = local.values;
      if (values == null || values.isEmpty) {
        final dotted = path.join('.');
        found.hints.removeWhere((h) => h.dotted == dotted);
        found.unresolved++;
        found.unresolvedPaths.add(dotted);
      } else {
        final hint = GoEnumHint(
          path: path,
          values: values,
          caseInsensitive: local.caseInsensitive,
        );
        found.hints.removeWhere((h) => h.dotted == hint.dotted);
        found.hints.add(hint);
      }
      i += 3;
      continue;
    }
    if (tok.kind == GoTok.ident && tok.text == 'Schema') {
      final open = _mapOpen(t, i, end);
      if (open != null) {
        final close = matchGoBracket(t, open, unclosed: t.length - 1);
        _walk(
          t,
          open + 1,
          close,
          path,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: true,
        );
        i = close + 1;
        continue;
      }
      if (i + 4 < end &&
          t[i + 1].text == ':' &&
          t[i + 2].kind == GoTok.ident &&
          t[i + 3].text == '(' &&
          t[i + 4].text == ')') {
        final target = lookup(ref, null, null, t[i + 2].text);
        if (target != null) follow(target, path);
        i += 5;
        continue;
      }
      if (i + 6 < end &&
          t[i + 1].text == ':' &&
          t[i + 2].kind == GoTok.ident &&
          t[i + 3].text == '.' &&
          t[i + 4].kind == GoTok.ident &&
          t[i + 5].text == '(' &&
          t[i + 6].text == ')') {
        final target = lookup(ref, t[i + 2].text, null, t[i + 4].text);
        if (target != null) follow(target, path);
        i += 7;
        continue;
      }
    }
    if (tok.kind == GoTok.ident && tok.text == 'map' && !schemaMap) {
      final open = _schemaMapOpen(t, i, end);
      if (open != null) {
        final close = matchGoBracket(t, open, unclosed: t.length - 1);
        _walk(
          t,
          open + 1,
          close,
          path,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: true,
        );
        i = close + 1;
        continue;
      }
    }
    if (tok.kind == GoTok.ident && tok.text == 'return' && !schemaMap) {
      final open = _mapOpen(t, i, end);
      if (open != null) {
        final close = matchGoBracket(t, open, unclosed: t.length - 1);
        if (ctx.expectSchemaMap && path.isEmpty) {
          ctx.sawResolvedReturn = true;
        }
        _walk(
          t,
          open + 1,
          close,
          path,
          found,
          index,
          ref,
          lookup,
          follow,
          ctx,
          schemaMap: true,
        );
        i = close + 1;
        continue;
      }
      if (ctx.expectSchemaMap && path.isEmpty) {
        final call = _callExprAt(t, i + 1, end);
        if (call != null) {
          final target = lookup(ref, call.base, call.field, call.name);
          if (target != null) {
            ctx.sawResolvedReturn = true;
            follow(
              target,
              path,
              expectSchemaMap: true,
              skipTopKeys: _passedSchemaVarKeys(t, call, ctx),
            );
          } else {
            ctx.sawUnresolvedReturn = true;
          }
          i = call.closeParen + 1;
          continue;
        }
        if (i + 1 < end &&
            t[i + 1].kind == GoTok.ident &&
            (i + 2 == end || t[i + 2].text == '}')) {
          if (ctx.schemaVars[t[i + 1].text]?.resolved == true) {
            ctx.sawResolvedReturn = true;
          } else {
            ctx.sawUnresolvedReturn = true;
          }
          i += 2;
          continue;
        }
        ctx.sawUnresolvedReturn = true;
      }
    }
    if (!schemaMap && _relations.contains(tok.text) && path.isNotEmpty) {
      found.relations++;
      final members = _stringList(t, i, end, ctx.paramSlices);
      if (members == null) {
        found.unresolvedRelations++;
      } else {
        _recordRelation(tok.text, path, members, found);
      }
    }
    if (!schemaMap &&
        tok.text == 'StringInSlice' &&
        path.isNotEmpty &&
        !_insideAny(t, i)) {
      found.validators++;
      final values = _sliceValues(t, i, end, index, ref, ctx.paramSlices);
      if (values == null || values.isEmpty) {
        final dotted = path.join('.');
        found.hints.removeWhere((h) => h.dotted == dotted);
        found.unresolved++;
        found.unresolvedPaths.add(dotted);
      } else {
        final hint = GoEnumHint(
          path: path,
          values: values,
          caseInsensitive: _ignoreCase(t, i, end),
        );
        found.hints.removeWhere((h) => h.dotted == hint.dotted);
        found.hints.add(hint);
      }
    }
    if (tok.text == '{') {
      final close = matchGoBracket(t, i, unclosed: t.length - 1);
      _walk(
        t,
        i + 1,
        close,
        path,
        found,
        index,
        ref,
        lookup,
        follow,
        ctx,
        schemaMap: false,
      );
      i = close + 1;
      continue;
    }
    i++;
  }
}

({int at, int openParen})? _stringInSliceCallAt(
  List<GoToken> t,
  int i,
  int end,
) {
  if (i + 1 < end && t[i].text == 'StringInSlice' && t[i + 1].text == '(') {
    return (at: i, openParen: i + 1);
  }
  if (i + 3 < end &&
      t[i].kind == GoTok.ident &&
      t[i + 1].text == '.' &&
      t[i + 2].text == 'StringInSlice' &&
      t[i + 3].text == '(') {
    return (at: i + 2, openParen: i + 3);
  }
  return null;
}

void _followFieldHelper(
  _FuncRef ref,
  String? qualifier,
  String name,
  int openParen,
  int closeParen,
  List<String> fieldPath,
  _BodyScan found,
  _PackageIndex index,
  _SchemaCall lookup,
  _FollowFn follow,
) {
  final importPath = qualifier == null ? null : ref.file.imports[qualifier];
  final isCommonSchema = importPath == _commonSchemaPackage;
  final isIdentityHelper = name.contains('Identity');
  final target = lookup(ref, qualifier, null, name);
  if (target == null) {
    if (isCommonSchema || isIdentityHelper) {
      found.unresolved++;
      found.unresolvedPaths.add(fieldPath.join('.'));
    }
    return;
  }
  final paramSlices = <String, List<String>>{};
  if (target.params.isNotEmpty) {
    final t = ref.file.tokens;
    final args = _callArgRanges(t, openParen, closeParen);
    if (args.length == target.params.length) {
      for (var k = 0; k < args.length; k++) {
        final (aStart, aEnd) = args[k];
        if (aEnd == aStart + 1 && t[aStart].text == 'nil') {
          paramSlices[target.params[k]] = const <String>[];
          continue;
        }
        final values =
            _literalSlice(t, aStart, aStart, aEnd, index, ref) ??
            index.eval.slice(ref.file, aStart, aEnd);
        if (values != null) {
          paramSlices[target.params[k]] = values;
        }
      }
    }
  }
  final unresolvedBefore = found.unresolvedPaths.length;
  follow(target, fieldPath, paramSlices: paramSlices);
  if (isCommonSchema && isIdentityHelper && !name.endsWith('Computed')) {
    final typePath = [...fieldPath, 'type'].join('.');
    final hasTypeHint = found.hints.any((h) => h.dotted == typePath);
    if (!hasTypeHint && found.unresolvedPaths.length == unresolvedBefore) {
      found.unresolved++;
      found.unresolvedPaths.add(typePath);
    }
  }
}

const _relations = {'ExactlyOneOf', 'AtLeastOneOf', 'ConflictsWith'};

void _recordRelation(
  String kind,
  List<String> path,
  List<String> members,
  _BodyScan found,
) {
  final parent = path.sublist(0, path.length - 1);
  // Terraform SDKv2 dotted relation paths are root-relative and include numeric list indices (e.g. ".0.").
  List<String> full(String member) {
    if (member.contains('.')) {
      return [
        for (final part in member.split('.'))
          if (int.tryParse(part) == null) part,
      ];
    }
    return [...parent, member];
  }

  if (kind == 'ConflictsWith') {
    final self = path.join('.');
    for (final member in members) {
      final other = full(member).join('.');
      if (other != self && other.isNotEmpty) found.conflicts.add((self, other));
    }
    return;
  }
  final group = [for (final member in members) full(member).join('.')];
  if (kind == 'AtLeastOneOf') {
    found.atLeast.add(group);
  } else {
    found.exactly.add(group);
  }
}

({String? qualifier, String name, int openParen, int closeParen, int next})?
_schemaCallAt(List<GoToken> t, int i, int end) {
  if (i >= end || t[i].kind != GoTok.ident) return null;
  String? qualifier;
  var j = i;
  if (j + 2 < end && t[j + 1].text == '.' && t[j + 2].kind == GoTok.ident) {
    qualifier = t[j].text;
    j += 2;
  }
  if (j + 1 >= end || t[j + 1].text != '(') return null;
  final openParen = j + 1;
  final close = matchGoBracket(t, openParen, unclosed: t.length - 1);
  if (close >= end) return null;
  final next = close + 1;
  if (next < end && t[next].text != ',') return null;
  return (
    qualifier: qualifier,
    name: t[j].text,
    openParen: openParen,
    closeParen: close,
    next: next,
  );
}

// Terraform SDKv2 Any(...) composes validators with OR, so inner StringInSlice sets are not closed.
bool _insideAny(List<GoToken> t, int at) {
  var paren = 0;
  for (var i = at - 1; i >= 0; i--) {
    if (t[i].text == ')') {
      paren++;
    } else if (t[i].text == '(') {
      if (paren == 0) {
        if (i > 0 && t[i - 1].text == 'Any') return true;
      } else {
        paren--;
      }
    }
  }
  return false;
}

List<String>? _stringList(
  List<GoToken> t,
  int from,
  int end, [
  Map<String, List<String>> paramSlices = const {},
]) {
  if (from + 2 < end &&
      (t[from + 1].text == ':' || t[from + 1].text == '=') &&
      t[from + 2].kind == GoTok.ident &&
      paramSlices.containsKey(t[from + 2].text)) {
    return paramSlices[t[from + 2].text];
  }
  var saw = false;
  final stop = end < from + 24 ? end : from + 24;
  for (var j = from; j < stop; j++) {
    if (t[j].text == '[' &&
        j + 2 < t.length &&
        t[j + 1].text == ']' &&
        t[j + 2].text == 'string') {
      saw = true;
    }
    if (t[j].text == '{') {
      if (!saw) return null;
      final out = <String>[];
      final close = matchGoBracket(t, j, unclosed: t.length - 1);
      for (var k = j + 1; k < close; k++) {
        if (t[k].kind == GoTok.string) out.add(t[k].text);
      }
      return out;
    }
    if (t[j].text == ',') return null;
  }
  return null;
}

List<String>? _sliceValues(
  List<GoToken> t,
  int at,
  int end,
  _PackageIndex index,
  _FuncRef ref, [
  Map<String, List<String>> paramSlices = const {},
]) {
  final open = t.indexWhere((tok) => tok.text == '(', at);
  if (open < 0 || open >= end) return null;
  if (open + 1 < end &&
      t[open + 1].kind == GoTok.ident &&
      (open + 2 >= end || t[open + 2].text == ',' || t[open + 2].text == ')') &&
      paramSlices.containsKey(t[open + 1].text)) {
    return paramSlices[t[open + 1].text];
  }
  return _literalSlice(t, open + 1, at, end, index, ref) ??
      index.eval.slice(ref.file, open + 1, _skipExpr(t, open + 1, end));
}

List<String>? _literalSlice(
  List<GoToken> t,
  int i,
  int at,
  int end,
  _PackageIndex index,
  _FuncRef ref,
) {
  if (i + 2 < t.length &&
      t[i].text == '[' &&
      t[i + 1].text == ']' &&
      t[i + 2].text == 'string') {
    final brace = t.indexWhere((tok) => tok.text == '{', i);
    if (brace < 0 || brace >= end) return null;
    return _elements(t, brace, index, ref.file.packagePath, ref.file.imports);
  }
  if (i + 3 < t.length &&
      t[i].kind == GoTok.ident &&
      t[i + 1].text == '.' &&
      t[i + 2].kind == GoTok.ident) {
    final importPath = ref.file.imports[t[i].text];
    if (importPath == null) return null;
    final values = index.possible(importPath, t[i + 2].text);
    return values ?? index.lookup(importPath, t[i + 2].text);
  }
  if (i < t.length && t[i].kind == GoTok.ident) {
    return _localSlice(t, ref.bodyStart, at, t[i].text, index, ref) ??
        index.lookup(ref.file.packagePath, t[i].text);
  }
  return null;
}

List<String>? _localSlice(
  List<GoToken> t,
  int from,
  int at,
  String name,
  _PackageIndex index,
  _FuncRef ref,
) {
  for (var j = at - 1; j >= from; j--) {
    if (t[j].text != name || j + 6 >= at) continue;
    var k = j + 1;
    if (t[k].text == ':') k++;
    if (t[k].text != '=') continue;
    if (_callValues(t, k + 1, index, ref) case final values?) return values;
    if (t[k + 1].text != '[' ||
        t[k + 2].text != ']' ||
        t[k + 3].text != 'string' ||
        t[k + 4].text != '{') {
      continue;
    }
    return _elements(t, k + 4, index, ref.file.packagePath, ref.file.imports);
  }
  return null;
}

List<String>? _callValues(
  List<GoToken> t,
  int i,
  _PackageIndex index,
  _FuncRef ref,
) {
  if (i + 4 < t.length &&
      t[i].kind == GoTok.ident &&
      t[i + 1].text == '.' &&
      t[i + 2].kind == GoTok.ident &&
      t[i + 3].text == '(' &&
      t[i + 4].text == ')') {
    final importPath = ref.file.imports[t[i].text];
    return importPath == null
        ? null
        : index.possible(importPath, t[i + 2].text);
  }
  if (i + 2 < t.length &&
      t[i].kind == GoTok.ident &&
      t[i + 1].text == '(' &&
      t[i + 2].text == ')') {
    return index.possible(ref.file.packagePath, t[i].text);
  }
  return null;
}

bool _ignoreCase(List<GoToken> t, int at, int end) {
  final open = t.indexWhere((tok) => tok.text == '(', at);
  if (open < 0) return false;
  var paren = 0;
  var comma = false;
  for (var j = open; j < end; j++) {
    if (t[j].text == '(') paren++;
    if (t[j].text == ')') {
      paren--;
      if (paren == 0) return false;
    }
    if (paren == 1 && t[j].text == ',') comma = true;
    if (comma && t[j].kind == GoTok.ident) return t[j].text == 'true';
  }
  return false;
}

List<String>? _elements(
  List<GoToken> t,
  int brace,
  _PackageIndex index,
  String packagePath, [
  Map<String, String> imports = const {},
]) {
  final close = matchGoBracket(t, brace, unclosed: t.length - 1);
  for (var k = brace + 1; k < close; k++) {
    if (t[k].text == '+') return null;
  }
  final out = <String>[];
  for (var k = brace + 1; k < close; k++) {
    if (t[k].kind == GoTok.string) {
      out.add(t[k].text);
      continue;
    }
    if (t[k].text == 'string' &&
        k + 3 < close &&
        t[k + 1].text == '(' &&
        t[k + 2].kind == GoTok.ident &&
        t[k + 3].text == ')') {
      final value = index.constant(packagePath, t[k + 2].text);
      if (value == null) return null;
      out.add(value);
      k += 3;
      continue;
    }
    if (t[k].text == 'string' &&
        k + 5 < close &&
        t[k + 1].text == '(' &&
        t[k + 2].kind == GoTok.ident &&
        t[k + 3].text == '.' &&
        t[k + 4].kind == GoTok.ident &&
        t[k + 5].text == ')') {
      final importPath = imports[t[k + 2].text];
      final value = importPath == null
          ? null
          : index.constant(importPath, t[k + 4].text);
      if (value == null) return null;
      out.add(value);
      k += 5;
      continue;
    }
    if (t[k].kind == GoTok.ident &&
        t[k].text != 'string' &&
        (k + 1 == close || t[k + 1].text == ',')) {
      final value = index.constant(packagePath, t[k].text);
      if (value == null) return null;
      out.add(value);
      continue;
    }
    if (t[k].kind == GoTok.ident &&
        k + 2 < close &&
        t[k + 1].text == '.' &&
        t[k + 2].kind == GoTok.ident &&
        (k + 3 == close || t[k + 3].text == ',')) {
      final importPath = imports[t[k].text];
      final value = importPath == null
          ? null
          : index.constant(importPath, t[k + 2].text);
      if (value == null) return null;
      out.add(value);
      k += 2;
      continue;
    }
    if (t[k].kind == GoTok.ident && t[k].text != 'string') return null;
  }
  return out;
}

int _skipValue(List<GoToken> t, int i, int end) {
  if (i >= end) return i;
  if (t[i].kind != GoTok.punct || !goClosers.containsKey(t[i].text)) {
    return i + 1;
  }
  return matchGoBracket(t, i, end: end, unclosed: end - 1) + 1;
}

const _frameworkValidators =
    'github.com/hashicorp/terraform-plugin-framework-validators/';

bool _isStringOneOf(String importPath, String name) =>
    importPath == '${_frameworkValidators}stringvalidator' &&
    (name == 'OneOf' || name == 'OneOfCaseInsensitive');

final class FrameworkValueSets {
  FrameworkValueSets(
    Directory root,
    String module, {
    required Directory? Function(String importPath) external,
  }) : _index = _PackageIndex(root, module, external);

  final _PackageIndex _index;

  GoValueSet? read(
    List<GoToken> tokens,
    int at, {
    required Map<String, String> imports,
    required String packagePath,
  }) {
    final file = _FileTok('', tokens, imports, packagePath);
    final ref = _reference(file, at);
    if (ref == null) return null;
    final open =
        ref.importPath.startsWith(_frameworkValidators) &&
        (ref.name == 'Any' || ref.name == 'AnyWithAllWarnings');
    final validator = open ? null : _oneOf(file, at, {});
    if (!open && validator == null) return null;
    final end = _skipExpr(tokens, at, tokens.length);
    return (
      values: open ? const [] : _index.eval.slice(file, at, end),
      caseInsensitive: validator == 'OneOfCaseInsensitive',
      end: end,
    );
  }

  ({String importPath, String name})? _reference(_FileTok file, int i) {
    final t = file.tokens;
    if (t[i].kind != GoTok.ident || (i > 0 && t[i - 1].text == '.')) {
      return null;
    }
    final imported = file.imports[t[i].text];
    return imported != null && i + 2 < t.length && t[i + 1].text == '.'
        ? (importPath: imported, name: t[i + 2].text)
        : (importPath: file.packagePath, name: t[i].text);
  }

  /// The `OneOf` validator that the function or variable named at [i] holds,
  /// evaluable or not.
  String? _oneOf(_FileTok file, int i, Set<String> seen) {
    final ref = _reference(file, i);
    if (ref == null) return null;
    if (_isStringOneOf(ref.importPath, ref.name)) return ref.name;
    if (!seen.add('${ref.importPath} ${ref.name}')) return null;
    final decl = _index.declaration(ref.importPath, ref.name);
    if (decl == null) return null;
    for (var k = decl.start; k < decl.end; k++) {
      final found = _oneOf(decl.file, k, seen);
      if (found != null) return found;
    }
    return null;
  }
}

final class _PackageIndex {
  _PackageIndex(this.root, this.module, [this.external]);

  final Directory root;
  final String module;

  /// Finds a package that is neither in the provider module nor vendored.
  final Directory? Function(String importPath)? external;
  final _loaded = <String, _Package>{};
  late final eval = _GoEval(this);

  List<String>? possible(String importPath, String name) =>
      _package(importPath).funcs[name];

  List<String>? lookup(String importPath, String name) =>
      _package(importPath).funcs[name] ?? _package(importPath).vars[name];

  String? constant(String importPath, String name) =>
      _package(importPath).consts[name];

  ({_FileTok file, int start, int end})? declaration(
    String importPath,
    String name,
  ) {
    final pkg = _package(importPath);
    if (pkg.bodies[name]?.ref case final body?) {
      return (file: body.file, start: body.bodyStart, end: body.bodyEnd);
    }
    final decl = pkg.varExprs[name];
    if (decl == null) return null;
    final tokens = decl.file.tokens;
    return (
      file: decl.file,
      start: decl.at,
      end: _skipExpr(tokens, decl.at, tokens.length),
    );
  }

  _Package _package(String importPath) {
    final existing = _loaded[importPath];
    if (existing != null) return existing;
    final pkg = _Package();
    _loaded[importPath] = pkg;
    final dir = _dir(importPath);
    if (dir == null || !dir.existsSync()) return pkg;
    final files =
        dir
            .listSync()
            .whereType<File>()
            .where(
              (f) => f.path.endsWith('.go') && !f.path.endsWith('_test.go'),
            )
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    final tokenized = [
      for (final file in files)
        if (file.readAsStringSync() case final src)
          (tokens: tokenizeGo(src), imports: parseGoImports(src)),
    ];
    for (final (:tokens, imports: _) in tokenized) {
      _readConstDecls(pkg, tokens);
    }
    for (final (:tokens, :imports) in tokenized) {
      _readVars(pkg, tokens, importPath, imports);
    }
    for (final (:tokens, :imports) in tokenized) {
      _readSliceFuncs(pkg, tokens, importPath, imports);
      _readDecls(pkg, tokens, importPath, imports);
    }
    return pkg;
  }

  void _readDecls(
    _Package pkg,
    List<GoToken> t,
    String importPath,
    Map<String, String> imports,
  ) {
    final file = _FileTok('', t, imports, importPath);
    for (final ref in _funcs(file)) {
      if (ref.receiver != null) continue;
      pkg.bodies.putIfAbsent(ref.name, () => _GoFunc.parse(ref));
    }
    var depth = 0;
    for (var i = 0; i < t.length; i++) {
      final text = t[i].text;
      if (text == '{') depth++;
      if (text == '}') depth--;
      if (depth != 0 || text != 'var') continue;
      if (i + 1 < t.length && t[i + 1].text == '(') {
        final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
        var j = i + 2;
        while (j < close) {
          j = _readVarSpec(pkg, file, j, close);
        }
        i = close;
      } else {
        i = _readVarSpec(pkg, file, i + 1, t.length) - 1;
      }
    }
  }

  int _readVarSpec(_Package pkg, _FileTok file, int i, int end) {
    final t = file.tokens;
    if (i >= end || t[i].kind != GoTok.ident) return i + 1;
    var j = i + 1;
    while (j < end && t[j].text != '=' && j < i + 8) {
      j++;
    }
    if (j >= end || t[j].text != '=') return i + 1;
    pkg.varExprs.putIfAbsent(t[i].text, () => (file: file, at: j + 1));
    return _skipExpr(t, j + 1, end);
  }

  Directory? _dir(String importPath) {
    if (importPath.startsWith('$module/')) {
      return Directory(
        p.join(root.path, importPath.substring(module.length + 1)),
      );
    }
    final vendored = Directory(p.join(root.path, 'vendor', importPath));
    if (vendored.existsSync()) return vendored;
    return external?.call(importPath);
  }

  void _readConstDecls(_Package pkg, List<GoToken> t) {
    for (var i = 0; i < t.length; i++) {
      if (t[i].text != 'const') continue;
      if (i + 1 < t.length && t[i + 1].text == '(') {
        final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
        _readConsts(pkg, t, i + 2, close);
        i = close;
      } else {
        i = _readOneConst(pkg, t, i + 1);
      }
    }
  }

  void _readVars(
    _Package pkg,
    List<GoToken> t,
    String importPath,
    Map<String, String> imports,
  ) {
    for (var i = 0; i < t.length; i++) {
      if (t[i].text != 'var') continue;
      if (i + 1 < t.length && t[i + 1].text == '(') {
        final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
        _readConsts(pkg, t, i + 2, close);
        i = close;
        continue;
      }
      if (i + 1 >= t.length || t[i + 1].kind != GoTok.ident) continue;
      final name = t[i + 1].text;
      _readOneConst(pkg, t, i + 1);
      final brace = _sliceBrace(t, i + 2);
      if (brace == null) continue;
      final values = _elements(t, brace, this, importPath, imports);
      if (values != null && values.isNotEmpty) pkg.vars[name] = values;
    }
  }

  void _readSliceFuncs(
    _Package pkg,
    List<GoToken> t,
    String importPath,
    Map<String, String> imports,
  ) {
    for (var i = 0; i + 8 < t.length; i++) {
      if (t[i].text != 'func' ||
          t[i + 1].kind != GoTok.ident ||
          t[i + 2].text != '(' ||
          t[i + 3].text != ')' ||
          t[i + 4].text != '[' ||
          t[i + 5].text != ']' ||
          t[i + 6].text != 'string' ||
          t[i + 7].text != '{' ||
          t[i + 8].text != 'return') {
        continue;
      }
      final name = t[i + 1].text;
      final close = matchGoBracket(t, i + 7, unclosed: t.length - 1);
      final brace = _sliceBrace(t, i + 9, close);
      if (brace != null &&
          matchGoBracket(t, brace, unclosed: t.length - 1) + 1 == close) {
        final values = _elements(t, brace, this, importPath, imports);
        if (values != null && values.isNotEmpty) pkg.funcs[name] = values;
      }
      i = close;
    }
  }
}

final class _Package {
  final consts = <String, String>{};
  final funcs = <String, List<String>>{};
  final vars = <String, List<String>>{};
  final bodies = <String, _GoFunc>{};
  final varExprs = <String, ({_FileTok file, int at})>{};
}

int _skipExpr(List<GoToken> t, int i, int end) {
  var depth = 0;
  for (var j = i; j < end; j++) {
    if (t[j].kind != GoTok.punct) continue;
    final text = t[j].text;
    if (goClosers.containsKey(text)) depth++;
    if (goClosers.containsValue(text)) {
      if (depth == 0) return j;
      depth--;
      if (depth == 0 &&
          text != ']' &&
          j + 1 < end &&
          (t[j + 1].kind == GoTok.ident || t[j + 1].kind == GoTok.string)) {
        return j + 1;
      }
    }
    if (depth == 0 && text == ',') return j;
  }
  return end;
}

final class _GoFunc {
  _GoFunc(this.ref, this.params, this.result);

  factory _GoFunc.parse(_FuncRef ref) {
    final t = ref.file.tokens;
    var i = ref.bodyStart - 1;
    var open = i;
    while (open > 0 && !(t[open].text == 'func')) {
      open--;
    }
    final paramsOpen = open + 2;
    final paramsClose = matchGoBracket(t, paramsOpen, unclosed: t.length - 1);
    final params = <String>[];
    var expectName = true;
    for (var j = paramsOpen + 1; j < paramsClose; j++) {
      if (expectName && t[j].kind == GoTok.ident) {
        params.add(t[j].text);
        expectName = false;
      }
      if (t[j].text == ',') expectName = true;
    }
    String? result;
    i = paramsClose + 1;
    if (i < t.length &&
        t[i].text == '(' &&
        i + 1 < t.length &&
        t[i + 1].kind == GoTok.ident &&
        t[i + 2].text == '[') {
      result = t[i + 1].text;
    }
    return _GoFunc(ref, params, result);
  }

  final _FuncRef ref;
  final List<String> params;
  final String? result;
}

// Go stdlib is not vendored in azurerm; these constants come from net/http.
const _goStdConsts = {
  'net/http': {
    'MethodGet': 'GET',
    'MethodHead': 'HEAD',
    'MethodPost': 'POST',
    'MethodPut': 'PUT',
    'MethodPatch': 'PATCH',
    'MethodDelete': 'DELETE',
    'MethodConnect': 'CONNECT',
    'MethodOptions': 'OPTIONS',
    'MethodTrace': 'TRACE',
  },
};

final class _EvalFail implements Exception {
  const _EvalFail();
}

enum _Flow { normal, next, done }

final class _Scope {
  _Scope(this.file, [Map<String, Object>? locals]) : locals = locals ?? {};

  final _FileTok file;
  final Map<String, Object> locals;
  Object? returned;
}

final class _GoEval {
  _GoEval(this.index);

  final _PackageIndex index;
  final _active = <String>{};

  List<String>? slice(_FileTok file, int at, int end) {
    try {
      final (value, next) = _expr(_Scope(file), at, end);
      if (next != end || value is! List) return null;
      final out = <String>[];
      for (final item in value) {
        if (item is! String) return null;
        out.add(item);
      }
      return out.isEmpty ? null : out;
    } on _EvalFail {
      return null;
    }
  }

  List<GoToken> _t(_Scope s) => s.file.tokens;

  (Object, int) _expr(_Scope s, int i, int end) {
    var (value, j) = _primary(s, i, end);
    while (j < end && _t(s)[j].text == '+') {
      final (rhs, k) = _primary(s, j + 1, end);
      if (value is! String || rhs is! String) throw const _EvalFail();
      value = value + rhs;
      j = k;
    }
    return (value, j);
  }

  (Object, int) _primary(_Scope s, int i, int end) {
    final t = _t(s);
    if (i >= end) throw const _EvalFail();
    final tok = t[i];
    if (tok.kind == GoTok.string) return (tok.text, i + 1);
    if (tok.text == '[' && i + 1 < end && t[i + 1].text == ']') {
      var j = i + 2;
      while (j < end && t[j].text != '{') {
        j++;
      }
      return _composite(s, j, end);
    }
    if (tok.kind != GoTok.ident) throw const _EvalFail();
    final name = tok.text;
    if (name == 'func') return _closure(s, i, end);
    final call = i + 1 < end && t[i + 1].text == '(';
    if (call && (name == 'string')) {
      final (value, j) = _expr(s, i + 2, end);
      if (value is! String || t[j].text != ')') throw const _EvalFail();
      return (value, j + 1);
    }
    if (call && name == 'make') {
      return (<Object>[], matchGoBracket(t, i + 1, unclosed: t.length - 1) + 1);
    }
    if (call && name == 'append') {
      final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
      final (base, j) = _expr(s, i + 2, close);
      if (base is! List || (j < close && t[j].text != ',')) {
        throw const _EvalFail();
      }
      final items = _items(s, j + 1, close);
      return ([...base.cast<Object>(), ...items], close + 1);
    }
    if (i + 2 < end && t[i + 1].text == '.' && t[i + 2].kind == GoTok.ident) {
      final member = t[i + 2].text;
      final local = s.locals[name];
      if (local != null) {
        if (local is! Map || local[member] is! Object) {
          throw const _EvalFail();
        }
        return (local[member] as Object, i + 3);
      }
      final importPath = s.file.imports[name];
      if (importPath == null) throw const _EvalFail();
      if (importPath == 'golang.org/x/text/cases' && member == 'Title') {
        return _title(s, i + 3, end);
      }
      if (_isStringOneOf(importPath, member) &&
          i + 3 < end &&
          t[i + 3].text == '(') {
        final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
        return (_items(s, i + 4, close), close + 1);
      }
      if (i + 3 < end && t[i + 3].text == '(') {
        return _call(s, importPath, member, i + 3, end);
      }
      return (_named(importPath, member), i + 3);
    }
    if (call) return _call(s, s.file.packagePath, name, i + 1, end);
    final local = s.locals[name];
    if (local != null) return (local, i + 1);
    return (_named(s.file.packagePath, name), i + 1);
  }

  List<Object> _items(_Scope s, int from, int close) {
    final t = _t(s);
    final out = <Object>[];
    var k = from;
    while (k < close) {
      final (item, next) = _expr(s, k, close);
      k = next;
      if (k + 2 < close &&
          t[k].text == '.' &&
          t[k + 1].text == '.' &&
          t[k + 2].text == '.') {
        if (item is! List) throw const _EvalFail();
        out.addAll(item.cast<Object>());
        k += 3;
      } else {
        out.add(item);
      }
      if (k == close) break;
      if (t[k].text != ',') throw const _EvalFail();
      k++;
    }
    return out;
  }

  (Object, int) _title(_Scope s, int open, int end) {
    final t = _t(s);
    if (open >= end || t[open].text != '(') throw const _EvalFail();
    final close = matchGoBracket(t, open, unclosed: t.length - 1);
    final options = [for (var k = open + 1; k < close; k++) t[k].text];
    if (!options.contains('NoLower')) throw const _EvalFail();
    if (close + 3 >= end ||
        t[close + 1].text != '.' ||
        t[close + 2].text != 'String' ||
        t[close + 3].text != '(') {
      throw const _EvalFail();
    }
    final (value, j) = _expr(s, close + 4, end);
    if (value is! String || t[j].text != ')') throw const _EvalFail();
    final titled = value.replaceAllMapped(
      RegExp(r'(^|[^A-Za-z0-9])([a-z])'),
      (m) => '${m[1]}${m[2]!.toUpperCase()}',
    );
    return (titled, j + 1);
  }

  Object _named(String importPath, String name) {
    final std = _goStdConsts[importPath]?[name];
    if (std != null) return std;
    final constant = index.constant(importPath, name);
    if (constant != null) return constant;
    final pkg = index._package(importPath);
    final decl = pkg.varExprs[name];
    if (decl == null) throw const _EvalFail();
    final key = 'var $importPath $name';
    if (!_active.add(key)) throw const _EvalFail();
    try {
      final at = decl.at;
      final end = _skipExpr(decl.file.tokens, at, decl.file.tokens.length);
      final (value, next) = _expr(_Scope(decl.file), at, end);
      if (next != end) throw const _EvalFail();
      return value;
    } finally {
      _active.remove(key);
    }
  }

  (Object, int) _composite(_Scope s, int brace, int end) {
    final t = _t(s);
    if (brace >= end || t[brace].text != '{') throw const _EvalFail();
    final close = matchGoBracket(t, brace, unclosed: t.length - 1);
    final out = <Object>[];
    var k = brace + 1;
    while (k < close) {
      if (t[k].text == '{') {
        final inner = matchGoBracket(t, k, unclosed: t.length - 1);
        out.add(_struct(s, k + 1, inner));
        k = inner + 1;
      } else {
        final (item, next) = _expr(s, k, close);
        out.add(item);
        k = next;
      }
      if (k < close && t[k].text == ',') k++;
    }
    return (out, close + 1);
  }

  String? _tryStringExpr(_Scope s, int start, int end) {
    try {
      final (value, next) = _expr(s, start, end);
      return next == end && value is String ? value : null;
    } on _EvalFail {
      return null;
    }
  }

  Map<String, Object> _struct(_Scope s, int start, int close) {
    final t = _t(s);
    final out = <String, Object>{};
    var k = start;
    while (k < close) {
      if (t[k].kind != GoTok.ident || k + 1 >= close || t[k + 1].text != ':') {
        throw const _EvalFail();
      }
      final field = t[k].text;
      final valueEnd = _skipExpr(t, k + 2, close);
      if (valueEnd > k + 2) {
        if (_tryStringExpr(s, k + 2, valueEnd) case final value?) {
          out[field] = value;
        }
      }
      k = valueEnd < close && t[valueEnd].text == ',' ? valueEnd + 1 : valueEnd;
    }
    return out;
  }

  (Object, int) _call(
    _Scope s,
    String importPath,
    String name,
    int open,
    int end,
  ) {
    final t = _t(s);
    final close = matchGoBracket(t, open, unclosed: t.length - 1);
    if (close >= end) throw const _EvalFail();
    final args = <Object>[];
    var k = open + 1;
    while (k < close) {
      final (arg, next) = _expr(s, k, close);
      args.add(arg);
      k = next < close && t[next].text == ',' ? next + 1 : next;
      if (next == k && k < close) throw const _EvalFail();
    }
    if (args.isEmpty) {
      final known = index.possible(importPath, name);
      if (known != null) return (known, close + 1);
    }
    final fn = index._package(importPath).bodies[name];
    if (fn == null || fn.params.length != args.length) {
      throw const _EvalFail();
    }
    final key = 'func $importPath $name';
    if (!_active.add(key)) throw const _EvalFail();
    try {
      final scope = _Scope(fn.ref.file, {
        for (var p = 0; p < args.length; p++) fn.params[p]: args[p],
      });
      return (
        _run(scope, fn.ref.bodyStart, fn.ref.bodyEnd, fn.result),
        close + 1,
      );
    } finally {
      _active.remove(key);
    }
  }

  (Object, int) _closure(_Scope s, int i, int end) {
    final t = _t(s);
    if (i + 2 >= end || t[i + 1].text != '(' || t[i + 2].text != ')') {
      throw const _EvalFail();
    }
    var j = i + 3;
    String? result;
    if (t[j].text == '(') {
      if (t[j + 1].kind == GoTok.ident && t[j + 2].text == '[') {
        result = t[j + 1].text;
      }
      j = matchGoBracket(t, j, unclosed: t.length - 1) + 1;
    }
    while (j < end && t[j].text != '{') {
      j++;
    }
    final close = matchGoBracket(t, j, unclosed: t.length - 1);
    if (close + 2 >= end ||
        t[close + 1].text != '(' ||
        t[close + 2].text != ')') {
      throw const _EvalFail();
    }
    final scope = _Scope(s.file, {...s.locals});
    return (_run(scope, j + 1, close, result), close + 3);
  }

  Object _run(_Scope s, int start, int end, String? result) {
    if (result != null) s.locals[result] = <Object>[];
    final flow = _block(s, start, end);
    if (flow != _Flow.done) throw const _EvalFail();
    return s.returned ??
        (result == null ? null : s.locals[result]) ??
        (throw const _EvalFail());
  }

  _Flow _block(_Scope s, int start, int end) {
    final t = _t(s);
    var i = start;
    while (i < end) {
      final text = t[i].text;
      if (text == 'return') {
        if (i + 1 >= end || t[i + 1].text == '}') {
          return _Flow.done;
        }
        final (value, _) = _expr(s, i + 1, end);
        s.returned = value;
        return _Flow.done;
      }
      if (text == 'continue') return _Flow.next;
      if (text == 'for') {
        if (i + 6 >= end ||
            t[i + 2].text != ',' ||
            t[i + 3].kind != GoTok.ident ||
            t[i + 4].text != ':' ||
            t[i + 5].text != '=' ||
            t[i + 6].text != 'range') {
          throw const _EvalFail();
        }
        final variable = t[i + 3].text;
        var open = i + 7;
        var depth = 0;
        while (open < end && !(t[open].text == '{' && depth == 0)) {
          if (t[open].text == '(') depth++;
          if (t[open].text == ')') depth--;
          open++;
        }
        final (items, next) = _expr(s, i + 7, open);
        if (next != open || items is! List) throw const _EvalFail();
        final close = matchGoBracket(t, open, unclosed: t.length - 1);
        for (final item in items) {
          s.locals[variable] = item as Object;
          final flow = _block(s, open + 1, close);
          if (flow == _Flow.done) return flow;
        }
        s.locals.remove(variable);
        i = close + 1;
        continue;
      }
      if (text == 'if') {
        var open = i + 1;
        var depth = 0;
        while (open < end && !(t[open].text == '{' && depth == 0)) {
          if (t[open].text == '(') depth++;
          if (t[open].text == ')') depth--;
          open++;
        }
        final cond = _cond(s, i + 1, open);
        final close = matchGoBracket(t, open, unclosed: t.length - 1);
        if (close + 1 < end && t[close + 1].text == 'else') {
          throw const _EvalFail();
        }
        if (cond) {
          final flow = _block(s, open + 1, close);
          if (flow != _Flow.normal) return flow;
        }
        i = close + 1;
        continue;
      }
      if (t[i].kind == GoTok.ident &&
          i + 3 < end &&
          t[i + 1].text == '.' &&
          s.file.imports[t[i].text] == 'slices' &&
          t[i + 2].text == 'Sort' &&
          t[i + 3].text == '(') {
        final name = t[i + 4].text;
        final value = s.locals[name];
        if (value is! List || t[i + 5].text != ')') throw const _EvalFail();
        s.locals[name] = [...value.cast<String>()]..sort();
        i += 6;
        continue;
      }
      if (t[i].kind == GoTok.ident && i + 1 < end) {
        var j = i + 1;
        if (t[j].text == ':') j++;
        if (t[j].text == '=' && (j + 1 >= end || t[j + 1].text != '=')) {
          final (value, next) = _expr(s, j + 1, end);
          s.locals[t[i].text] = value;
          i = next;
          continue;
        }
      }
      throw const _EvalFail();
    }
    return _Flow.normal;
  }

  bool _cond(_Scope s, int start, int end) {
    final t = _t(s);
    final parts = <(int, int)>[];
    var op = '';
    var from = start;
    var depth = 0;
    for (var k = start; k < end; k++) {
      final text = t[k].text;
      if (text == '(') depth++;
      if (text == ')') depth--;
      if (depth == 0 &&
          k + 1 < end &&
          (text == '|' || text == '&') &&
          t[k + 1].text == text) {
        if (op.isNotEmpty && op != text) throw const _EvalFail();
        op = text;
        parts.add((from, k));
        from = k + 2;
        k++;
      }
    }
    parts.add((from, end));
    final values = [for (final (a, b) in parts) _atom(s, a, b)];
    return op == '&' ? values.every((v) => v) : values.any((v) => v);
  }

  bool _atom(_Scope s, int start, int end) {
    final t = _t(s);
    if (t[start].text == '!' &&
        !(start + 1 < end && t[start + 1].text == '=')) {
      return !_atom(s, start + 1, end);
    }
    if (t[start].kind == GoTok.ident &&
        start + 3 < end &&
        s.file.imports[t[start].text] == 'strings' &&
        t[start + 1].text == '.' &&
        t[start + 3].text == '(') {
      final fn = t[start + 2].text;
      final close = matchGoBracket(t, start + 3, unclosed: t.length - 1);
      if (close + 1 != end) throw const _EvalFail();
      final (a, j) = _expr(s, start + 4, close);
      if (t[j].text != ',') throw const _EvalFail();
      final (b, k) = _expr(s, j + 1, close);
      if (k != close || a is! String || b is! String) throw const _EvalFail();
      return switch (fn) {
        'HasPrefix' => a.startsWith(b),
        'HasSuffix' => a.endsWith(b),
        'Contains' => a.contains(b),
        'EqualFold' => a.toLowerCase() == b.toLowerCase(),
        _ => throw const _EvalFail(),
      };
    }
    final (a, j) = _expr(s, start, end);
    if (j + 1 >= end || t[j + 1].text != '=') throw const _EvalFail();
    final negate = switch (t[j].text) {
      '!' => true,
      '=' => false,
      _ => throw const _EvalFail(),
    };
    final (b, k) = _expr(s, j + 2, end);
    if (k != end || a is! String || b is! String) throw const _EvalFail();
    return negate ? a != b : a == b;
  }
}

void _readConsts(_Package pkg, List<GoToken> t, int start, int end) {
  var i = start;
  while (i < end) {
    i = _readOneConst(pkg, t, i);
  }
}

int _readOneConst(_Package pkg, List<GoToken> t, int i) {
  if (i >= t.length || t[i].kind != GoTok.ident) return i + 1;
  final name = t[i].text;
  var j = i + 1;
  if (j < t.length && t[j].kind == GoTok.ident) j++;
  if (j + 1 < t.length && t[j].text == '=' && t[j + 1].kind == GoTok.string) {
    pkg.consts[name] = t[j + 1].text;
    return j + 2;
  }
  return i + 1;
}

int? _sliceBrace(List<GoToken> t, int from, [int? end]) {
  final stop = end ?? t.length;
  var saw = false;
  for (var j = from; j < stop && j < from + 20; j++) {
    if (t[j].text == '[' &&
        j + 2 < t.length &&
        t[j + 1].text == ']' &&
        t[j + 2].text == 'string') {
      saw = true;
    }
    if (saw && t[j].text == '{') return j;
  }
  return null;
}
