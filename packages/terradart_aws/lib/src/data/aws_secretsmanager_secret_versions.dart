// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_secretsmanager_secret_versions`.
const Set<String> _awsSecretsmanagerSecretVersionsSensitive = <String>{};

/// Factory wrapper for `aws_secretsmanager_secret_versions`.
final class DataAwsSecretsmanagerSecretVersions extends Data {
  DataAwsSecretsmanagerSecretVersions(
    super.localName, {
    TfArg<bool>? includeDeprecated,
    TfArg<String>? region,
    required RefTo<AwsSecretsmanagerSecret> secretId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'include_deprecated': ?includeDeprecated,
           'region': ?region,
           'secret_id': secretId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_secretsmanager_secret_versions';

  @override
  Set<String> get sensitiveFields => _awsSecretsmanagerSecretVersionsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `secret_arn` attribute.
  TfRef<String> get secretArn => TfRef.attribute<String>(this, 'secret_arn');

  /// Reference to `secret_name` attribute.
  TfRef<String> get secretName => TfRef.attribute<String>(this, 'secret_name');

  /// Reference to `versions` attribute.
  TfRef<List<Map<String, Object?>>> get versions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'versions');

  /// Reference to `include_deprecated` attribute.
  TfRef<bool> get includeDeprecated =>
      TfRef.attribute<bool>(this, 'include_deprecated');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');
}
