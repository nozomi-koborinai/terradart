// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_peering_attachment.dart'
    show AwsEc2TransitGatewayPeeringAttachment;

/// Sensitive field paths for `aws_ec2_transit_gateway_peering_attachment_accepter`.
const Set<String> _awsEc2TransitGatewayPeeringAttachmentAccepterSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_peering_attachment_accepter`.
final class AwsEc2TransitGatewayPeeringAttachmentAccepter extends Resource {
  AwsEc2TransitGatewayPeeringAttachmentAccepter(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEc2TransitGatewayPeeringAttachment>
    transitGatewayAttachmentId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'tags': ?tags,
           'transit_gateway_attachment_id': transitGatewayAttachmentId.encodeAs(
             'id',
           ),
         },
       );

  static const String tfType =
      'aws_ec2_transit_gateway_peering_attachment_accepter';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayPeeringAttachmentAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayPeeringAttachmentAccepter>`.
  RefTo<AwsEc2TransitGatewayPeeringAttachmentAccepter> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `peer_account_id` attribute.
  TfRef<String> get peerAccountId =>
      TfRef.attribute<String>(this, 'peer_account_id');

  /// Reference to `peer_region` attribute.
  TfRef<String> get peerRegion => TfRef.attribute<String>(this, 'peer_region');

  /// Reference to `peer_transit_gateway_id` attribute.
  TfRef<String> get peerTransitGatewayId =>
      TfRef.attribute<String>(this, 'peer_transit_gateway_id');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');
}
