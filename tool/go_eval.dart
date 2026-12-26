import 'dart:io';

import 'package:path/path.dart' as p;

import 'extract_provider_hints.dart';
import 'provider_hints_aws.dart' show parseGoImports;

/// A value that the evaluator cannot know, with what made it unknown.
final class GoUnknown {
  const GoUnknown(this.reason);

  final String reason;
}

/// A struct literal. A Go struct is a value, so an assignment copies it.
final class GoStruct {
  GoStruct(this.type, this.fields);

  final String type;
  final Map<String, Object?> fields;
}

/// A call into a package whose code the evaluator does not run, such as
/// `listvalidator.SizeAtMost(1)`.
final class GoCall {
  const GoCall(this.name, this.args);

  final String name;
  final List<Object?> args;
}

final class _Closure {
  const _Closure(this.decl, [this.env, this.receiver]);

  final _Func decl;
  final _Env? env;
  final Object? receiver;
}

final class _Receiver {
  const _Receiver(this.type);

  final String type;
}

final class _Func {
  const _Func({
    required this.file,
    required this.params,
    required this.variadic,
    required this.body,
    required this.end,
    this.receiver,
  });

  final _File file;
  final List<String> params;
  final bool variadic;
  final String? receiver;
  final int body;
  final int end;
}

final class _File {
  const _File(this.package, this.tokens, this.imports);

  final GoSourcePackage package;
  final List<GoToken> tokens;
  final Map<String, String> imports;
}

final class _Env {
  _Env(this.file, [this.parent]);

  final _File file;
  final _Env? parent;
  final Map<String, Object?> vars = {};

  _Env? scopeOf(String name) =>
      vars.containsKey(name) ? this : parent?.scopeOf(name);
}

final class GoSourcePackage {
  GoSourcePackage._(Directory dir) {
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
      final src = f.readAsStringSync();
      _index(_File(this, tokenizeGo(src, full: true), parseGoImports(src)));
    }
  }

  final Map<String, _Func> _funcs = {};
  final Map<String, ({_File file, int at})> _values = {};
  final Map<String, List<String>> _embedded = {};
  final Map<String, Object?> _evaluated = {};

  /// The method [name] of [type], also one that an embedded struct declares.
  _Func? _method(String type, String name) {
    if (_funcs['$type.$name'] case final own?) return own;
    for (final inner in _embedded[type] ?? const <String>[]) {
      if (_method(inner, name) case final found?) return found;
    }
    return null;
  }

  void _index(_File file) {
    final t = file.tokens;
    var i = 0;
    while (i < t.length) {
      if (_is(t, i, 'func')) {
        i = _indexFunc(file, i + 1);
      } else if (_is(t, i, 'type') &&
          _is(t, i + 2, 'struct') &&
          _is(t, i + 3, '{')) {
        final close = _match(t, i + 3);
        _embedded[t[i + 1].text] = [
          for (var k = i + 4; k < close; k = _nextStatement(t, k, close))
            if (_is(t, k + 1, ';')) t[k].text,
        ];
        i = close + 1;
      } else if (_is(t, i, 'var') || _is(t, i, 'const')) {
        if (_is(t, i + 1, '(')) {
          final close = _match(t, i + 1);
          for (var k = i + 2; k < close; k = _nextStatement(t, k, close)) {
            _indexValue(file, k, close);
          }
          i = close + 1;
        } else {
          _indexValue(file, i + 1, t.length);
          i = _nextStatement(t, i + 1, t.length);
        }
      } else {
        i = goClosers.containsKey(t[i].text) && t[i].kind == GoTok.punct
            ? _match(t, i) + 1
            : i + 1;
      }
    }
  }

  void _indexValue(_File file, int i, int end) {
    final t = file.tokens;
    if (t[i].kind != GoTok.ident) return;
    final eq = _is(t, i + 1, '=')
        ? i + 1
        : _is(t, i + 1, ',')
        ? -1
        : _typeEnd(t, i + 1);
    if (eq > 0 && eq < end && _is(t, eq, '=')) {
      _values[t[i].text] = (file: file, at: eq + 1);
    }
  }

  int _indexFunc(_File file, int i) {
    final t = file.tokens;
    String? receiver;
    String? receiverType;
    if (_is(t, i, '(')) {
      final close = _match(t, i);
      final names = [
        for (var k = i + 1; k < close; k++)
          if (t[k].kind == GoTok.ident) t[k].text,
      ];
      receiverType = names.length > 1 ? names[1] : names.first;
      receiver = names.length > 1 ? names.first : null;
      i = close + 1;
    }
    final name = t[i].text;
    var open = i + 1;
    if (_is(t, open, '[')) open = _match(t, open) + 1;
    final func = _signature(file, open, receiver: receiver);
    if (func == null) return open;
    _funcs[receiverType == null ? name : '$receiverType.$name'] = func;
    return func.end + 1;
  }
}

