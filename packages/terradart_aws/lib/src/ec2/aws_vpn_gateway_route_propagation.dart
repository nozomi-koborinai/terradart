// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_route_table.dart' show AwsRouteTable;
import '../ec2/aws_vpn_gateway.dart' show AwsVpnGateway;

/// Sensitive field paths for `aws_vpn_gateway_route_propagation`.
const Set<String> _awsVpnGatewayRoutePropagationSensitive = <String>{};

/// Factory wrapper for `aws_vpn_gateway_route_propagation`.
final class AwsVpnGatewayRoutePropagation extends Resource {
  AwsVpnGatewayRoutePropagation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsRouteTable> routeTableId,
    required RefTo<AwsVpnGateway> vpnGatewayId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'route_table_id': routeTableId.encodeAs('id'),
           'vpn_gateway_id': vpnGatewayId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpn_gateway_route_propagation';

  @override
  Set<String> get sensitiveFields => _awsVpnGatewayRoutePropagationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpnGatewayRoutePropagation>`.
  RefTo<AwsVpnGatewayRoutePropagation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');

  /// Reference to `vpn_gateway_id` attribute.
  TfRef<String> get vpnGatewayId =>
      TfRef.attribute<String>(this, 'vpn_gateway_id');
}
