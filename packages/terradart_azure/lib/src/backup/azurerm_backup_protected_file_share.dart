// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../backup/azurerm_backup_policy_file_share.dart'
    show AzurermBackupPolicyFileShare;
import '../recovery/azurerm_recovery_services_vault.dart'
    show AzurermRecoveryServicesVault;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_share.dart' show AzurermStorageShare;

/// Sensitive field paths for `azurerm_backup_protected_file_share`.
const Set<String> _azurermBackupProtectedFileShareSensitive = <String>{};

/// Factory wrapper for `azurerm_backup_protected_file_share`.
///
/// Manages an Azure Backup Protected File Share to enable backups for file
/// shares within an Azure Storage Account.
final class AzurermBackupProtectedFileShare extends Resource {
  AzurermBackupProtectedFileShare(
    super.localName, {
    required RefTo<AzurermBackupPolicyFileShare> backupPolicyId,
    required RefTo<AzurermRecoveryServicesVault> recoveryVaultName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermStorageShare> sourceFileShareName,
    required RefTo<AzurermStorageAccount> sourceStorageAccountId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_policy_id': backupPolicyId.encodeAs('id'),
           'recovery_vault_name': recoveryVaultName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'source_file_share_name': sourceFileShareName.encodeAs('name'),
           'source_storage_account_id': sourceStorageAccountId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_backup_protected_file_share';

  @override
  Set<String> get sensitiveFields => _azurermBackupProtectedFileShareSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermBackupProtectedFileShare>`.
  RefTo<AzurermBackupProtectedFileShare> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `backup_policy_id` attribute.
  TfRef<String> get backupPolicyId =>
      TfRef.attribute<String>(this, 'backup_policy_id');

  /// Reference to `recovery_vault_name` attribute.
  TfRef<String> get recoveryVaultName =>
      TfRef.attribute<String>(this, 'recovery_vault_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `source_file_share_name` attribute.
  TfRef<String> get sourceFileShareName =>
      TfRef.attribute<String>(this, 'source_file_share_name');

  /// Reference to `source_storage_account_id` attribute.
  TfRef<String> get sourceStorageAccountId =>
      TfRef.attribute<String>(this, 'source_storage_account_id');
}
