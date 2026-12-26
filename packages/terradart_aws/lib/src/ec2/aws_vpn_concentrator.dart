// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;

/// Sensitive field paths for `aws_vpn_concentrator`.
const Set<String> _awsVpnConcentratorSensitive = <String>{};

/// Vpn Concentrator enum for `type`.
extension type const VpnConcentratorType._(TfArg<String> _)
    implements TfArg<String> {
  VpnConcentratorType.variable(String name) : this._(TfArg.variable(name));
  VpnConcentratorType.expression(String template)
    : this._(TfArg.expression(template));
  const VpnConcentratorType.arg(TfArg<String> arg) : this._(arg);

  static const ipsec1 = VpnConcentratorType._(TfArgLiteral('ipsec.1'));

  static const List<VpnConcentratorType> values = [ipsec1];
}

/// Factory wrapper for `aws_vpn_concentrator`.
final class AwsVpnConcentrator extends Resource {
  AwsVpnConcentrator(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEc2TransitGateway> transitGatewayId,
    required VpnConcentratorType type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'tags': ?tags,
           'transit_gateway_id': transitGatewayId.encodeAs('id'),
           'type': type,
         },
       );

  static const String tfType = 'aws_vpn_concentrator';

  @override
  Set<String> get sensitiveFields => _awsVpnConcentratorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpnConcentrator>`.
  RefTo<AwsVpnConcentrator> get ref => RefTo.of(this);

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');

  /// Reference to `vpn_concentrator_id` attribute.
  TfRef<String> get vpnConcentratorId =>
      TfRef.attribute<String>(this, 'vpn_concentrator_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
