// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;
import '../storage/google_storage_managed_folder.dart'
    show GoogleStorageManagedFolder;
import '../storage/google_storage_managed_folder_iam_policy.dart';

/// Sensitive field paths for `google_storage_managed_folder_iam_policy`.
const Set<String> _googleStorageManagedFolderIamPolicySensitive = <String>{};

/// Factory wrapper for `google_storage_managed_folder_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleStorageManagedFolderIamPolicy extends Data {
  DataGoogleStorageManagedFolderIamPolicy(
    super.localName, {
    required RefTo<GoogleStorageBucket> bucket,
    required RefTo<GoogleStorageManagedFolder> managedFolder,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('name'),
           'managed_folder': managedFolder.encodeAs('name'),
         },
       );

  static const String tfType = 'google_storage_managed_folder_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleStorageManagedFolderIamPolicySensitive;

  /// A reference to the `google_storage_managed_folder_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleStorageManagedFolderIamPolicy>`.
  RefTo<GoogleStorageManagedFolderIamPolicy> get ref =>
      refAs<GoogleStorageManagedFolderIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `managed_folder` attribute.
  TfRef<String> get managedFolder =>
      TfRef.attribute<String>(this, 'managed_folder');
}
