import 'dart:io';

import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:yaml/yaml.dart';

import 'provider_diagnostics.dart' show AttrPath, TfAddress;

sealed class DummyValue {
  const DummyValue();

  String get dart;

  bool get isString;
}

final class LiteralDummy extends DummyValue {
  LiteralDummy(this.json) : assert(_isLiteral(json));

  final Object json;

  @override
  String get dart => switch (json) {
    final List<Object?> list =>
      '[${list.map((e) => _dartScalar(e!)).join(', ')}]',
    final scalar => _dartScalar(scalar),
  };

  @override
  bool get isString => json is String;

  @override
  bool operator ==(Object other) =>
      other is LiteralDummy && _yamlValue(other.json) == _yamlValue(json);

  @override
  int get hashCode => _yamlValue(json).hashCode;
}

final class BoundDummy extends DummyValue {
  BoundDummy(this.template);

  final Object template;

  @override
  String get dart => switch (template) {
    final List<Object?> list =>
      '[${list.map((e) => _dartBound(e!)).join(', ')}]',
    final scalar => _dartBound(scalar),
  };

  @override
  bool get isString => template is String;
}

final class DartDummy extends DummyValue {
  DartDummy(this.source);

  final String source;

  @override
  String get dart => source;

  @override
  bool get isString => false;
}

final class IncludeDummy extends DummyValue {
  const IncludeDummy({this.variant});

  final String? variant;

  @override
  String get dart =>
      throw StateError('IncludeDummy marks inclusion and has no literal Dart');

  @override
  bool get isString => false;

  @override
  bool operator ==(Object other) =>
      other is IncludeDummy && other.variant == variant;

  @override
  int get hashCode => Object.hash(IncludeDummy, variant);
}

final class Candidate {
  const Candidate(this.value, this.source);

  final LiteralDummy value;

  final String source;
}

final class LearnedDummy {
  const LearnedDummy(this.candidate, this.evidence);

  final Candidate candidate;

  final String evidence;
}

final class LearnedInclude {
  const LearnedInclude(
    this.evidence, {
    this.source = 'required block',
    this.variant,
  });

  final String evidence;
  final String source;
  final String? variant;
}

final class CoverageDummies {
  CoverageDummies._(this.path, this._header, this._entries, this._manifest)
    : _exact = {
        for (final e in _entries)
          if (e.key case _ExactKey(:final owner, :final param))
            '$owner.$param': e,
      },
      _bare = {
        for (final e in _entries)
          if (e.key case _BareKey(:final param)) param: e,
      },
      _globs = [
        for (final e in _entries)
          if (e.key is _GlobKey) e,
      ];

  static CoverageDummies load(
    String lane, {
    required MigrateManifest manifest,
    required Set<String> bindings,
  }) {
    final path = 'tool/coverage_dummies/$lane.yaml';
    return parse(
      File(path).readAsStringSync(),
      path: path,
      manifest: manifest,
      bindings: bindings,
    );
  }

  static CoverageDummies parse(
    String source, {
    required String path,
    required MigrateManifest manifest,
    required Set<String> bindings,
  }) {
    final doc = loadYaml(source, sourceUrl: Uri.file(path));
    if (doc is! YamlMap) {
      throw FormatException('$path: expected a mapping of keys to values');
    }
    final entries = <_Entry>[];
    for (final MapEntry(:key, :value) in doc.entries) {
      if (key is! String) throw FormatException('$path: key $key is not text');
      entries.add(_parseEntry(path, key, value, bindings));
    }
    return CoverageDummies._(path, _headerOf(source), entries, manifest);
  }

  final String path;
  final String _header;
  final List<_Entry> _entries;
  final MigrateManifest _manifest;
  final Map<String, _Entry> _exact;
  final Map<String, _Entry> _bare;
  final List<_Entry> _globs;

  DummyValue? valueFor(String owner, String param) {
    final exact = _exact['$owner.$param']?.value;
    if (exact != null && exact is! IncludeDummy) return exact;
    return (_bare[param] ??
            _globs
                .where((e) => (e.key as _GlobKey).matches(owner, param))
                .firstOrNull)
        ?.value;
  }

