// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../binary_authorization/google_binary_authorization_attestor.dart'
    show GoogleBinaryAuthorizationAttestor;
import '../binary_authorization/google_binary_authorization_attestor_iam_policy.dart';

/// Sensitive field paths for `google_binary_authorization_attestor_iam_policy`.
const Set<String> _googleBinaryAuthorizationAttestorIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_binary_authorization_attestor_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBinaryAuthorizationAttestorIamPolicy extends Data {
  DataGoogleBinaryAuthorizationAttestorIamPolicy(
    super.localName, {
    required RefTo<GoogleBinaryAuthorizationAttestor> attestor,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'attestor': attestor.encodeAs('name'), 'project': ?project},
       );

  static const String tfType =
      'google_binary_authorization_attestor_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBinaryAuthorizationAttestorIamPolicySensitive;

  /// A reference to the `google_binary_authorization_attestor_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBinaryAuthorizationAttestorIamPolicy>`.
  RefTo<GoogleBinaryAuthorizationAttestorIamPolicy> get ref =>
      refAs<GoogleBinaryAuthorizationAttestorIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `attestor` attribute.
  TfRef<String> get attestor => TfRef.attribute<String>(this, 'attestor');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
