// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_catalog/google_data_catalog_entry_group.dart'
    show GoogleDataCatalogEntryGroup;
import '../data_catalog/google_data_catalog_entry_group_iam_policy.dart';

/// Sensitive field paths for `google_data_catalog_entry_group_iam_policy`.
const Set<String> _googleDataCatalogEntryGroupIamPolicySensitive = <String>{};

/// Factory wrapper for `google_data_catalog_entry_group_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataCatalogEntryGroupIamPolicy extends Data {
  DataGoogleDataCatalogEntryGroupIamPolicy(
    super.localName, {
    required RefTo<GoogleDataCatalogEntryGroup> entryGroup,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'entry_group': entryGroup.encodeAs('name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType = 'google_data_catalog_entry_group_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataCatalogEntryGroupIamPolicySensitive;

  /// A reference to the `google_data_catalog_entry_group_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataCatalogEntryGroupIamPolicy>`.
  RefTo<GoogleDataCatalogEntryGroupIamPolicy> get ref =>
      refAs<GoogleDataCatalogEntryGroupIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `entry_group` attribute.
  TfRef<String> get entryGroup => TfRef.attribute<String>(this, 'entry_group');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
