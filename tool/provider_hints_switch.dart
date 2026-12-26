import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';

import 'extract_provider_hints.dart';
import 'provider_hints_aws.dart';

typedef SwitchValueSets = ({
  List<GoEnumHint> hints,
  List<String> unresolvedSites,
});

/// The value sets that a resource's `Create`, or a function of its package
/// that `Create` calls, enforces with a `switch` whose `default:` is an error.
/// No validator in the resource's schema shows such a set.
///
/// A set that is not certain (a case that is not a string, or two switches
/// that disagree) is an unresolved site, never a partial hint.
SwitchValueSets scanCreateSwitches(File resourceGo) {
  final (:package, :sources) = _packageOf(resourceGo);
  final sets = <String, List<String>>{};
  final unresolved = <String>{};
  for (final MapEntry(key: name, value: create) in package.funcs.entries) {
    if (!name.endsWith('.Create') ||
        create.file != p.basename(resourceGo.path)) {
      continue;
    }
    final model = _model(create.body, 'Plan');
    if (model == null) continue;
    final fields = _stringAttributes(sources, model);
    for (final f in _reachable(package, create)) {
      for (final s in _rejectingSwitches(f, model, package.consts)) {
        final attribute = fields[s.field];
        if (attribute == null) continue;
        final values = s.values;
        final seen = sets[attribute];
        if (values == null || seen != null && !_sameMembers(seen, values)) {
          unresolved.add(attribute);
        } else {
          sets[attribute] ??= values;
        }
      }
    }
  }
  return (
    hints: [
      for (final MapEntry(:key, :value) in sets.entries)
        if (!unresolved.contains(key))
          GoEnumHint(path: [key], values: value, caseInsensitive: false),
    ],
    unresolvedSites: unresolved.toList()..sort(),
  );
}

bool _sameMembers(List<String> a, List<String> b) =>
    a.length == b.length && a.toSet().containsAll(b);

({GoPackage package, String sources}) _packageOf(File go) {
  final package = GoPackage();
  final sources = StringBuffer();
  final files = go.parent.listSync().whereType<File>().where(
    (f) => f.path.endsWith('.go') && !f.path.endsWith('_test.go'),
  );
  for (final f in files.toList()..sort((a, b) => a.path.compareTo(b.path))) {
    final src = f.readAsStringSync();
    package.addFile(src, file: p.basename(f.path));
    sources.writeln(src);
  }
  return (package: package, sources: '$sources');
}

/// The inputs of which `Create`, or `Read` of a data source, sends one and
/// ignores the other:
///
/// ```go
/// if !data.AccountID.IsNull() {
///   params.AccountID = cloudflare.F(data.AccountID.ValueString())
/// } else {
///   params.ZoneID = cloudflare.F(data.ZoneID.ValueString())
/// }
/// ```
///
/// The API rejects a request with neither, so exactly one is set. No validator
/// in a resource's schema shows such a pair.
List<List<List<String>>> scanScopeBranches(File go, WrapperOverrideKind kind) {
  final (:package, :sources) = _packageOf(go);
  final (method, source) = switch (kind) {
    WrapperOverrideKind.resource => ('.Create', 'Plan'),
    WrapperOverrideKind.dataSource => ('.Read', 'Config'),
  };
  final out = <String, List<List<String>>>{};
  for (final MapEntry(key: name, value: f) in package.funcs.entries) {
    if (!name.endsWith(method) || f.file != p.basename(go.path)) continue;
    final model = _model(f.body, source);
    if (model == null) continue;
    final fields = _stringAttributes(sources, model);
    final bodies = [
      f.body,
      for (final MapEntry(:key, :value) in package.funcs.entries)
        if (key.startsWith('$model.')) value.body,
    ];
    for (final body in bodies) {
      for (final (a, b) in _branches(body)) {
        final (first, second) = (fields[a], fields[b]);
        if (first == null || second == null) {
          throw FormatException(
            '${go.path}: $model.$a and $model.$b are not string attributes',
          );
        }
        out['$first,$second'] = [
          [first],
          [second],
        ];
      }
    }
  }
  return out.values.toList();
}

