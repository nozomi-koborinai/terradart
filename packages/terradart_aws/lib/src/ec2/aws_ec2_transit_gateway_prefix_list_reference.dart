// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_managed_prefix_list.dart' show AwsEc2ManagedPrefixList;
import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;
import '../ec2/aws_ec2_transit_gateway_vpc_attachment.dart'
    show AwsEc2TransitGatewayVpcAttachment;

/// Sensitive field paths for `aws_ec2_transit_gateway_prefix_list_reference`.
const Set<String> _awsEc2TransitGatewayPrefixListReferenceSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_prefix_list_reference`.
final class AwsEc2TransitGatewayPrefixListReference extends Resource {
  AwsEc2TransitGatewayPrefixListReference(
    super.localName, {
    TfArg<bool>? blackhole,
    required RefTo<AwsEc2ManagedPrefixList> prefixListId,
    TfArg<String>? region,
    RefTo<AwsEc2TransitGatewayVpcAttachment>? transitGatewayAttachmentId,
    required RefTo<AwsEc2TransitGateway> transitGatewayRouteTableId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'blackhole': ?blackhole,
           'prefix_list_id': prefixListId.encodeAs('id'),
           'region': ?region,
           'transit_gateway_attachment_id': ?transitGatewayAttachmentId
               ?.encodeAs('id'),
           'transit_gateway_route_table_id': transitGatewayRouteTableId
               .encodeAs('association_default_route_table_id'),
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_prefix_list_reference';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayPrefixListReferenceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayPrefixListReference>`.
  RefTo<AwsEc2TransitGatewayPrefixListReference> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `prefix_list_owner_id` attribute.
  TfRef<String> get prefixListOwnerId =>
      TfRef.attribute<String>(this, 'prefix_list_owner_id');

  /// Reference to `blackhole` attribute.
  TfRef<bool> get blackhole => TfRef.attribute<bool>(this, 'blackhole');

  /// Reference to `prefix_list_id` attribute.
  TfRef<String> get prefixListId =>
      TfRef.attribute<String>(this, 'prefix_list_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');

  /// Reference to `transit_gateway_route_table_id` attribute.
  TfRef<String> get transitGatewayRouteTableId =>
      TfRef.attribute<String>(this, 'transit_gateway_route_table_id');
}
