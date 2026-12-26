// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_integration_response`.
const Set<String> _awsApiGatewayIntegrationResponseSensitive = <String>{};

/// Api Gateway Integration Response Content enum for `content_handling`.
extension type const ApiGatewayIntegrationResponseContentHandling._(
  TfArg<String> _
)
    implements TfArg<String> {
  ApiGatewayIntegrationResponseContentHandling.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayIntegrationResponseContentHandling.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayIntegrationResponseContentHandling.arg(TfArg<String> arg)
    : this._(arg);

  static const convertToBinary = ApiGatewayIntegrationResponseContentHandling._(
    TfArgLiteral('CONVERT_TO_BINARY'),
  );
  static const convertToText = ApiGatewayIntegrationResponseContentHandling._(
    TfArgLiteral('CONVERT_TO_TEXT'),
  );

  static const List<ApiGatewayIntegrationResponseContentHandling> values = [
    convertToBinary,
    convertToText,
  ];
}

/// Api Gateway Integration Response Http enum for `http_method`.
extension type const ApiGatewayIntegrationResponseHttpMethod._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayIntegrationResponseHttpMethod.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayIntegrationResponseHttpMethod.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayIntegrationResponseHttpMethod.arg(TfArg<String> arg)
    : this._(arg);

  static const any = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('ANY'),
  );
  static const delete = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('DELETE'),
  );
  static const get = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('GET'),
  );
  static const head = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('HEAD'),
  );
  static const options = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('OPTIONS'),
  );
  static const patch = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('PATCH'),
  );
  static const post = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('POST'),
  );
  static const put = ApiGatewayIntegrationResponseHttpMethod._(
    TfArgLiteral('PUT'),
  );

  static const List<ApiGatewayIntegrationResponseHttpMethod> values = [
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

/// Factory wrapper for `aws_api_gateway_integration_response`.
final class AwsApiGatewayIntegrationResponse extends Resource {
  AwsApiGatewayIntegrationResponse(
    super.localName, {
    ApiGatewayIntegrationResponseContentHandling? contentHandling,
    required ApiGatewayIntegrationResponseHttpMethod httpMethod,
    TfArg<String>? region,
    required TfArg<String> resourceId,
    TfArg<Map<String, String>>? responseParameters,
    TfArg<Map<String, String>>? responseTemplates,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    TfArg<String>? selectionPattern,
    required TfArg<String> statusCode,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'content_handling': ?contentHandling,
           'http_method': httpMethod,
           'region': ?region,
           'resource_id': resourceId,
           'response_parameters': ?responseParameters,
           'response_templates': ?responseTemplates,
           'rest_api_id': restApiId.encodeAs('id'),
           'selection_pattern': ?selectionPattern,
           'status_code': statusCode,
         },
       );

  static const String tfType = 'aws_api_gateway_integration_response';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayIntegrationResponseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayIntegrationResponse>`.
  RefTo<AwsApiGatewayIntegrationResponse> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `content_handling` attribute.
  TfRef<String> get contentHandling =>
      TfRef.attribute<String>(this, 'content_handling');

  /// Reference to `http_method` attribute.
  TfRef<String> get httpMethod => TfRef.attribute<String>(this, 'http_method');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `response_parameters` attribute.
  TfRef<Map<String, String>> get responseParameters =>
      TfRef.attribute<Map<String, String>>(this, 'response_parameters');

  /// Reference to `response_templates` attribute.
  TfRef<Map<String, String>> get responseTemplates =>
      TfRef.attribute<Map<String, String>>(this, 'response_templates');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `selection_pattern` attribute.
  TfRef<String> get selectionPattern =>
      TfRef.attribute<String>(this, 'selection_pattern');

  /// Reference to `status_code` attribute.
  TfRef<String> get statusCode => TfRef.attribute<String>(this, 'status_code');
}
