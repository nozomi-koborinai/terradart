// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../recovery/azurerm_recovery_services_vault.dart'
    show AzurermRecoveryServicesVault;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../site_recovery/azurerm_site_recovery_replication_policy.dart';

/// Sensitive field paths for `azurerm_site_recovery_replication_policy`.
const Set<String> _azurermSiteRecoveryReplicationPolicySensitive = <String>{};

/// Factory wrapper for `azurerm_site_recovery_replication_policy`.
///
/// Use this data source to access information about an existing Azure Site
/// Recovery replication policy.
final class DataAzurermSiteRecoveryReplicationPolicy extends Data {
  DataAzurermSiteRecoveryReplicationPolicy(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermRecoveryServicesVault> recoveryVaultName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'recovery_vault_name': recoveryVaultName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_site_recovery_replication_policy';

  @override
  Set<String> get sensitiveFields =>
      _azurermSiteRecoveryReplicationPolicySensitive;

  /// A reference to the `azurerm_site_recovery_replication_policy` this data source reads, for
  /// arguments typed `RefTo<AzurermSiteRecoveryReplicationPolicy>`.
  RefTo<AzurermSiteRecoveryReplicationPolicy> get ref =>
      refAs<AzurermSiteRecoveryReplicationPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application_consistent_snapshot_frequency_in_minutes` attribute.
  TfRef<num> get applicationConsistentSnapshotFrequencyInMinutes =>
      TfRef.attribute<num>(
        this,
        'application_consistent_snapshot_frequency_in_minutes',
      );

  /// Reference to `recovery_point_retention_in_minutes` attribute.
  TfRef<num> get recoveryPointRetentionInMinutes =>
      TfRef.attribute<num>(this, 'recovery_point_retention_in_minutes');

  /// Reference to `recovery_vault_name` attribute.
  TfRef<String> get recoveryVaultName =>
      TfRef.attribute<String>(this, 'recovery_vault_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
