// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../netapp/azurerm_netapp_account.dart' show AzurermNetappAccount;
import '../netapp/azurerm_netapp_pool.dart' show AzurermNetappPool;
import '../netapp/azurerm_netapp_snapshot.dart';
import '../netapp/azurerm_netapp_volume.dart' show AzurermNetappVolume;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_netapp_snapshot`.
const Set<String> _azurermNetappSnapshotSensitive = <String>{};

/// Factory wrapper for `azurerm_netapp_snapshot`.
///
/// Use this data source to access information about an existing NetApp
/// Snapshot.
final class DataAzurermNetappSnapshot extends Data {
  DataAzurermNetappSnapshot(
    super.localName, {
    required RefTo<AzurermNetappAccount> accountName,
    required TfArg<String> name,
    required RefTo<AzurermNetappPool> poolName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermNetappVolume> volumeName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_name': accountName.encodeAs('name'),
           'name': name,
           'pool_name': poolName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'volume_name': volumeName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_netapp_snapshot';

  @override
  Set<String> get sensitiveFields => _azurermNetappSnapshotSensitive;

  /// A reference to the `azurerm_netapp_snapshot` this data source reads, for
  /// arguments typed `RefTo<AzurermNetappSnapshot>`.
  RefTo<AzurermNetappSnapshot> get ref => refAs<AzurermNetappSnapshot>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `account_name` attribute.
  TfRef<String> get accountName =>
      TfRef.attribute<String>(this, 'account_name');

  /// Reference to `pool_name` attribute.
  TfRef<String> get poolName => TfRef.attribute<String>(this, 'pool_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `volume_name` attribute.
  TfRef<String> get volumeName => TfRef.attribute<String>(this, 'volume_name');
}
