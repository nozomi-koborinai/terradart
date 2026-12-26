// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint_service.dart' show AwsVpcEndpointService;

/// Sensitive field paths for `aws_vpc_endpoint_service_allowed_principal`.
const Set<String> _awsVpcEndpointServiceAllowedPrincipalSensitive = <String>{};

/// Factory wrapper for `aws_vpc_endpoint_service_allowed_principal`.
final class AwsVpcEndpointServiceAllowedPrincipal extends Resource {
  AwsVpcEndpointServiceAllowedPrincipal(
    super.localName, {
    required TfArg<String> principalArn,
    TfArg<String>? region,
    required RefTo<AwsVpcEndpointService> vpcEndpointServiceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'principal_arn': principalArn,
           'region': ?region,
           'vpc_endpoint_service_id': vpcEndpointServiceId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_service_allowed_principal';

  @override
  Set<String> get sensitiveFields =>
      _awsVpcEndpointServiceAllowedPrincipalSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointServiceAllowedPrincipal>`.
  RefTo<AwsVpcEndpointServiceAllowedPrincipal> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `principal_arn` attribute.
  TfRef<String> get principalArn =>
      TfRef.attribute<String>(this, 'principal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_endpoint_service_id` attribute.
  TfRef<String> get vpcEndpointServiceId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_service_id');
}
