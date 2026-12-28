import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/exclusive_groups.dart';
import 'package:terradart_codegen/src/codegen/naming.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';

import 'extract_provider_hints.dart';
import 'http_retry.dart';
import 'provider_hints_aws_blocks.dart';

bool isAwsProviderSource(Directory root) =>
    Directory(p.join(root.path, 'internal', 'service')).existsSync() &&
    Directory(p.join(root.path, 'names')).existsSync();

final class GoFunc {
  const GoFunc({
    required this.signature,
    required this.body,
    required this.imports,
    required this.file,
  });

  /// The parameters and results.
  final List<GoToken> signature;
  final List<GoToken> body;
  final Map<String, String> imports;
  final String file;
}

typedef GoDecl = ({List<GoToken> tokens, Map<String, String> imports});

final class GoPackage {
  final Map<String, String> consts = {};
  final Map<String, GoDecl> vars = {};
  final Map<String, GoFunc> funcs = {};
  final ByKind<Map<String, List<String>>> typeFuncs = byKind((_) => {});

  /// The functions of [typeFuncs] that build a plugin-framework schema.
  final Set<String> frameworkFuncs = {};

  void addFile(String src, {required String file}) {
    final imports = parseGoImports(src);
    for (final m in _annotatedFunc.allMatches(src)) {
      for (final a in _typeAnnotation.allMatches(m.group(1)!)) {
        final kind = a.group(2) == 'Resource'
            ? WrapperOverrideKind.resource
            : WrapperOverrideKind.dataSource;
        (typeFuncs.of(kind)[m.group(2)!] ??= []).add(a.group(3)!);
        if (a.group(1) == 'Framework') frameworkFuncs.add(m.group(2)!);
      }
    }
    final toks = tokenizeGo(src);
    var i = 0;
    while (i < toks.length) {
      final t = toks[i];
      if (_isIdent(toks, i, 'func')) {
        final end = _addFunc(toks, i + 1, imports, file);
        i = end;
        continue;
      }
      if (_isIdent(toks, i, 'const')) {
        if (_isPunct(toks, i + 1, '(')) {
          final close = matchGoBracket(toks, i + 1, unclosed: toks.length - 1);
          _addConsts(toks, i + 2, close, imports);
          i = close + 1;
        } else {
          _addConsts(
            toks,
            i + 1,
            i + 9 < toks.length ? i + 9 : toks.length,
            imports,
          );
          i++;
        }
        continue;
      }
      if (_isIdent(toks, i, 'var')) {
        if (_isPunct(toks, i + 1, '(')) {
          final close = matchGoBracket(toks, i + 1, unclosed: toks.length - 1);
          _addVars(toks, i + 2, close, imports);
          i = close + 1;
        } else {
          i = _addVarSpec(toks, i + 1, toks.length, imports);
        }
        continue;
      }
      if (t.kind == GoTok.punct && goClosers.containsKey(t.text)) {
        i = matchGoBracket(toks, i, unclosed: toks.length - 1) + 1;
        continue;
      }
      i++;
    }
  }

  int _addFunc(
    List<GoToken> toks,
    int i,
    Map<String, String> imports,
    String file,
  ) {
    String? receiver;
    if (_isPunct(toks, i, '(')) {
      final close = matchGoBracket(toks, i, unclosed: toks.length - 1);
      for (var k = close - 1; k > i; k--) {
        if (toks[k].kind == GoTok.ident) {
          receiver = toks[k].text;
          break;
        }
      }
      i = close + 1;
    }
    if (i >= toks.length || toks[i].kind != GoTok.ident) return i;
    final name = toks[i].text;
    var k = i + 1;
    while (k < toks.length) {
      final u = toks[k];
      if (u.kind == GoTok.punct && (u.text == '(' || u.text == '[')) {
        k = matchGoBracket(toks, k, unclosed: toks.length - 1) + 1;
        continue;
      }
      if (_isPunct(toks, k, '{')) {
        final prev = toks[k - 1];
        if (prev.kind == GoTok.ident &&
            (prev.text == 'interface' || prev.text == 'struct')) {
          k = matchGoBracket(toks, k, unclosed: toks.length - 1) + 1;
          continue;
        }
        break;
      }
      if (_isIdent(toks, k, 'func') || _isIdent(toks, k, 'type')) return k;
      k++;
    }
    if (k >= toks.length) return k;
    final close = matchGoBracket(toks, k, unclosed: toks.length - 1);
    funcs[receiver == null ? name : '$receiver.$name'] = GoFunc(
      signature: toks.sublist(i + 1, k),
      body: toks.sublist(k + 1, close),
      imports: imports,
      file: file,
    );
    return close + 1;
  }

  void _addConsts(
    List<GoToken> toks,
    int from,
    int to,
    Map<String, String> imports,
  ) {
    var j = from;
    while (j < to) {
      if (toks[j].kind != GoTok.ident) {
        j++;
        continue;
      }
      final eq = _constEq(toks, j, to);
      if (eq > 0 && eq + 1 < to) {
        if (toks[eq + 1].kind == GoTok.string) {
          consts[toks[j].text] = toks[eq + 1].text;
          j = eq + 2;
          continue;
        }
        if (eq + 3 < to &&
            _isIdent(toks, eq + 1) &&
            _isPunct(toks, eq + 2, '.') &&
            _isIdent(toks, eq + 3)) {
          vars[toks[j].text] = (
            tokens: toks.sublist(eq + 1, eq + 4),
            imports: imports,
          );
          j = eq + 4;
          continue;
        }
        if (_isIdent(toks, eq + 1) && _constEq(toks, eq + 1, to) < 0) {
          vars[toks[j].text] = (tokens: [toks[eq + 1]], imports: imports);
          j = eq + 2;
          continue;
        }
      }
      j++;
    }
  }

  int _constEq(List<GoToken> toks, int j, int to) {
    if (j + 1 < to && _isPunct(toks, j + 1, '=')) return j + 1;
    if (j + 2 < to && _isIdent(toks, j + 1) && _isPunct(toks, j + 2, '=')) {
      return j + 2;
    }
    if (j + 4 < to &&
        _isIdent(toks, j + 1) &&
        _isPunct(toks, j + 2, '.') &&
        _isIdent(toks, j + 3) &&
        _isPunct(toks, j + 4, '=')) {
      return j + 4;
    }
    return -1;
  }

  void _addVars(
    List<GoToken> toks,
    int from,
    int to,
    Map<String, String> imports,
  ) {
    var j = from;
    while (j < to) {
      j = _addVarSpec(toks, j, to, imports);
    }
  }

