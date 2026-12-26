// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;
import '../apigatewayv2/aws_apigatewayv2_route.dart' show AwsApigatewayv2Route;

/// Sensitive field paths for `aws_apigatewayv2_route_response`.
const Set<String> _awsApigatewayv2RouteResponseSensitive = <String>{};

/// Factory wrapper for `aws_apigatewayv2_route_response`.
final class AwsApigatewayv2RouteResponse extends Resource {
  AwsApigatewayv2RouteResponse(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    TfArg<String>? modelSelectionExpression,
    TfArg<String>? region,
    TfArg<Map<String, String>>? responseModels,
    required RefTo<AwsApigatewayv2Route> routeId,
    required TfArg<String> routeResponseKey,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'model_selection_expression': ?modelSelectionExpression,
           'region': ?region,
           'response_models': ?responseModels,
           'route_id': routeId.encodeAs('id'),
           'route_response_key': routeResponseKey,
         },
       );

  static const String tfType = 'aws_apigatewayv2_route_response';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2RouteResponseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2RouteResponse>`.
  RefTo<AwsApigatewayv2RouteResponse> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `model_selection_expression` attribute.
  TfRef<String> get modelSelectionExpression =>
      TfRef.attribute<String>(this, 'model_selection_expression');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `response_models` attribute.
  TfRef<Map<String, String>> get responseModels =>
      TfRef.attribute<Map<String, String>>(this, 'response_models');

  /// Reference to `route_id` attribute.
  TfRef<String> get routeId => TfRef.attribute<String>(this, 'route_id');

  /// Reference to `route_response_key` attribute.
  TfRef<String> get routeResponseKey =>
      TfRef.attribute<String>(this, 'route_response_key');
}
