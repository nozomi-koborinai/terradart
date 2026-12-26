// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_vpc_endpoint_private_dns`.
const Set<String> _awsVpcEndpointPrivateDnsSensitive = <String>{};

/// Factory wrapper for `aws_vpc_endpoint_private_dns`.
final class AwsVpcEndpointPrivateDns extends Resource {
  AwsVpcEndpointPrivateDns(
    super.localName, {
    required TfArg<bool> privateDnsEnabled,
    TfArg<String>? region,
    required RefTo<AwsVpcEndpoint> vpcEndpointId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'private_dns_enabled': privateDnsEnabled,
           'region': ?region,
           'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_private_dns';

  @override
  Set<String> get sensitiveFields => _awsVpcEndpointPrivateDnsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointPrivateDns>`.
  RefTo<AwsVpcEndpointPrivateDns> get ref => RefTo.of(this);

  /// Reference to `private_dns_enabled` attribute.
  TfRef<bool> get privateDnsEnabled =>
      TfRef.attribute<bool>(this, 'private_dns_enabled');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');
}
