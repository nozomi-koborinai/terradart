// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../recovery/azurerm_recovery_services_vault.dart'
    show AzurermRecoveryServicesVault;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;

/// Sensitive field paths for `azurerm_backup_container_storage_account`.
const Set<String> _azurermBackupContainerStorageAccountSensitive = <String>{};

/// Factory wrapper for `azurerm_backup_container_storage_account`.
///
/// Manages registration of a Storage Account with Azure Backup. Storage
/// Accounts must be registered with an Azure Recovery Vault to backup file
/// shares within the Storage Account. Registering a Storage Account with a
/// vault creates what is known as a protection container within Azure Recovery
/// Services. Once the container is created, Azure file shares within the
/// Storage Account can be backed up using the
/// `azurerm_backup_protected_file_share` resource.
final class AzurermBackupContainerStorageAccount extends Resource {
  AzurermBackupContainerStorageAccount(
    super.localName, {
    required RefTo<AzurermRecoveryServicesVault> recoveryVaultName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermStorageAccount> storageAccountId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'recovery_vault_name': recoveryVaultName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'storage_account_id': storageAccountId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_backup_container_storage_account';

  @override
  Set<String> get sensitiveFields =>
      _azurermBackupContainerStorageAccountSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermBackupContainerStorageAccount>`.
  RefTo<AzurermBackupContainerStorageAccount> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `recovery_vault_name` attribute.
  TfRef<String> get recoveryVaultName =>
      TfRef.attribute<String>(this, 'recovery_vault_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `storage_account_id` attribute.
  TfRef<String> get storageAccountId =>
      TfRef.attribute<String>(this, 'storage_account_id');
}
