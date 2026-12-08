import 'dart:convert';

/// Recursively compares two JSON-decoded values and appends human-readable
/// differences to [out], stopping once [out] reaches [maxDiffs] entries.
void diffJson(
  Object? expected,
  Object? actual,
  String path,
  List<String> out, {
  String expectedLabel = 'expected',
  String actualLabel = 'actual',
  int maxDiffs = 50,
}) {
  if (out.length >= maxDiffs) return;
  if (expected is Map && actual is Map) {
    for (final key in expected.keys) {
      if (out.length >= maxDiffs) return;
      if (!actual.containsKey(key)) {
        out.add('$path.$key: only in $expectedLabel');
        continue;
      }
      diffJson(
        expected[key],
        actual[key],
        '$path.$key',
        out,
        expectedLabel: expectedLabel,
        actualLabel: actualLabel,
        maxDiffs: maxDiffs,
      );
    }
    for (final key in actual.keys) {
      if (out.length >= maxDiffs) return;
      if (!expected.containsKey(key)) {
        out.add('$path.$key: only in $actualLabel');
      }
    }
    return;
  }
  if (expected is List && actual is List) {
    if (expected.length != actual.length) {
      out.add(
        '$path: ${expected.length} elements in $expectedLabel, '
        '${actual.length} in $actualLabel',
      );
      return;
    }
    for (var i = 0; i < expected.length; i++) {
      if (out.length >= maxDiffs) return;
      diffJson(
        expected[i],
        actual[i],
        '$path[$i]',
        out,
        expectedLabel: expectedLabel,
        actualLabel: actualLabel,
        maxDiffs: maxDiffs,
      );
    }
    return;
  }
  if (expected != actual || expected.runtimeType != actual.runtimeType) {
    out.add(
      '$path: $expectedLabel ${jsonEncode(expected)}, '
      '$actualLabel ${jsonEncode(actual)}',
    );
  }
}