/// Reads the parameters at [open] and the body that follows the results.
_Func? _signature(_File file, int open, {String? receiver}) {
  final t = file.tokens;
  if (!_is(t, open, '(')) return null;
  final close = _match(t, open);
  final params = <String>[];
  var variadic = false;
  for (var k = open + 1; k < close; k++) {
    if (t[k].kind == GoTok.ident) params.add(t[k].text);
    while (k < close && !_is(t, k, ',')) {
      if (_is(t, k, '.') && _is(t, k + 1, '.')) variadic = true;
      k = goClosers.containsKey(t[k].text) ? _match(t, k) + 1 : k + 1;
    }
  }
  var body = close + 1;
  if (_is(t, body, '(')) {
    body = _match(t, body) + 1;
  } else if (!_is(t, body, '{')) {
    body = _typeEnd(t, body);
  }
  if (!_is(t, body, '{')) return null;
  return _Func(
    file: file,
    params: params,
    variadic: variadic,
    receiver: receiver,
    body: body + 1,
    end: _match(t, body),
  );
}

bool _is(List<GoToken> t, int i, String text) =>
    i >= 0 && i < t.length && t[i].kind != GoTok.string && t[i].text == text;

int _match(List<GoToken> t, int open) {
  var depth = 0;
  for (var k = open; k < t.length; k++) {
    if (t[k].kind != GoTok.punct) continue;
    if (goClosers.containsKey(t[k].text)) depth++;
    if (goClosers.containsValue(t[k].text) && --depth == 0) return k;
  }
  throw const FormatException('unclosed bracket');
}

int _nextStatement(List<GoToken> t, int i, int end) {
  while (i < end && !_is(t, i, ';')) {
    i = t[i].kind == GoTok.punct && goClosers.containsKey(t[i].text)
        ? _match(t, i) + 1
        : i + 1;
  }
  return i + 1;
}

/// The end of the comma-separated element that starts at [i].
int _elementEnd(List<GoToken> t, int i, int close) {
  while (i < close && !_is(t, i, ',')) {
    i = t[i].kind == GoTok.punct && goClosers.containsKey(t[i].text)
        ? _match(t, i) + 1
        : i + 1;
  }
  return i;
}

/// The end of the type that starts at [i], or -1.
int _typeEnd(List<GoToken> t, int i) {
  while (_is(t, i, '*')) {
    i++;
  }
  if (_is(t, i, '[')) return _typeEnd(t, _match(t, i) + 1);
  if (_is(t, i, 'map') && _is(t, i + 1, '[')) {
    return _typeEnd(t, _match(t, i + 1) + 1);
  }
  if (_is(t, i, 'func') && _is(t, i + 1, '(')) {
    final after = _match(t, i + 1) + 1;
    if (_is(t, after, '(')) return _match(t, after) + 1;
    final result = _typeEnd(t, after);
    return result < 0 ? after : result;
  }
  if ((_is(t, i, 'struct') || _is(t, i, 'interface')) && _is(t, i + 1, '{')) {
    return _match(t, i + 1) + 1;
  }
  if (i >= t.length || t[i].kind != GoTok.ident) return -1;
  i++;
  if (_is(t, i, '.') && i + 1 < t.length && t[i + 1].kind == GoTok.ident) {
    i += 2;
  }
  if (_is(t, i, '[') && !_is(t, i + 1, ']')) i = _match(t, i) + 1;
  return i;
}

final class _Stop implements Exception {
  const _Stop(this.reason);

  final String reason;
}

final class _Return {
  const _Return(this.value);

  final Object? value;
}

