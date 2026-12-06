import 'package:terradart_core/internal.dart' show escapeDartStringBody;

export 'package:terradart_core/internal.dart'
    show dartReservedWords, isDartIdentifier;

String dartString(String value) {
  final hasControl = value.codeUnits.any((c) => c < 0x20 || c == 0x7f);
  if (!hasControl) {
    final raw = value.contains(r'$') || value.contains(r'\') ? 'r' : '';
    if (!value.contains("'")) return "$raw'$value'";
    if (!value.contains('"')) return '$raw"$value"';
  }
  return "'${escapeDartStringBody(value)}'";
}

String dartValue(Object? value) => switch (value) {
  null => 'null',
  final String s => dartString(s),
  final bool b => b.toString(),
  final int i => i.toString(),
  final double d => d.toString(),
  // Explicit type arguments avoid Dart strict-inference failures on empty literals.
  final List<Object?> l =>
    l.isEmpty ? '<Object?>[]' : '[${l.map(dartValue).join(', ')}]',
  final Map<Object?, Object?> m =>
    m.isEmpty
        ? '<String, Object?>{}'
        : '{${m.entries.map((e) => '${dartString(e.key.toString())}: ${dartValue(e.value)}').join(', ')}}',
  _ => throw ArgumentError.value(value, 'value', 'not a JSON value'),
};
