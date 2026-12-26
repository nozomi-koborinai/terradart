// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../virtual_wan/azurerm_virtual_hub.dart' show AzurermVirtualHub;
import '../virtual_wan/azurerm_virtual_hub_route_table.dart';

/// Sensitive field paths for `azurerm_virtual_hub_route_table`.
const Set<String> _azurermVirtualHubRouteTableSensitive = <String>{};

/// Factory wrapper for `azurerm_virtual_hub_route_table`.
///
/// Uses this data source to access information about an existing Virtual Hub
/// Route Table.
final class DataAzurermVirtualHubRouteTable extends Data {
  DataAzurermVirtualHubRouteTable(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermVirtualHub> virtualHubName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'virtual_hub_name': virtualHubName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_virtual_hub_route_table';

  @override
  Set<String> get sensitiveFields => _azurermVirtualHubRouteTableSensitive;

  /// A reference to the `azurerm_virtual_hub_route_table` this data source reads, for
  /// arguments typed `RefTo<AzurermVirtualHubRouteTable>`.
  RefTo<AzurermVirtualHubRouteTable> get ref =>
      refAs<AzurermVirtualHubRouteTable>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `labels` attribute.
  TfRef<List<String>> get labels =>
      TfRef.attribute<List<String>>(this, 'labels');

  /// Reference to `route` attribute.
  TfRef<List<Map<String, Object?>>> get route =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'route');

  /// Reference to `virtual_hub_id` attribute.
  TfRef<String> get virtualHubId =>
      TfRef.attribute<String>(this, 'virtual_hub_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `virtual_hub_name` attribute.
  TfRef<String> get virtualHubName =>
      TfRef.attribute<String>(this, 'virtual_hub_name');
}
