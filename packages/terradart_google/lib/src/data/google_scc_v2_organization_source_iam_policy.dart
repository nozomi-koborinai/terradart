// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../scc/google_scc_v2_organization_source.dart'
    show GoogleSccV2OrganizationSource;
import '../scc/google_scc_v2_organization_source_iam_policy.dart';

/// Sensitive field paths for `google_scc_v2_organization_source_iam_policy`.
const Set<String> _googleSccV2OrganizationSourceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_scc_v2_organization_source_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleSccV2OrganizationSourceIamPolicy extends Data {
  DataGoogleSccV2OrganizationSourceIamPolicy(
    super.localName, {
    required TfArg<String> organization,
    required RefTo<GoogleSccV2OrganizationSource> source,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'organization': organization,
           'source': source.encodeAs('name'),
         },
       );

  static const String tfType = 'google_scc_v2_organization_source_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleSccV2OrganizationSourceIamPolicySensitive;

  /// A reference to the `google_scc_v2_organization_source_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleSccV2OrganizationSourceIamPolicy>`.
  RefTo<GoogleSccV2OrganizationSourceIamPolicy> get ref =>
      refAs<GoogleSccV2OrganizationSourceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');
}
