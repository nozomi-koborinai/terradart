// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_catalog/google_data_catalog_policy_tag.dart'
    show GoogleDataCatalogPolicyTag;
import '../data_catalog/google_data_catalog_policy_tag_iam_policy.dart';

/// Sensitive field paths for `google_data_catalog_policy_tag_iam_policy`.
const Set<String> _googleDataCatalogPolicyTagIamPolicySensitive = <String>{};

/// Factory wrapper for `google_data_catalog_policy_tag_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataCatalogPolicyTagIamPolicy extends Data {
  DataGoogleDataCatalogPolicyTagIamPolicy(
    super.localName, {
    required RefTo<GoogleDataCatalogPolicyTag> policyTag,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'policy_tag': policyTag.encodeAs('name')},
       );

  static const String tfType = 'google_data_catalog_policy_tag_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataCatalogPolicyTagIamPolicySensitive;

  /// A reference to the `google_data_catalog_policy_tag_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataCatalogPolicyTagIamPolicy>`.
  RefTo<GoogleDataCatalogPolicyTagIamPolicy> get ref =>
      refAs<GoogleDataCatalogPolicyTagIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `policy_tag` attribute.
  TfRef<String> get policyTag => TfRef.attribute<String>(this, 'policy_tag');
}
