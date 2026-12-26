// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_multicast_domain.dart'
    show AwsEc2TransitGatewayMulticastDomain;
import '../ec2/aws_ec2_transit_gateway_vpc_attachment.dart'
    show AwsEc2TransitGatewayVpcAttachment;
import '../ec2/aws_subnet.dart' show AwsSubnet;

/// Sensitive field paths for `aws_ec2_transit_gateway_multicast_domain_association`.
const Set<String> _awsEc2TransitGatewayMulticastDomainAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_multicast_domain_association`.
final class AwsEc2TransitGatewayMulticastDomainAssociation extends Resource {
  AwsEc2TransitGatewayMulticastDomainAssociation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsSubnet> subnetId,
    required RefTo<AwsEc2TransitGatewayVpcAttachment>
    transitGatewayAttachmentId,
    required RefTo<AwsEc2TransitGatewayMulticastDomain>
    transitGatewayMulticastDomainId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'subnet_id': subnetId.encodeAs('id'),
           'transit_gateway_attachment_id': transitGatewayAttachmentId.encodeAs(
             'id',
           ),
           'transit_gateway_multicast_domain_id':
               transitGatewayMulticastDomainId.encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_ec2_transit_gateway_multicast_domain_association';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayMulticastDomainAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayMulticastDomainAssociation>`.
  RefTo<AwsEc2TransitGatewayMulticastDomainAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');

  /// Reference to `transit_gateway_multicast_domain_id` attribute.
  TfRef<String> get transitGatewayMulticastDomainId =>
      TfRef.attribute<String>(this, 'transit_gateway_multicast_domain_id');
}