  bool ownsValue(String owner, String param) =>
      switch (_exact['$owner.$param']?.value) {
        null || IncludeDummy() => false,
        _ => true,
      };

  List<String> includedParams(String owner) {
    final prefix = '$owner.';
    final out = <String>[
      for (final e in _exact.values)
        if (e.value is IncludeDummy && e.key.text.startsWith(prefix))
          e.key.text.substring(prefix.length),
    ]..sort();
    return out;
  }

  String? includedVariant(String owner, String param) =>
      switch (_exact['$owner.$param']?.value) {
        IncludeDummy(:final variant) => variant,
        _ => null,
      };

  String? includedVariantByKey(DummyKey key) =>
      switch (_exact[key.value]?.value) {
        IncludeDummy(:final variant) => variant,
        _ => null,
      };

  bool includesParam(DummyKey key) => _exact[key.value]?.value is IncludeDummy;

  DummyKey? keyAt(TfAddress address, AttrPath path) {
    final entry = _manifest.entryFor(
      address.type,
      address.dataSource ? CatalogKind.dataSource : CatalogKind.resource,
    );
    if (entry == null) return null;
    final key = _keyIn(_manifest, entry.className, entry.slots, path.segments);
    return key == null ? null : DummyKey._(key);
  }

  DummyKey? slotKeyAt(TfAddress address, AttrPath path) =>
      slotTargetAt(address, path)?.key;

  ({DummyKey key, String? variant})? slotTargetAt(
    TfAddress address,
    AttrPath path,
  ) {
    final entry = _manifest.entryFor(
      address.type,
      address.dataSource ? CatalogKind.dataSource : CatalogKind.resource,
    );
    if (entry == null) return null;
    final target = _slotTargetIn(
      _manifest,
      entry.className,
      entry.slots,
      path.segments,
    );
    return target == null
        ? null
        : (key: DummyKey._(target.key), variant: target.variant);
  }

  List<Candidate> siblingsOf(DummyKey key) {
    final (owner, param) = _split(key);
    final scored = <(int, _Entry)>[
      for (final e in _entries)
        if (e.value is LiteralDummy && e.key.text != key.value)
          if (_closeness(e.key, owner, param) case final c?) (c, e),
    ];
    scored.sort(
      (a, b) => a.$1 != b.$1
          ? b.$1.compareTo(a.$1)
          : a.$2.key.text.compareTo(b.$2.key.text),
    );
    final seen = <LiteralDummy>{};
    return [
      for (final (_, e) in scored)
        if (seen.add(e.value as LiteralDummy))
          Candidate(e.value as LiteralDummy, 'sibling ${e.key.text}'),
    ].take(5).toList();
  }

  CoverageDummies revised(
    Map<DummyKey, LearnedDummy> learned, {
    Map<DummyKey, LearnedInclude> included = const {},
  }) {
    final drop = {...stale, ...learned.keys, ...included.keys};
    return CoverageDummies._(path, _header, [
      for (final e in _entries)
        if (!drop.contains(DummyKey._(e.key.text))) e,
      for (final MapEntry(key: k, value: l) in learned.entries)
        if (_split(k) case (final owner, final param))
          _Entry(
            _ExactKey(k.value, owner, param),
            _shapedFor(owner, param, l.candidate.value),
            l.evidence,
          ),
      for (final MapEntry(key: k, value: inc) in included.entries)
        if (!learned.containsKey(k))
          if (_split(k) case (final owner, final param))
            _Entry(
              _ExactKey(k.value, owner, param),
              IncludeDummy(variant: inc.variant),
              inc.evidence,
            ),
    ], _manifest);
  }

  LiteralDummy _shapedFor(String owner, String param, LiteralDummy value) {
    final slots = [
      ...?_manifest.helpers[owner]?.slots,
      for (final e in _manifest.entries)
        if (e.className == owner) ...e.slots,
    ];
    final slot = slots.where((s) => s.dartName == param).firstOrNull;
    final list =
        slot != null &&
        (slot.repeated ||
            (slot.dartType?.startsWith('List<') ?? false) ||
            (slot.dartType?.startsWith('Set<') ?? false));
    return list && value.json is! List ? LiteralDummy([value.json]) : value;
  }

