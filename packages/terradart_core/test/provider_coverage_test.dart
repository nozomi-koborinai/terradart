import 'package:terradart_core/terradart_core.dart';
import 'package:test/test.dart';

import 'helpers/fake_resources.dart';
import 'helpers/synth_issues.dart';

void main() {
  group('synth provider coverage', () {
    test('throws when a resource prefix has no matching provider', () {
      final stack = TestStack(
        providers: const [
          FakeStackProvider(
            providerName: 'google',
            source: 'hashicorp/google',
            versionConstraint: '~> 7.0',
          ),
        ],
      );
      stack.add(FakeResource('x', name: const TfArg.literal('x')));
      expect(
        () => stack.synth(),
        throwsSynthIssue<MissingProvider>(
          allOf(startsWith('fake_thing.x: '), contains('"fake"')),
        ),
      );
    });

    test('passes when every prefix has a provider', () {
      final stack = TestStack(
        providers: const [
          FakeStackProvider(
            providerName: 'fake',
            source: 'example/fake',
            versionConstraint: '~> 1.0',
          ),
        ],
      );
      stack.add(FakeResource('x', name: const TfArg.literal('x')));
      expect(stack.synth().tfJson, isA<Map<String, dynamic>>());
    });

    test('throws when Resource.provider has no matching StackProvider', () {
      final stack = TestStack(
        providers: const [
          FakeStackProvider(
            providerName: 'google',
            source: 'hashicorp/google',
            versionConstraint: '~> 7.0',
          ),
        ],
      );
      stack.add(
        FakePubsubTopic.withMeta(
          'orders',
          argMap: const {'name': TfArgLiteral<String>('orders-prod')},
          provider: const FakeStackProvider(
            providerName: 'google-beta',
            source: 'hashicorp/google-beta',
            versionConstraint: '~> 7.0',
          ),
        ),
      );
      expect(
        () => stack.synth(),
        throwsSynthIssue<MissingProvider>(
          allOf(
            startsWith('google_pubsub_topic.orders: '),
            contains('"google-beta"'),
          ),
        ),
      );
    });
  });
}
