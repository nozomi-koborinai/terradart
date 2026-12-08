import 'package:terradart_hcl/terradart_hcl.dart';
import 'package:terradart_migrate/src/emit/tf_expr.dart';
import 'package:test/test.dart';

void main() {
  group('traversalOf', () {
    test('parses a traversal expression', () {
      final expr = traversalOf('google_pubsub_topic.events.name');
      expect(expr, isA<TraversalExpr>());
      expect(expr!.root, 'google_pubsub_topic');
      expect(expr.steps, hasLength(2));
    });

    test('returns null for null, non-traversal, or invalid HCL', () {
      expect(traversalOf(null), isNull);
      expect(traversalOf('1 + 2'), isNull);
      expect(traversalOf('"literal"'), isNull);
      expect(traversalOf('foo['), isNull);
    });
  });
}