/// Runs the Go that builds a plugin-framework schema: literals, helper
/// functions with their arguments, local variables, `if`, `range`, `append`
/// and `maps.Copy`. What it cannot run becomes a [GoUnknown], never a guess.
final class GoEval {
  GoEval(
    this.root,
    this.module, {
    required this.packages,
    this.skipFields = const {},
  });

  final Directory root;
  final String module;

  /// The path prefixes of the packages in [module] whose code runs. A call
  /// into any other package stays a [GoCall].
  final Set<String> packages;

  /// The struct fields whose value nobody reads.
  final Set<String> skipFields;

  final _loaded = <String, GoSourcePackage?>{};
  var _depth = 0;

  GoSourcePackage? package(String importPath) =>
      _loaded.putIfAbsent(importPath, () {
        if (!packages.any((p) => importPath.startsWith('$module/$p'))) {
          return null;
        }
        final dir = Directory(
          p.join(root.path, importPath.substring(module.length + 1)),
        );
        return dir.existsSync() ? GoSourcePackage._(dir) : null;
      });

  /// What the function [name] of [pkg] returns when it gets no argument that
  /// is known.
  Object? call(GoSourcePackage pkg, String name) {
    final f = pkg._funcs[name];
    return f == null ? GoUnknown('no function $name') : _call(_Closure(f), []);
  }

  /// What the `Schema` method of [type] stores in its response.
  Object? schemaOf(GoSourcePackage pkg, String type) {
    final method = pkg._method(type, 'Schema');
    if (method == null) return GoUnknown('$type has no Schema method');
    final response = GoStruct('SchemaResponse', {});
    final result = _call(_Closure(method, null, _Receiver(type)), [
      const GoUnknown('ctx'),
      const GoUnknown('request'),
      response,
    ]);
    if (result is GoUnknown && result.reason != _noResult) return result;
    return response.fields['Schema'] ??
        GoUnknown('$type.Schema sets no Schema');
  }

  static const _noResult = 'no result';

  Object? _call(_Closure f, List<Object?> args) {
    if (_depth > 64) return const GoUnknown('a call that never ends');
    final decl = f.decl;
    final env = _Env(decl.file, f.env);
    if (decl.receiver case final name?) env.vars[name] = f.receiver;
    for (final (k, name) in decl.params.indexed) {
      env.vars[name] = decl.variadic && k == decl.params.length - 1
          ? args.skip(k).toList()
          : k < args.length
          ? args[k]
          : GoUnknown('the argument $name');
    }
    _depth++;
    try {
      final result = _block(env, decl.body, decl.end);
      return result == null ? const GoUnknown(_noResult) : result.value;
    } on _Stop catch (e) {
      return GoUnknown(e.reason);
    } finally {
      _depth--;
    }
  }

  _Return? _block(_Env env, int start, int end) {
    final t = env.file.tokens;
    var i = start;
    while (i < end) {
      if (_is(t, i, ';')) {
        i++;
        continue;
      }
      if (_is(t, i, 'return')) {
        final stop = _nextStatement(t, i, end) - 1;
        if (stop <= i + 1) return const _Return(GoUnknown(_noResult));
        return _Return(_expr(env, i + 1).$1);
      }
      if (_is(t, i, 'if')) {
        final (result, next) = _if(env, i, end);
        if (result != null) return result;
        i = next;
        continue;
      }
      if (_is(t, i, 'for')) {
        final (result, next) = _range(env, i);
        if (result != null) return result;
        i = next;
        continue;
      }
      if (_is(t, i, 'var') || _is(t, i, 'const')) {
        if (_is(t, i + 1, '(')) {
          final close = _match(t, i + 1);
          for (var k = i + 2; k < close; k = _nextStatement(t, k, close)) {
            _declare(env, k);
          }
        } else {
          _declare(env, i + 1);
        }
        i = _nextStatement(t, i, end);
        continue;
      }
      _simple(env, i, _nextStatement(t, i, end) - 1);
      i = _nextStatement(t, i, end);
    }
    return null;
  }

  void _declare(_Env env, int name) {
    final t = env.file.tokens;
    final eq = _is(t, name + 1, '=') ? name + 1 : _typeEnd(t, name + 1);
    env.vars[t[name].text] = _is(t, eq, '=')
        ? _copied(_expr(env, eq + 1).$1)
        : null;
  }

