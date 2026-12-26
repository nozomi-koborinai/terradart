// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;
import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;

/// Sensitive field paths for `aws_api_gateway_authorizer`.
const Set<String> _awsApiGatewayAuthorizerSensitive = <String>{};

/// Api Gateway Authorizer enum for `type`.
extension type const ApiGatewayAuthorizerType._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayAuthorizerType.variable(String name) : this._(TfArg.variable(name));
  ApiGatewayAuthorizerType.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayAuthorizerType.arg(TfArg<String> arg) : this._(arg);

  static const token = ApiGatewayAuthorizerType._(TfArgLiteral('TOKEN'));
  static const request = ApiGatewayAuthorizerType._(TfArgLiteral('REQUEST'));
  static const cognitoUserPools = ApiGatewayAuthorizerType._(
    TfArgLiteral('COGNITO_USER_POOLS'),
  );

  static const List<ApiGatewayAuthorizerType> values = [
    token,
    request,
    cognitoUserPools,
  ];
}

/// Factory wrapper for `aws_api_gateway_authorizer`.
final class AwsApiGatewayAuthorizer extends Resource {
  AwsApiGatewayAuthorizer(
    super.localName, {
    RefTo<AwsIamRole>? authorizerCredentials,
    TfArg<num>? authorizerResultTtlInSeconds,
    RefTo<AwsLambdaFunction>? authorizerUri,
    TfArg<String>? identitySource,
    TfArg<String>? identityValidationExpression,
    required TfArg<String> name,
    TfArg<List<RefTo<AwsCognitoUserPool>>>? providerArns,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    ApiGatewayAuthorizerType? type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authorizer_credentials': ?authorizerCredentials?.encodeAs('arn'),
           'authorizer_result_ttl_in_seconds': ?authorizerResultTtlInSeconds,
           'authorizer_uri': ?authorizerUri?.encodeAs('invoke_arn'),
           'identity_source': ?identitySource,
           'identity_validation_expression': ?identityValidationExpression,
           'name': name,
           'provider_arns': ?providerArns?.encodeAs('arn'),
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'type': ?type,
         },
       );

  static const String tfType = 'aws_api_gateway_authorizer';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayAuthorizerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayAuthorizer>`.
  RefTo<AwsApiGatewayAuthorizer> get ref => RefTo.of(this);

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

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
