// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_vpc_endpoint_associations`.
const Set<String> _awsVpcEndpointAssociationsSensitive = <String>{};

/// Factory wrapper for `aws_vpc_endpoint_associations`.
final class DataAwsVpcEndpointAssociations extends Data {
  DataAwsVpcEndpointAssociations(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpcEndpoint> vpcEndpointId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_associations';

  @override
  Set<String> get sensitiveFields => _awsVpcEndpointAssociationsSensitive;

  /// Reference to `associations` attribute.
  TfRef<List<Map<String, Object?>>> get associations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'associations');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');
}
