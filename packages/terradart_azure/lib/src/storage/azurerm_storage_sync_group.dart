// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_sync.dart' show AzurermStorageSync;

/// Sensitive field paths for `azurerm_storage_sync_group`.
const Set<String> _azurermStorageSyncGroupSensitive = <String>{};

/// Factory wrapper for `azurerm_storage_sync_group`.
///
/// Manages a Storage Sync Group.
final class AzurermStorageSyncGroup extends Resource {
  AzurermStorageSyncGroup(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermStorageSync> storageSyncId,
    super.lifecycle,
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

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStorageSyncGroup>`.
  RefTo<AzurermStorageSyncGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `storage_sync_id` attribute.
  TfRef<String> get storageSyncId =>
      TfRef.attribute<String>(this, 'storage_sync_id');
}
