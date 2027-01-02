import 'package:dart_style/dart_style.dart';
import 'package:pub_semver/pub_semver.dart';
import 'package:terradart_codegen/src/codegen/format_batch.dart';
import 'package:test/test.dart';

void main() {
  final formatter = DartFormatter(languageVersion: Version(3, 12, 0));
  final sources = [
    for (var i = 1; i <= 40; i++)
      'class C$i { C$i({${[for (var k = 0; k < i; k++) 'this.field$k,'].join()}}); ${[for (var k = 0; k < i; k++) 'final int? field$k;'].join()} }',
  ];

  test('formats each source as the formatter does, in order', () async {
    final expected = [for (final s in sources) formatter.format(s)];
    for (final workers in [1, 2, 3, 64]) {
      expect(await formatAll(formatter, sources, workers: workers), expected);
    }
    expect(await formatAll(formatter, const [], workers: 4), isEmpty);
  });

  test('keeps the language version of the formatter', () async {
    final old = DartFormatter(languageVersion: Version(3, 6, 0));
    const source = 'void f() { g(a, b,); }';
    expect(old.format(source), isNot(formatter.format(source)));
    expect(
      await formatAll(old, [source, source, source], workers: 3),
      everyElement(old.format(source)),
    );
  });

  test('throws for the first source that does not parse', () async {
    String message(String source) {
      try {
        formatter.format(source);
      } on FormatterException catch (e) {
        return '$e';
      }
      fail('$source parsed');
    }

    const first = 'class {';
    const second = 'void f() { return (1 + ; } // a longer broken source';
    await expectLater(
      formatAll(formatter, [sources[3], first, second], workers: 3),
      throwsA(
        isA<FormatterException>().having(
          (e) => '$e',
          'message',
          message(first),
        ),
      ),
    );
  });
}
