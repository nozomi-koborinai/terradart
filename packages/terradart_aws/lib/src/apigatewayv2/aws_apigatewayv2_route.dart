// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;
import '../apigatewayv2/aws_apigatewayv2_authorizer.dart'
    show AwsApigatewayv2Authorizer;

/// Sensitive field paths for `aws_apigatewayv2_route`.
const Set<String> _awsApigatewayv2RouteSensitive = <String>{};

/// Apigatewayv2 Route Authorization enum for `authorization_type`.
extension type const Apigatewayv2RouteAuthorizationType._(TfArg<String> _)
    implements TfArg<String> {
  Apigatewayv2RouteAuthorizationType.variable(String name)
    : this._(TfArg.variable(name));
  Apigatewayv2RouteAuthorizationType.expression(String template)
    : this._(TfArg.expression(template));
  const Apigatewayv2RouteAuthorizationType.arg(TfArg<String> arg) : this._(arg);

  static const none = Apigatewayv2RouteAuthorizationType._(
    TfArgLiteral('NONE'),
  );
  static const awsIam = Apigatewayv2RouteAuthorizationType._(
    TfArgLiteral('AWS_IAM'),
  );
  static const custom = Apigatewayv2RouteAuthorizationType._(
    TfArgLiteral('CUSTOM'),
  );
  static const jwt = Apigatewayv2RouteAuthorizationType._(TfArgLiteral('JWT'));

  static const List<Apigatewayv2RouteAuthorizationType> values = [
    none,
    awsIam,
    custom,
    jwt,
  ];
}

/// Typed helper for the `request_parameter` block of
/// `aws_apigatewayv2_route` (derived from provider schema).
@immutable
final class Apigatewayv2RouteRequestParameter {
  const Apigatewayv2RouteRequestParameter({
    required this.requestParameterKey,
    required this.required,
  });

  final TfArg<String> requestParameterKey;

  final TfArg<bool> required;

  @internal
  Map<String, Object?> encode() => {
    'request_parameter_key': requestParameterKey.toTfJson(),
    'required': required.toTfJson(),
  };
}

/// Factory wrapper for `aws_apigatewayv2_route`.
final class AwsApigatewayv2Route extends Resource {
  AwsApigatewayv2Route(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    TfArg<bool>? apiKeyRequired,
    TfArg<List<String>>? authorizationScopes,
    Apigatewayv2RouteAuthorizationType? authorizationType,
    RefTo<AwsApigatewayv2Authorizer>? authorizerId,
    TfArg<String>? modelSelectionExpression,
    TfArg<String>? operationName,
    TfArg<String>? region,
    TfArg<Map<String, String>>? requestModels,
    required TfArg<String> routeKey,
    TfArg<String>? routeResponseSelectionExpression,
    TfArg<String>? target,
    List<Apigatewayv2RouteRequestParameter>? requestParameter,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'api_key_required': ?apiKeyRequired,
           'authorization_scopes': ?authorizationScopes,
           'authorization_type': ?authorizationType,
           'authorizer_id': ?authorizerId?.encodeAs('id'),
           'model_selection_expression': ?modelSelectionExpression,
           'operation_name': ?operationName,
           'region': ?region,
           'request_models': ?requestModels,
           'route_key': routeKey,
           'route_response_selection_expression':
               ?routeResponseSelectionExpression,
           'target': ?target,
           if (requestParameter != null)
             'request_parameter': TfArg.literal([
               for (final e in requestParameter) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_apigatewayv2_route';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2RouteSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2Route>`.
  RefTo<AwsApigatewayv2Route> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `api_key_required` attribute.
  TfRef<bool> get apiKeyRequired =>
      TfRef.attribute<bool>(this, 'api_key_required');

  /// Reference to `authorization_scopes` attribute.
  TfRef<List<String>> get authorizationScopes =>
      TfRef.attribute<List<String>>(this, 'authorization_scopes');

  /// Reference to `authorization_type` attribute.
  TfRef<String> get authorizationType =>
      TfRef.attribute<String>(this, 'authorization_type');

  /// Reference to `authorizer_id` attribute.
  TfRef<String> get authorizerId =>
      TfRef.attribute<String>(this, 'authorizer_id');

  /// Reference to `model_selection_expression` attribute.
  TfRef<String> get modelSelectionExpression =>
      TfRef.attribute<String>(this, 'model_selection_expression');

  /// Reference to `operation_name` attribute.
  TfRef<String> get operationName =>
      TfRef.attribute<String>(this, 'operation_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `request_models` attribute.
  TfRef<Map<String, String>> get requestModels =>
      TfRef.attribute<Map<String, String>>(this, 'request_models');

  /// Reference to `route_key` attribute.
  TfRef<String> get routeKey => TfRef.attribute<String>(this, 'route_key');

  /// Reference to `route_response_selection_expression` attribute.
  TfRef<String> get routeResponseSelectionExpression =>
      TfRef.attribute<String>(this, 'route_response_selection_expression');

  /// Reference to `target` attribute.
  TfRef<String> get target => TfRef.attribute<String>(this, 'target');
}
