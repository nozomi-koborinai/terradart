import 'dart:typed_data';

import 'package:dart_style/dart_style.dart';

import 'migrate_manifest_data.dart';

/// Emits a migration manifest as a Dart file that embeds the encoded
/// manifest in one raw string. `terradart_migrate` decodes it at run time
/// (`lib/src/migrate_manifest_decoder.dart`, which documents the format).
class MigrateManifestEmitter {
  /// The generated file. [format] lays out the few lines of Dart around
  /// the payload; the payload itself never goes through it.
  String emit(
    List<MigrateEntryBuild> builds, {
    required String package,
    bool caseInsensitiveEnums = false,
    String Function(String source)? format,
  }) {
    final name = valueNameFor(package);
    final payload = encode(
      builds,
      package: package,
      caseInsensitiveEnums: caseInsensitiveEnums,
    );
    const placeholder = 'PAYLOAD\n';
    final skeleton =
        '// GENERATED FILE - DO NOT EDIT\n'
        '// Regenerate with `terradart wrap --migrate-manifest <this '
        'file>` (lanes: tool/providers.yaml).\n'
        '// The imported decoder library describes the payload format.\n'
        "import '../migrate_manifest_decoder.dart';\n"
        '\n'
        '/// The migration manifest of `$package`: one [MigrateEntry] per '
        'curated factory.\n'
        'final MigrateManifest $name = '
        "lazyMigrateManifest(r'''\n$placeholder''');\n";
    final shell =
        (format ??
        DartFormatter(
          languageVersion: DartFormatter.latestLanguageVersion,
        ).format)(skeleton);
    const open = "r'''\n";
    final at = shell.indexOf('$open$placeholder');
    if (at < 0) {
      throw StateError('MigrateManifestEmitter: unexpected layout:\n$shell');
    }
    final start = at + open.length;
    return '${shell.substring(0, start)}$payload'
        '${shell.substring(start + placeholder.length)}';
  }

  /// The encoded payload [emit] embeds.
  String encode(
    List<MigrateEntryBuild> builds, {
    required String package,
    bool caseInsensitiveEnums = false,
  }) {
    final entries = [for (final b in builds) b.entry]
      ..sort((a, b) {
        final byType = a.tfType.compareTo(b.tfType);
        if (byType != 0) return byType;
        return _kindRank(a.kind).compareTo(_kindRank(b.kind));
      });
    final helpers = <String, String>{};
    final enums = <String, String>{};
    for (final b in builds) {
      for (final h in b.helpers) {
        _put(helpers, h.className, _helper(h), what: 'helper');
      }
      for (final e in b.enums) {
        _put(enums, e.name, _enum(e), what: 'enum');
      }
    }
    final helperNames = helpers.keys.toList()..sort();
    final enumNames = enums.keys.toList()..sort();

    final w = _Writer()..raw('migrate-manifest 1 ');
    w.value(package);
    if (caseInsensitiveEnums) w.raw(' caseInsensitiveEnums');
    w.raw('\n');
    final seen = <(String, String)>{};
    for (final e in entries) {
      if (!seen.add((e.kind, e.tfType))) {
        throw StateError(
          'MigrateManifestEmitter: ${e.kind} "${e.tfType}" is declared twice.',
        );
      }
      _entry(w, e);
    }
    for (final name in helperNames) {
      w.raw(helpers[name]!);
    }
    for (final name in enumNames) {
      w.raw(enums[name]!);
    }
    w.raw('end\n');
    return w.toString();
  }

  static String valueNameFor(String package) {
    if (!RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(package)) {
      throw ArgumentError.value(
        package,
        'package',
        'must be a Dart package name (lower_snake_case)',
      );
    }
    final base = package.startsWith('terradart_')
        ? package.substring('terradart_'.length)
        : package;
    final parts = base.split('_').where((s) => s.isNotEmpty).toList();
    final camel = [
      parts.first,
      for (final part in parts.skip(1))
        part[0].toUpperCase() + part.substring(1),
    ].join();
    return '${camel}MigrateManifest';
  }