  int _addVarSpec(
    List<GoToken> toks,
    int j,
    int to,
    Map<String, String> imports,
  ) {
    if (j >= to || toks[j].kind != GoTok.ident) return j + 1;
    final name = toks[j].text;
    var eq = -1;
    for (var k = j + 1; k < to && k < j + 10; k++) {
      if (_isPunct(toks, k, '=')) {
        eq = k;
        break;
      }
      if (_isPunct(toks, k, '{') ||
          _isIdent(toks, k, 'func') ||
          _isIdent(toks, k, 'var') ||
          _isIdent(toks, k, 'const') ||
          _isIdent(toks, k, 'type')) {
        break;
      }
    }
    if (eq < 0 || eq + 1 >= to) return j + 1;
    final at = eq + 1;
    final end = _declExprEnd(toks, at, to);
    if (end <= at) return eq + 1;
    if (name != '_') {
      vars[name] = (tokens: toks.sublist(at, end), imports: imports);
    }
    return end;
  }
}

int _declExprEnd(List<GoToken> t, int at, int to) {
  if (at >= to) return at;
  if (t[at].kind == GoTok.string) return at + 1;
  if (_isPunct(t, at, '[') && _isPunct(t, at + 1, ']')) {
    var k = at + 2;
    while (k < to && (_isIdent(t, k) || _isPunct(t, k, '.'))) {
      k++;
    }
    return k < to && _isPunct(t, k, '{')
        ? matchGoBracket(t, k, unclosed: t.length - 1) + 1
        : at;
  }
  if (!_isIdent(t, at)) return at;
  var k = at;
  while (k < to) {
    final u = t[k];
    if (u.kind == GoTok.punct && goClosers.containsKey(u.text)) {
      k = matchGoBracket(t, k, unclosed: t.length - 1) + 1;
    } else if (_isPunct(t, k, '.') ||
        (u.kind == GoTok.ident && (k == at || _isPunct(t, k - 1, '.')))) {
      k++;
    } else {
      break;
    }
  }
  return k;
}

final _annotatedFunc = RegExp(
  r'((?:^//[^\n]*\n)+)func\s+(?:\([^)]*\)\s*)?(\w+)',
  multiLine: true,
);
final _typeAnnotation = RegExp(
  r'@(SDK|Framework)(Resource|DataSource)\("?([a-z0-9_]+)"?',
);
final _importBlock = RegExp(r'^import\s*\(([^)]*)\)', multiLine: true);
final _importLine = RegExp(r'^\s*(\w+|\.|_)?\s*"([^"]+)"', multiLine: true);
final _importSingle = RegExp(
  r'^import\s+(\w+|\.|_)?\s*"([^"]+)"',
  multiLine: true,
);

Map<String, String> parseGoImports(String src) {
  final out = <String, String>{};
  void add(String? alias, String path) =>
      out[alias ?? path.split('/').last] = path;
  for (final b in _importBlock.allMatches(src)) {
    for (final m in _importLine.allMatches(b.group(1)!)) {
      add(m.group(1), m.group(2)!);
    }
  }
  for (final m in _importSingle.allMatches(src)) {
    add(m.group(1), m.group(2)!);
  }
  return out;
}

bool _isPunct(List<GoToken> t, int i, String s) =>
    i >= 0 && i < t.length && t[i].kind == GoTok.punct && t[i].text == s;

bool _isIdent(List<GoToken> t, int i, [String? s]) =>
    i >= 0 &&
    i < t.length &&
    t[i].kind == GoTok.ident &&
    (s == null || t[i].text == s);

typedef _Env = Map<String, List<String>>;

List<String> _paramNames(List<GoToken> sig) {
  if (!_isPunct(sig, 0, '(')) return const [];
  final close = matchGoBracket(sig, 0, unclosed: sig.length - 1);
  final out = <String>[];
  var start = 1;
  var depth = 0;
  void record(int a, int b) {
    if (a >= b || sig[a].kind != GoTok.ident || sig[a].text == '_') return;
    final qualifiedType =
        a + 2 < b && _isPunct(sig, a + 1, '.') && _isIdent(sig, a + 2);
    if (!qualifiedType) out.add(sig[a].text);
  }

  for (var k = 1; k < close; k++) {
    final u = sig[k];
    if (u.kind == GoTok.punct) {
      if (goClosers.containsKey(u.text)) depth++;
      if (goClosers.containsValue(u.text)) depth--;
      if (depth == 0 && u.text == ',') {
        record(start, k);
        start = k + 1;
      }
    }
  }
  record(start, close);
  return out;
}

final class _Evaluator {
  _Evaluator(this.packages);

  final Map<String, GoPackage> packages;

  List<String>? typeValues(GoPackage pkg, String type, [int depth = 0]) {
    final f = pkg.funcs['$type.Values'];
    return f == null ? null : returned(pkg, f, depth + 1);
  }

  List<String>? returned(
    GoPackage pkg,
    GoFunc f,
    int depth, [
    _Env env = const {},
  ]) {
    if (depth > 8) return null;
    final locals = <String, List<String>>{...env};
    final ran = _runBody(
      f.body,
      0,
      f.body.length,
      pkg,
      f.imports,
      depth,
      locals,
    );
    if (ran != null) return ran;
    final at = f.body.indexWhere(
      (t) => t.kind == GoTok.ident && t.text == 'return',
    );
    if (at < 0) return null;
    final r = expr(f.body, at + 1, pkg, f.imports, depth, env);
    return r?.values;
  }

