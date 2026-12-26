// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_authorizer.dart';
import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_authorizer`.
const Set<String> _awsApiGatewayAuthorizerSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_authorizer`.
final class DataAwsApiGatewayAuthorizer extends Data {
  DataAwsApiGatewayAuthorizer(
    super.localName, {
    required TfArg<String> authorizerId,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authorizer_id': authorizerId,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_api_gateway_authorizer';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayAuthorizerSensitive;

  /// A reference to the `aws_api_gateway_authorizer` this data source reads, for
  /// arguments typed `RefTo<AwsApiGatewayAuthorizer>`.
  RefTo<AwsApiGatewayAuthorizer> get ref => refAs<AwsApiGatewayAuthorizer>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `authorizer_credentials` attribute.
  TfRef<String> get authorizerCredentials =>
      TfRef.attribute<String>(this, 'authorizer_credentials');

  /// Reference to `authorizer_result_ttl_in_seconds` attribute.
  TfRef<num> get authorizerResultTtlInSeconds =>
      TfRef.attribute<num>(this, 'authorizer_result_ttl_in_seconds');

  /// Reference to `authorizer_uri` attribute.
  TfRef<String> get authorizerUri =>
      TfRef.attribute<String>(this, 'authorizer_uri');

  /// Reference to `identity_source` attribute.
  TfRef<String> get identitySource =>
      TfRef.attribute<String>(this, 'identity_source');

  /// Reference to `identity_validation_expression` attribute.
  TfRef<String> get identityValidationExpression =>
      TfRef.attribute<String>(this, 'identity_validation_expression');

  /// Reference to `provider_arns` attribute.
  TfRef<List<String>> get providerArns =>
      TfRef.attribute<List<String>>(this, 'provider_arns');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `authorizer_id` attribute.
  TfRef<String> get authorizerId =>
      TfRef.attribute<String>(this, 'authorizer_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');
}
