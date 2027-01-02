/// Reads the encoded form `terradart wrap --migrate-manifest` writes into
/// each generated `lib/src/manifest/*.g.dart` file.
///
/// The encoder is `MigrateManifestEmitter` in `terradart_codegen`;
/// `tool/migrate_manifest_codec_test.dart` holds the two together.
///
/// The payload is ASCII text, one record per line, fields separated by one
/// space. A record at column 0 opens an entry, a helper or an enum; the
/// lines indented below it belong to it:
///
/// ```text
/// migrate-manifest 1 terradart_x caseInsensitiveEnums
/// resource x_thing XThing things principal
///   scalar display_name String required
///   reference network_id XNetwork id
///   helper rule XThingRule repeated
///   sealed =source required merged
///     bucket XThingBucket
///     image XThingImage
///   get id
///   get rule_count num
///   sensitive secret
/// helper XThingBucket .bucket
///   scalar name=bucketName String required positional
/// enum XThingTier
///   GOLD gold
///   "Free tier" freeTier
/// end
/// ```
///
/// - A value is a bare token, or a `"`-quoted string with the escapes `\\`,
///   `\"`, `\n`, `\r`, `\t` and `\uXXXX` when it is empty or holds a space,
///   `=`, a quote, a backslash or a character outside printable ASCII. In a
///   type, a space after a comma does not end a bare token.
/// - A name `display_name` stands for both the Terraform name and the Dart
///   name derived from it (`displayName`); `tf=dart` spells both, and
///   `=dart` leaves the Terraform name empty.
/// - A slot's first positional value is its `helper` for a `helper` slot,
///   its `reason` for a `manual` slot and its `dartType` otherwise; a
///   `reference` slot's second is its `attribute`. Every other optional
///   field is `field=value`. An absent field is null.
/// - The flags `required`, `repeated`, `keyed`, `positional` and `merged`
///   set the slot field of that name. `wrapped` defaults to false on
///   `helper` and `sealed` slots and to true on the others; the flags
///   `wrapped` and `bare` override that. A positional value spelled like a
///   flag is quoted.
/// - The lines indented below a slot are its variants. The `variants` flag
///   marks an empty variant map.
/// - A getter without a type is a `String`.
/// - Entries come first, then helpers, then enums, then `end`.
library;

import 'dart:collection';
import 'dart:typed_data';

import 'migrate_manifest.dart';

export 'migrate_manifest.dart'
    show
        CatalogKind,
        MigrateEntry,
        MigrateEnum,
        MigrateGetter,
        MigrateHelper,
        MigrateManifest,
        MigrateSlot,
        MigrateSlotKind;

const _magic = 'migrate-manifest';
const _version = '1';
const _literalOpen = "r'''\n";
const _literalClose = "'''";

/// The manifest [payload] encodes. Only the header line, which names the
/// package, is read now. The content is decoded the first time it is read,
/// and a lookup of a type no entry has decodes nothing.
MigrateManifest lazyMigrateManifest(String payload) {
  final header = _Decoder(payload)..readHeader();
  final source = _LazySource(payload, header.pos);
  return deferredMigrateManifest(header.package, source.decode, source.mayHold);
}

/// Decodes [payload] now. Throws a [FormatException] naming the line when
/// [payload] is malformed.
MigrateManifest decodeMigrateManifest(String payload) =>
    _Decoder(payload).decode();

/// Whether [dartSource] is a generated manifest file in the encoded form.
bool isEncodedManifestSource(String dartSource) =>
    dartSource.contains('$_literalOpen$_magic ') ||
    dartSource.contains("r'''\r\n$_magic ");

/// Decodes the payload embedded in [dartSource], the text of a generated
/// manifest file. Throws a [FormatException] when it holds none or the
/// payload is malformed.
MigrateManifest decodeMigrateManifestSource(String dartSource) {
  final source = dartSource.contains('\r\n')
      ? dartSource.replaceAll('\r\n', '\n')
      : dartSource;
  final open = source.indexOf(_literalOpen);
  if (open < 0) {
    throw const FormatException(
      "Malformed migration manifest: no r''' payload in the Dart source",
    );
  }
  final start = open + _literalOpen.length;
  final end = source.indexOf(_literalClose, start);
  if (end < 0) {
    throw const FormatException(
      'Malformed migration manifest: unterminated payload in the Dart source',
    );
  }
  return decodeMigrateManifest(source.substring(start, end));
}

