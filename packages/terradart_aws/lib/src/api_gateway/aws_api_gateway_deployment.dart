// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_deployment`.
const Set<String> _awsApiGatewayDeploymentSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_deployment`.
final class AwsApiGatewayDeployment extends Resource {
  AwsApiGatewayDeployment(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    TfArg<Map<String, String>>? triggers,
    TfArg<Map<String, String>>? variables,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'triggers': ?triggers,
           'variables': ?variables,
         },
       );

  static const String tfType = 'aws_api_gateway_deployment';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayDeployment>`.
  RefTo<AwsApiGatewayDeployment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `triggers` attribute.
  TfRef<Map<String, String>> get triggers =>
      TfRef.attribute<Map<String, String>>(this, 'triggers');

  /// Reference to `variables` attribute.
  TfRef<Map<String, String>> get variables =>
      TfRef.attribute<Map<String, String>>(this, 'variables');
}