Iterable<(String, String)> _branches(List<GoToken> t) sync* {
  for (var i = 0; i < t.length; i++) {
    if (!_at(t, i, const ['if', '!']) ||
        !_at(t, i + 3, const ['.']) ||
        !_at(t, i + 5, const ['.', 'IsNull', '(', ')', '{'])) {
      continue;
    }
    final (variable, field) = (t[i + 2].text, t[i + 4].text);
    final open = i + 9;
    final close = _closing(t, open);
    if (!_at(t, close + 1, const ['else', '{'])) continue;
    final sent = _sentFrom(t.sublist(open + 1, close), variable);
    final other = _sentFrom(
      t.sublist(close + 3, _closing(t, close + 2)),
      variable,
    );
    if (sent == field && other != null) yield (field, other);
  }
}

/// The field `F` of a body that is only `<x>.F = ...(<variable>.F...)`.
String? _sentFrom(List<GoToken> t, String variable) {
  if (t.length < 7 || !_at(t, 1, const ['.']) || !_at(t, 3, const ['='])) {
    return null;
  }
  final field = t[2].text;
  final reads = _indexOf(t, [variable, '.', field], from: 4);
  final more = _indexOf(t, const ['='], from: 4);
  return reads >= 0 && more < 0 ? field : null;
}

int _closing(List<GoToken> t, int open) {
  var depth = 0;
  for (var i = open; i < t.length; i++) {
    depth += _nesting(t[i]);
    if (depth == 0) return i;
  }
  return t.length;
}

/// The struct that `req.<source>.Get(ctx, &data)` fills.
String? _model(List<GoToken> body, String source) {
  final at = _indexOf(body, [source, '.', 'Get', '(', 'ctx', ',', '&']);
  if (at < 0 || at + 7 >= body.length) return null;
  return _typeOf(body, body[at + 7].text, after: 'var');
}

String? _typeOf(List<GoToken> t, String variable, {String? after}) {
  for (var i = after == null ? 0 : 1; i + 1 < t.length; i++) {
    if (t[i].kind != GoTok.ident || t[i].text != variable) continue;
    if (after != null && t[i - 1].text != after) continue;
    final type = t[i + 1].text == '*' && i + 2 < t.length ? t[i + 2] : t[i + 1];
    if (type.kind == GoTok.ident) return type.text;
  }
  return null;
}

Map<String, String> _stringAttributes(String src, String struct) {
  final body = RegExp(
    '^type ${RegExp.escape(struct)} struct \\{\$([\\s\\S]*?)^\\}',
    multiLine: true,
  ).firstMatch(src)?.group(1);
  return {
    for (final m in RegExp(
      r'^\s+(\w+)\s+types\.String\s+`[^`]*\btfsdk:"(\w+)',
      multiLine: true,
    ).allMatches(body ?? ''))
      m.group(1)!: m.group(2)!,
  };
}

Iterable<GoFunc> _reachable(GoPackage package, GoFunc from) {
  final byName = <String, List<GoFunc>>{};
  for (final MapEntry(:key, :value) in package.funcs.entries) {
    (byName[key.split('.').last] ??= []).add(value);
  }
  final out = {from};
  final queue = [from];
  while (queue.isNotEmpty) {
    final body = queue.removeAt(0).body;
    for (var i = 0; i + 1 < body.length; i++) {
      if (body[i].kind != GoTok.ident || !_at(body, i + 1, const ['('])) {
        continue;
      }
      for (final f in byName[body[i].text] ?? const <GoFunc>[]) {
        if (out.add(f)) queue.add(f);
      }
    }
  }
  return out;
}

typedef _Switch = ({String field, List<String>? values});

Iterable<_Switch> _rejectingSwitches(
  GoFunc f,
  String model,
  Map<String, String> consts,
) sync* {
  final t = f.body;
  for (var i = 0; i < t.length; i++) {
    if (t[i].kind != GoTok.ident || t[i].text != 'switch') continue;
    final read = _at(t, i + 2, const ['{'])
        ? _assigned(t, t[i + 1].text)
        : _at(t, i + 1 + _readLength, const ['{'])
        ? _planRead(t, i + 1)
        : null;
    if (read == null) continue;
    final type =
        _typeOf(f.signature, read.variable) ??
        _typeOf(t, read.variable, after: 'var');
    if (type != model) continue;
    final values = <String>[];
    var evaluable = true;
    var rejects = false;
    for (final clause in _clauses(t, _indexOf(t, const ['{'], from: i))) {
      if (clause.labels == null) {
        rejects = _isError(clause.body);
        continue;
      }
      for (final label in clause.labels!) {
        final value = switch (label) {
          [(kind: GoTok.string, :final text)] => text,
          [(kind: GoTok.ident, :final text)] => consts[text],
          _ => null,
        };
        value == null ? evaluable = false : values.add(value);
      }
    }
    if (rejects) yield (field: read.field, values: evaluable ? values : null);
  }
}