  List<String>? _runBody(
    List<GoToken> body,
    int start,
    int end,
    GoPackage pkg,
    Map<String, String> imports,
    int depth,
    _Env locals,
  ) {
    var i = start;
    while (i < end) {
      if (_isIdent(body, i, 'return')) {
        final r = expr(body, i + 1, pkg, imports, depth, locals);
        return r?.values;
      }
      if (_isIdent(body, i, 'var') && _isIdent(body, i + 1)) {
        final name = body[i + 1].text;
        var k = i + 2;
        if (_isPunct(body, k, '[') && _isPunct(body, k + 1, ']')) {
          k += 2;
          if (k < end && _isIdent(body, k)) {
            k++;
            if (k + 1 < end &&
                _isPunct(body, k, '.') &&
                _isIdent(body, k + 1)) {
              k += 2;
            }
            locals[name] = <String>[];
            i = k;
            continue;
          }
        }
        return null;
      }
      if (_isIdent(body, i, 'for') &&
          _isIdent(body, i + 1, '_') &&
          _isPunct(body, i + 2, ',') &&
          _isIdent(body, i + 3) &&
          _isPunct(body, i + 4, ':') &&
          _isPunct(body, i + 5, '=') &&
          _isIdent(body, i + 6, 'range')) {
        final itemVar = body[i + 3].text;
        final src = expr(body, i + 7, pkg, imports, depth, locals);
        if (src == null || !_isPunct(body, src.end, '{')) return null;
        final close = matchGoBracket(body, src.end, unclosed: body.length - 1);
        for (final v in src.values) {
          locals[itemVar] = [v];
          final ret = _runBody(
            body,
            src.end + 1,
            close,
            pkg,
            imports,
            depth,
            locals,
          );
          if (ret != null) return ret;
        }
        locals.remove(itemVar);
        i = close + 1;
        continue;
      }
      if (_isIdent(body, i)) {
        final eq = _isPunct(body, i + 1, '=')
            ? i + 1
            : _isPunct(body, i + 1, ':') && _isPunct(body, i + 2, '=')
            ? i + 2
            : -1;
        if (eq > 0) {
          final r = expr(body, eq + 1, pkg, imports, depth, locals);
          if (r == null) return null;
          locals[body[i].text] = r.values;
          i = r.end;
          continue;
        }
      }
      return null;
    }
    return null;
  }

  GoPackage? _pkg(Map<String, String> imports, String alias) {
    final path = imports[alias];
    return path == null ? null : packages[path];
  }

  (GoPackage, String, int)? typeRef(
    List<GoToken> t,
    int i,
    GoPackage self,
    Map<String, String> imports,
  ) {
    if (!_isIdent(t, i)) return null;
    if (_isPunct(t, i + 1, '.') && _isIdent(t, i + 2)) {
      final pkg = _pkg(imports, t[i].text);
      return pkg == null ? null : (pkg, t[i + 2].text, i + 3);
    }
    return (self, t[i].text, i + 1);
  }

  List<String>? list(
    List<GoToken> t,
    int i,
    int close,
    GoPackage self,
    Map<String, String> imports,
    int depth, [
    _Env env = const {},
  ]) {
    final out = <String>[];
    while (i < close) {
      final r = expr(t, i, self, imports, depth, env);
      if (r == null) return null;
      out.addAll(r.values);
      i = r.end;
      if (_isPunct(t, i, '.') &&
          _isPunct(t, i + 1, '.') &&
          _isPunct(t, i + 2, '.')) {
        i += 3;
      }
      if (_isPunct(t, i, ',')) {
        i++;
      } else if (i != close) {
        return null;
      }
    }
    return out;
  }

  List<List<String>>? _callArgs(
    List<GoToken> t,
    int i,
    int close,
    GoPackage self,
    Map<String, String> imports,
    int depth,
    _Env env,
  ) {
    final out = <List<String>>[];
    while (i < close) {
      final r = expr(t, i, self, imports, depth, env);
      if (r == null) return null;
      out.add(r.values);
      i = r.end;
      if (_isPunct(t, i, '.') &&
          _isPunct(t, i + 1, '.') &&
          _isPunct(t, i + 2, '.')) {
        i += 3;
      }
      if (_isPunct(t, i, ',')) {
        i++;
      } else if (i != close) {
        return null;
      }
    }
    return out;
  }

  ({List<String> values, int end})? expr(
    List<GoToken> t,
    int i,
    GoPackage self,
    Map<String, String> imports,
    int depth, [
    _Env env = const {},
  ]) {
    if (i >= t.length || depth > 8) return null;
    final tok = t[i];
    if (tok.kind == GoTok.string) return (values: [tok.text], end: i + 1);
    if (_isPunct(t, i, '[') && _isPunct(t, i + 1, ']')) {
      var k = i + 2;
      while (k < t.length && !_isPunct(t, k, '{')) {
        if (!_isIdent(t, k) && !_isPunct(t, k, '.')) return null;
        k++;
      }
      final close = matchGoBracket(t, k, unclosed: t.length - 1);
      final v = list(t, k + 1, close, self, imports, depth, env);
      return v == null ? null : (values: v, end: close + 1);
    }
    if (!_isIdent(t, i)) return null;
    final name = tok.text;
    if ((name == 'append' || name == 'string') && _isPunct(t, i + 1, '(')) {
      final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
      final v = list(t, i + 2, close, self, imports, depth, env);
      return v == null ? null : (values: v, end: close + 1);
    }
    if (name == 'enum' && _isPunct(t, i + 1, '.') && _isIdent(t, i + 2)) {
      final fn = t[i + 2].text;
      if ((fn == 'Values' || fn == 'EnumValues') && _isPunct(t, i + 3, '[')) {
        final ref = typeRef(t, i + 4, self, imports);
        if (ref == null || !_isPunct(t, ref.$3, ']')) return null;
        final v = typeValues(ref.$1, ref.$2, depth);
        final call = ref.$3 + 1;
        if (v == null || !_isPunct(t, call, '(')) return null;
        return (
          values: v,
          end: matchGoBracket(t, call, unclosed: t.length - 1) + 1,
        );
      }
      if ((fn == 'Slice' || fn == 'EnumSlice') && _isPunct(t, i + 3, '(')) {
        final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
        final v = list(t, i + 4, close, self, imports, depth, env);
        return v == null ? null : (values: v, end: close + 1);
      }
      return null;
    }
    if (_isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2) &&
        _isPunct(t, i + 3, '(') &&
        (imports[name]?.endsWith('/internal/slices') ?? false)) {
      final fn = t[i + 2].text;
      final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
      if (fn == 'AppendUnique' || fn == 'RemoveAll') {
        final base = expr(t, i + 4, self, imports, depth, env);
        if (base == null) return null;
        final rest = _isPunct(t, base.end, ',')
            ? list(t, base.end + 1, close, self, imports, depth, env)
            : base.end == close
            ? const <String>[]
            : null;
        if (rest == null) return null;
        if (fn == 'AppendUnique') {
          final out = [...base.values];
          for (final v in rest) {
            if (!out.contains(v)) out.add(v);
          }
          return (values: out, end: close + 1);
        }
        final drop = rest.toSet();
        return (
          values: [
            for (final v in base.values)
              if (!drop.contains(v)) v,
          ],
          end: close + 1,
        );
      }
    }
    if (_isPunct(t, i + 1, '.') && _isIdent(t, i + 2)) {
      final pkg = _pkg(imports, name);
      if (pkg == null) return null;
      return _member(t, i + 2, pkg, self, imports, depth, env);
    }
    if (!_isPunct(t, i + 1, '(') && env.containsKey(name)) {
      return (values: env[name]!, end: i + 1);
    }
    return _member(t, i, self, self, imports, depth, env);
  }

  ({List<String> values, int end})? _member(
    List<GoToken> t,
    int i,
    GoPackage pkg,
    GoPackage callerPkg,
    Map<String, String> imports,
    int depth,
    _Env env,
  ) {
    final name = t[i].text;
    if (_isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2, 'Values') &&
        _isPunct(t, i + 3, '(')) {
      final v = typeValues(pkg, name, depth);
      return v == null
          ? null
          : (
              values: v,
              end: matchGoBracket(t, i + 3, unclosed: t.length - 1) + 1,
            );
    }
    if (_isPunct(t, i + 1, '(')) {
      final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
      if (_isPunct(t, close + 1, '.') &&
          _isIdent(t, close + 2, 'Values') &&
          _isPunct(t, close + 3, '(')) {
        final v = typeValues(pkg, name, depth);
        return v == null
            ? null
            : (
                values: v,
                end: matchGoBracket(t, close + 3, unclosed: t.length - 1) + 1,
              );
      }
      final fn = pkg.funcs[name];
      if (fn != null) {
        if (close == i + 2) {
          final v = returned(pkg, fn, depth + 1);
          return v == null ? null : (values: v, end: close + 1);
        }
        final params = _paramNames(fn.signature);
        if (params.isEmpty) return null;
        final args = _callArgs(t, i + 2, close, callerPkg, imports, depth, env);
        if (args == null || args.length < params.length) return null;
        final callEnv = <String, List<String>>{
          for (var k = 0; k < params.length - 1; k++) params[k]: args[k],
          params.last: [
            for (var k = params.length - 1; k < args.length; k++) ...args[k],
          ],
        };
        final v = returned(pkg, fn, depth + 1, callEnv);
        return v == null ? null : (values: v, end: close + 1);
      }
      final inner = list(t, i + 2, close, callerPkg, imports, depth, env);
      return inner == null || inner.length != 1
          ? null
          : (values: inner, end: close + 1);
    }
    final c = pkg.consts[name];
    if (c != null) return (values: [c], end: i + 1);
    final decl = pkg.vars[name];
    if (decl != null) {
      final r = expr(decl.tokens, 0, pkg, decl.imports, depth + 1);
      return r == null ? null : (values: r.values, end: i + 1);
    }
    return null;
  }
}