final class _LazySource {
  _LazySource(this._payload, this._bodyStart);

  final String _payload;
  final int _bodyStart;
  Set<String>? _types;

  MigrateManifest decode() => _Decoder(_payload).decode();

  bool mayHold(String tfType) {
    final types = _types ??= _Decoder(_payload).scanTypes(_bodyStart);
    return types == null || types.contains(tfType);
  }
}

const _nl = 0x0a;
const _sp = 0x20;
const _quote = 0x22;
const _apos = 0x27;
const _dot = 0x2e;
const _comma = 0x2c;
const _eq = 0x3d;
const _backslash = 0x5c;
const _underscore = 0x5f;

const _fRequired = 1;
const _fRepeated = 2;
const _fKeyed = 4;
const _fPositional = 8;
const _fMerged = 16;
const _fWrapped = 32;
const _fBare = 64;
const _fVariants = 128;

List<T> _freeze<T>(List<T> items, List<T> empty) =>
    items.isEmpty ? empty : List<T>.unmodifiable(items);

/// A cursor over one payload. Every scan stops at a newline, and the
/// payload is checked to end with one, so scans need no bounds check.
final class _Decoder {
  _Decoder(this.s);

  final String s;
  int pos = 0;
  bool eol = false;
  String dartName = '';
  String package = '';
  bool caseInsensitive = false;

  final _slots = <MigrateSlot>[];
  final _getters = <MigrateGetter>[];
  final _sensitive = <String>[];
  var _chars = Uint8List(128);

  Never fail(String message, [int? offset]) {
    var at = offset ?? pos;
    if (at > s.length) at = s.length;
    var line = 1;
    for (
      var i = s.indexOf('\n');
      i >= 0 && i < at;
      i = s.indexOf('\n', i + 1)
    ) {
      line++;
    }
    throw FormatException(
      'Malformed migration manifest'
      '${package.isEmpty ? '' : ' of $package'} at line $line: $message',
    );
  }

  /// Fails on the line the last token ended.
  Never _failBefore(String message) => fail(message, pos - 1);

  static String _show(int c) => c > 0x20 && c < 0x7f
      ? "'${String.fromCharCode(c)}'"
      : 'U+${c.toRadixString(16).toUpperCase().padLeft(4, '0')}';

  String _text(int start, int end) {
    final t = s.substring(start, end > start + 40 ? start + 40 : end);
    return "'$t'";
  }

  int _lineEnd(int i) {
    final nl = s.indexOf('\n', i);
    return nl < 0 ? s.length : nl;
  }

  /// Consumes the separator or newline at [i].
  void _end(int i) {
    final c = s.codeUnitAt(i);
    if (c == _sp) {
      eol = false;
    } else if (c == _nl) {
      eol = true;
    } else {
      fail('unexpected character ${_show(c)}', i);
    }
    pos = i + 1;
  }

  int _scan(int i) {
    final s = this.s;
    while (true) {
      final c = s.codeUnitAt(i);
      if (c <= _sp || c == _eq) return i;
      i++;
    }
  }

  Never _expected(String what, int i) =>
      fail('expected $what, found ${_show(s.codeUnitAt(i))}', i);

  void _need(String what) {
    if (eol) _failBefore('missing $what');
  }

  void _done() {
    if (!eol) fail('unexpected ${_text(pos, _lineEnd(pos))}');
  }

  String _value(String what) {
    _need(what);
    final v = _token();
    _end(pos);
    return v;
  }

  /// Reads one token at [pos], leaving [pos] on the character after it.
  String _token() {
    final start = pos;
    final c = s.codeUnitAt(start);
    if (c == _quote) return _quoted();
    final end = _scan(start);
    if (end == start) _expected('a value', start);
    pos = end;
    return s.substring(start, end);
  }

