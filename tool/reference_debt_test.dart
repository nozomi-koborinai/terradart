import 'dart:io';

import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';

import 'reference_debt.dart';
import 'wrap_lanes.dart' show parseWrapLanes;

const _catalog = {
  'google_compute_instance',
  'google_compute_resource_policy',
  'google_compute_address',
  'google_kms_crypto_key',
  'google_project',
  'aws_sagemaker_domain',
  'aws_sagemaker_image',
  'aws_iam_role',
  'aws_ssoadmin_region',
  'azurerm_servicebus_subscription',
  'azurerm_servicebus_subscription_rule',
  'azurerm_subscription',
  'azurerm_key_vault',
};

void main() {
  test('namedFactory reads plurals, suffixes and whole names', () {
    String? named(String leaf) =>
        namedFactory('google_compute_instance', leaf, _catalog);
    expect(named('resource_policies'), 'google_compute_resource_policy');
    expect(named('resource_policy_id'), 'google_compute_resource_policy');
    expect(named('addresses'), 'google_compute_address');
    expect(named('kms_crypto_key'), 'google_kms_crypto_key');
    expect(named('address_ref'), 'google_compute_address');
    expect(named('description'), isNull);
    expect(
      namedFactory('aws_sagemaker_domain', 'image_arn', _catalog),
      'aws_sagemaker_image',
    );
    expect(
      namedFactory('aws_sagemaker_domain', 'iam_role_arn', _catalog),
      'aws_iam_role',
    );
    expect(
      namedFactory(
        'azurerm_servicebus_subscription_rule',
        'subscription_id',
        _catalog,
      ),
      'azurerm_servicebus_subscription',
    );
    expect(
      namedFactory(
        'azurerm_servicebus_subscription_rule',
        'key_vault_id',
        _catalog,
      ),
      'azurerm_key_vault',
    );
  });

  test('a string named after a factory is listed, a typed input is not', () {
    MigrateSlot slot(String name, {bool reference = false}) => MigrateSlot(
      tfName: name,
      dartName: name,
      kind: reference ? MigrateSlotKind.reference : MigrateSlotKind.scalar,
      required: false,
      dartType: reference ? 'GoogleComputeAddress' : 'String',
      attribute: reference ? 'id' : null,
    );
    final manifest = MigrateManifest(
      package: 'terradart_google',
      entries: [
        MigrateEntry(
          tfType: 'google_compute_instance',
          className: 'GoogleComputeInstance',
          barrel: 'compute',
          kind: CatalogKind.resource,
          slots: [
            slot('resource_policies'),
            slot('address', reference: true),
            slot('project'),
            slot('description'),
          ],
          getters: const [],
        ),
      ],
      helpers: const {},
      enums: const {},
    );
    expect(untypedReferences(manifest, _catalog), {
      'google_compute_instance.resource_policies':
          'google_compute_resource_policy',
    });
  });

  test('--fix records a new input, keeps a reason and drops a stale entry', () {
    final result = syncReferenceDebt(
      {'google_a.kept': 'a free value', 'google_a.gone': 'a free value'},
      {'google_a.kept': 'google_kept', 'google_a.added': 'google_added'},
    );
    expect(result.debt, {
      'google_a.kept': 'a free value',
      'google_a.added': 'awaiting-review: is it a google_added?',
    });
    expect(result.missing, ['google_a.added (named after google_added)']);
    expect(result.stale, ['google_a.gone']);
    expect(parseReferenceDebt(renderReferenceDebt({'google': result.debt})), {
      'google': result.debt,
    });
  });

  test('every untyped input named after a factory has a reason', () {
    final debt = parseReferenceDebt(File(referenceDebtPath).readAsStringSync());
    final providers = File('tool/providers.yaml').readAsStringSync();
    final untyped = untypedReferencesByLane(providers);
    expect(
      untyped.keys,
      [for (final lane in parseWrapLanes(providers)) lane.name],
      reason:
          'give the lane `references: typed` in tool/providers.yaml; without '
          'it nobody hears of a new input that names a resource',
    );
    expect(untyped.keys, containsAll(debt.keys));
    for (final MapEntry(key: lane, value: inputs) in untyped.entries) {
      final (debt: _, :missing, :stale) = syncReferenceDebt(
        debt[lane] ?? const {},
        inputs,
      );
      expect(
        missing,
        isEmpty,
        reason:
            'type it in tool/reference_targets.yaml '
            'or give the reason in $referenceDebtPath ($lane)',
      );
      expect(stale, isEmpty, reason: 'typed or gone ($lane)');
    }
  });
}
