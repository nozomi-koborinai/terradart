// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_sync.dart' show AzurermStorageSync;
import '../storage/azurerm_storage_sync_group.dart';

/// Sensitive field paths for `azurerm_storage_sync_group`.
const Set<String> _azurermStorageSyncGroupSensitive = <String>{};

/// Factory wrapper for `azurerm_storage_sync_group`.
///
/// Use this data source to access information about an existing Storage Sync
/// Group.
final class DataAzurermStorageSyncGroup extends Data {
  DataAzurermStorageSyncGroup(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermStorageSync> storageSyncId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'storage_sync_id': storageSyncId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_storage_sync_group';

  @override
  Set<String> get sensitiveFields => _azurermStorageSyncGroupSensitive;

  /// A reference to the `azurerm_storage_sync_group` this data source reads, for
  /// arguments typed `RefTo<AzurermStorageSyncGroup>`.
  RefTo<AzurermStorageSyncGroup> get ref => refAs<AzurermStorageSyncGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `storage_sync_id` attribute.
  TfRef<String> get storageSyncId =>
      TfRef.attribute<String>(this, 'storage_sync_id');
}