const _enumTypeValidators = {
  'Validate',
  'ValidateIgnoreCase',
  'FrameworkValidate',
  'FrameworkValidateIgnoreCase',
};
const _anyValidators = {'stringvalidator', 'listvalidator', 'setvalidator'};
const _enumCustomTypes = {
  'StringEnumType',
  'SetOfStringEnumType',
  'ListOfStringEnumType',
};

typedef _LocalHint = ({List<String> path, List<String> values, bool ci});

typedef _Call = ({List<String> path, String callee, _Env args});

typedef _ChildSet = ({String validator, List<_Member> members});

/// A validator whose arguments no static reading gives.
typedef _Unread = ({List<String> path, String validator});

typedef _Member = ({List<String> path, bool abs});

final class _FuncScan {
  final hints = <_LocalHint>[];
  final calls = <_Call>[];
  final groups = <List<_Member>>[];
  final atLeast = <List<_Member>>[];
  final conflicts = <(_Member, _Member)>[];

  /// The sets that a validator of a block's object puts on its children.
  final children = <_ChildSet>[];
  final unreadSets = <_Unread>[];
  final unreadGroups = <_Unread>[];
  var openSets = 0;
}

const _sdkRelations = {'ExactlyOneOf', 'AtLeastOneOf', 'ConflictsWith'};
const _childRelations = {
  'ExactlyOneOfChildren',
  'AtLeastOneOfChildren',
  'AtMostOneOfChildren',
};
const _frameworkRelations = {
  'ExactlyOneOf',
  'AtLeastOneOf',
  'ConflictsWith',
  'Conflicting',
};

/// [body] with each local that names a type, validator, slice literal or path
/// expression (`x := listvalidator.ExactlyOneOf(...)`, `x := []string{...}`, or
/// a closure without arguments that returns one) replaced by that expression at
/// each use.
List<GoToken> _inlineLocals(List<GoToken> body) {
  final locals = <String, ({List<GoToken> value, bool call})>{};
  final skip = <(int, int)>[];
  bool inlined(String head) =>
      head == 'fwtypes' ||
      head == 'path' ||
      attributeValidatorKinds.contains(head);
  int exprEnd(int at) {
    var k = at;
    while (k < body.length) {
      final t = body[k];
      if (t.kind == GoTok.punct && goClosers.containsKey(t.text)) {
        k = matchGoBracket(body, k, unclosed: body.length - 1) + 1;
      } else if (_isPunct(body, k, '.') ||
          (t.kind == GoTok.ident && (k == at || _isPunct(body, k - 1, '.')))) {
        k++;
      } else {
        break;
      }
    }
    return k;
  }

  List<GoToken> expand(List<GoToken> t, {List<(int, int)> omit = const []}) {
    final out = <GoToken>[];
    var o = 0;
    for (var i = 0; i < t.length; i++) {
      while (o < omit.length && omit[o].$2 <= i) {
        o++;
      }
      if (o < omit.length && i >= omit[o].$1) {
        i = omit[o].$2 - 1;
        continue;
      }
      final local = t[i].kind == GoTok.ident && !_isPunct(t, i - 1, '.')
          ? locals[t[i].text]
          : null;
      if (local == null || _isPunct(t, i + 1, ':')) {
        out.add(t[i]);
      } else if (local.call) {
        if (_isPunct(t, i + 1, '(') && _isPunct(t, i + 2, ')')) {
          out.addAll(local.value);
          i += 2;
        } else {
          out.add(t[i]);
        }
      } else {
        out.addAll(local.value);
      }
    }
    return out;
  }

  for (var i = 0; i + 4 < body.length; i++) {
    if (!_isIdent(body, i) ||
        !_isPunct(body, i + 1, ':') ||
        !_isPunct(body, i + 2, '=')) {
      continue;
    }
    final at = i + 3;
    if (_isPunct(body, at, '[') && _isPunct(body, at + 1, ']')) {
      var k = at + 2;
      while (k < body.length && (_isIdent(body, k) || _isPunct(body, k, '.'))) {
        k++;
      }
      if (_isPunct(body, k, '{')) {
        final end = matchGoBracket(body, k, unclosed: body.length - 1) + 1;
        locals[body[i].text] = (
          value: expand(body.sublist(at, end)),
          call: false,
        );
        skip.add((i, end));
        i = end - 1;
      }
    } else if (_isIdent(body, at) && inlined(body[at].text)) {
      final end = exprEnd(at);
      locals[body[i].text] = (
        value: expand(body.sublist(at, end)),
        call: false,
      );
      skip.add((i, end));
      i = end - 1;
    } else if (_isIdent(body, at, 'func') &&
        _isPunct(body, at + 1, '(') &&
        _isPunct(body, at + 2, ')')) {
      final open = body.indexWhere(
        (t) => t.kind == GoTok.punct && t.text == '{',
        at,
      );
      if (open < 0 || !_isIdent(body, open + 1, 'return')) continue;
      final close = matchGoBracket(body, open, unclosed: body.length - 1);
      locals[body[i].text] = (
        value: expand(body.sublist(open + 2, close)),
        call: true,
      );
      skip.add((i, close + 1));
      i = close;
    }
  }
  return locals.isEmpty ? body : expand(body, omit: skip);
}