  /// The entries that no longer say anything: a value for a slot the owner does
  /// not have, and an `include:` of a parameter that is required now.
  Set<DummyKey> get stale {
    final params = _paramsByOwner(_manifest);
    final required = _requiredByOwner(_manifest);
    return {
      for (final e in _entries)
        if (e.key case _ExactKey(:final owner, :final param))
          if ((params[owner] != null && !params[owner]!.contains(param)) ||
              (e.value == const IncludeDummy() &&
                  (required[owner]?.contains(param) ?? false)))
            DummyKey._(e.key.text),
    };
  }

  void save() {
    final out = StringBuffer(_header);
    final bare = _entries.where((e) => e.key is _BareKey).toList()
      ..sort((a, b) => a.key.text.compareTo(b.key.text));
    final exact = _entries.where((e) => e.key is _ExactKey).toList()
      ..sort((a, b) => a.key.text.compareTo(b.key.text));
    var first = true;
    for (final section in [_globs, bare, exact]) {
      if (section.isEmpty) continue;
      if (!first || _header.isNotEmpty) out.writeln();
      first = false;
      for (final e in section) {
        out.write(e.yaml);
      }
    }
    final tmp = File('$path.tmp')..writeAsStringSync(out.toString());
    tmp.renameSync(path);
  }
}

extension type const DummyKey._(String value) {}

sealed class _Key {
  const _Key(this.text);
  final String text;
}

final class _ExactKey extends _Key {
  _ExactKey(super.text, this.owner, this.param);
  final String owner;
  final String param;
}

final class _BareKey extends _Key {
  _BareKey(super.text, this.param);
  final String param;
}

final class _GlobKey extends _Key {
  _GlobKey(super.text, this.owner, this.param);

  final RegExp? owner;
  final RegExp param;

  bool matches(String owner, String param) =>
      (this.owner?.hasMatch(owner) ?? true) && this.param.hasMatch(param);
}

final class _Entry {
  _Entry(this.key, this.value, this.why);
  final _Key key;
  final DummyValue value;
  final String? why;

  String get yaml {
    final key = _yamlKey(this.key.text);
    final value = this.value;
    if (value is IncludeDummy) {
      return [
        '$key:\n',
        '  include: true\n',
        if (value.variant case final v?) '  variant: ${_yamlString(v)}\n',
        if (why != null) '  why: ${_yamlString(why!)}\n',
      ].join();
    }
    if (value is DartDummy || why != null) {
      return [
        '$key:\n',
        if (value is DartDummy)
          '  dart: ${_yamlString(value.source)}\n'
        else
          '  value: ${_yamlValueOf(value)}\n',
        if (why != null) '  why: ${_yamlString(why!)}\n',
      ].join();
    }
    return '$key: ${_yamlValueOf(value)}\n';
  }
}

final _keyPart = RegExp(r'^[A-Za-z0-9_*]+$');
final _binding = RegExp(r'\$\{(\w+)\}');

