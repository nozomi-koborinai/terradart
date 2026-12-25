import 'package:terradart_google/terradart_google.dart';
import 'package:test/test.dart';

import '../../../terradart_core/test/helpers/golden.dart';
import '../_helpers.dart';

void main() {
  test('GooglePubsubTopic synth matches golden', () {
    final stack = TestStack(providers: const [GoogleProvider(project: 'demo')])
      ..add(
        GooglePubsubTopic(
          'orders',
          name: const TfArg.literal('orders-prod'),
          messageRetentionDuration: TfArg.literal(
            const Duration(days: 7).toTfDurationString(),
          ),
          lifecycle: const LifecycleOptions(preventDestroy: true),
        ),
      );

    final actual = stack.synth().tfJson;
    expectJsonGolden(actual, 'test/golden/pubsub_topic.tf.json');
  });
}
