// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/azurerm_managed_disk.dart' show AzurermManagedDisk;
import '../data_protection/azurerm_data_protection_backup_policy_disk.dart'
    show AzurermDataProtectionBackupPolicyDisk;
import '../data_protection/azurerm_data_protection_backup_vault.dart'
    show AzurermDataProtectionBackupVault;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_data_protection_backup_instance_disk`.
const Set<String> _azurermDataProtectionBackupInstanceDiskSensitive =
    <String>{};

/// Factory wrapper for `azurerm_data_protection_backup_instance_disk`.
///
/// Manages a Backup Instance to back up Disk.
final class AzurermDataProtectionBackupInstanceDisk extends Resource {
  AzurermDataProtectionBackupInstanceDisk(
    super.localName, {
    required RefTo<AzurermDataProtectionBackupPolicyDisk> backupPolicyId,
    required RefTo<AzurermManagedDisk> diskId,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> snapshotResourceGroupName,
    TfArg<String>? snapshotSubscriptionId,
    required RefTo<AzurermDataProtectionBackupVault> vaultId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_policy_id': backupPolicyId.encodeAs('id'),
           'disk_id': diskId.encodeAs('id'),
           'location': location,
           'name': name,
           'snapshot_resource_group_name': snapshotResourceGroupName.encodeAs(
             'name',
           ),
           'snapshot_subscription_id': ?snapshotSubscriptionId,
           'vault_id': vaultId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_data_protection_backup_instance_disk';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataProtectionBackupInstanceDiskSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataProtectionBackupInstanceDisk>`.
  RefTo<AzurermDataProtectionBackupInstanceDisk> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `protection_state` attribute.
  TfRef<String> get protectionState =>
      TfRef.attribute<String>(this, 'protection_state');

  /// Reference to `backup_policy_id` attribute.
  TfRef<String> get backupPolicyId =>
      TfRef.attribute<String>(this, 'backup_policy_id');

  /// Reference to `disk_id` attribute.
  TfRef<String> get diskId => TfRef.attribute<String>(this, 'disk_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `snapshot_resource_group_name` attribute.
  TfRef<String> get snapshotResourceGroupName =>
      TfRef.attribute<String>(this, 'snapshot_resource_group_name');

  /// Reference to `snapshot_subscription_id` attribute.
  TfRef<String> get snapshotSubscriptionId =>
      TfRef.attribute<String>(this, 'snapshot_subscription_id');

  /// Reference to `vault_id` attribute.
  TfRef<String> get vaultId => TfRef.attribute<String>(this, 'vault_id');
}
