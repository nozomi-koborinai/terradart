// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../nat/azurerm_nat_gateway.dart' show AzurermNatGateway;
import '../network/azurerm_public_ip_prefix.dart' show AzurermPublicIpPrefix;

/// Sensitive field paths for `azurerm_nat_gateway_public_ip_prefix_association`.
const Set<String> _azurermNatGatewayPublicIpPrefixAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_nat_gateway_public_ip_prefix_association`.
///
/// Manages a NAT Gateway Public IP Prefix association.
final class AzurermNatGatewayPublicIpPrefixAssociation extends Resource {
  AzurermNatGatewayPublicIpPrefixAssociation(
    super.localName, {
    required RefTo<AzurermNatGateway> natGatewayId,
    required RefTo<AzurermPublicIpPrefix> publicIpPrefixId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'nat_gateway_id': natGatewayId.encodeAs('id'),
           'public_ip_prefix_id': publicIpPrefixId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_nat_gateway_public_ip_prefix_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermNatGatewayPublicIpPrefixAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNatGatewayPublicIpPrefixAssociation>`.
  RefTo<AzurermNatGatewayPublicIpPrefixAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `nat_gateway_id` attribute.
  TfRef<String> get natGatewayId =>
      TfRef.attribute<String>(this, 'nat_gateway_id');

  /// Reference to `public_ip_prefix_id` attribute.
  TfRef<String> get publicIpPrefixId =>
      TfRef.attribute<String>(this, 'public_ip_prefix_id');
}