  int _bodyOpen(List<GoToken> t, int i) {
    while (!_is(t, i, '{')) {
      if (i >= t.length) throw const _Stop('a statement without a body');
      i = _is(t, i, '(') || _is(t, i, '[') ? _match(t, i) + 1 : i + 1;
    }
    return i;
  }

  (_Return?, int) _if(_Env outer, int i, int end) {
    final t = outer.file.tokens;
    final env = _Env(outer.file, outer);
    final open = _bodyOpen(t, i + 1);
    var cond = i + 1;
    final semicolon = _nextStatement(t, cond, open) - 1;
    if (semicolon < open) {
      _simple(env, cond, semicolon);
      cond = semicolon + 1;
    }
    final (value, _) = _expr(env, cond, literals: false);
    if (value is! bool) {
      throw _Stop(
        'an if on ${value is GoUnknown ? value.reason : 'a value that is no bool'}',
      );
    }
    final close = _match(t, open);
    _Return? result;
    if (value) result = _block(_Env(env.file, env), open + 1, close);
    var next = close + 1;
    if (_is(t, next, 'else')) {
      if (_is(t, next + 1, 'if')) {
        if (value) {
          while (_is(t, next, 'else')) {
            next = _match(t, _bodyOpen(t, next)) + 1;
          }
        } else {
          return _if(env, next + 1, end);
        }
      } else {
        final elseClose = _match(t, next + 1);
        if (!value) result = _block(_Env(env.file, env), next + 2, elseClose);
        next = elseClose + 1;
      }
    }
    return (result, next);
  }

  (_Return?, int) _range(_Env outer, int i) {
    final t = outer.file.tokens;
    final open = _bodyOpen(t, i + 1);
    final close = _match(t, open);
    final names = <String>[];
    var k = i + 1;
    while (k < open && !_is(t, k, 'range')) {
      if (t[k].kind == GoTok.ident) names.add(t[k].text);
      k++;
    }
    if (k == open) throw const _Stop('a for without range');
    final (items, _) = _expr(outer, k + 1, literals: false);
    final entries = switch (items) {
      final List<Object?> l => l.asMap().entries,
      final Map<Object?, Object?> m => m.entries,
      _ => throw const _Stop('a range over an unknown value'),
    };
    for (final MapEntry(:key, :value) in entries.toList()) {
      final env = _Env(outer.file, outer);
      if (names.isNotEmpty) env.vars[names[0]] = key;
      if (names.length > 1) env.vars[names[1]] = value;
      final result = _block(env, open + 1, close);
      if (result != null) return (result, close + 1);
    }
    return (null, close + 1);
  }

  /// An assignment or a call.
  void _simple(_Env env, int start, int end) {
    final t = env.file.tokens;
    var eq = -1;
    for (var k = start; k < end; k++) {
      if (t[k].kind != GoTok.punct) continue;
      if (goClosers.containsKey(t[k].text)) {
        k = _match(t, k);
      } else if (t[k].text == '=') {
        eq = k;
        break;
      }
    }
    if (eq < 0) {
      if (_expr(env, start).$2 != end) {
        throw _Stop('the statement ${t[start].text}');
      }
      return;
    }
    final define = _is(t, eq - 1, ':');
    final targets = <(int, int)>[];
    final left = define ? eq - 1 : eq;
    for (var k = start; k < left;) {
      final stop = _elementEnd(t, k, left);
      targets.add((k, stop));
      k = stop + 1;
    }
    final values = <Object?>[];
    for (var k = eq + 1; k < end;) {
      final (value, next) = _expr(env, k);
      values.add(value);
      if (next < end && !_is(t, next, ',')) {
        throw _Stop('the value of ${t[start].text}');
      }
      k = next + 1;
    }
    for (final (n, (from, to)) in targets.indexed) {
      final value = values.length == targets.length
          ? _copied(values[n])
          : const GoUnknown('one of several results');
      if (to == from + 1) {
        final name = t[from].text;
        if (name == '_') continue;
        (define ? env : env.scopeOf(name) ?? env).vars[name] = value;
      } else {
        _assignInto(env, from, to, value);
      }
    }
  }

