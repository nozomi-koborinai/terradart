import 'dart:typed_data';

import 'package:terradart_core/internal.dart' show dartReservedWords;

import 'providers/provider_registry.dart';
import 'wrapper_overrides/wrapper_override.dart';

String snakeToCamel(String s) => _fromSnake(s, upperFirst: false);

String snakeToPascal(String s) => _fromSnake(s, upperFirst: true);

String _fromSnake(String s, {required bool upperFirst}) {
  final n = s.length;
  final out = Uint8List(n);
  var length = 0;
  var upper = upperFirst;
  for (var i = 0; i < n; i++) {
    var c = s.codeUnitAt(i);
    if (c >= 0x80) return _fromSnakeUnicode(s, upperFirst: upperFirst);
    if (c == 0x5f) {
      upper = true;
      continue;
    }
    if (upper) {
      if (c >= 0x61 && c <= 0x7a) c -= 0x20;
      upper = false;
    }
    out[length++] = c;
  }
  return String.fromCharCodes(out, 0, length);
}

String _fromSnakeUnicode(String s, {required bool upperFirst}) {
  final c = _snakeToCamel(s);
  return !upperFirst || c.isEmpty
      ? c
      : '${c[0].toUpperCase()}${c.substring(1)}';
}

String _snakeToCamel(String s) {
  final parts = s.split('_');
  if (parts.isEmpty) return s;
  final buf = StringBuffer(parts.first);
  for (var i = 1; i < parts.length; i++) {
    final p = parts[i];
    if (p.isEmpty) continue;
    buf
      ..write(p[0].toUpperCase())
      ..write(p.substring(1));
  }
  return buf.toString();
}

String dataSourceClassName(String terraformType) =>
    'Data${snakeToPascal(terraformType)}';

String terraformAbstractClassName(String terraformType) =>
    '\$${snakeToPascal(terraformType)}';

String nestedAbstractClassName(String nestedName) =>
    '\$${snakeToPascal(nestedName)}';

String resourceFileName(String terraformType) => '$terraformType.dart';

class EnumName {
  const EnumName({
    required this.dartName,
    required this.dartMembers,
    required this.rawValues,
    required this.fieldPath,
    this.inList = false,
  });

  final String dartName;
  final List<String> dartMembers;
  final List<String> rawValues;
  final String fieldPath;

  /// Whether an argument takes a list of this enum's members.
  final bool inList;
}

String shortResourcePascal(String terraformType, {Iterable<String>? prefixes}) {
  final known = prefixes == null ? _knownPrefixes : _longestFirst(prefixes);
  var short = terraformType;
  for (final prefix in known) {
    if (prefix.isNotEmpty && short.startsWith(prefix)) {
      short = short.substring(prefix.length);
      break;
    }
  }
  return snakeToPascal(short);
}

final List<String> _knownPrefixes = _longestFirst([
  for (final rules in providerRulesById.values) rules.terraformTypePrefix,
]);

List<String> _longestFirst(Iterable<String> prefixes) =>
    prefixes.toList()..sort((a, b) => b.length.compareTo(a.length));

extension WrapperOverrideKindNames on WrapperOverrideKind {
  String typeStem(String terraformType) => switch (this) {
    WrapperOverrideKind.resource => shortResourcePascal(terraformType),
    WrapperOverrideKind.dataSource =>
      'Data${shortResourcePascal(terraformType)}',
  };

  String label(String terraformType) => switch (this) {
    WrapperOverrideKind.resource => terraformType,
    WrapperOverrideKind.dataSource => 'data.$terraformType',
  };
}

EnumName enumName({
  required String resourceType,
  required String fieldPath,
  required List<String> members,
  String? dartName,
  bool inList = false,
}) {
  final leaf = fieldPath.split('.').last;
  final leafPascal = snakeToPascal(leaf);
  final dartMembers = enumMemberNames(members);
  return EnumName(
    dartName: dartName ?? '${shortResourcePascal(resourceType)}$leafPascal',
    dartMembers: dartMembers,
    rawValues: List<String>.from(members),
    fieldPath: fieldPath,
    inList: inList,
  );
}

final RegExp _camelBoundary = RegExp(r'([a-z])([A-Z])');

String _splitCamelBoundaries(String value) =>
    value.replaceAllMapped(_camelBoundary, (m) => '${m[1]}_${m[2]}');

String screamingToCamel(String screaming) {
  final parts = _splitCamelBoundaries(
    screaming,
  ).toLowerCase().replaceAll('-', '_').split('_');
  final camel = snakeToCamel(parts.join('_'));
  return safeDartIdentifier(camel);
}

List<String> enumMemberNames(List<String> values) {
  final taken = <String>{};
  final out = <String>[];
  for (final value in values) {
    final legacy = screamingToCamel(value);
    var name = _isUsableMember(legacy) ? legacy : _fallbackMemberName(value);
    if (taken.contains(name)) {
      final base = name;
      var n = 2;
      while (taken.contains('$base$n')) {
        n++;
      }
      name = '$base$n';
    }
    taken.add(name);
    out.add(name);
  }
  return out;
}

final RegExp _memberPattern = RegExp(r'^[a-z][a-zA-Z0-9]*$');

bool _isUsableMember(String name) =>
    _memberPattern.hasMatch(name) && !_enumReservedMembers.contains(name);

const Set<String> _enumReservedMembers = {
  'override',
  'values',
  'index',
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
  'terraformValue',
  'variable',
  'expression',
  'arg',
  'toTfJson',
};

const Map<String, String> _operatorMembers = {
  '<': 'lt',
  '<=': 'lte',
  '=': 'eq',
  '==': 'eq',
  '>': 'gt',
  '>=': 'gte',
  '!=': 'ne',
};

final RegExp _alphanumericRun = RegExp(r'[A-Za-z0-9]+');

String _fallbackMemberName(String value) {
  if (value.isEmpty) return 'empty';
  final op = _operatorMembers[value.trim()];
  if (op != null) return op;

  final split = _splitCamelBoundaries(value);
  final words = <String>[];
  var previousEnd = -1;
  for (final m in _alphanumericRun.allMatches(split)) {
    final word = m.group(0)!.toLowerCase();
    if (words.isNotEmpty &&
        _isDigit(split[previousEnd - 1]) &&
        _isDigit(word[0])) {
      final separator = split.substring(previousEnd, m.start);
      words[words.length - 1] += separator == '.' ? 'p' : 'x';
      words[words.length - 1] += word;
    } else {
      words.add(word);
    }
    previousEnd = m.end;
  }
  if (words.isEmpty) return 'value';

  final buf = StringBuffer(words.first);
  for (final w in words.skip(1)) {
    buf
      ..write(w[0].toUpperCase())
      ..write(w.substring(1));
  }
  var name = buf.toString();
  if (_isDigit(name[0])) name = 'v$name';
  if (dartReservedWords.contains(name) || _enumReservedMembers.contains(name)) {
    name = '${name}Case';
  }
  return name;
}

bool _isDigit(String ch) {
  final c = ch.codeUnitAt(0);
  return c >= 0x30 && c <= 0x39;
}

String snakeToDartIdent(String snake) =>
    safeDartIdentifier(snakeToCamel(snake));

String safeDartIdentifier(String ident) =>
    dartReservedWords.contains(ident) ? '${ident}Case' : ident;
