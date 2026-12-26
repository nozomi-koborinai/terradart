// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_connect.dart'
    show AwsEc2TransitGatewayConnect;

/// Sensitive field paths for `aws_ec2_transit_gateway_connect_peer`.
const Set<String> _awsEc2TransitGatewayConnectPeerSensitive = <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_connect_peer`.
final class AwsEc2TransitGatewayConnectPeer extends Resource {
  AwsEc2TransitGatewayConnectPeer(
    super.localName, {
    TfArg<String>? bgpAsn,
    required TfArg<List<String>> insideCidrBlocks,
    required TfArg<String> peerAddress,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? transitGatewayAddress,
    required RefTo<AwsEc2TransitGatewayConnect> transitGatewayAttachmentId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bgp_asn': ?bgpAsn,
           'inside_cidr_blocks': insideCidrBlocks,
           'peer_address': peerAddress,
           'region': ?region,
           'tags': ?tags,
           'transit_gateway_address': ?transitGatewayAddress,
           'transit_gateway_attachment_id': transitGatewayAttachmentId.encodeAs(
             'id',
           ),
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_connect_peer';

  @override
  Set<String> get sensitiveFields => _awsEc2TransitGatewayConnectPeerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayConnectPeer>`.
  RefTo<AwsEc2TransitGatewayConnectPeer> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `bgp_peer_address` attribute.
  TfRef<String> get bgpPeerAddress =>
      TfRef.attribute<String>(this, 'bgp_peer_address');

  /// Reference to `bgp_transit_gateway_addresses` attribute.
  TfRef<List<String>> get bgpTransitGatewayAddresses =>
      TfRef.attribute<List<String>>(this, 'bgp_transit_gateway_addresses');

  /// Reference to `bgp_asn` attribute.
  TfRef<String> get bgpAsn => TfRef.attribute<String>(this, 'bgp_asn');

  /// Reference to `inside_cidr_blocks` attribute.
  TfRef<List<String>> get insideCidrBlocks =>
      TfRef.attribute<List<String>>(this, 'inside_cidr_blocks');

  /// Reference to `peer_address` attribute.
  TfRef<String> get peerAddress =>
      TfRef.attribute<String>(this, 'peer_address');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_address` attribute.
  TfRef<String> get transitGatewayAddress =>
      TfRef.attribute<String>(this, 'transit_gateway_address');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');
}
