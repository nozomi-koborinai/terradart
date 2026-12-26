// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route/azurerm_route_table.dart' show AzurermRouteTable;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_subnet_route_table_association`.
const Set<String> _azurermSubnetRouteTableAssociationSensitive = <String>{};

/// Factory wrapper for `azurerm_subnet_route_table_association`.
///
/// Associates a [Route Table](route_table.html) with a [Subnet](subnet.html)
/// within a [Virtual Network](virtual_network.html).
final class AzurermSubnetRouteTableAssociation extends Resource {
  AzurermSubnetRouteTableAssociation(
    super.localName, {
    required RefTo<AzurermRouteTable> routeTableId,
    required RefTo<AzurermSubnet> subnetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'route_table_id': routeTableId.encodeAs('id'),
           'subnet_id': subnetId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_subnet_route_table_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermSubnetRouteTableAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSubnetRouteTableAssociation>`.
  RefTo<AzurermSubnetRouteTableAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');
}