  /// Reads a Dart type, in which a space after a comma does not end the
  /// token (`Map<String, String>`).
  String _type() {
    final start = pos;
    if (s.codeUnitAt(start) == _quote) return _quoted();
    final end = _scan(start);
    if (end == start) _expected('a type', start);
    return _typeRest(start, end);
  }

  String _typeRest(int start, int from) {
    var end = from;
    while (s.codeUnitAt(end) == _sp && s.codeUnitAt(end - 1) == _comma) {
      final next = _scan(end + 1);
      if (next == end + 1) _expected('a type argument', end + 1);
      end = next;
    }
    pos = end;
    return s.substring(start, end);
  }

  String _quoted() {
    var i = pos + 1;
    final start = i;
    StringBuffer? out;
    var run = start;
    while (true) {
      final c = s.codeUnitAt(i);
      if (c == _quote) break;
      if (c == _backslash) {
        (out ??= StringBuffer()).write(s.substring(run, i));
        final e = s.codeUnitAt(i + 1);
        i += 2;
        switch (e) {
          case _backslash || _quote:
            out.writeCharCode(e);
          case 0x6e:
            out.writeCharCode(0x0a);
          case 0x72:
            out.writeCharCode(0x0d);
          case 0x74:
            out.writeCharCode(0x09);
          case 0x75:
            var v = 0;
            for (var k = 0; k < 4; k++) {
              v = v * 16 + _hex(i++);
            }
            out.writeCharCode(v);
          default:
            fail('unknown escape \\${String.fromCharCode(e)}', i - 2);
        }
        run = i;
        continue;
      }
      if (c == _nl) fail('unterminated quoted value', start - 1);
      if (c < 0x20 || c > 0x7e || c == _apos) {
        fail('character ${_show(c)} must be escaped', i);
      }
      i++;
    }
    pos = i + 1;
    if (out == null) return s.substring(start, i);
    out.write(s.substring(run, i));
    return out.toString();
  }

  int _hex(int i) {
    final c = s.codeUnitAt(i);
    if (c >= 0x30 && c <= 0x39) return c - 0x30;
    if (c >= 0x61 && c <= 0x66) return c - 0x61 + 10;
    if (c >= 0x41 && c <= 0x46) return c - 0x41 + 10;
    fail(r'bad \u escape', i);
  }

  /// Reads `tf`, `tf=dart` or `=dart`; returns tf and sets [dartName].
  String _name() {
    _need('a name');
    final start = pos;
    final c0 = s.codeUnitAt(start);
    final String tf;
    var derive = false;
    if (c0 == _eq) {
      tf = '';
    } else if (c0 == _quote) {
      tf = _quoted();
      derive = tf.contains('_');
    } else {
      var i = start;
      while (true) {
        final c = s.codeUnitAt(i);
        if (c <= _sp || c == _eq) break;
        if (c == _underscore) derive = true;
        i++;
      }
      if (i == start) _expected('a name', start);
      tf = s.substring(start, i);
      pos = i;
    }
    if (s.codeUnitAt(pos) == _eq) {
      pos++;
      dartName = _token();
    } else if (derive) {
      dartName = _derive(tf);
    } else {
      dartName = tf;
    }
    _end(pos);
    return tf;
  }

  String _derive(String tf) {
    final n = tf.length;
    if (_chars.length < n) _chars = Uint8List(n * 2);
    final out = _chars;
    var o = 0;
    for (var i = 0; i < n; i++) {
      final c = tf.codeUnitAt(i);
      if (c > 0xff) return _deriveWide(tf);
      if (c == _underscore && i + 1 < n) {
        final d = tf.codeUnitAt(i + 1);
        if (d >= 0x61 && d <= 0x7a) {
          out[o++] = d - 0x20;
          i++;
          continue;
        }
        if (d >= 0x30 && d <= 0x39) {
          out[o++] = d;
          i++;
          continue;
        }
      }
      out[o++] = c;
    }
    return String.fromCharCodes(out, 0, o);
  }

  static String _deriveWide(String tf) =>
      tf.replaceAllMapped(RegExp('_([a-z0-9])'), (m) => m[1]!.toUpperCase());

  bool _is(int start, int end, String word) =>
      end - start == word.length && s.startsWith(word, start);

