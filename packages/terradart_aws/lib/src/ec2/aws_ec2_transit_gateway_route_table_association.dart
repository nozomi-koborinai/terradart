// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_route_table.dart'
    show AwsEc2TransitGatewayRouteTable;

/// Sensitive field paths for `aws_ec2_transit_gateway_route_table_association`.
const Set<String> _awsEc2TransitGatewayRouteTableAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_route_table_association`.
final class AwsEc2TransitGatewayRouteTableAssociation extends Resource {
  AwsEc2TransitGatewayRouteTableAssociation(
    super.localName, {
    TfArg<String>? region,
    TfArg<bool>? replaceExistingAssociation,
    required TfArg<String> transitGatewayAttachmentId,
    required RefTo<AwsEc2TransitGatewayRouteTable> transitGatewayRouteTableId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'replace_existing_association': ?replaceExistingAssociation,
           'transit_gateway_attachment_id': transitGatewayAttachmentId,
           'transit_gateway_route_table_id': transitGatewayRouteTableId
               .encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_ec2_transit_gateway_route_table_association';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayRouteTableAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayRouteTableAssociation>`.
  RefTo<AwsEc2TransitGatewayRouteTableAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `replace_existing_association` attribute.
  TfRef<bool> get replaceExistingAssociation =>
      TfRef.attribute<bool>(this, 'replace_existing_association');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');

  /// Reference to `transit_gateway_route_table_id` attribute.
  TfRef<String> get transitGatewayRouteTableId =>
      TfRef.attribute<String>(this, 'transit_gateway_route_table_id');
}
