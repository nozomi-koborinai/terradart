// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_secret.dart'
    show GoogleSecretManagerSecret;
import '../secret_manager/google_secret_manager_secret_iam_policy.dart';

/// Sensitive field paths for `google_secret_manager_secret_iam_policy`.
const Set<String> _googleSecretManagerSecretIamPolicySensitive = <String>{};

/// Factory wrapper for `google_secret_manager_secret_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleSecretManagerSecretIamPolicy extends Data {
  DataGoogleSecretManagerSecretIamPolicy(
    super.localName, {
    TfArg<String>? project,
    required RefTo<GoogleSecretManagerSecret> secretId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project': ?project,
           'secret_id': secretId.encodeAs('secret_id'),
         },
       );

  static const String tfType = 'google_secret_manager_secret_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleSecretManagerSecretIamPolicySensitive;

  /// A reference to the `google_secret_manager_secret_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleSecretManagerSecretIamPolicy>`.
  RefTo<GoogleSecretManagerSecretIamPolicy> get ref =>
      refAs<GoogleSecretManagerSecretIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');
}
