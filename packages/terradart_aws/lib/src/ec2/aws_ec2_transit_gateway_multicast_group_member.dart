// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_multicast_domain.dart'
    show AwsEc2TransitGatewayMulticastDomain;

/// Sensitive field paths for `aws_ec2_transit_gateway_multicast_group_member`.
const Set<String> _awsEc2TransitGatewayMulticastGroupMemberSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_multicast_group_member`.
final class AwsEc2TransitGatewayMulticastGroupMember extends Resource {
  AwsEc2TransitGatewayMulticastGroupMember(
    super.localName, {
    required TfArg<String> groupIpAddress,
    required TfArg<String> networkInterfaceId,
    TfArg<String>? region,
    required RefTo<AwsEc2TransitGatewayMulticastDomain>
    transitGatewayMulticastDomainId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'group_ip_address': groupIpAddress,
           'network_interface_id': networkInterfaceId,
           'region': ?region,
           'transit_gateway_multicast_domain_id':
               transitGatewayMulticastDomainId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_multicast_group_member';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayMulticastGroupMemberSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayMulticastGroupMember>`.
  RefTo<AwsEc2TransitGatewayMulticastGroupMember> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `group_ip_address` attribute.
  TfRef<String> get groupIpAddress =>
      TfRef.attribute<String>(this, 'group_ip_address');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `transit_gateway_multicast_domain_id` attribute.
  TfRef<String> get transitGatewayMulticastDomainId =>
      TfRef.attribute<String>(this, 'transit_gateway_multicast_domain_id');
}
