// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_customer_gateway.dart' show AwsCustomerGateway;
import '../networkmanager/aws_networkmanager_device.dart'
    show AwsNetworkmanagerDevice;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_link.dart'
    show AwsNetworkmanagerLink;

/// Sensitive field paths for `aws_networkmanager_customer_gateway_association`.
const Set<String> _awsNetworkmanagerCustomerGatewayAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_networkmanager_customer_gateway_association`.
final class AwsNetworkmanagerCustomerGatewayAssociation extends Resource {
  AwsNetworkmanagerCustomerGatewayAssociation(
    super.localName, {
    required RefTo<AwsCustomerGateway> customerGatewayArn,
    required RefTo<AwsNetworkmanagerDevice> deviceId,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    RefTo<AwsNetworkmanagerLink>? linkId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'customer_gateway_arn': customerGatewayArn.encodeAs('arn'),
           'device_id': deviceId.encodeAs('id'),
           'global_network_id': globalNetworkId.encodeAs('id'),
           'link_id': ?linkId?.encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_networkmanager_customer_gateway_association';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerCustomerGatewayAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerCustomerGatewayAssociation>`.
  RefTo<AwsNetworkmanagerCustomerGatewayAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `customer_gateway_arn` attribute.
  TfRef<String> get customerGatewayArn =>
      TfRef.attribute<String>(this, 'customer_gateway_arn');

  /// Reference to `device_id` attribute.
  TfRef<String> get deviceId => TfRef.attribute<String>(this, 'device_id');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `link_id` attribute.
  TfRef<String> get linkId => TfRef.attribute<String>(this, 'link_id');
}
