// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_method_response`.
const Set<String> _awsApiGatewayMethodResponseSensitive = <String>{};

/// Api Gateway Method Response Http enum for `http_method`.
extension type const ApiGatewayMethodResponseHttpMethod._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayMethodResponseHttpMethod.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayMethodResponseHttpMethod.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayMethodResponseHttpMethod.arg(TfArg<String> arg) : this._(arg);

  static const any = ApiGatewayMethodResponseHttpMethod._(TfArgLiteral('ANY'));
  static const delete = ApiGatewayMethodResponseHttpMethod._(
    TfArgLiteral('DELETE'),
  );
  static const get = ApiGatewayMethodResponseHttpMethod._(TfArgLiteral('GET'));
  static const head = ApiGatewayMethodResponseHttpMethod._(
    TfArgLiteral('HEAD'),
  );
  static const options = ApiGatewayMethodResponseHttpMethod._(
    TfArgLiteral('OPTIONS'),
  );
  static const patch = ApiGatewayMethodResponseHttpMethod._(
    TfArgLiteral('PATCH'),
  );
  static const post = ApiGatewayMethodResponseHttpMethod._(
    TfArgLiteral('POST'),
  );
  static const put = ApiGatewayMethodResponseHttpMethod._(TfArgLiteral('PUT'));

  static const List<ApiGatewayMethodResponseHttpMethod> values = [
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

/// Factory wrapper for `aws_api_gateway_method_response`.
final class AwsApiGatewayMethodResponse extends Resource {
  AwsApiGatewayMethodResponse(
    super.localName, {
    required ApiGatewayMethodResponseHttpMethod httpMethod,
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