  void readHeader() {
    if (!s.startsWith('$_magic ')) fail("expected a '$_magic' header", 0);
    if (s.codeUnitAt(s.length - 1) != _nl) {
      fail('unexpected end of input (no final newline)', s.length);
    }
    pos = _magic.length + 1;
    final vEnd = _scan(pos);
    if (!_is(pos, vEnd, _version)) {
      fail(
        'unsupported format version ${_text(pos, vEnd)} (expected $_version)',
      );
    }
    _end(vEnd);
    package = _value('a package name');
    if (!eol) {
      final end = _scan(pos);
      if (!_is(pos, end, 'caseInsensitiveEnums')) {
        fail('unknown header flag ${_text(pos, end)}');
      }
      caseInsensitive = true;
      _end(end);
      _done();
    }
  }

  int _peek() => pos < s.length ? s.codeUnitAt(pos) : -1;

  /// The Terraform types of the entries, read without decoding them, or
  /// null when a record looks malformed: [decode] then reports it.
  Set<String>? scanTypes(int start) {
    final types = <String>{};
    final len = s.length;
    var i = start;
    try {
      while (true) {
        if (i >= len) return null;
        if (s.startsWith('resource ', i)) {
          pos = i + 9;
        } else if (s.startsWith('dataSource ', i)) {
          pos = i + 11;
        } else if (s.startsWith('helper ', i) ||
            s.startsWith('enum ', i) ||
            s.startsWith('end\n', i)) {
          return types;
        } else {
          return null;
        }
        types.add(_token());
        if (s.codeUnitAt(pos) != _sp) return null;
        i = _lineEnd(pos) + 1;
        while (i < len && s.codeUnitAt(i) == _sp) {
          i = _lineEnd(i) + 1;
        }
      }
    } on FormatException {
      return null;
    }
  }

  MigrateManifest decode() {
    readHeader();
    final entries = <MigrateEntry>[];
    final helpers = <String, MigrateHelper>{};
    final enums = <String, MigrateEnum>{};
    final resources = <String>{};
    final dataSources = <String>{};
    var section = 0;
    while (true) {
      if (pos >= s.length) fail("missing 'end' record");
      final start = pos;
      final end = _scan(start);
      if (_is(start, end, 'resource') || _is(start, end, 'dataSource')) {
        if (section > 0) fail('entry after helpers or enums');
        final isResource = s.codeUnitAt(start) == 0x72;
        _end(end);
        final entry = _entry(
          isResource ? CatalogKind.resource : CatalogKind.dataSource,
        );
        if (!(isResource ? resources : dataSources).add(entry.tfType)) {
          fail('duplicate entry ${_text(start, _lineEnd(start))}', start);
        }
        entries.add(entry);
      } else if (_is(start, end, 'helper')) {
        if (section > 1) fail('helper after enums');
        section = 1;
        _end(end);
        final helper = _helper();
        final before = helpers.length;
        helpers[helper.className] = helper;
        if (helpers.length == before) {
          fail("duplicate helper '${helper.className}'", start);
        }
      } else if (_is(start, end, 'enum')) {
        section = 2;
        _end(end);
        final e = _enum();
        final before = enums.length;
        enums[e.name] = e;
        if (enums.length == before) fail("duplicate enum '${e.name}'", start);
      } else if (_is(start, end, 'end')) {
        _end(end);
        _done();
        if (pos != s.length) fail("text after 'end'");
        return MigrateManifest(
          package: package,
          entries: _freeze(entries, const []),
          helpers: UnmodifiableMapView(helpers),
          enums: UnmodifiableMapView(enums),
          caseInsensitiveEnums: caseInsensitive,
        );
      } else {
        fail('unknown record ${_text(start, _lineEnd(start))}');
      }
    }
  }

