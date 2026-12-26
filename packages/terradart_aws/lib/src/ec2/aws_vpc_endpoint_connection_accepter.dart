// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;
import '../ec2/aws_vpc_endpoint_service.dart' show AwsVpcEndpointService;

/// Sensitive field paths for `aws_vpc_endpoint_connection_accepter`.
const Set<String> _awsVpcEndpointConnectionAccepterSensitive = <String>{};

/// Factory wrapper for `aws_vpc_endpoint_connection_accepter`.
final class AwsVpcEndpointConnectionAccepter extends Resource {
  AwsVpcEndpointConnectionAccepter(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpcEndpoint> vpcEndpointId,
    required RefTo<AwsVpcEndpointService> vpcEndpointServiceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
           'vpc_endpoint_service_id': vpcEndpointServiceId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_connection_accepter';

  @override
  Set<String> get sensitiveFields => _awsVpcEndpointConnectionAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointConnectionAccepter>`.
  RefTo<AwsVpcEndpointConnectionAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `vpc_endpoint_state` attribute.
  TfRef<String> get vpcEndpointState =>
      TfRef.attribute<String>(this, 'vpc_endpoint_state');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');

  /// Reference to `vpc_endpoint_service_id` attribute.
  TfRef<String> get vpcEndpointServiceId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_service_id');
}
