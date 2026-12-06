import 'package:terradart_core/internal.dart' show closingQuote;
import 'package:terradart_migrate/src/emit/dart_literal.dart';
import 'package:terradart_migrate/src/emit/dart_template.dart';
import 'package:test/test.dart';

void main() {
  test('isDartIdentifier rejects \$ consistently with terradart_core', () {
    expect(isDartIdentifier('topicName'), isTrue);
    expect(isDartIdentifier('_private1'), isTrue);
    expect(isDartIdentifier(r'a$b'), isFalse);
    expect(isDartIdentifier('class'), isFalse);
  });

  test('dartTemplate braces identifiers with \$ and escapes control chars', () {
    expect(dartTemplate(r'${var.x}', (_) => r'a$b'), equals(r"'${a$b}'"));
    expect(dartTemplate('a\x01\${var.x}', (_) => 'x'), equals(r"'a\u{1}$x'"));
  });

  test('dartString escapes control chars via shared escapeDartStringBody', () {
    expect(dartString('a\x01b'), equals(r"'a\u{1}b'"));
    expect(dartString("it's \"ok\""), equals(r"""'it\'s "ok"'"""));
  });

  test('closingQuote skips escaped quotes', () {
    expect(closingQuote(r'a\"b"c', 0), 4);
  });
}
