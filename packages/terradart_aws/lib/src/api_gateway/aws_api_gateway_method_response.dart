// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_method_response`.
const Set<String> _awsApiGatewayMethodResponseSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_method_response`.
final class AwsApiGatewayMethodResponse extends Resource {
  AwsApiGatewayMethodResponse(
    super.localName, {
    required TfArg<String> httpMethod,
    TfArg<String>? region,
    required TfArg<String> resourceId,
    TfArg<Map<String, String>>? responseModels,
    TfArg<Map<String, bool>>? responseParameters,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    required TfArg<String> statusCode,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'http_method': httpMethod,
           'region': ?region,
           'resource_id': resourceId,
           'response_models': ?responseModels,
           'response_parameters': ?responseParameters,
           'rest_api_id': restApiId.encodeAs('id'),
           'status_code': statusCode,
         },
       );

  static const String tfType = 'aws_api_gateway_method_response';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayMethodResponseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayMethodResponse>`.
  RefTo<AwsApiGatewayMethodResponse> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `http_method` attribute.
  TfRef<String> get httpMethod => TfRef.attribute<String>(this, 'http_method');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `response_models` attribute.
  TfRef<Map<String, String>> get responseModels =>
      TfRef.attribute<Map<String, String>>(this, 'response_models');

  /// Reference to `response_parameters` attribute.
  TfRef<Map<String, bool>> get responseParameters =>
      TfRef.attribute<Map<String, bool>>(this, 'response_parameters');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `status_code` attribute.
  TfRef<String> get statusCode => TfRef.attribute<String>(this, 'status_code');
}
