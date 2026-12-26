// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ecrpublic/aws_ecrpublic_repository.dart' show AwsEcrpublicRepository;

/// Sensitive field paths for `aws_ecrpublic_repository_policy`.
const Set<String> _awsEcrpublicRepositoryPolicySensitive = <String>{};

/// Factory wrapper for `aws_ecrpublic_repository_policy`.
final class AwsEcrpublicRepositoryPolicy extends Resource {
  AwsEcrpublicRepositoryPolicy(
    super.localName, {
    required TfArg<String> policy,
    TfArg<String>? region,
    required RefTo<AwsEcrpublicRepository> repositoryName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': policy,
           'region': ?region,
           'repository_name': repositoryName.encodeAs('repository_name'),
         },
       );

  static const String tfType = 'aws_ecrpublic_repository_policy';

  @override
  Set<String> get sensitiveFields => _awsEcrpublicRepositoryPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEcrpublicRepositoryPolicy>`.
  RefTo<AwsEcrpublicRepositoryPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `registry_id` attribute.
  TfRef<String> get registryId => TfRef.attribute<String>(this, 'registry_id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `repository_name` attribute.
  TfRef<String> get repositoryName =>
      TfRef.attribute<String>(this, 'repository_name');
}