  MigrateEntry _entry(CatalogKind kind) {
    final tfType = _value('a Terraform type');
    final className = _value('a class name');
    final barrel = _value('a barrel');
    var principal = false;
    if (!eol) {
      final end = _scan(pos);
      if (!_is(pos, end, 'principal')) {
        fail('unknown entry flag ${_text(pos, end)}');
      }
      principal = true;
      _end(end);
      _done();
    }
    _slots.clear();
    _getters.clear();
    _sensitive.clear();
    var stage = 0;
    while (_peek() == _sp) {
      final start = _child();
      final end = _scan(start);
      final c = s.codeUnitAt(start);
      if (c == 0x67 && _is(start, end, 'get')) {
        if (stage > 1) fail("getter after 'sensitive'", start);
        stage = 1;
        _end(end);
        final tf = _name();
        final dart = dartName;
        var type = 'String';
        if (!eol) {
          type = _type();
          _end(pos);
          _done();
        }
        _getters.add(MigrateGetter(tfName: tf, dartName: dart, dartType: type));
      } else if (end - start == 9 && _is(start, end, 'sensitive')) {
        stage = 2;
        _end(end);
        _sensitive.add(_value('a sensitive path'));
        _done();
      } else {
        if (stage > 0) fail('slot after getters', start);
        _slots.add(_slot(start, end));
      }
    }
    return MigrateEntry(
      tfType: tfType,
      className: className,
      barrel: barrel,
      kind: kind,
      slots: _freeze(_slots, const []),
      getters: _freeze(_getters, const []),
      principal: principal,
      sensitiveFields: _freeze(_sensitive, const []),
    );
  }

  int _child() {
    if (s.codeUnitAt(pos + 1) != _sp) fail('expected two spaces of indent');
    return pos + 2;
  }

  MigrateHelper _helper() {
    final className = _value('a helper name');
    String? shorthand;
    String? reason;
    if (!eol && s.codeUnitAt(pos) == _dot) {
      pos++;
      shorthand = _value('a shorthand');
    }
    if (!eol) {
      if (!s.startsWith('reason=', pos)) {
        fail("expected '.shorthand' or 'reason='");
      }
      pos += 7;
      reason = _value('a reason');
      _done();
    }
    _slots.clear();
    while (_peek() == _sp) {
      final start = _child();
      _slots.add(_slot(start, _scan(start)));
    }
    return MigrateHelper(
      className: className,
      slots: _freeze(_slots, const []),
      shorthand: shorthand,
      reason: reason,
    );
  }

  MigrateEnum _enum() {
    final name = _value('an enum name');
    _done();
    final out = <String, String>{};
    while (_peek() == _sp) {
      _pair(out, _child());
    }
    return MigrateEnum(
      name: name,
      members: out.isEmpty ? const {} : UnmodifiableMapView(out),
    );
  }

  void _pair(Map<String, String> out, int start) {
    pos = start;
    final key = _token();
    _end(pos);
    final value = _value('a value');
    _done();
    final before = out.length;
    out[key] = value;
    if (out.length == before) fail("duplicate key '$key'", start);
  }

  bool _atVariant() =>
      pos + 4 < s.length &&
      s.codeUnitAt(pos) == _sp &&
      s.codeUnitAt(pos + 2) == _sp &&
      s.codeUnitAt(pos + 1) == _sp &&
      s.codeUnitAt(pos + 3) == _sp;

  MigrateSlotKind _kind(int start, int end) {
    final kind = switch (end - start) {
      6 =>
        _is(start, end, 'scalar')
            ? MigrateSlotKind.scalar
            : _is(start, end, 'helper')
            ? MigrateSlotKind.helper
            : _is(start, end, 'sealed')
            ? MigrateSlotKind.sealed
            : _is(start, end, 'manual')
            ? MigrateSlotKind.manual
            : null,
      9 =>
        _is(start, end, 'reference')
            ? MigrateSlotKind.reference
            : _is(start, end, 'enumValue')
            ? MigrateSlotKind.enumValue
            : _is(start, end, 'principal')
            ? MigrateSlotKind.principal
            : null,
      11 => _is(start, end, 'passthrough') ? MigrateSlotKind.passthrough : null,
      _ => null,
    };
    return kind ??
        fail('unknown slot kind ${_text(start, _lineEnd(start))}', start);
  }

