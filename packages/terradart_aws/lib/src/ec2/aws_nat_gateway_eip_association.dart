// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_eip.dart' show AwsEip;
import '../ec2/aws_nat_gateway.dart' show AwsNatGateway;

/// Sensitive field paths for `aws_nat_gateway_eip_association`.
const Set<String> _awsNatGatewayEipAssociationSensitive = <String>{};

/// Factory wrapper for `aws_nat_gateway_eip_association`.
final class AwsNatGatewayEipAssociation extends Resource {
  AwsNatGatewayEipAssociation(
    super.localName, {
    required RefTo<AwsEip> allocationId,
    required RefTo<AwsNatGateway> natGatewayId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allocation_id': allocationId.encodeAs('id'),
           'nat_gateway_id': natGatewayId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_nat_gateway_eip_association';

  @override
  Set<String> get sensitiveFields => _awsNatGatewayEipAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNatGatewayEipAssociation>`.
  RefTo<AwsNatGatewayEipAssociation> get ref => RefTo.of(this);

  /// Reference to `association_id` attribute.
  TfRef<String> get associationId =>
      TfRef.attribute<String>(this, 'association_id');

  /// Reference to `allocation_id` attribute.
  TfRef<String> get allocationId =>
      TfRef.attribute<String>(this, 'allocation_id');

  /// Reference to `nat_gateway_id` attribute.
  TfRef<String> get natGatewayId =>
      TfRef.attribute<String>(this, 'nat_gateway_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
