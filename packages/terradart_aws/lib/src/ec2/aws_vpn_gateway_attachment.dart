// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc.dart' show AwsVpc;
import '../ec2/aws_vpn_gateway.dart' show AwsVpnGateway;

/// Sensitive field paths for `aws_vpn_gateway_attachment`.
const Set<String> _awsVpnGatewayAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_vpn_gateway_attachment`.
final class AwsVpnGatewayAttachment extends Resource {
  AwsVpnGatewayAttachment(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpc> vpcId,
    required RefTo<AwsVpnGateway> vpnGatewayId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'vpc_id': vpcId.encodeAs('id'),
           'vpn_gateway_id': vpnGatewayId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpn_gateway_attachment';

  @override
  Set<String> get sensitiveFields => _awsVpnGatewayAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpnGatewayAttachment>`.
  RefTo<AwsVpnGatewayAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_id` attribute.
  TfRef<String> get vpcId => TfRef.attribute<String>(this, 'vpc_id');

  /// Reference to `vpn_gateway_id` attribute.
  TfRef<String> get vpnGatewayId =>
      TfRef.attribute<String>(this, 'vpn_gateway_id');
}
