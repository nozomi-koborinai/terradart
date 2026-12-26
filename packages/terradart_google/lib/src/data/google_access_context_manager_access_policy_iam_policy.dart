// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../access_context_manager/google_access_context_manager_access_policy.dart'
    show GoogleAccessContextManagerAccessPolicy;
import '../access_context_manager/google_access_context_manager_access_policy_iam_policy.dart';

/// Sensitive field paths for `google_access_context_manager_access_policy_iam_policy`.
const Set<String> _googleAccessContextManagerAccessPolicyIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_access_context_manager_access_policy_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleAccessContextManagerAccessPolicyIamPolicy extends Data {
  DataGoogleAccessContextManagerAccessPolicyIamPolicy(
    super.localName, {
    required RefTo<GoogleAccessContextManagerAccessPolicy> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name.encodeAs('name')});

  static const String tfType =
      'google_access_context_manager_access_policy_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleAccessContextManagerAccessPolicyIamPolicySensitive;

  /// A reference to the `google_access_context_manager_access_policy_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleAccessContextManagerAccessPolicyIamPolicy>`.
  RefTo<GoogleAccessContextManagerAccessPolicyIamPolicy> get ref =>
      refAs<GoogleAccessContextManagerAccessPolicyIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');
}
