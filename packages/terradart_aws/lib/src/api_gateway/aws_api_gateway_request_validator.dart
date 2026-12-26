// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_request_validator`.
const Set<String> _awsApiGatewayRequestValidatorSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_request_validator`.
final class AwsApiGatewayRequestValidator extends Resource {
  AwsApiGatewayRequestValidator(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    TfArg<bool>? validateRequestBody,
    TfArg<bool>? validateRequestParameters,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'validate_request_body': ?validateRequestBody,
           'validate_request_parameters': ?validateRequestParameters,
         },
       );

  static const String tfType = 'aws_api_gateway_request_validator';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayRequestValidatorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayRequestValidator>`.
  RefTo<AwsApiGatewayRequestValidator> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `validate_request_body` attribute.
  TfRef<bool> get validateRequestBody =>
      TfRef.attribute<bool>(this, 'validate_request_body');

  /// Reference to `validate_request_parameters` attribute.
  TfRef<bool> get validateRequestParameters =>
      TfRef.attribute<bool>(this, 'validate_request_parameters');
}
