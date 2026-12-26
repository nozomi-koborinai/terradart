// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_share.dart' show AzurermStorageShare;
import '../storage/azurerm_storage_sync_group.dart'
    show AzurermStorageSyncGroup;

/// Sensitive field paths for `azurerm_storage_sync_cloud_endpoint`.
const Set<String> _azurermStorageSyncCloudEndpointSensitive = <String>{};

/// Factory wrapper for `azurerm_storage_sync_cloud_endpoint`.
///
/// Manages a Storage Sync Cloud Endpoint.
final class AzurermStorageSyncCloudEndpoint extends Resource {
  AzurermStorageSyncCloudEndpoint(
    super.localName, {
    required RefTo<AzurermStorageShare> fileShareName,
    required TfArg<String> name,
    required RefTo<AzurermStorageAccount> storageAccountId,
    TfArg<String>? storageAccountTenantId,
    required RefTo<AzurermStorageSyncGroup> storageSyncGroupId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'file_share_name': fileShareName.encodeAs('name'),
           'name': name,
           'storage_account_id': storageAccountId.encodeAs('id'),
           'storage_account_tenant_id': ?storageAccountTenantId,
           'storage_sync_group_id': storageSyncGroupId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_storage_sync_cloud_endpoint';

  @override
  Set<String> get sensitiveFields => _azurermStorageSyncCloudEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStorageSyncCloudEndpoint>`.
  RefTo<AzurermStorageSyncCloudEndpoint> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `file_share_name` attribute.
  TfRef<String> get fileShareName =>
      TfRef.attribute<String>(this, 'file_share_name');

  /// Reference to `storage_account_id` attribute.
  TfRef<String> get storageAccountId =>
      TfRef.attribute<String>(this, 'storage_account_id');

  /// Reference to `storage_account_tenant_id` attribute.
  TfRef<String> get storageAccountTenantId =>
      TfRef.attribute<String>(this, 'storage_account_tenant_id');

  /// Reference to `storage_sync_group_id` attribute.
  TfRef<String> get storageSyncGroupId =>
      TfRef.attribute<String>(this, 'storage_sync_group_id');
}
