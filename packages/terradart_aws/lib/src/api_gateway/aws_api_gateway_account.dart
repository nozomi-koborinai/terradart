// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_api_gateway_account`.
const Set<String> _awsApiGatewayAccountSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_account`.
final class AwsApiGatewayAccount extends Resource {
  AwsApiGatewayAccount(
    super.localName, {
    RefTo<AwsIamRole>? cloudwatchRoleArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloudwatch_role_arn': ?cloudwatchRoleArn?.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_api_gateway_account';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayAccountSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayAccount>`.
  RefTo<AwsApiGatewayAccount> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_key_version` attribute.
  TfRef<String> get apiKeyVersion =>
      TfRef.attribute<String>(this, 'api_key_version');

  /// Reference to `features` attribute.
  TfRef<List<String>> get features =>
      TfRef.attribute<List<String>>(this, 'features');

  /// Reference to `throttle_settings` attribute.
  TfRef<List<Map<String, Object?>>> get throttleSettings =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'throttle_settings');

  /// Reference to `cloudwatch_role_arn` attribute.
  TfRef<String> get cloudwatchRoleArn =>
      TfRef.attribute<String>(this, 'cloudwatch_role_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