  static void _put(
    Map<String, String> table,
    String name,
    String rendered, {
    required String what,
  }) {
    final existing = table[name];
    if (existing != null && existing != rendered) {
      throw StateError(
        'MigrateManifestEmitter: $what "$name" is declared twice with '
        'different shapes.',
      );
    }
    table[name] = rendered;
  }

  static int _kindRank(String kind) => kind == 'resource' ? 0 : 1;

  static void _entry(_Writer w, MigrateEntryData e) {
    if (e.kind != 'resource' && e.kind != 'dataSource') {
      throw ArgumentError.value(e.kind, 'kind', 'of entry ${e.tfType}');
    }
    w
      ..raw(e.kind)
      ..field(e.tfType)
      ..field(e.className)
      ..field(e.barrel)
      ..raw(e.principal ? ' principal\n' : '\n');
    for (final s in e.slots) {
      _slot(w, s);
    }
    for (final g in e.getters) {
      w
        ..raw('  get ')
        ..name(g.tfName, g.dartName);
      if (g.dartType != 'String') {
        w
          ..raw(' ')
          ..type(g.dartType);
      }
      w.raw('\n');
    }
    for (final path in e.sensitiveFields) {
      w
        ..raw('  sensitive ')
        ..value(path)
        ..raw('\n');
    }
  }

  static String _helper(MigrateHelperData h) {
    final w = _Writer()
      ..raw('helper ')
      ..value(h.className);
    if (h.shorthand case final shorthand?) {
      w
        ..raw(' .')
        ..value(shorthand);
    }
    if (h.reason case final reason?) w.keyed('reason', reason);
    w.raw('\n');
    for (final s in h.slots) {
      _slot(w, s);
    }
    return w.toString();
  }

  static String _enum(MigrateEnumData e) {
    final w = _Writer()
      ..raw('enum ')
      ..value(e.name)
      ..raw('\n')
      ..pairs('  ', e.members);
    return w.toString();
  }

  static void _slot(_Writer w, MigrateSlotData s) {
    w
      ..raw('  ')
      ..raw(s.kind.name)
      ..raw(' ')
      ..name(s.tfName, s.dartName);
    var dartType = s.dartType;
    var helper = s.helper;
    var attribute = s.attribute;
    var reason = s.reason;
    switch (s.kind) {
      case MigrateSlotKind.helper:
        if (helper != null) w.positional(helper);
        helper = null;
      case MigrateSlotKind.manual:
        if (reason != null) w.positional(reason);
        reason = null;
      case MigrateSlotKind.sealed:
        break;
      case MigrateSlotKind.scalar ||
          MigrateSlotKind.enumValue ||
          MigrateSlotKind.reference ||
          MigrateSlotKind.principal ||
          MigrateSlotKind.passthrough:
        if (dartType != null) {
          w
            ..raw(' ')
            ..type(dartType, positional: true);
          dartType = null;
          if (s.kind == MigrateSlotKind.reference && attribute != null) {
            w.positional(attribute);
            attribute = null;
          }
        }
    }
    final wrappedByDefault =
        s.kind != MigrateSlotKind.helper && s.kind != MigrateSlotKind.sealed;
    final variants = s.variants;
    if (s.required) w.raw(' required');
    if (s.repeated) w.raw(' repeated');
    if (s.keyed) w.raw(' keyed');
    if (s.positional) w.raw(' positional');
    if (s.merged) w.raw(' merged');
    if (s.wrapped != wrappedByDefault) {
      w.raw(s.wrapped ? ' wrapped' : ' bare');
    }
    if (variants != null && variants.isEmpty) w.raw(' variants');
    if (dartType != null) {
      w
        ..raw(' dartType=')
        ..type(dartType);
    }
    if (helper != null) w.keyed('helper', helper);
    if (attribute != null) w.keyed('attribute', attribute);
    if (s.defaultsFrom case final from?) w.keyed('defaultsFrom', from);
    if (reason != null) w.keyed('reason', reason);
    w.raw('\n');
    if (variants != null) w.pairs('    ', variants);
  }
}