  int _flag(int start, int end) => switch (end - start) {
    8 =>
      _is(start, end, 'required')
          ? _fRequired
          : _is(start, end, 'repeated')
          ? _fRepeated
          : _is(start, end, 'variants')
          ? _fVariants
          : 0,
    4 => _is(start, end, 'bare') ? _fBare : 0,
    5 => _is(start, end, 'keyed') ? _fKeyed : 0,
    6 => _is(start, end, 'merged') ? _fMerged : 0,
    7 => _is(start, end, 'wrapped') ? _fWrapped : 0,
    10 => _is(start, end, 'positional') ? _fPositional : 0,
    _ => 0,
  };

  String _once(String? previous, String key, int start) {
    if (previous != null) fail("'$key' given twice", start);
    final v = _token();
    _end(pos);
    return v;
  }

  MigrateSlot _slot(int lineStart, int kindEnd) {
    final kind = _kind(lineStart, kindEnd);
    _end(kindEnd);
    final tf = _name();
    final dart = dartName;
    String? dartType, helper, attribute, defaultsFrom, reason;
    var flags = 0;
    var open = switch (kind) {
      MigrateSlotKind.sealed => 0,
      MigrateSlotKind.reference => 2,
      _ => 1,
    };
    var filled = 0;
    final takesType =
        kind != MigrateSlotKind.helper && kind != MigrateSlotKind.manual;
    while (!eol) {
      final start = pos;
      final String value;
      if (s.codeUnitAt(start) == _quote) {
        if (open == 0) fail('unexpected quoted value');
        value = _quoted();
      } else {
        final end = _scan(start);
        if (end == start) _expected('a value', start);
        if (s.codeUnitAt(end) == _eq) {
          open = 0;
          pos = end + 1;
          if (_is(start, end, 'defaultsFrom')) {
            defaultsFrom = _once(defaultsFrom, 'defaultsFrom', start);
          } else if (_is(start, end, 'attribute')) {
            attribute = _once(attribute, 'attribute', start);
          } else if (_is(start, end, 'reason')) {
            reason = _once(reason, 'reason', start);
          } else if (_is(start, end, 'helper')) {
            helper = _once(helper, 'helper', start);
          } else if (_is(start, end, 'dartType')) {
            if (dartType != null) fail("'dartType' given twice", start);
            dartType = _type();
            _end(pos);
          } else {
            fail('unknown slot field ${_text(start, end)}', start);
          }
          continue;
        }
        final flag = _flag(start, end);
        if (flag != 0) {
          if (flags & flag != 0) {
            fail('flag ${_text(start, end)} given twice', start);
          }
          flags |= flag;
          open = 0;
          _end(end);
          continue;
        }
        if (open == 0) fail('unknown slot flag ${_text(start, end)}', start);
        if (filled == 0 && takesType) {
          value = _typeRest(start, end);
        } else {
          pos = end;
          value = s.substring(start, end);
        }
      }
      if (filled == 1) {
        attribute = value;
      } else if (takesType) {
        dartType = value;
      } else if (kind == MigrateSlotKind.helper) {
        helper = value;
      } else {
        reason = value;
      }
      filled++;
      open--;
      _end(pos);
    }
    Map<String, String>? variants;
    if (_atVariant()) {
      if (flags & _fVariants != 0) {
        fail("the 'variants' flag marks an empty map only", lineStart);
      }
      final out = <String, String>{};
      do {
        _pair(out, pos + 4);
      } while (_atVariant());
      variants = UnmodifiableMapView(out);
    } else if (flags & _fVariants != 0) {
      variants = const {};
    }
    var wrapped =
        kind != MigrateSlotKind.helper && kind != MigrateSlotKind.sealed;
    if (flags & (_fWrapped | _fBare) != 0) {
      if (flags & (_fWrapped | _fBare) == _fWrapped | _fBare) {
        fail("both 'wrapped' and 'bare'", lineStart);
      }
      wrapped = flags & _fWrapped != 0;
    }
    return MigrateSlot(
      tfName: tf,
      dartName: dart,
      kind: kind,
      required: flags & _fRequired != 0,
      repeated: flags & _fRepeated != 0,
      keyed: flags & _fKeyed != 0,
      wrapped: wrapped,
      positional: flags & _fPositional != 0,
      merged: flags & _fMerged != 0,
      dartType: dartType,
      helper: helper,
      variants: variants,
      attribute: attribute,
      defaultsFrom: defaultsFrom,
      reason: reason,
    );
  }
}
