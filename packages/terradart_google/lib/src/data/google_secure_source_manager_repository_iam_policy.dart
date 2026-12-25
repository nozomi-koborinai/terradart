// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../secure/google_secure_source_manager_repository.dart'
    show GoogleSecureSourceManagerRepository;
import '../secure/google_secure_source_manager_repository_iam_policy.dart';

/// Sensitive field paths for `google_secure_source_manager_repository_iam_policy`.
const Set<String> _googleSecureSourceManagerRepositoryIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_secure_source_manager_repository_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleSecureSourceManagerRepositoryIamPolicy extends Data {
  DataGoogleSecureSourceManagerRepositoryIamPolicy(
    super.localName, {
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleSecureSourceManagerRepository> repositoryId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'project': ?project,
           'repository_id': repositoryId.encodeAs('repository_id'),
         },
       );

  static const String tfType =
      'google_secure_source_manager_repository_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleSecureSourceManagerRepositoryIamPolicySensitive;

  /// A reference to the `google_secure_source_manager_repository_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleSecureSourceManagerRepositoryIamPolicy>`.
  RefTo<GoogleSecureSourceManagerRepositoryIamPolicy> get ref =>
      refAs<GoogleSecureSourceManagerRepositoryIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `repository_id` attribute.
  TfRef<String> get repositoryId =>
      TfRef.attribute<String>(this, 'repository_id');
}
