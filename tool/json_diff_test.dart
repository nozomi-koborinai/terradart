import 'package:test/test.dart';

import 'json_diff.dart';

void main() {
  test('reports no differences for identical JSON trees', () {
    final out = <String>[];
    diffJson(
      {
        'a': 1,
        'b': [true, null, 'x'],
        'c': {'nested': 2.5},
      },
      {
        'a': 1,
        'b': [true, null, 'x'],
        'c': {'nested': 2.5},
      },
      r'$',
      out,
    );
    expect(out, isEmpty);
  });

  test('reports missing, extra, length, value, and int-vs-double diffs', () {
    final out = <String>[];
    diffJson(
      {
        'onlyLeft': 1,
        'sameKey': 1,
        'list': [1, 2],
        'nested': {'x': 'a'},
      },
      {
        'onlyRight': 2,
        'sameKey': 1.0,
        'list': [1],
        'nested': {'x': 'b'},
      },
      r'$',
      out,
      expectedLabel: 'before',
      actualLabel: 'after',
    );
    expect(out, [
      r'$.onlyLeft: only in before',
      r'$.sameKey: before 1, after 1.0',
      r'$.list: 2 elements in before, 1 in after',
      r'$.nested.x: before "a", after "b"',
      r'$.onlyRight: only in after',
    ]);
  });

  test('caps reported differences at maxDiffs even on flat maps', () {
    final expected = {for (var i = 0; i < 10; i++) 'k$i': i};
    final out = <String>[];
    diffJson(expected, <String, Object?>{}, r'$', out, maxDiffs: 3);
    expect(out, hasLength(3));
  });
}
