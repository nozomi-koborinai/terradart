// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_vpc_endpoint_policy`.
const Set<String> _awsVpcEndpointPolicySensitive = <String>{};

/// Factory wrapper for `aws_vpc_endpoint_policy`.
final class AwsVpcEndpointPolicy extends Resource {
  AwsVpcEndpointPolicy(
    super.localName, {
    TfArg<String>? policy,
    TfArg<String>? region,
    required RefTo<AwsVpcEndpoint> vpcEndpointId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': ?policy,
           'region': ?region,
           'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_policy';

  @override
  Set<String> get sensitiveFields => _awsVpcEndpointPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointPolicy>`.
  RefTo<AwsVpcEndpointPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');
}