typedef _Read = ({String variable, String field});

/// `plan.Type.ValueString()`
const _readLength = 7;

_Read? _planRead(List<GoToken> t, int i) =>
    i + _readLength <= t.length &&
        t[i].kind == GoTok.ident &&
        _at(t, i + 1, const ['.']) &&
        t[i + 2].kind == GoTok.ident &&
        _at(t, i + 3, const ['.', 'ValueString', '(', ')'])
    ? (variable: t[i].text, field: t[i + 2].text)
    : null;

/// What `<name> := plan.Type.ValueString()` reads, or null when the statement
/// assigns more than that.
_Read? _assigned(List<GoToken> t, String name) {
  for (var i = 0; i + 3 + _readLength <= t.length; i++) {
    if (!_at(t, i, [name, ':', '='])) continue;
    if (i > 0 && _at(t, i - 1, const [','])) continue;
    final end = i + 3 + _readLength;
    final whole =
        end == t.length ||
        t[end].kind == GoTok.ident ||
        _at(t, end, const ['}']);
    if (_planRead(t, i + 3) case final read? when whole) return read;
  }
  return null;
}

typedef _Clause = ({List<List<GoToken>>? labels, List<GoToken> body});

/// The clauses of the switch that opens at [open]; `labels` is null for
/// `default:`.
List<_Clause> _clauses(List<GoToken> t, int open) {
  final out = <_Clause>[];
  var depth = 0;
  List<List<GoToken>>? labels;
  int? start;
  for (var i = open; i < t.length; i++) {
    depth += _nesting(t[i]);
    final clause =
        depth == 1 &&
        (_at(t, i, const ['case']) || _at(t, i, const ['default']));
    if (depth > 0 && !clause) continue;
    if (start != null) out.add((labels: labels, body: t.sublist(start, i)));
    if (depth == 0) break;
    final colon = _indexOf(t, const [':'], from: i);
    labels = _at(t, i, const ['case'])
        ? _splitCommas(t.sublist(i + 1, colon))
        : null;
    start = colon + 1;
    i = colon;
  }
  return out;
}

List<List<GoToken>> _splitCommas(List<GoToken> t) {
  final out = [<GoToken>[]];
  for (final u in t) {
    u.kind == GoTok.punct && u.text == ',' ? out.add([]) : out.last.add(u);
  }
  return out;
}

int _nesting(GoToken t) => t.kind != GoTok.punct
    ? 0
    : goClosers.containsKey(t.text)
    ? 1
    : goClosers.containsValue(t.text)
    ? -1
    : 0;

final _errorCall = RegExp(r'^(?:AddError|AddAttributeError|Errorf)$');
final _errorValue = RegExp(r'^[eE]rr[A-Z]');

/// Whether [body] raises an error itself, not only in a nested block.
bool _isError(List<GoToken> body) {
  var depth = 0;
  for (var i = 0; i < body.length; i++) {
    final u = body[i];
    if (_at(body, i, const ['{'])) depth++;
    if (_at(body, i, const ['}'])) depth--;
    if (depth > 0 || u.kind != GoTok.ident) continue;
    if (_errorCall.hasMatch(u.text) ||
        _errorValue.hasMatch(u.text) ||
        _at(body, i, const ['errors', '.', 'New'])) {
      return true;
    }
  }
  return false;
}

int _indexOf(List<GoToken> t, List<String> texts, {int from = 0}) {
  for (var i = from; i < t.length; i++) {
    if (_at(t, i, texts)) return i;
  }
  return -1;
}

bool _at(List<GoToken> t, int i, List<String> texts) {
  if (i + texts.length > t.length) return false;
  for (final (k, text) in texts.indexed) {
    if (t[i + k].kind == GoTok.string || t[i + k].text != text) return false;
  }
  return true;
}