_Entry _parseEntry(
  String path,
  String text,
  Object? raw,
  Set<String> bindings,
) {
  Never fail(String why) => throw FormatException('$path: $text: $why');
  final parts = text.split('.');
  if (parts.length > 2 || !parts.every(_keyPart.hasMatch)) {
    fail('a key is `Owner.param`, `param`, or a `*` glob of either');
  }
  final _Key key;
  if (text.contains('*')) {
    key = parts.length == 2
        ? _GlobKey(text, _glob(parts[0]), _glob(parts[1]))
        : _GlobKey(text, null, _glob(parts[0]));
  } else {
    key = parts.length == 2
        ? _ExactKey(text, parts[0], parts[1])
        : _BareKey(text, parts[0]);
  }
  String? why;
  DummyValue value;
  if (raw is YamlMap) {
    final fields = raw.keys.cast<Object?>().toSet();
    final kindCount = [
      fields.contains('value'),
      fields.contains('dart'),
      fields.contains('include'),
    ].where((b) => b).length;
    final allowedExtras = fields.contains('include')
        ? const {'why', 'variant'}
        : const {'why'};
    final unknown = fields.difference({
      'value',
      'dart',
      'include',
      ...allowedExtras,
    });
    if (unknown.isNotEmpty || kindCount != 1) {
      fail(
        'the map form is `value:`, `dart:`, or `include: true` (with optional '
        '`variant:`), with an optional `why:`',
      );
    }
    final w = raw['why'];
    if (w != null && w is! String) fail('`why:` is text');
    why = w as String?;
    if (fields.contains('include')) {
      if (raw['include'] != true) fail('`include:` must be true');
      if (key is! _ExactKey) {
        fail('`include: true` requires an exact `Owner.param` key');
      }
      final v = raw['variant'];
      if (v != null &&
          (v is! String || !RegExp(r'^[A-Za-z_]\w*$').hasMatch(v))) {
        fail('`variant:` must be a Dart identifier');
      }
      return _Entry(key, IncludeDummy(variant: v as String?), why);
    }
    final dart = raw['dart'];
    if (fields.contains('dart')) {
      if (dart is! String || dart.trim().isEmpty) {
        fail('`dart:` is Dart source');
      }
      return _Entry(key, DartDummy(dart), why);
    }
    raw = raw['value'];
  }
  final plain =
      _plain(raw) ?? fail('a value is a string, number, bool or list');
  final names = [
    for (final s in plain is List ? plain : [plain])
      if (s is String) ..._binding.allMatches(s).map((m) => m[1]!),
  ];
  for (final n in names) {
    if (!bindings.contains(n)) {
      fail('\${$n} is not a name the stack declares (${bindings.join(', ')})');
    }
  }
  value = names.isEmpty ? LiteralDummy(plain) : BoundDummy(plain);
  return _Entry(key, value, why);
}

Object? _plain(Object? raw) => switch (raw) {
  String() || num() || bool() => raw,
  YamlList() when raw.every((e) => e is String || e is num || e is bool) =>
    List<Object>.unmodifiable(raw.cast<Object>()),
  _ => null,
};

RegExp _glob(String pattern) =>
    RegExp('^${pattern.split('*').map(RegExp.escape).join('.*')}\$');

String _headerOf(String source) {
  final lines = <String>[];
  for (final line in source.split('\n')) {
    if (!line.startsWith('#')) break;
    lines.add(line);
  }
  return lines.isEmpty ? '' : '${lines.join('\n')}\n';
}

Map<String, Set<String>> _paramsByOwner(MigrateManifest manifest) {
  Set<String> params(List<MigrateSlot> slots) => {
    for (final s in slots) ...[
      s.dartName,
      for (final variant in s.variants?.values ?? const <String>[])
        for (final v
            in manifest.helpers[variant]?.slots ?? const <MigrateSlot>[])
          v.dartName,
    ],
  };
  return {
    for (final e in manifest.entries) e.className: params(e.slots),
    for (final h in manifest.helpers.values) h.className: params(h.slots),
  };
}

Map<String, Set<String>> _requiredByOwner(MigrateManifest manifest) {
  Set<String> required(List<MigrateSlot> slots) => {
    for (final s in slots)
      if (s.required) s.dartName,
  };
  return {
    for (final e in manifest.entries) e.className: required(e.slots),
    for (final h in manifest.helpers.values) h.className: required(h.slots),
  };
}

(String, String) _split(DummyKey key) {
  final dot = key.value.indexOf('.');
  return (key.value.substring(0, dot), key.value.substring(dot + 1));
}

int? _closeness(_Key key, String owner, String param) => switch (key) {
  _ExactKey(owner: final o, param: final p) when p == param => _sharedPrefix(
    o,
    owner,
  ),
  _BareKey(param: final p) when p == param => 0,
  _GlobKey(param: final p) when p.hasMatch(param) => 0,
  _ => null,
};

