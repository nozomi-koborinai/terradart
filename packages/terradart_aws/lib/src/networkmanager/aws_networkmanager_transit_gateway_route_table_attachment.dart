// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_route_table.dart'
    show AwsEc2TransitGatewayRouteTable;
import '../networkmanager/aws_networkmanager_transit_gateway_peering.dart'
    show AwsNetworkmanagerTransitGatewayPeering;

/// Sensitive field paths for `aws_networkmanager_transit_gateway_route_table_attachment`.
const Set<String>
_awsNetworkmanagerTransitGatewayRouteTableAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_transit_gateway_route_table_attachment`.
final class AwsNetworkmanagerTransitGatewayRouteTableAttachment
    extends Resource {
  AwsNetworkmanagerTransitGatewayRouteTableAttachment(
    super.localName, {
    required RefTo<AwsNetworkmanagerTransitGatewayPeering> peeringId,
    TfArg<String>? routingPolicyLabel,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEc2TransitGatewayRouteTable> transitGatewayRouteTableArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'peering_id': peeringId.encodeAs('id'),
           'routing_policy_label': ?routingPolicyLabel,
           'tags': ?tags,
           'transit_gateway_route_table_arn': transitGatewayRouteTableArn
               .encodeAs('arn'),
         },
       );

  static const String tfType =
      'aws_networkmanager_transit_gateway_route_table_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerTransitGatewayRouteTableAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerTransitGatewayRouteTableAttachment>`.
  RefTo<AwsNetworkmanagerTransitGatewayRouteTableAttachment> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `attachment_policy_rule_number` attribute.
  TfRef<num> get attachmentPolicyRuleNumber =>
      TfRef.attribute<num>(this, 'attachment_policy_rule_number');

  /// Reference to `attachment_type` attribute.
  TfRef<String> get attachmentType =>
      TfRef.attribute<String>(this, 'attachment_type');

  /// Reference to `core_network_arn` attribute.
  TfRef<String> get coreNetworkArn =>
      TfRef.attribute<String>(this, 'core_network_arn');

  /// Reference to `core_network_id` attribute.
  TfRef<String> get coreNetworkId =>
      TfRef.attribute<String>(this, 'core_network_id');

  /// Reference to `edge_location` attribute.
  TfRef<String> get edgeLocation =>
      TfRef.attribute<String>(this, 'edge_location');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `segment_name` attribute.
  TfRef<String> get segmentName =>
      TfRef.attribute<String>(this, 'segment_name');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `peering_id` attribute.
  TfRef<String> get peeringId => TfRef.attribute<String>(this, 'peering_id');

  /// Reference to `routing_policy_label` attribute.
  TfRef<String> get routingPolicyLabel =>
      TfRef.attribute<String>(this, 'routing_policy_label');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_route_table_arn` attribute.
  TfRef<String> get transitGatewayRouteTableArn =>
      TfRef.attribute<String>(this, 'transit_gateway_route_table_arn');
}
