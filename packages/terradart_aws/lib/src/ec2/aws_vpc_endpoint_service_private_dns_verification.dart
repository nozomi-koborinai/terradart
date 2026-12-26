// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint_service.dart' show AwsVpcEndpointService;

/// Sensitive field paths for `aws_vpc_endpoint_service_private_dns_verification`.
const Set<String> _awsVpcEndpointServicePrivateDnsVerificationSensitive =
    <String>{};

/// Factory wrapper for `aws_vpc_endpoint_service_private_dns_verification`.
final class AwsVpcEndpointServicePrivateDnsVerification extends Resource {
  AwsVpcEndpointServicePrivateDnsVerification(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpcEndpointService> serviceId,
    TfArg<bool>? waitForVerification,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'service_id': serviceId.encodeAs('id'),
           'wait_for_verification': ?waitForVerification,
         },
       );

  static const String tfType =
      'aws_vpc_endpoint_service_private_dns_verification';

  @override
  Set<String> get sensitiveFields =>
      _awsVpcEndpointServicePrivateDnsVerificationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointServicePrivateDnsVerification>`.
  RefTo<AwsVpcEndpointServicePrivateDnsVerification> get ref => RefTo.of(this);

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_id` attribute.
  TfRef<String> get serviceId => TfRef.attribute<String>(this, 'service_id');

  /// Reference to `wait_for_verification` attribute.
  TfRef<bool> get waitForVerification =>
      TfRef.attribute<bool>(this, 'wait_for_verification');
}
