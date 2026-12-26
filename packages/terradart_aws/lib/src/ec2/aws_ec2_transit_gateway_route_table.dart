// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;

/// Sensitive field paths for `aws_ec2_transit_gateway_route_table`.
const Set<String> _awsEc2TransitGatewayRouteTableSensitive = <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_route_table`.
final class AwsEc2TransitGatewayRouteTable extends Resource {
  AwsEc2TransitGatewayRouteTable(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEc2TransitGateway> transitGatewayId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'tags': ?tags,
           'transit_gateway_id': transitGatewayId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_route_table';

  @override
  Set<String> get sensitiveFields => _awsEc2TransitGatewayRouteTableSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayRouteTable>`.
  RefTo<AwsEc2TransitGatewayRouteTable> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `default_association_route_table` attribute.
  TfRef<bool> get defaultAssociationRouteTable =>
      TfRef.attribute<bool>(this, 'default_association_route_table');

  /// Reference to `default_propagation_route_table` attribute.
  TfRef<bool> get defaultPropagationRouteTable =>
      TfRef.attribute<bool>(this, 'default_propagation_route_table');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');
}