_FuncScan _scanFunc(
  GoFunc f,
  GoPackage self,
  GoPackage names,
  _Evaluator eval, [
  _Env env = const {},
]) {
  final t = _inlineLocals(f.body);
  final scan = _FuncScan();
  final frames = <({String? key, String closer})>[];
  List<String> openKeys() => [
    for (final fr in frames)
      if (fr.key != null) fr.key!,
  ];

  String? keyBefore(int colon) {
    if (!_isPunct(t, colon, ':')) return null;
    if (colon >= 1 && t[colon - 1].kind == GoTok.string) {
      return t[colon - 1].text;
    }
    if (colon >= 3 &&
        _isIdent(t, colon - 1) &&
        _isPunct(t, colon - 2, '.') &&
        _isIdent(t, colon - 3, 'names')) {
      return names.consts[t[colon - 1].text];
    }
    return null;
  }

  void add(String validator, List<String>? values, bool ci) {
    final path = openKeys();
    if (values == null || values.isEmpty) {
      scan.unreadSets.add((path: path, validator: validator));
    } else {
      scan.hints.add((path: path, values: values, ci: ci));
    }
  }

  var i = 0;
  while (i < t.length) {
    final tok = t[i];
    if (tok.kind == GoTok.punct && tok.text == ':') {
      final key = keyBefore(i);
      if (key != null) {
        var k = i + 1;
        if (_isPunct(t, k, '&')) k++;
        if (_isPunct(t, k, '{')) {
          frames.add((key: key, closer: '}'));
          i = k + 1;
          continue;
        }
        if (_isIdent(t, k) &&
            _isPunct(t, k + 1, '.') &&
            _isIdent(t, k + 2) &&
            _isPunct(t, k + 3, '{')) {
          frames.add((key: key, closer: '}'));
          i = k + 4;
          continue;
        }
      }
    }
    // The schema that ComputedOnlyFrom...(...) returns keeps no validator.
    if (_isIdent(t, i, 'sdkv2') &&
        _isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2) &&
        t[i + 2].text.startsWith('ComputedOnlyFrom') &&
        _isPunct(t, i + 3, '(')) {
      i = matchGoBracket(t, i + 3, unclosed: t.length - 1) + 1;
      continue;
    }
    // schema["key"] = &schema.Schema{...}
    if (_isPunct(t, i, '[') && _isIdent(t, i - 1)) {
      if (_keyAt(t, i + 1, names) case (final key, final end)
          when _isPunct(t, end, ']') &&
              _isPunct(t, end + 1, '=') &&
              _isPunct(t, end + 2, '&') &&
              _isIdent(t, end + 3) &&
              _isPunct(t, end + 4, '.') &&
              _isIdent(t, end + 5) &&
              _isPunct(t, end + 6, '{')) {
        frames.add((key: key, closer: '}'));
        i = end + 7;
        continue;
      }
    }
    // Terraform SDK/Framework Any(...) composes validators with OR, so inner value sets are not closed.
    if (tok.kind == GoTok.ident &&
        (tok.text == 'validation' || _anyValidators.contains(tok.text)) &&
        _isPunct(t, i + 1, '.') &&
        (_isIdent(t, i + 2, 'Any') ||
            _isIdent(t, i + 2, 'AnyWithAllWarnings')) &&
        _isPunct(t, i + 3, '(')) {
      scan.openSets++;
      i = matchGoBracket(t, i + 3, unclosed: t.length - 1) + 1;
      continue;
    }
    if (_isIdent(t, i, 'enum') &&
        _isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2) &&
        _enumTypeValidators.contains(t[i + 2].text) &&
        _isPunct(t, i + 3, '[')) {
      final ref = eval.typeRef(t, i + 4, self, f.imports);
      add(
        'enum.${t[i + 2].text}',
        ref == null ? null : eval.typeValues(ref.$1, ref.$2),
        t[i + 2].text.endsWith('IgnoreCase'),
      );
      i = matchGoBracket(t, i + 3, unclosed: t.length - 1) + 1;
      continue;
    }
    if (_isIdent(t, i, 'fwtypes') &&
        _isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2) &&
        _enumCustomTypes.contains(t[i + 2].text) &&
        _isPunct(t, i + 3, '[')) {
      final ref = eval.typeRef(t, i + 4, self, f.imports);
      add(
        'fwtypes.${t[i + 2].text}',
        ref == null ? null : eval.typeValues(ref.$1, ref.$2),
        false,
      );
      i = matchGoBracket(t, i + 3, unclosed: t.length - 1) + 1;
      continue;
    }
    if (_isIdent(t, i) &&
        _sdkRelations.contains(tok.text) &&
        _isPunct(t, i + 1, ':')) {
      final r = eval.expr(t, i + 2, self, f.imports, 0);
      final here = openKeys();
      if (r == null || (tok.text == 'ConflictsWith' && here.isEmpty)) {
        scan.unreadGroups.add((path: here, validator: tok.text));
        i += 2;
        continue;
      }
      // Terraform SDKv2 encodes nested block paths with numeric list indices (e.g. "b.0.c").
      final members = [
        for (final v in r.values)
          (
            path: [
              for (final s in v.split('.'))
                if (int.tryParse(s) == null) s,
            ],
            abs: true,
          ),
      ];
      switch (tok.text) {
        case 'ExactlyOneOf':
          scan.groups.add(members);
        case 'AtLeastOneOf':
          scan.atLeast.add(members);
        default:
          for (final m in members) {
            scan.conflicts.add(((path: here, abs: false), m));
          }
      }
      i = r.end;
      continue;
    }
    // Framework attribute validators implicitly include the attribute itself; config validators list all members.
    if (tok.kind == GoTok.ident &&
        (configValidatorKinds.contains(tok.text) ||
            attributeValidatorKinds.contains(tok.text)) &&
        _isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2) &&
        _frameworkRelations.contains(t[i + 2].text) &&
        _isPunct(t, i + 3, '(')) {
      final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
      final here = openKeys();
      final attribute = !configValidatorKinds.contains(tok.text);
      final members = _pathExprs(t, i + 4, close, here, names);
      if (members == null || (attribute && here.isEmpty)) {
        scan.unreadGroups.add((
          path: here,
          validator: '${tok.text}.${t[i + 2].text}',
        ));
      } else {
        final all = [if (attribute) (path: here, abs: false), ...members];
        switch (t[i + 2].text) {
          case 'ExactlyOneOf':
            scan.groups.add(all);
          case 'AtLeastOneOf':
            scan.atLeast.add(all);
          default:
            for (var a = 0; a < (attribute ? 1 : all.length); a++) {
              for (var b = a + 1; b < all.length; b++) {
                scan.conflicts.add((all[a], all[b]));
              }
            }
        }
      }
      i = close + 1;
      continue;
    }
    // An object validator on a NestedObject lists the block's own children.
    if (_isIdent(t, i, 'tfobjectvalidator') &&
        _isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2) &&
        t[i + 2].text.endsWith('Children') &&
        _isPunct(t, i + 3, '(')) {
      final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
      final here = openKeys();
      final members = _pathExprs(t, i + 4, close, here, names);
      final validator = 'tfobjectvalidator.${t[i + 2].text}';
      if (members == null || !_childRelations.contains(t[i + 2].text)) {
        scan.unreadGroups.add((path: here, validator: validator));
      } else {
        scan.children.add((validator: t[i + 2].text, members: members));
      }
      i = close + 1;
      continue;
    }
    if (_isIdent(t, i, 'validation') &&
        _isPunct(t, i + 1, '.') &&
        _isIdent(t, i + 2, 'StringInSlice') &&
        _isPunct(t, i + 3, '(')) {
      final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
      final r = eval.expr(t, i + 4, self, f.imports, 0, env);
      final ok =
          r != null &&
          _isPunct(t, r.end, ',') &&
          _isIdent(t, r.end + 1) &&
          r.end + 2 == close;
      add(
        'validation.StringInSlice',
        ok ? r.values : null,
        ok && t[r.end + 1].text == 'true',
      );
      i = close + 1;
      continue;
    }
    if (_isIdent(t, i, 'stringvalidator') &&
        _isPunct(t, i + 1, '.') &&
        (_isIdent(t, i + 2, 'OneOf') ||
            _isIdent(t, i + 2, 'OneOfCaseInsensitive')) &&
        _isPunct(t, i + 3, '(')) {
      final close = matchGoBracket(t, i + 3, unclosed: t.length - 1);
      add(
        'stringvalidator.${t[i + 2].text}',
        eval.list(t, i + 4, close, self, f.imports, 0, env),
        t[i + 2].text == 'OneOfCaseInsensitive',
      );
      i = close + 1;
      continue;
    }
    if (tok.kind == GoTok.ident &&
        _isPunct(t, i + 1, '(') &&
        !_isPunct(t, i - 1, '.') &&
        self.funcs.containsKey(tok.text)) {
      final key = keyBefore(i - 1);
      final close = matchGoBracket(t, i + 1, unclosed: t.length - 1);
      final callArgs = <String, List<String>>{};
      if (close > i + 2) {
        final params = _paramNames(self.funcs[tok.text]!.signature);
        final evaluated = eval._callArgs(
          t,
          i + 2,
          close,
          self,
          f.imports,
          0,
          env,
        );
        if (evaluated != null &&
            params.isNotEmpty &&
            evaluated.length >= params.length) {
          for (var k = 0; k < params.length - 1; k++) {
            callArgs[params[k]] = evaluated[k];
          }
          callArgs[params.last] = [
            for (var k = params.length - 1; k < evaluated.length; k++)
              ...evaluated[k],
          ];
        }
      }
      final call = (
        path: [...openKeys(), ?key],
        callee: tok.text,
        args: callArgs,
      );
      scan.calls.add(call);
    }
    if (tok.kind == GoTok.punct) {
      final closer = goClosers[tok.text];
      if (closer != null) {
        frames.add((key: null, closer: closer));
      } else if (goClosers.containsValue(tok.text) && frames.isNotEmpty) {
        frames.removeLast();
      }
    }
    i++;
  }
  return scan;
}

