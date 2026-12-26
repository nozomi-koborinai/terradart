// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;
import '../secretsmanager/aws_secretsmanager_secret_version.dart';

/// Sensitive field paths for `aws_secretsmanager_secret_version`.
const Set<String> _awsSecretsmanagerSecretVersionSensitive = <String>{
  'secret_binary',
  'secret_string',
};

/// Factory wrapper for `aws_secretsmanager_secret_version`.
final class DataAwsSecretsmanagerSecretVersion extends Data {
  DataAwsSecretsmanagerSecretVersion(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsSecretsmanagerSecret> secretId,
    TfArg<String>? versionId,
    TfArg<String>? versionStage,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'secret_id': secretId.encodeAs('id'),
           'version_id': ?versionId,
           'version_stage': ?versionStage,
         },
       );

  static const String tfType = 'aws_secretsmanager_secret_version';

  @override
  Set<String> get sensitiveFields => _awsSecretsmanagerSecretVersionSensitive;

  /// A reference to the `aws_secretsmanager_secret_version` this data source reads, for
  /// arguments typed `RefTo<AwsSecretsmanagerSecretVersion>`.
  RefTo<AwsSecretsmanagerSecretVersion> get ref =>
      refAs<AwsSecretsmanagerSecretVersion>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `secret_arn` attribute.
  TfRef<String> get secretArn => TfRef.attribute<String>(this, 'secret_arn');

  /// Reference to `secret_binary` attribute.
  TfRef<String> get secretBinary =>
      TfRef.attribute<String>(this, 'secret_binary');

  /// Reference to `secret_string` attribute.
  TfRef<String> get secretString =>
      TfRef.attribute<String>(this, 'secret_string');

  /// Reference to `version_stages` attribute.
  TfRef<List<String>> get versionStages =>
      TfRef.attribute<List<String>>(this, 'version_stages');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');

  /// Reference to `version_id` attribute.
  TfRef<String> get versionId => TfRef.attribute<String>(this, 'version_id');

  /// Reference to `version_stage` attribute.
  TfRef<String> get versionStage =>
      TfRef.attribute<String>(this, 'version_stage');
}