  void _assignInto(_Env env, int from, int to, Object? value) {
    final t = env.file.tokens;
    if (_is(t, to - 1, ']')) {
      var open = from;
      while (_match(t, open = t.indexWhere((x) => x.text == '[', open)) !=
          to - 1) {
        open++;
      }
      final (owner, _) = _expr(env, from, end: open);
      final (key, _) = _expr(env, open + 1);
      switch (owner) {
        case final Map<Object?, Object?> m:
          m[key] = value;
        case final List<Object?> l when key is int && key < l.length:
          l[key] = value;
        case GoUnknown():
          return;
        default:
          throw _Stop('an assignment into ${t[from].text}');
      }
      return;
    }
    final (owner, _) = _expr(env, from, end: to - 2);
    switch (owner) {
      case final GoStruct s:
        s.fields[t[to - 1].text] = value;
      case GoUnknown() || GoCall() || _Receiver():
        return;
      default:
        throw _Stop('an assignment into ${t[from].text}');
    }
  }

  Object? _copied(Object? v) => switch (v) {
    GoStruct(:final type, :final fields) => GoStruct(type, {
      for (final MapEntry(:key, :value) in fields.entries) key: _copied(value),
    }),
    final List<Object?> l => [...l],
    _ => v,
  };

  /// Evaluates the expression at [i]; [end] cuts it short, and [literals] is
  /// false where a `{` opens a body.
  (Object?, int) _expr(_Env env, int i, {int? end, bool literals = true}) {
    final t = env.file.tokens;
    final stop = end ?? t.length;
    var (value, k) = _unary(env, i, stop, literals);
    while (k < stop) {
      final op =
          _binary[t[k].text + (k + 1 < stop ? t[k + 1].text : '')] ??
          _binary[t[k].text];
      if (t[k].kind != GoTok.punct || op == null) break;
      final (right, next) = _unary(env, k + op.length, stop, literals);
      value = _operate(op, value, right);
      k = next;
    }
    return (value, k);
  }

  static const _binary = {
    '==': '==',
    '!=': '!=',
    '&&': '&&',
    '||': '||',
    '<=': '<=',
    '>=': '>=',
    '<': '<',
    '>': '>',
    '+': '+',
    '-': '-',
    '*': '*',
    '/': '/',
    '|': '|',
  };

  Object? _operate(String op, Object? a, Object? b) {
    if (op == '&&' && (a == false || b == false)) return false;
    if (op == '||' && (a == true || b == true)) return true;
    if (a is GoUnknown) return a;
    if (b is GoUnknown) return b;
    return switch ((op, a, b)) {
      ('&&', final bool x, final bool y) => x && y,
      ('||', final bool x, final bool y) => x || y,
      ('==', _, null) => a == null,
      ('!=', _, null) => a != null,
      ('==', String() || num() || bool(), String() || num() || bool()) =>
        a == b,
      ('!=', String() || num() || bool(), String() || num() || bool()) =>
        a != b,
      ('+', final String x, final String y) => x + y,
      ('+', final num x, final num y) => x + y,
      ('-', final num x, final num y) => x - y,
      ('*', final num x, final num y) => x * y,
      ('<', final num x, final num y) => x < y,
      ('>', final num x, final num y) => x > y,
      ('<=', final num x, final num y) => x <= y,
      ('>=', final num x, final num y) => x >= y,
      _ => GoUnknown('the operator $op'),
    };
  }

  (Object?, int) _unary(_Env env, int i, int end, bool literals) {
    final t = env.file.tokens;
    if (i >= end) throw const _Stop('an expression that ends early');
    if (_is(t, i, '!')) {
      final (value, next) = _unary(env, i + 1, end, literals);
      return (value is bool ? !value : value, next);
    }
    if (_is(t, i, '-')) {
      final (value, next) = _unary(env, i + 1, end, literals);
      return (value is num ? -value : value, next);
    }
    if (_is(t, i, '&') || _is(t, i, '*')) {
      return _unary(env, i + 1, end, literals);
    }
    var (value, k) = _primary(env, i, end, literals);
    while (k < end) {
      if (_is(t, k, '.') && _is(t, k + 1, '(')) {
        k = _match(t, k + 1) + 1;
      } else if (_is(t, k, '.') &&
          k + 1 < end &&
          t[k + 1].kind == GoTok.ident) {
        value = _member(value, t[k + 1].text);
        k += 2;
      } else if (_is(t, k, '[')) {
        final close = _match(t, k);
        value = value is _Closure || value is GoCall
            ? value
            : _at(value, _expr(env, k + 1, end: close).$1);
        k = close + 1;
      } else if (_is(t, k, '(')) {
        final close = _match(t, k);
        value = _apply(value, _args(env, k + 1, close));
        k = close + 1;
      } else {
        break;
      }
    }
    return (value, k);
  }

