// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;

/// Sensitive field paths for `aws_networkmanager_transit_gateway_registration`.
const Set<String> _awsNetworkmanagerTransitGatewayRegistrationSensitive =
    <String>{};

/// Factory wrapper for `aws_networkmanager_transit_gateway_registration`.
final class AwsNetworkmanagerTransitGatewayRegistration extends Resource {
  AwsNetworkmanagerTransitGatewayRegistration(
    super.localName, {
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    required RefTo<AwsEc2TransitGateway> transitGatewayArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'global_network_id': globalNetworkId.encodeAs('id'),
           'transit_gateway_arn': transitGatewayArn.encodeAs('arn'),
         },
       );

  static const String tfType =
      'aws_networkmanager_transit_gateway_registration';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerTransitGatewayRegistrationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerTransitGatewayRegistration>`.
  RefTo<AwsNetworkmanagerTransitGatewayRegistration> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `transit_gateway_arn` attribute.
  TfRef<String> get transitGatewayArn =>
      TfRef.attribute<String>(this, 'transit_gateway_arn');
}