(String, int)? _keyAt(List<GoToken> t, int i, GoPackage names) {
  if (i < t.length && t[i].kind == GoTok.string) return (t[i].text, i + 1);
  if (_isIdent(t, i, 'names') &&
      _isPunct(t, i + 1, '.') &&
      _isIdent(t, i + 2)) {
    final v = names.consts[t[i + 2].text];
    return v == null ? null : (v, i + 3);
  }
  return null;
}

List<_Member>? _pathExprs(
  List<GoToken> t,
  int i,
  int close,
  List<String> here,
  GoPackage names,
) {
  if (_isIdent(t, i, 'path') &&
      _isPunct(t, i + 1, '.') &&
      _isIdent(t, i + 2, 'Expressions') &&
      _isPunct(t, i + 3, '{')) {
    final inner = matchGoBracket(t, i + 3, unclosed: t.length - 1);
    var k = inner + 1;
    if (_isPunct(t, k, '.') &&
        _isPunct(t, k + 1, '.') &&
        _isPunct(t, k + 2, '.')) {
      k += 3;
    }
    if (_isPunct(t, k, ',')) k++;
    if (k != close) return null;
    return _pathExprs(t, i + 4, inner, here, names);
  }
  final out = <_Member>[];
  while (i < close) {
    if (!_isIdent(t, i, 'path') || !_isPunct(t, i + 1, '.')) return null;
    final List<String> path;
    final bool abs;
    if (_isIdent(t, i + 2, 'MatchRoot') && _isPunct(t, i + 3, '(')) {
      final key = _keyAt(t, i + 4, names);
      if (key == null || !_isPunct(t, key.$2, ')')) return null;
      path = [key.$1];
      abs = true;
      i = key.$2 + 1;
    } else if (_isIdent(t, i + 2, 'MatchRelative') &&
        _isPunct(t, i + 3, '(') &&
        _isPunct(t, i + 4, ')')) {
      path = [...here];
      abs = false;
      i += 5;
    } else {
      return null;
    }
    while (_isPunct(t, i, '.') &&
        _isIdent(t, i + 1) &&
        _isPunct(t, i + 2, '(')) {
      final step = t[i + 1].text;
      final end = matchGoBracket(t, i + 2, unclosed: t.length - 1);
      if (step == 'AtParent' && end == i + 3) {
        if (path.isEmpty) return null;
        path.removeLast();
      } else if (step == 'AtName') {
        final key = _keyAt(t, i + 3, names);
        if (key == null || key.$2 != end) return null;
        path.add(key.$1);
      } else if (step != 'AtListIndex' &&
          step != 'AtAnyListIndex' &&
          step != 'AtAnySetValue') {
        return null;
      }
      i = end + 1;
    }
    out.add((path: path, abs: abs));
    if (_isPunct(t, i, ',')) {
      i++;
    } else if (i != close) {
      return null;
    }
  }
  return out;
}

