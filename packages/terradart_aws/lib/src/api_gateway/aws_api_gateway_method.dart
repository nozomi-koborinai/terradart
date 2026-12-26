// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_authorizer.dart'
    show AwsApiGatewayAuthorizer;
import '../api_gateway/aws_api_gateway_request_validator.dart'
    show AwsApiGatewayRequestValidator;
import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_method`.
const Set<String> _awsApiGatewayMethodSensitive = <String>{};

/// Api Gateway Method Http enum for `http_method`.
extension type const ApiGatewayMethodHttpMethod._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayMethodHttpMethod.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayMethodHttpMethod.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayMethodHttpMethod.arg(TfArg<String> arg) : this._(arg);

  static const any = ApiGatewayMethodHttpMethod._(TfArgLiteral('ANY'));
  static const delete = ApiGatewayMethodHttpMethod._(TfArgLiteral('DELETE'));
  static const get = ApiGatewayMethodHttpMethod._(TfArgLiteral('GET'));
  static const head = ApiGatewayMethodHttpMethod._(TfArgLiteral('HEAD'));
  static const options = ApiGatewayMethodHttpMethod._(TfArgLiteral('OPTIONS'));
  static const patch = ApiGatewayMethodHttpMethod._(TfArgLiteral('PATCH'));
  static const post = ApiGatewayMethodHttpMethod._(TfArgLiteral('POST'));
  static const put = ApiGatewayMethodHttpMethod._(TfArgLiteral('PUT'));

  static const List<ApiGatewayMethodHttpMethod> values = [
    any,
    delete,
    get,
    head,
    options,
    patch,
    post,
    put,
  ];
}

/// Factory wrapper for `aws_api_gateway_method`.
final class AwsApiGatewayMethod extends Resource {
  AwsApiGatewayMethod(
    super.localName, {
    TfArg<bool>? apiKeyRequired,
    required TfArg<String> authorization,
    TfArg<List<String>>? authorizationScopes,
    RefTo<AwsApiGatewayAuthorizer>? authorizerId,
    required ApiGatewayMethodHttpMethod httpMethod,
    TfArg<String>? operationName,
    TfArg<String>? region,
    TfArg<Map<String, String>>? requestModels,
    TfArg<Map<String, bool>>? requestParameters,
    RefTo<AwsApiGatewayRequestValidator>? requestValidatorId,
    required TfArg<String> resourceId,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_key_required': ?apiKeyRequired,
           'authorization': authorization,
           'authorization_scopes': ?authorizationScopes,
           'authorizer_id': ?authorizerId?.encodeAs('id'),
           'http_method': httpMethod,
           'operation_name': ?operationName,
           'region': ?region,
           'request_models': ?requestModels,
           'request_parameters': ?requestParameters,
           'request_validator_id': ?requestValidatorId?.encodeAs('id'),
           'resource_id': resourceId,
           'rest_api_id': restApiId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_api_gateway_method';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayMethodSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayMethod>`.
  RefTo<AwsApiGatewayMethod> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_key_required` attribute.
  TfRef<bool> get apiKeyRequired =>
      TfRef.attribute<bool>(this, 'api_key_required');

  /// Reference to `authorization` attribute.
  TfRef<String> get authorization =>
      TfRef.attribute<String>(this, 'authorization');

  /// Reference to `authorization_scopes` attribute.
  TfRef<List<String>> get authorizationScopes =>
      TfRef.attribute<List<String>>(this, 'authorization_scopes');

  /// Reference to `authorizer_id` attribute.
  TfRef<String> get authorizerId =>
      TfRef.attribute<String>(this, 'authorizer_id');

  /// Reference to `http_method` attribute.
  TfRef<String> get httpMethod => TfRef.attribute<String>(this, 'http_method');

  /// Reference to `operation_name` attribute.
  TfRef<String> get operationName =>
      TfRef.attribute<String>(this, 'operation_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `request_models` attribute.
  TfRef<Map<String, String>> get requestModels =>
      TfRef.attribute<Map<String, String>>(this, 'request_models');

  /// Reference to `request_parameters` attribute.
  TfRef<Map<String, bool>> get requestParameters =>
      TfRef.attribute<Map<String, bool>>(this, 'request_parameters');

  /// Reference to `request_validator_id` attribute.
  TfRef<String> get requestValidatorId =>
      TfRef.attribute<String>(this, 'request_validator_id');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');
}
