// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_regional_secret.dart'
    show GoogleSecretManagerRegionalSecret;
import '../secret_manager/google_secret_manager_regional_secret_iam_policy.dart';

/// Sensitive field paths for `google_secret_manager_regional_secret_iam_policy`.
const Set<String> _googleSecretManagerRegionalSecretIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_secret_manager_regional_secret_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleSecretManagerRegionalSecretIamPolicy extends Data {
  DataGoogleSecretManagerRegionalSecretIamPolicy(
    super.localName, {
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleSecretManagerRegionalSecret> secretId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'project': ?project,
           'secret_id': secretId.encodeAs('secret_id'),
         },
       );

  static const String tfType =
      'google_secret_manager_regional_secret_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleSecretManagerRegionalSecretIamPolicySensitive;

  /// A reference to the `google_secret_manager_regional_secret_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleSecretManagerRegionalSecretIamPolicy>`.
  RefTo<GoogleSecretManagerRegionalSecretIamPolicy> get ref =>
      refAs<GoogleSecretManagerRegionalSecretIamPolicy>();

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

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');
}
