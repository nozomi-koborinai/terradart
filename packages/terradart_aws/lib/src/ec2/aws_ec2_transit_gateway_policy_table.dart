// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;

/// Sensitive field paths for `aws_ec2_transit_gateway_policy_table`.
const Set<String> _awsEc2TransitGatewayPolicyTableSensitive = <String>{};

/// Factory wrapper for `aws_ec2_transit_gateway_policy_table`.
final class AwsEc2TransitGatewayPolicyTable extends Resource {
  AwsEc2TransitGatewayPolicyTable(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEc2TransitGateway> transitGatewayId,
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
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_policy_table';

  @override
  Set<String> get sensitiveFields => _awsEc2TransitGatewayPolicyTableSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayPolicyTable>`.
  RefTo<AwsEc2TransitGatewayPolicyTable> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');
}