const _flagWords = {
  'required',
  'repeated',
  'keyed',
  'positional',
  'merged',
  'wrapped',
  'bare',
  'variants',
};

final Uint8List _bareChars = () {
  final t = Uint8List(128);
  for (var c = 0x21; c < 0x7f; c++) {
    t[c] = 1;
  }
  for (final c in '"\'=\\'.codeUnits) {
    t[c] = 0;
  }
  return t;
}();

bool _isBareChar(int c) => c < 128 && _bareChars[c] != 0;

bool _isBare(String s) {
  if (s.isEmpty || s.codeUnitAt(0) == 0x2f) return false;
  for (var i = 0; i < s.length; i++) {
    if (!_isBareChar(s.codeUnitAt(i))) return false;
  }
  return true;
}

/// A type such as `Map<String, String>` stays bare: a space after a comma
/// does not end it.
bool _isBareType(String s) {
  if (s.isEmpty || s.codeUnitAt(0) == 0x2f) return false;
  if (s.codeUnitAt(s.length - 1) == 0x2c) return false;
  for (var i = 0; i < s.length; i++) {
    final c = s.codeUnitAt(i);
    if (c == 0x20) {
      if (i == 0 || s.codeUnitAt(i - 1) != 0x2c) return false;
    } else if (!_isBareChar(c)) {
      return false;
    }
  }
  return true;
}

String _derivedDartName(String tf) {
  if (!tf.contains('_')) return tf;
  final out = StringBuffer();
  for (var i = 0; i < tf.length; i++) {
    final c = tf.codeUnitAt(i);
    if (c == 0x5f && i + 1 < tf.length) {
      final d = tf.codeUnitAt(i + 1);
      if (d >= 0x61 && d <= 0x7a) {
        out.writeCharCode(d - 0x20);
        i++;
        continue;
      }
      if (d >= 0x30 && d <= 0x39) {
        out.writeCharCode(d);
        i++;
        continue;
      }
    }
    out.writeCharCode(c);
  }
  return out.toString();
}

final class _Writer {
  final _out = StringBuffer();

  void raw(String s) => _out.write(s);

  void value(String s) => _isBare(s) ? _out.write(s) : _quote(s);

  void field(String s) {
    _out.write(' ');
    value(s);
  }

  void positional(String s) {
    _out.write(' ');
    _flagWords.contains(s) ? _quote(s) : value(s);
  }

  void type(String s, {bool positional = false}) {
    if (_isBareType(s) && !(positional && _flagWords.contains(s))) {
      _out.write(s);
    } else {
      _quote(s);
    }
  }

  void keyed(String key, String s) {
    _out
      ..write(' ')
      ..write(key)
      ..write('=');
    value(s);
  }

  void name(String tf, String dart) {
    if (tf.isNotEmpty) value(tf);
    if (_derivedDartName(tf) == dart) {
      if (tf.isEmpty) _out.write('""');
      return;
    }
    _out.write('=');
    value(dart);
  }

  void pairs(String indent, Map<String, String> map) {
    for (final MapEntry(:key, :value) in map.entries) {
      _out.write(indent);
      this.value(key);
      field(value);
      _out.write('\n');
    }
  }

  void _quote(String s) {
    _out.write('"');
    for (var i = 0; i < s.length; i++) {
      final c = s.codeUnitAt(i);
      switch (c) {
        case 0x5c:
          _out.write(r'\\');
        case 0x22:
          _out.write(r'\"');
        case 0x0a:
          _out.write(r'\n');
        case 0x0d:
          _out.write(r'\r');
        case 0x09:
          _out.write(r'\t');
        default:
          if (c < 0x20 || c > 0x7e || c == 0x27) {
            _out.write('\\u${c.toRadixString(16).padLeft(4, '0')}');
          } else {
            _out.writeCharCode(c);
          }
      }
    }
    _out.write('"');
  }

  @override
  String toString() => _out.toString();
}