int _sharedPrefix(String a, String b) {
  var n = 0;
  while (n < a.length && n < b.length && a[n] == b[n]) {
    n++;
  }
  return n;
}

String? _keyIn(
  MigrateManifest m,
  String owner,
  List<MigrateSlot> slots,
  List<Object> path,
) {
  path = _skipIndices(path);
  if (path.isEmpty) return null;
  for (final slot in slots) {
    if (slot.merged) {
      final key = switch (slot.kind) {
        MigrateSlotKind.helper => _inHelper(m, slot.helper, path),
        MigrateSlotKind.sealed => _inVariant(m, slot, path),
        _ => null,
      };
      if (key != null) return key;
      continue;
    }
    final names = slot.tfName.split('.');
    if (path.length < names.length) continue;
    var matches = true;
    for (var k = 0; k < names.length && matches; k++) {
      matches = path[k] == names[k];
    }
    if (!matches) continue;
    var rest = _skipIndices(path.sublist(names.length));
    if (slot.keyed) {
      if (rest.isEmpty) return null;
      rest = rest.sublist(1);
    }
    return switch (slot.kind) {
      MigrateSlotKind.scalar ||
      MigrateSlotKind.enumValue ||
      MigrateSlotKind.reference =>
        rest.isEmpty ? '$owner.${slot.dartName}' : null,
      MigrateSlotKind.helper => _inHelper(m, slot.helper, rest),
      MigrateSlotKind.sealed => _inVariant(m, slot, rest),
      _ => null,
    };
  }
  return null;
}

String? _inHelper(MigrateManifest m, String? helper, List<Object> path) {
  final h = m.helpers[helper];
  return h == null ? null : _keyIn(m, h.className, h.slots, path);
}

String? _inVariant(MigrateManifest m, MigrateSlot slot, List<Object> path) {
  path = _skipIndices(path);
  if (path.isEmpty || path.first is! String) return null;
  final key = path.first as String;
  final v = m.helpers[slot.variants?[key]];
  if (v == null) return null;
  final writesKey = v.slots.any(
    (s) => s.tfName == key || s.tfName.startsWith('$key.'),
  );
  return _keyIn(m, v.className, v.slots, writesKey ? path : path.sublist(1));
}

({String key, String? variant})? _slotTargetIn(
  MigrateManifest m,
  String owner,
  List<MigrateSlot> slots,
  List<Object> path,
) {
  path = _skipIndices(path);
  if (path.isEmpty) return null;
  for (final slot in slots) {
    if (slot.merged) {
      final target = switch (slot.kind) {
        MigrateSlotKind.helper => _slotTargetInHelper(m, slot.helper, path),
        MigrateSlotKind.sealed => _slotTargetInSealed(m, owner, slot, path),
        _ => null,
      };
      if (target != null) return target;
      continue;
    }
    final names = slot.tfName.split('.');
    if (path.length < names.length) continue;
    var matches = true;
    for (var k = 0; k < names.length && matches; k++) {
      matches = path[k] == names[k];
    }
    if (!matches) continue;
    var rest = _skipIndices(path.sublist(names.length));
    if (rest.isEmpty) {
      return switch (slot.kind) {
        MigrateSlotKind.scalar ||
        MigrateSlotKind.enumValue ||
        MigrateSlotKind.reference ||
        MigrateSlotKind.principal ||
        MigrateSlotKind.helper ||
        MigrateSlotKind.sealed => (
          key: '$owner.${slot.dartName}',
          variant: null,
        ),
        _ => null,
      };
    }
    if (slot.keyed) {
      if (rest.isEmpty) return null;
      rest = rest.sublist(1);
    }
    return switch (slot.kind) {
      MigrateSlotKind.helper => _slotTargetInHelper(m, slot.helper, rest),
      MigrateSlotKind.sealed => _slotTargetInSealed(m, owner, slot, rest),
      _ => null,
    };
  }
  return null;
}

