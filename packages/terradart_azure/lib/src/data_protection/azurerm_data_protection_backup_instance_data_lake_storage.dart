// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_protection/azurerm_data_protection_backup_policy_data_lake_storage.dart'
    show AzurermDataProtectionBackupPolicyDataLakeStorage;
import '../data_protection/azurerm_data_protection_backup_vault.dart'
    show AzurermDataProtectionBackupVault;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;

/// Sensitive field paths for `azurerm_data_protection_backup_instance_data_lake_storage`.
const Set<String> _azurermDataProtectionBackupInstanceDataLakeStorageSensitive =
    <String>{};

/// Factory wrapper for `azurerm_data_protection_backup_instance_data_lake_storage`.
final class AzurermDataProtectionBackupInstanceDataLakeStorage
    extends Resource {
  AzurermDataProtectionBackupInstanceDataLakeStorage(
    super.localName, {
    required RefTo<AzurermDataProtectionBackupPolicyDataLakeStorage>
    backupPolicyDataLakeStorageId,
    required RefTo<AzurermDataProtectionBackupVault>
    dataProtectionBackupVaultId,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermStorageAccount> storageAccountId,
    required TfArg<List<RefTo<AzurermStorageContainer>>> storageContainerNames,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_policy_data_lake_storage_id': backupPolicyDataLakeStorageId
               .encodeAs('id'),
           'data_protection_backup_vault_id': dataProtectionBackupVaultId
               .encodeAs('id'),
           'location': location,
           'name': name,
           'storage_account_id': storageAccountId.encodeAs('id'),
           'storage_container_names': storageContainerNames.encodeAs('name'),
         },
       );

  static const String tfType =
      'azurerm_data_protection_backup_instance_data_lake_storage';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataProtectionBackupInstanceDataLakeStorageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataProtectionBackupInstanceDataLakeStorage>`.
  RefTo<AzurermDataProtectionBackupInstanceDataLakeStorage> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `protection_state` attribute.
  TfRef<String> get protectionState =>
      TfRef.attribute<String>(this, 'protection_state');

  /// Reference to `backup_policy_data_lake_storage_id` attribute.
  TfRef<String> get backupPolicyDataLakeStorageId =>
      TfRef.attribute<String>(this, 'backup_policy_data_lake_storage_id');

  /// Reference to `data_protection_backup_vault_id` attribute.
  TfRef<String> get dataProtectionBackupVaultId =>
      TfRef.attribute<String>(this, 'data_protection_backup_vault_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `storage_account_id` attribute.
  TfRef<String> get storageAccountId =>
      TfRef.attribute<String>(this, 'storage_account_id');

  /// Reference to `storage_container_names` attribute.
  TfRef<List<String>> get storageContainerNames =>
      TfRef.attribute<List<String>>(this, 'storage_container_names');
}
