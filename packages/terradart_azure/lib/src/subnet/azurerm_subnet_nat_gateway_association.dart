// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../nat/azurerm_nat_gateway.dart' show AzurermNatGateway;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_subnet_nat_gateway_association`.
const Set<String> _azurermSubnetNatGatewayAssociationSensitive = <String>{};

/// Factory wrapper for `azurerm_subnet_nat_gateway_association`.
///
/// Associates a [NAT Gateway](nat_gateway.html) with a [Subnet](subnet.html)
/// within a [Virtual Network](virtual_network.html).
final class AzurermSubnetNatGatewayAssociation extends Resource {
  AzurermSubnetNatGatewayAssociation(
    super.localName, {
    required RefTo<AzurermNatGateway> natGatewayId,
    required RefTo<AzurermSubnet> subnetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'nat_gateway_id': natGatewayId.encodeAs('id'),
           'subnet_id': subnetId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_subnet_nat_gateway_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermSubnetNatGatewayAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSubnetNatGatewayAssociation>`.
  RefTo<AzurermSubnetNatGatewayAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `nat_gateway_id` attribute.
  TfRef<String> get natGatewayId =>
      TfRef.attribute<String>(this, 'nat_gateway_id');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');
}
