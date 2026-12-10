import 'package:test/test.dart';

import 'code_spans.dart';

void main() {
  group('markdownTableCells', () {
    test('splits plain, indented, and trailing-pipe-less rows', () {
      expect(markdownTableCells('| Before | After |'), ['Before', 'After']);
      expect(markdownTableCells('   | Old | New |  '), ['Old', 'New']);
      expect(markdownTableCells('| a | b'), ['a', 'b']);
      expect(markdownTableCells('| | |'), ['', '']);
    });

    test('preserves escaped pipes and pipes inside backtick code spans', () {
      expect(
        markdownTableCells(
          r"| `Foo(a: x \| y, ...)` and `snake_name` | `Foo(a: .literal('|'))` |",
        ),
        [r"`Foo(a: x \| y, ...)` and `snake_name`", "`Foo(a: .literal('|'))`"],
      );
      expect(markdownTableCells(r'| ``a | b`` | c \| d | e \\| f |'), [
        '``a | b``',
        r'c \| d',
        r'e \\',
        'f',
      ]);
    });

    test('does not let an unbalanced backtick swallow subsequent cells', () {
      expect(markdownTableCells('| a ` b | c |'), ['a ` b', 'c']);
    });
  });

  test('markdownTableCellSlices returns exact substring offsets', () {
    const row = "| `Old('|')` | `New('|')` |";
    final slices = markdownTableCellSlices(row);
    expect(slices, hasLength(2));
    expect(row.substring(slices[0].start, slices[0].end), " `Old('|')` ");
    expect(row.substring(slices[1].start, slices[1].end), " `New('|')` ");
  });
}
