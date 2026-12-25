import 'package:terradart_google/terradart_google.dart';
import 'package:test/test.dart';

import '../../../terradart_core/test/helpers/golden.dart';
import '../_helpers.dart';

void main() {
  test('Push subscription synth matches golden (1.3 narrative)', () {
    final stack = TestStack(providers: const [GoogleProvider(project: 'demo')]);
    final orders = stack.add(
      GooglePubsubTopic('orders', name: const TfArg.literal('orders-prod')),
    );
    stack.add(
      GooglePubsubSubscription(
        'orders_push',
        name: const TfArg.literal('orders-push'),
        topic: orders.ref,
        delivery: const .pushConfig(
          PubsubSubscriptionPushConfig(
            pushEndpoint: TfArgLiteral<String>('https://app.example.com/push'),
            attributes: TfArgLiteral<Map<String, String>>({
              'x-goog-version': 'v1',
            }),
          ),
        ),
      ),
    );

    final actual = stack.synth().tfJson;
    expectJsonGolden(actual, 'test/golden/pubsub_subscription_push.tf.json');
  });
}