({String key, String? variant})? _slotTargetInSealed(
  MigrateManifest m,
  String owner,
  MigrateSlot slot,
  List<Object> path,
) {
  path = _skipIndices(path);
  if (path.isEmpty) {
    return (key: '$owner.${slot.dartName}', variant: null);
  }
  if (path.first is String &&
      _skipIndices(path.sublist(1)).isEmpty &&
      (slot.variants?.containsKey(path.first) ?? false)) {
    return (
      key: '$owner.${slot.dartName}',
      variant: _variantMemberName(m, slot.variants![path.first as String]),
    );
  }
  return _slotTargetInVariant(m, slot, path);
}

String? _variantMemberName(MigrateManifest m, String? variantHelper) {
  final h = m.helpers[variantHelper];
  if (h == null) return null;
  return h.shorthand ?? h.slots.firstOrNull?.dartName;
}

({String key, String? variant})? _slotTargetInHelper(
  MigrateManifest m,
  String? helper,
  List<Object> path,
) {
  final h = m.helpers[helper];
  return h == null ? null : _slotTargetIn(m, h.className, h.slots, path);
}

({String key, String? variant})? _slotTargetInVariant(
  MigrateManifest m,
  MigrateSlot slot,
  List<Object> path,
) {
  path = _skipIndices(path);
  if (path.isEmpty || path.first is! String) return null;
  final key = path.first as String;
  final v = m.helpers[slot.variants?[key]];
  if (v == null) return null;
  final writesKey = v.slots.any(
    (s) => s.tfName == key || s.tfName.startsWith('$key.'),
  );
  return _slotTargetIn(
    m,
    v.className,
    v.slots,
    writesKey ? path : path.sublist(1),
  );
}

List<Object> _skipIndices(List<Object> path) {
  var i = 0;
  while (i < path.length && path[i] is int) {
    i++;
  }
  return path.sublist(i);
}

bool _isLiteral(Object json) =>
    json is String ||
    json is num ||
    json is bool ||
    (json is List && json.every((e) => e is String || e is num || e is bool));

String _dartScalar(Object v) => v is String ? _dartString(v) : '$v';

String _dartString(String s) =>
    "'${s.replaceAll(r'\', r'\\').replaceAll("'", r"\'").replaceAll(r'$', r'\$').replaceAll('\n', r'\n')}'";

String _dartBound(Object v) {
  if (v is! String) return '$v';
  final whole = _binding.matchAsPrefix(v);
  if (whole != null && whole.end == v.length) return whole[1]!;
  final out = StringBuffer("'");
  var i = 0;
  for (final m in _binding.allMatches(v)) {
    final lit = _dartString(v.substring(i, m.start));
    out.write(lit.substring(1, lit.length - 1));
    final next = m.end < v.length ? v[m.end] : '';
    out.write(
      RegExp(r'[A-Za-z0-9_]').hasMatch(next) ? '\${${m[1]}}' : '\$${m[1]}',
    );
    i = m.end;
  }
  final tail = _dartString(v.substring(i));
  out
    ..write(tail.substring(1, tail.length - 1))
    ..write("'");
  return out.toString();
}

const _yamlWords = {
  'true',
  'false',
  'null',
  'yes',
  'no',
  'on',
  'off',
  'y',
  'n',
  '~',
};

String _yamlKey(String key) =>
    RegExp(r'^[A-Za-z_][A-Za-z0-9_.]*$').hasMatch(key) &&
        !_yamlWords.contains(key.toLowerCase())
    ? key
    : _yamlString(key);

String _yamlString(String s) => "'${s.replaceAll("'", "''")}'";

String _yamlScalar(Object v) => v is String ? _yamlString(v) : '$v';

String _yamlValue(Object v) => v is List
    ? '[${v.map((e) => _yamlScalar(e as Object)).join(', ')}]'
    : _yamlScalar(v);

String _yamlValueOf(DummyValue v) => switch (v) {
  LiteralDummy(:final json) => _yamlValue(json),
  BoundDummy(:final template) => _yamlValue(template),
  DartDummy() => throw StateError('a Dart value has the map form'),
  IncludeDummy() => throw StateError('an include entry has the map form'),
};
