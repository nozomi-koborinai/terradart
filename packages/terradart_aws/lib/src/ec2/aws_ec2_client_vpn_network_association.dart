// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_client_vpn_endpoint.dart' show AwsEc2ClientVpnEndpoint;
import '../ec2/aws_subnet.dart' show AwsSubnet;

/// Sensitive field paths for `aws_ec2_client_vpn_network_association`.
const Set<String> _awsEc2ClientVpnNetworkAssociationSensitive = <String>{};

/// Factory wrapper for `aws_ec2_client_vpn_network_association`.
final class AwsEc2ClientVpnNetworkAssociation extends Resource {
  AwsEc2ClientVpnNetworkAssociation(
    super.localName, {
    required RefTo<AwsEc2ClientVpnEndpoint> clientVpnEndpointId,
    TfArg<String>? region,
    required RefTo<AwsSubnet> subnetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_vpn_endpoint_id': clientVpnEndpointId.encodeAs('id'),
           'region': ?region,
           'subnet_id': subnetId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_ec2_client_vpn_network_association';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2ClientVpnNetworkAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2ClientVpnNetworkAssociation>`.
  RefTo<AwsEc2ClientVpnNetworkAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `association_id` attribute.
  TfRef<String> get associationId =>
      TfRef.attribute<String>(this, 'association_id');

  /// Reference to `vpc_id` attribute.
  TfRef<String> get vpcId => TfRef.attribute<String>(this, 'vpc_id');

  /// Reference to `client_vpn_endpoint_id` attribute.
  TfRef<String> get clientVpnEndpointId =>
      TfRef.attribute<String>(this, 'client_vpn_endpoint_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');
}
