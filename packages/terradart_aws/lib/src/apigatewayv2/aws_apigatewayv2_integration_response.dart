// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;
import '../apigatewayv2/aws_apigatewayv2_integration.dart'
    show AwsApigatewayv2Integration;

/// Sensitive field paths for `aws_apigatewayv2_integration_response`.
const Set<String> _awsApigatewayv2IntegrationResponseSensitive = <String>{};

/// Apigatewayv2 Integration Response Content Handling enum for `content_handling_strategy`.
extension type const Apigatewayv2IntegrationResponseContentHandlingStrategy._(
  TfArg<String> _
)
    implements TfArg<String> {
  Apigatewayv2IntegrationResponseContentHandlingStrategy.variable(String name)
    : this._(TfArg.variable(name));
  Apigatewayv2IntegrationResponseContentHandlingStrategy.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const Apigatewayv2IntegrationResponseContentHandlingStrategy.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const convertToBinary =
      Apigatewayv2IntegrationResponseContentHandlingStrategy._(
        TfArgLiteral('CONVERT_TO_BINARY'),
      );
  static const convertToText =
      Apigatewayv2IntegrationResponseContentHandlingStrategy._(
        TfArgLiteral('CONVERT_TO_TEXT'),
      );

  static const List<Apigatewayv2IntegrationResponseContentHandlingStrategy>
  values = [convertToBinary, convertToText];
}

/// Factory wrapper for `aws_apigatewayv2_integration_response`.
final class AwsApigatewayv2IntegrationResponse extends Resource {
  AwsApigatewayv2IntegrationResponse(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    Apigatewayv2IntegrationResponseContentHandlingStrategy?
    contentHandlingStrategy,
    required RefTo<AwsApigatewayv2Integration> integrationId,
    required TfArg<String> integrationResponseKey,
    TfArg<String>? region,
    TfArg<Map<String, String>>? responseTemplates,
    TfArg<String>? templateSelectionExpression,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'content_handling_strategy': ?contentHandlingStrategy,
           'integration_id': integrationId.encodeAs('id'),
           'integration_response_key': integrationResponseKey,
           'region': ?region,
           'response_templates': ?responseTemplates,
           'template_selection_expression': ?templateSelectionExpression,
         },
       );

  static const String tfType = 'aws_apigatewayv2_integration_response';

  @override
  Set<String> get sensitiveFields =>
      _awsApigatewayv2IntegrationResponseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2IntegrationResponse>`.
  RefTo<AwsApigatewayv2IntegrationResponse> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `content_handling_strategy` attribute.
  TfRef<String> get contentHandlingStrategy =>
      TfRef.attribute<String>(this, 'content_handling_strategy');

  /// Reference to `integration_id` attribute.
  TfRef<String> get integrationId =>
      TfRef.attribute<String>(this, 'integration_id');

  /// Reference to `integration_response_key` attribute.
  TfRef<String> get integrationResponseKey =>
      TfRef.attribute<String>(this, 'integration_response_key');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `response_templates` attribute.
  TfRef<Map<String, String>> get responseTemplates =>
      TfRef.attribute<Map<String, String>>(this, 'response_templates');

  /// Reference to `template_selection_expression` attribute.
  TfRef<String> get templateSelectionExpression =>
      TfRef.attribute<String>(this, 'template_selection_expression');
}
