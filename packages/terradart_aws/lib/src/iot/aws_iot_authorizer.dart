// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;

/// Sensitive field paths for `aws_iot_authorizer`.
const Set<String> _awsIotAuthorizerSensitive = <String>{
  'token_signing_public_keys',
};

/// Iot Authorizer enum for `status`.
extension type const IotAuthorizerStatus._(TfArg<String> _)
    implements TfArg<String> {
  IotAuthorizerStatus.variable(String name) : this._(TfArg.variable(name));
  IotAuthorizerStatus.expression(String template)
    : this._(TfArg.expression(template));
  const IotAuthorizerStatus.arg(TfArg<String> arg) : this._(arg);

  static const active = IotAuthorizerStatus._(TfArgLiteral('ACTIVE'));
  static const inactive = IotAuthorizerStatus._(TfArgLiteral('INACTIVE'));

  static const List<IotAuthorizerStatus> values = [active, inactive];
}

/// Factory wrapper for `aws_iot_authorizer`.
final class AwsIotAuthorizer extends Resource {
  AwsIotAuthorizer(
    super.localName, {
    required RefTo<AwsLambdaFunction> authorizerFunctionArn,
    TfArg<bool>? enableCachingForHttp,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<bool>? signingDisabled,
    IotAuthorizerStatus? status,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? tokenKeyName,
    Sensitive<Map<String, String>>? tokenSigningPublicKeys,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authorizer_function_arn': authorizerFunctionArn.encodeAs('arn'),
           'enable_caching_for_http': ?enableCachingForHttp,
           'name': name,
           'region': ?region,
           'signing_disabled': ?signingDisabled,
           'status': ?status,
           'tags': ?tags,
           'token_key_name': ?tokenKeyName,
           'token_signing_public_keys': ?tokenSigningPublicKeys,
         },
       );

  static const String tfType = 'aws_iot_authorizer';

  @override
  Set<String> get sensitiveFields => _awsIotAuthorizerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIotAuthorizer>`.
  RefTo<AwsIotAuthorizer> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `authorizer_function_arn` attribute.
  TfRef<String> get authorizerFunctionArn =>
      TfRef.attribute<String>(this, 'authorizer_function_arn');

  /// Reference to `enable_caching_for_http` attribute.
  TfRef<bool> get enableCachingForHttp =>
      TfRef.attribute<bool>(this, 'enable_caching_for_http');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `signing_disabled` attribute.
  TfRef<bool> get signingDisabled =>
      TfRef.attribute<bool>(this, 'signing_disabled');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `token_key_name` attribute.
  TfRef<String> get tokenKeyName =>
      TfRef.attribute<String>(this, 'token_key_name');

  /// Reference to `token_signing_public_keys` attribute.
  TfRef<Map<String, String>> get tokenSigningPublicKeys =>
      TfRef.attribute<Map<String, String>>(this, 'token_signing_public_keys');
}
