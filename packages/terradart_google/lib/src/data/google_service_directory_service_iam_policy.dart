// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../service_directory/google_service_directory_service.dart'
    show GoogleServiceDirectoryService;
import '../service_directory/google_service_directory_service_iam_policy.dart';

/// Sensitive field paths for `google_service_directory_service_iam_policy`.
const Set<String> _googleServiceDirectoryServiceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_service_directory_service_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleServiceDirectoryServiceIamPolicy extends Data {
  DataGoogleServiceDirectoryServiceIamPolicy(
    super.localName, {
    required RefTo<GoogleServiceDirectoryService> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name.encodeAs('name')});

  static const String tfType = 'google_service_directory_service_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleServiceDirectoryServiceIamPolicySensitive;

  /// A reference to the `google_service_directory_service_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleServiceDirectoryServiceIamPolicy>`.
  RefTo<GoogleServiceDirectoryServiceIamPolicy> get ref =>
      refAs<GoogleServiceDirectoryServiceIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');
}
