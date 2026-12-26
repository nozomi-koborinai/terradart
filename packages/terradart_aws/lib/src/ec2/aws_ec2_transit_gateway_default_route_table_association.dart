// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;
import '../ec2/aws_ec2_transit_gateway_route_table.dart'
    show AwsEc2TransitGatewayRouteTable;

/// Sensitive field paths for `aws_ec2_transit_gateway_default_route_table_association`.
const Set<String> _awsEc2TransitGatewayDefaultRouteTableAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_default_route_table_association`.
final class AwsEc2TransitGatewayDefaultRouteTableAssociation extends Resource {
  AwsEc2TransitGatewayDefaultRouteTableAssociation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsEc2TransitGateway> transitGatewayId,
    required RefTo<AwsEc2TransitGatewayRouteTable> transitGatewayRouteTableId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'transit_gateway_id': transitGatewayId.encodeAs('id'),
           'transit_gateway_route_table_id': transitGatewayRouteTableId
               .encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_ec2_transit_gateway_default_route_table_association';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayDefaultRouteTableAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayDefaultRouteTableAssociation>`.
  RefTo<AwsEc2TransitGatewayDefaultRouteTableAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `original_default_route_table_id` attribute.
  TfRef<String> get originalDefaultRouteTableId =>
      TfRef.attribute<String>(this, 'original_default_route_table_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');

  /// Reference to `transit_gateway_route_table_id` attribute.
  TfRef<String> get transitGatewayRouteTableId =>
      TfRef.attribute<String>(this, 'transit_gateway_route_table_id');
}