  Object? _at(Object? value, Object? key) => switch (value) {
    final Map<Object?, Object?> m => m[key],
    final List<Object?> l when key is int && key < l.length => l[key],
    GoUnknown() => value,
    _ => const GoUnknown('an index'),
  };

  Object? _member(Object? value, String name) => switch (value) {
    GoStruct(:final fields) => fields[name],
    _Receiver(:final type) => GoUnknown('$type.$name'),
    GoCall(name: final callee) => GoCall('$callee.$name', const []),
    GoUnknown() => value,
    _ => GoUnknown('.$name'),
  };

  List<Object?> _args(_Env env, int from, int close) {
    final t = env.file.tokens;
    final out = <Object?>[];
    for (var k = from; k < close;) {
      if (_typeArgument(t, k, close)) {
        out.add(const GoUnknown('a type'));
        k = _elementEnd(t, k, close) + 1;
        continue;
      }
      final (value, next) = _expr(env, k, end: close);
      k = next;
      if (_is(t, k, '.') && _is(t, k + 1, '.') && _is(t, k + 2, '.')) {
        k += 3;
        if (value is List<Object?>) {
          out.addAll(value);
        } else {
          out.add(value is GoUnknown ? value : const GoUnknown('a spread'));
        }
      } else {
        out.add(value);
      }
      if (k < close && !_is(t, k, ',')) throw const _Stop('an argument');
      k++;
    }
    return out;
  }

  /// The first argument of `make` and `new` is a type.
  bool _typeArgument(List<GoToken> t, int k, int close) =>
      _is(t, k - 1, '(') && (_is(t, k - 2, 'make') || _is(t, k - 2, 'new'));

  Object? _apply(Object? callee, List<Object?> args) {
    if (callee is _Closure) return _call(callee, args);
    if (callee is! GoCall) {
      return callee is GoUnknown ? callee : const GoUnknown('a call');
    }
    final name = callee.name;
    return switch ((name, args)) {
      ('append' || 'slices.Concat', _) => _concat(name, args),
      ('len', [final List<Object?> l]) => l.length,
      ('len', [final Map<Object?, Object?> m]) => m.length,
      ('make', [_, final int n]) => List<Object?>.filled(n, null),
      ('make', [_, final int _, _]) => <Object?>[],
      ('make', [_]) => <Object?, Object?>{},
      ('delete', [final Map<Object?, Object?> m, final key]) => m..remove(key),
      ('maps.Clone', [final Map<Object?, Object?> m]) => {...m},
      ('maps.Copy', [final to, final from]) => _copyInto(to, from),
      (_, [final _Closure f]) when name.contains('.OnceValue') => f,
      (_, [final value]) when _pointer.hasMatch(name) => value,
      _ => GoCall(name, args),
    };
  }

  static final _pointer = RegExp(
    r'^(aws\.(Bool|String|Int|Int32|Int64|Float64)|string|int|int32|int64)$',
  );

  Object? _concat(String name, List<Object?> args) {
    if (name == 'append' && args.isNotEmpty) {
      final base = args.first ?? const <Object?>[];
      return base is List<Object?> ? [...base, ...args.skip(1)] : base;
    }
    return [
      for (final a in args)
        if (a is List<Object?>) ...a else a,
    ];
  }

  Object? _copyInto(Object? to, Object? from) {
    if (to is GoUnknown) return to;
    if (to is! Map<Object?, Object?> || from is! Map<Object?, Object?>) {
      throw const _Stop('a maps.Copy of an unknown map');
    }
    to.addAll(from);
    return to;
  }