Map<String, ({String module, String version})> awsSdkTypesModules(
  Directory root,
) {
  final gomod = File(p.join(root.path, 'go.mod')).readAsStringSync();
  final versions = {
    for (final m in RegExp(
      r'^\s*(?:require\s+)?(github\.com/aws/aws-sdk-go-v2/service/[a-z0-9]+)\s+(v\S+)',
      multiLine: true,
    ).allMatches(gomod))
      m.group(1)!: m.group(2)!,
  };
  final out = <String, ({String module, String version})>{};
  for (final f in goFiles(Directory(p.join(root.path, 'internal')))) {
    for (final path in parseGoImports(f.readAsStringSync()).values) {
      final m = RegExp(
        r'^(github\.com/aws/aws-sdk-go-v2/service/[a-z0-9]+)/types$',
      ).firstMatch(path);
      final version = m == null ? null : versions[m.group(1)];
      if (version != null) {
        out[path] = (module: m!.group(1)!, version: version);
      }
    }
  }
  return out;
}

String sdkEnumsFile(String sdkDir, String typesImportPath) => p.join(
  sdkDir,
  typesImportPath.replaceFirst('github.com/aws/aws-sdk-go-v2/', ''),
  'enums.go',
);

Future<void> downloadAwsSdkEnums(
  Map<String, ({String module, String version})> modules,
  String sdkDir,
) async {
  final client = HttpClient();
  try {
    final pending = modules.entries.toList();
    Future<void> worker() async {
      while (pending.isNotEmpty) {
        final e = pending.removeLast();
        final sub = e.value.module.replaceFirst(
          'github.com/aws/aws-sdk-go-v2/',
          '',
        );
        final url = Uri.parse(
          'https://raw.githubusercontent.com/aws/aws-sdk-go-v2/'
          '$sub/${e.value.version}/$sub/types/enums.go',
        );
        final response = await getRetryingTransient(client, url);
        if (response.statusCode == 404) {
          await response.drain<void>();
          continue;
        }
        if (response.statusCode != 200) {
          throw HttpException('GET $url: HTTP ${response.statusCode}');
        }
        final out = File(sdkEnumsFile(sdkDir, e.key))
          ..parent.createSync(recursive: true);
        await response.pipe(out.openWrite());
      }
    }

    await Future.wait([for (var k = 0; k < 16; k++) worker()]);
  } finally {
    client.close();
  }
}

Iterable<File> goFiles(Directory dir) => dir
    .listSync(recursive: true)
    .whereType<File>()
    .where((f) => f.path.endsWith('.go') && !f.path.endsWith('_test.go'));

final class AwsHintsScan {
  AwsHintsScan(this.byType);

  final Map<String, AwsTypeHints> byType;
  final Map<String, AwsTypeHints> dataSourcesByType = {};
  final ByKind<Map<String, BlockLimits>> blockLimits = byKind((_) => {});

  Map<String, AwsTypeHints> of(WrapperOverrideKind kind) =>
      kind == WrapperOverrideKind.dataSource ? dataSourcesByType : byType;

  /// The relation validators that no static reading gives, each with its type
  /// and path.
  final unread = <String>[];
  final unsealed = <String>[];
  var validators = 0;
  var unresolved = 0;
  final unresolvedSites = <String>[];
  var groupValidators = 0;
  var unresolvedGroups = 0;
  var openSets = 0;
}

typedef AwsTypeHints = ({
  String sourcePath,
  List<GoEnumHint> hints,
  List<List<List<String>>> groups,
  List<List<List<String>>> atMostOne,
});

bool _noPath(String dataSource, List<String> path) => false;

