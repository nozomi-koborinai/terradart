// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../batch/azurerm_batch_account.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_batch_account`.
const Set<String> _azurermBatchAccountSensitive = <String>{
  'primary_access_key',
  'secondary_access_key',
};

/// Factory wrapper for `azurerm_batch_account`.
///
/// Use this data source to access information about an existing Batch Account.
final class DataAzurermBatchAccount extends Data {
  static const String tfType = 'azurerm_batch_account';

  DataAzurermBatchAccount(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  @override
  Set<String> get sensitiveFields => _azurermBatchAccountSensitive;

  /// A reference to the `azurerm_batch_account` this data source reads, for
  /// arguments typed `RefTo<AzurermBatchAccount>`.
  RefTo<AzurermBatchAccount> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_endpoint` attribute.
  TfRef<String> get accountEndpoint =>
      TfRef.attribute<String>(this, 'account_endpoint');

  /// Reference to `encryption` attribute.
  TfRef<List<Map<String, Object?>>> get encryption =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'encryption');

  /// Reference to `key_vault_reference` attribute.
  TfRef<List<Map<String, Object?>>> get keyVaultReference =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'key_vault_reference');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `pool_allocation_mode` attribute.
  TfRef<String> get poolAllocationMode =>
      TfRef.attribute<String>(this, 'pool_allocation_mode');

  /// Reference to `primary_access_key` attribute.
  TfRef<String> get primaryAccessKey =>
      TfRef.attribute<String>(this, 'primary_access_key');

  /// Reference to `secondary_access_key` attribute.
  TfRef<String> get secondaryAccessKey =>
      TfRef.attribute<String>(this, 'secondary_access_key');

  /// Reference to `storage_account_id` attribute.
  TfRef<String> get storageAccountId =>
      TfRef.attribute<String>(this, 'storage_account_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
