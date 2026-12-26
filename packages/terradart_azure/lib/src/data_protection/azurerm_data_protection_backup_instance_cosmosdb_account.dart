// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cosmosdb/azurerm_cosmosdb_account.dart' show AzurermCosmosdbAccount;
import '../data_protection/azurerm_data_protection_backup_policy_cosmosdb_account.dart'
    show AzurermDataProtectionBackupPolicyCosmosdbAccount;
import '../data_protection/azurerm_data_protection_backup_vault.dart'
    show AzurermDataProtectionBackupVault;

/// Sensitive field paths for `azurerm_data_protection_backup_instance_cosmosdb_account`.
const Set<String> _azurermDataProtectionBackupInstanceCosmosdbAccountSensitive =
    <String>{};

/// Factory wrapper for `azurerm_data_protection_backup_instance_cosmosdb_account`.
///
/// Backs up a Cosmos DB account with a Data Protection backup vault. The
/// account must use continuous backup mode. Before this resource is created, the
/// vault's system-assigned identity needs the `Reader` role on the resource group
/// of the account and the `Cosmos DB Operator` role on the account.
final class AzurermDataProtectionBackupInstanceCosmosdbAccount
    extends Resource {
  AzurermDataProtectionBackupInstanceCosmosdbAccount(
    super.localName, {
    required RefTo<AzurermCosmosdbAccount> cosmosdbAccountId,
    required RefTo<AzurermDataProtectionBackupPolicyCosmosdbAccount>
    dataProtectionBackupPolicyCosmosdbAccountId,
    required RefTo<AzurermDataProtectionBackupVault>
    dataProtectionBackupVaultId,
    required TfArg<String> location,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cosmosdb_account_id': cosmosdbAccountId.encodeAs('id'),
           'data_protection_backup_policy_cosmosdb_account_id':
               dataProtectionBackupPolicyCosmosdbAccountId.encodeAs('id'),
           'data_protection_backup_vault_id': dataProtectionBackupVaultId
               .encodeAs('id'),
           'location': location,
           'name': name,
         },
       );

  static const String tfType =
      'azurerm_data_protection_backup_instance_cosmosdb_account';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataProtectionBackupInstanceCosmosdbAccountSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataProtectionBackupInstanceCosmosdbAccount>`.
  RefTo<AzurermDataProtectionBackupInstanceCosmosdbAccount> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `protection_state` attribute.
  TfRef<String> get protectionState =>
      TfRef.attribute<String>(this, 'protection_state');

  /// Reference to `cosmosdb_account_id` attribute.
  TfRef<String> get cosmosdbAccountId =>
      TfRef.attribute<String>(this, 'cosmosdb_account_id');

  /// Reference to `data_protection_backup_policy_cosmosdb_account_id` attribute.
  TfRef<String> get dataProtectionBackupPolicyCosmosdbAccountId =>
      TfRef.attribute<String>(
        this,
        'data_protection_backup_policy_cosmosdb_account_id',
      );

  /// Reference to `data_protection_backup_vault_id` attribute.
  TfRef<String> get dataProtectionBackupVaultId =>
      TfRef.attribute<String>(this, 'data_protection_backup_vault_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');
}
