// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../netapp/azurerm_netapp_account.dart' show AzurermNetappAccount;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_netapp_backup_vault`.
const Set<String> _azurermNetappBackupVaultSensitive = <String>{};

/// Factory wrapper for `azurerm_netapp_backup_vault`.
final class AzurermNetappBackupVault extends Resource {
  AzurermNetappBackupVault(
    super.localName, {
    required RefTo<AzurermNetappAccount> accountName,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_name': accountName.encodeAs('name'),
           'location': location,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'azurerm_netapp_backup_vault';

  @override
  Set<String> get sensitiveFields => _azurermNetappBackupVaultSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetappBackupVault>`.
  RefTo<AzurermNetappBackupVault> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_name` attribute.
  TfRef<String> get accountName =>
      TfRef.attribute<String>(this, 'account_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