/// A function that builds a schema can call itself for a nested level.
/// [inSchema] tells whether a data source has the path of such a call.
AwsHintsScan scanAwsProvider(
  Directory root, {
  required String sdkDir,
  bool Function(String dataSource, List<String> path) inSchema = _noPath,
}) {
  final module = readGoModule(root);
  final packages = <String, GoPackage>{};
  GoPackage load(Directory dir, String importPath) {
    final pkg = GoPackage();
    final files =
        dir
            .listSync()
            .whereType<File>()
            .where(
              (f) => f.path.endsWith('.go') && !f.path.endsWith('_test.go'),
            )
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      pkg.addFile(
        f.readAsStringSync(),
        file: p.relative(f.path, from: root.path),
      );
    }
    return packages[importPath] = pkg;
  }

  final names = load(Directory(p.join(root.path, 'names')), '$module/names');
  final sdk = Directory(sdkDir);
  if (sdk.existsSync()) {
    for (final f in goFiles(sdk)) {
      final rel = p.relative(p.dirname(f.path), from: sdkDir);
      final path = 'github.com/aws/aws-sdk-go-v2/${p.split(rel).join('/')}';
      (packages[path] ??= GoPackage()).addFile(
        f.readAsStringSync(),
        file: f.path,
      );
    }
  }
  final services =
      Directory(
          p.join(root.path, 'internal', 'service'),
        ).listSync().whereType<Directory>().toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  final servicePkgs = {
    for (final dir in services)
      dir: load(dir, '$module/internal/service/${p.basename(dir.path)}'),
  };
  final eval = _Evaluator(packages);
  final blockLimits = AwsBlockLimits(root, module);
  final result = AwsHintsScan({});

  for (final MapEntry(key: dir, value: pkg) in servicePkgs.entries) {
    final scans = <String, _FuncScan>{};
    _FuncScan scanOf(String key, _Env args) {
      final cacheKey = args.isEmpty
          ? key
          : '$key(${args.entries.map((e) => '${e.key}=${e.value.join(',')}').join(';')})';
      return scans[cacheKey] ??= () {
        final s = _scanFunc(pkg.funcs[key]!, pkg, names, eval, args);
        result.validators += s.hints.length + s.unreadSets.length;
        result.unresolved += s.unreadSets.length;
        result.groupValidators += s.groups.length + s.unreadGroups.length;
        result.unresolvedGroups += s.unreadGroups.length;
        result.openSets += s.openSets;
        return s;
      }();
    }

    ({
      List<_LocalHint> hints,
      List<_Unread> unreadSets,
      List<List<_Member>> groups,
      List<List<_Member>> atLeast,
      List<(_Member, _Member)> conflicts,
      List<_ChildSet> children,
      List<_Unread> unreadGroups,
    })
    expand(
      String key,
      Set<String> seen, {
      _Env args = const {},
      List<String> at = const [],
      bool Function(List<String> path)? recurse,
    }) {
      final repeated = !seen.add(key);
      if (!pkg.funcs.containsKey(key) ||
          repeated && !(recurse?.call(at) ?? false)) {
        return (
          hints: const [],
          unreadSets: const [],
          groups: const [],
          atLeast: const [],
          conflicts: const [],
          children: const [],
          unreadGroups: const [],
        );
      }
      final s = scanOf(key, args);
      final hints = [...s.hints];
      final unreadSets = [...s.unreadSets];
      final groups = [...s.groups];
      final atLeast = [...s.atLeast];
      final conflicts = [...s.conflicts];
      final children = [...s.children];
      final unreadGroups = [...s.unreadGroups];
      for (final c in s.calls) {
        final inner = expand(
          c.callee,
          {...seen},
          args: c.args,
          at: [...at, ...c.path],
          recurse: c.path.isEmpty ? null : recurse,
        );
        _Member under(_Member m) =>
            m.abs ? m : (path: [...c.path, ...m.path], abs: false);
        for (final h in inner.hints) {
          hints.add((path: [...c.path, ...h.path], values: h.values, ci: h.ci));
        }
        for (final g in inner.groups) {
          groups.add([for (final m in g) under(m)]);
        }
        for (final g in inner.atLeast) {
          atLeast.add([for (final m in g) under(m)]);
        }
        for (final (a, b) in inner.conflicts) {
          conflicts.add((under(a), under(b)));
        }
        for (final (:validator, :members) in inner.children) {
          children.add((
            validator: validator,
            members: [for (final m in members) under(m)],
          ));
        }
        _Unread unreadUnder(_Unread u) =>
            (path: [...c.path, ...u.path], validator: u.validator);
        unreadSets.addAll(inner.unreadSets.map(unreadUnder));
        unreadGroups.addAll(inner.unreadGroups.map(unreadUnder));
      }
      return (
        hints: hints,
        unreadSets: unreadSets,
        groups: groups,
        atLeast: atLeast,
        conflicts: conflicts,
        children: children,
        unreadGroups: unreadGroups,
      );
    }

    void addTypes(WrapperOverrideKind kind, String fn, List<String> types) {
      final ctor = pkg.funcs[fn];
      if (ctor == null) return;
      final roots = [fn];
      for (var k = 0; k + 2 < ctor.body.length; k++) {
        if (_isPunct(ctor.body, k, '&') &&
            _isIdent(ctor.body, k + 1) &&
            _isPunct(ctor.body, k + 2, '{') &&
            pkg.funcs.containsKey('${ctor.body[k + 1].text}.Schema')) {
          final struct = ctor.body[k + 1].text;
          roots.add('$struct.Schema');
          if (pkg.funcs.containsKey('$struct.ConfigValidators')) {
            roots.add('$struct.ConfigValidators');
          }
          break;
        }
      }
      final byPath = <String, GoEnumHint>{};
      final unreadSets = <String>{};
      final exact = <List<String>>[];
      final atLeast = <List<String>>[];
      final conflicts = <(String, String)>[];
      final unread = <String>{};
      final onlyChildren = <String>{};
      List<String> set(List<_Member> g) =>
          {for (final m in g) m.path.join('.')}.toList()..sort();
      for (final root in roots) {
        final found = expand(
          root,
          {},
          recurse: kind == WrapperOverrideKind.dataSource
              ? (path) => types.any((type) => inSchema(type, path))
              : null,
        );
        for (final h in found.hints) {
          if (h.path.isEmpty) continue;
          byPath.putIfAbsent(
            h.path.join('.'),
            () => GoEnumHint(
              path: h.path,
              values: h.values,
              caseInsensitive: h.ci,
            ),
          );
        }
        unreadSets.addAll(found.unreadSets.map((u) => u.path.join('.')));
        exact.addAll(found.groups.map(set));
        atLeast.addAll(found.atLeast.map(set));
        for (final (a, b) in found.conflicts) {
          conflicts.add((a.path.join('.'), b.path.join('.')));
        }
        for (final (:validator, :members) in found.children) {
          final group = set(members);
          if (validator == 'ExactlyOneOfChildren') {
            group.length == 1 ? onlyChildren.addAll(group) : exact.add(group);
          } else if (validator == 'AtLeastOneOfChildren') {
            atLeast.add(group);
          } else {
            conflicts.addAll(conflictPairs(group, anchored: false));
          }
        }
        unread.addAll([
          for (final u in found.unreadGroups)
            '${u.path.join('.')} ${u.validator}',
        ]);
      }
      final combined = exclusiveGroups(
        exactlyOne: exact,
        atLeastOne: atLeast,
        conflicts: conflicts,
      );
      List<List<List<String>>> split(List<List<String>> gs) => [
        for (final g in gs) ([...g]..sort()).map((m) => m.split('.')).toList(),
      ];
      final limits = pkg.frameworkFuncs.contains(fn)
          ? blockLimits.read(p.basename(dir.path), fn)
          : null;
      for (final path in onlyChildren) {
        final limit = limits?[path];
        if (limit == null) {
          unread.add('$path tfobjectvalidator.ExactlyOneOfChildren');
        } else {
          limits![path] = (
            required: true,
            single: limit.single,
            unread: limit.unread,
          );
        }
      }
      for (final type in types) {
        if (limits != null) result.blockLimits.of(kind)[type] = limits;
        final label = kind.label(type);
        result.unread.addAll([for (final u in unread) '$label $u']);
        result.of(kind)[type] = (
          sourcePath: ctor.file,
          hints: byPath.values.toList(),
          groups: split(combined.exactlyOne),
          atMostOne: split(combined.atMostOne),
        );
        result.unresolvedSites.addAll(unreadSets.map((path) => '$label $path'));
        for (final s in combined.unsealed) {
          result.unsealed.add('$label $s');
        }
      }
    }

    for (final kind in WrapperOverrideKind.values) {
      pkg.typeFuncs.of(kind).forEach((fn, types) => addTypes(kind, fn, types));
    }
  }
  return result;
}
