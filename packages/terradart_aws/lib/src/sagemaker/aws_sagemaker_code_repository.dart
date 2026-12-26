// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_sagemaker_code_repository`.
const Set<String> _awsSagemakerCodeRepositorySensitive = <String>{};

/// Typed helper for the `git_config` block of
/// `aws_sagemaker_code_repository` (derived from provider schema).
@immutable
final class SagemakerCodeRepositoryGitConfig {
  const SagemakerCodeRepositoryGitConfig({
    this.branch,
    required this.repositoryUrl,
    this.secretArn,
  });

  final TfArg<String>? branch;

  final TfArg<String> repositoryUrl;

  final RefTo<AwsSecretsmanagerSecret>? secretArn;

  @internal
  Map<String, Object?> encode() => {
    'branch': ?branch?.toTfJson(),
    'repository_url': repositoryUrl.toTfJson(),
    'secret_arn': ?secretArn?.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_sagemaker_code_repository`.
final class AwsSagemakerCodeRepository extends Resource {
  AwsSagemakerCodeRepository(
    super.localName, {
    required TfArg<String> codeRepositoryName,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required SagemakerCodeRepositoryGitConfig gitConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'code_repository_name': codeRepositoryName,
           'region': ?region,
           'tags': ?tags,
           'git_config': TfArg.literal(gitConfig.encode()),
         },
       );

  static const String tfType = 'aws_sagemaker_code_repository';

  @override
  Set<String> get sensitiveFields => _awsSagemakerCodeRepositorySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSagemakerCodeRepository>`.
  RefTo<AwsSagemakerCodeRepository> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `code_repository_name` attribute.
  TfRef<String> get codeRepositoryName =>
      TfRef.attribute<String>(this, 'code_repository_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
