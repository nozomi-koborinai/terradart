// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_connect_peer.dart'
    show AwsEc2TransitGatewayConnectPeer;
import '../networkmanager/aws_networkmanager_device.dart'
    show AwsNetworkmanagerDevice;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_link.dart'
    show AwsNetworkmanagerLink;

/// Sensitive field paths for `aws_networkmanager_transit_gateway_connect_peer_association`.
const Set<String>
_awsNetworkmanagerTransitGatewayConnectPeerAssociationSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_transit_gateway_connect_peer_association`.
final class AwsNetworkmanagerTransitGatewayConnectPeerAssociation
    extends Resource {
  AwsNetworkmanagerTransitGatewayConnectPeerAssociation(
    super.localName, {
    required RefTo<AwsNetworkmanagerDevice> deviceId,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    RefTo<AwsNetworkmanagerLink>? linkId,
    required RefTo<AwsEc2TransitGatewayConnectPeer>
    transitGatewayConnectPeerArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'device_id': deviceId.encodeAs('id'),
           'global_network_id': globalNetworkId.encodeAs('id'),
           'link_id': ?linkId?.encodeAs('id'),
           'transit_gateway_connect_peer_arn': transitGatewayConnectPeerArn
               .encodeAs('arn'),
         },
       );

  static const String tfType =
      'aws_networkmanager_transit_gateway_connect_peer_association';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerTransitGatewayConnectPeerAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerTransitGatewayConnectPeerAssociation>`.
  RefTo<AwsNetworkmanagerTransitGatewayConnectPeerAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `device_id` attribute.
  TfRef<String> get deviceId => TfRef.attribute<String>(this, 'device_id');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `link_id` attribute.
  TfRef<String> get linkId => TfRef.attribute<String>(this, 'link_id');

  /// Reference to `transit_gateway_connect_peer_arn` attribute.
  TfRef<String> get transitGatewayConnectPeerArn =>
      TfRef.attribute<String>(this, 'transit_gateway_connect_peer_arn');
}
