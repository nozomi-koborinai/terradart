// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_resource.dart';
import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_resource`.
const Set<String> _awsApiGatewayResourceSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_resource`.
final class DataAwsApiGatewayResource extends Data {
  DataAwsApiGatewayResource(
    super.localName, {
    required TfArg<String> path,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'path': path,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_api_gateway_resource';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayResourceSensitive;

  /// A reference to the `aws_api_gateway_resource` this data source reads, for
  /// arguments typed `RefTo<AwsApiGatewayResource>`.
  RefTo<AwsApiGatewayResource> get ref => refAs<AwsApiGatewayResource>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `parent_id` attribute.
  TfRef<String> get parentId => TfRef.attribute<String>(this, 'parent_id');

  /// Reference to `path_part` attribute.
  TfRef<String> get pathPart => TfRef.attribute<String>(this, 'path_part');

  /// Reference to `path` attribute.
  TfRef<String> get path => TfRef.attribute<String>(this, 'path');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');
}
