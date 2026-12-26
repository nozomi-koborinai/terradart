// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_policy_table.dart'
    show AwsEc2TransitGatewayPolicyTable;
import '../networkmanager/aws_networkmanager_transit_gateway_peering.dart'
    show AwsNetworkmanagerTransitGatewayPeering;

/// Sensitive field paths for `aws_ec2_transit_gateway_policy_table_association`.
const Set<String> _awsEc2TransitGatewayPolicyTableAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_policy_table_association`.
final class AwsEc2TransitGatewayPolicyTableAssociation extends Resource {
  AwsEc2TransitGatewayPolicyTableAssociation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsNetworkmanagerTransitGatewayPeering>
    transitGatewayAttachmentId,
    required RefTo<AwsEc2TransitGatewayPolicyTable> transitGatewayPolicyTableId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'transit_gateway_attachment_id': transitGatewayAttachmentId.encodeAs(
             'transit_gateway_peering_attachment_id',
           ),
           'transit_gateway_policy_table_id': transitGatewayPolicyTableId
               .encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_ec2_transit_gateway_policy_table_association';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayPolicyTableAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayPolicyTableAssociation>`.
  RefTo<AwsEc2TransitGatewayPolicyTableAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `transit_gateway_attachment_id` attribute.
  TfRef<String> get transitGatewayAttachmentId =>
      TfRef.attribute<String>(this, 'transit_gateway_attachment_id');

  /// Reference to `transit_gateway_policy_table_id` attribute.
  TfRef<String> get transitGatewayPolicyTableId =>
      TfRef.attribute<String>(this, 'transit_gateway_policy_table_id');
}