  (Object?, int) _primary(_Env env, int i, int end, bool literals) {
    final t = env.file.tokens;
    final tok = t[i];
    if (tok.kind == GoTok.string) return (tok.text, i + 1);
    if (tok.kind == GoTok.number) {
      return (num.tryParse(tok.text) ?? const GoUnknown('a number'), i + 1);
    }
    if (_is(t, i, '(')) {
      final close = _match(t, i);
      return (_expr(env, i + 1, end: close).$1, close + 1);
    }
    if (_is(t, i, 'func')) {
      final f = _signature(env.file, i + 1);
      if (f == null) throw const _Stop('a func literal');
      return (_Closure(f, env), f.end + 1);
    }
    if (_is(t, i, '[') || _is(t, i, 'map') && _is(t, i + 1, '[')) {
      final open = _typeEnd(t, i);
      if (_is(t, open, '(')) {
        final close = _match(t, open);
        return (_expr(env, open + 1, end: close).$1, close + 1);
      }
      if (!_is(t, open, '{')) throw const _Stop('a type');
      return _is(t, i, 'map') ? _map(env, open) : _list(env, open);
    }
    if (tok.kind != GoTok.ident) throw _Stop('the token ${tok.text}');
    if (literals) {
      final open = _typeEnd(t, i);
      if (_is(t, open, '{') && open < end) {
        return _struct(
          env,
          open,
          [for (var k = i; k < open && !_is(t, k, '['); k++) t[k].text].join(),
        );
      }
    }
    final name = tok.text;
    switch (name) {
      case 'true':
        return (true, i + 1);
      case 'false':
        return (false, i + 1);
      case 'nil':
        return (null, i + 1);
    }
    if (env.scopeOf(name) case final scope?) {
      final value = scope.vars[name];
      if (value is _Receiver && _is(t, i + 1, '.')) {
        final method = env.file.package._method(value.type, t[i + 2].text);
        if (method != null) return (_Closure(method, null, value), i + 3);
      }
      return (value, i + 1);
    }
    if (env.file.imports[name] case final path? when _is(t, i + 1, '.')) {
      final member = t[i + 2].text;
      final from = package(path);
      final alias = path.split('/').last;
      return (
        from == null
            ? GoCall('$alias.$member', const [])
            : _named(from, member) ?? GoCall('$alias.$member', const []),
        i + 3,
      );
    }
    return (_named(env.file.package, name) ?? GoCall(name, const []), i + 1);
  }

  Object? _named(GoSourcePackage pkg, String name) {
    if (pkg._funcs[name] case final f?) return _Closure(f);
    final decl = pkg._values[name];
    if (decl == null) return null;
    return pkg._evaluated.putIfAbsent(name, () {
      try {
        return _expr(_Env(decl.file), decl.at).$1;
      } on _Stop catch (e) {
        return GoUnknown(e.reason);
      }
    });
  }

  (Object?, int) _list(_Env env, int open) {
    final t = env.file.tokens;
    final close = _match(t, open);
    final out = <Object?>[];
    for (var k = open + 1; k < close;) {
      if (_is(t, k, ';')) {
        k++;
        continue;
      }
      final (value, next) = _element(env, k);
      out.add(value);
      k = next;
      if (_is(t, k, ',')) k++;
    }
    return (out, close + 1);
  }

  (Object?, int) _element(_Env env, int k) =>
      _is(env.file.tokens, k, '{') ? _struct(env, k, '') : _expr(env, k);

  (Object?, int) _map(_Env env, int open) {
    final t = env.file.tokens;
    final close = _match(t, open);
    final out = <Object?, Object?>{};
    for (var k = open + 1; k < close;) {
      if (_is(t, k, ';')) {
        k++;
        continue;
      }
      final (key, colon) = _expr(env, k);
      if (!_is(t, colon, ':')) throw const _Stop('a map key');
      final (value, next) = _element(env, colon + 1);
      out[key] = value;
      k = next;
      if (_is(t, k, ',')) k++;
    }
    return (out, close + 1);
  }

  (Object?, int) _struct(_Env env, int open, String type) {
    final t = env.file.tokens;
    final close = _match(t, open);
    final fields = <String, Object?>{};
    for (var k = open + 1; k < close;) {
      if (_is(t, k, ';')) {
        k++;
        continue;
      }
      if (!_is(t, k + 1, ':')) {
        k = _elementEnd(t, k, close) + 1;
        continue;
      }
      final name = t[k].text;
      if (skipFields.contains(name)) {
        fields[name] = GoUnknown('the field $name');
        k = _elementEnd(t, k + 2, close) + 1;
        continue;
      }
      final (value, next) = _element(env, k + 2);
      fields[name] = _copied(value);
      k = next;
      if (_is(t, k, ',')) k++;
    }
    return (GoStruct(type, fields), close + 1);
  }
}
