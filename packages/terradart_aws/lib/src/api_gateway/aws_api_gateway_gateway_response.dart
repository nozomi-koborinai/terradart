// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_gateway_response`.
const Set<String> _awsApiGatewayGatewayResponseSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_gateway_response`.
final class AwsApiGatewayGatewayResponse extends Resource {
  AwsApiGatewayGatewayResponse(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? responseParameters,
    TfArg<Map<String, String>>? responseTemplates,
    required TfArg<String> responseType,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    TfArg<String>? statusCode,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'response_parameters': ?responseParameters,
           'response_templates': ?responseTemplates,
           'response_type': responseType,
           'rest_api_id': restApiId.encodeAs('id'),
           'status_code': ?statusCode,
         },
       );

  static const String tfType = 'aws_api_gateway_gateway_response';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayGatewayResponseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayGatewayResponse>`.
  RefTo<AwsApiGatewayGatewayResponse> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `response_parameters` attribute.
  TfRef<Map<String, String>> get responseParameters =>
      TfRef.attribute<Map<String, String>>(this, 'response_parameters');

  /// Reference to `response_templates` attribute.
  TfRef<Map<String, String>> get responseTemplates =>
      TfRef.attribute<Map<String, String>>(this, 'response_templates');

  /// Reference to `response_type` attribute.
  TfRef<String> get responseType =>
      TfRef.attribute<String>(this, 'response_type');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `status_code` attribute.
  TfRef<String> get statusCode => TfRef.attribute<String>(this, 'status_code');
}
