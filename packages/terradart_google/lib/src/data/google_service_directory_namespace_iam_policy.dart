// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../service_directory/google_service_directory_namespace.dart'
    show GoogleServiceDirectoryNamespace;
import '../service_directory/google_service_directory_namespace_iam_policy.dart';

/// Sensitive field paths for `google_service_directory_namespace_iam_policy`.
const Set<String> _googleServiceDirectoryNamespaceIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_service_directory_namespace_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleServiceDirectoryNamespaceIamPolicy extends Data {
  DataGoogleServiceDirectoryNamespaceIamPolicy(
    super.localName, {
    required RefTo<GoogleServiceDirectoryNamespace> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name.encodeAs('name')});

  static const String tfType = 'google_service_directory_namespace_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleServiceDirectoryNamespaceIamPolicySensitive;

  /// A reference to the `google_service_directory_namespace_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleServiceDirectoryNamespaceIamPolicy>`.
  RefTo<GoogleServiceDirectoryNamespaceIamPolicy> get ref =>
      refAs<GoogleServiceDirectoryNamespaceIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');
}
