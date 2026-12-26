// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;

/// Sensitive field paths for `aws_apigatewayv2_deployment`.
const Set<String> _awsApigatewayv2DeploymentSensitive = <String>{};

/// Factory wrapper for `aws_apigatewayv2_deployment`.
final class AwsApigatewayv2Deployment extends Resource {
  AwsApigatewayv2Deployment(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    TfArg<String>? description,
    TfArg<String>? region,
    TfArg<Map<String, String>>? triggers,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'description': ?description,
           'region': ?region,
           'triggers': ?triggers,
         },
       );

  static const String tfType = 'aws_apigatewayv2_deployment';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2DeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2Deployment>`.
  RefTo<AwsApigatewayv2Deployment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `auto_deployed` attribute.
  TfRef<bool> get autoDeployed => TfRef.attribute<bool>(this, 'auto_deployed');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `triggers` attribute.
  TfRef<Map<String, String>> get triggers =>
      TfRef.attribute<Map<String, String>>(this, 'triggers');
}
