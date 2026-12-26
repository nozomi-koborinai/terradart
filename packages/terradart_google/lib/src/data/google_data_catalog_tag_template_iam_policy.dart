// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_catalog/google_data_catalog_tag_template.dart'
    show GoogleDataCatalogTagTemplate;
import '../data_catalog/google_data_catalog_tag_template_iam_policy.dart';

/// Sensitive field paths for `google_data_catalog_tag_template_iam_policy`.
const Set<String> _googleDataCatalogTagTemplateIamPolicySensitive = <String>{};

/// Factory wrapper for `google_data_catalog_tag_template_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataCatalogTagTemplateIamPolicy extends Data {
  DataGoogleDataCatalogTagTemplateIamPolicy(
    super.localName, {
    TfArg<String>? project,
    TfArg<String>? region,
    required RefTo<GoogleDataCatalogTagTemplate> tagTemplate,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project': ?project,
           'region': ?region,
           'tag_template': tagTemplate.encodeAs('name'),
         },
       );

  static const String tfType = 'google_data_catalog_tag_template_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataCatalogTagTemplateIamPolicySensitive;

  /// A reference to the `google_data_catalog_tag_template_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataCatalogTagTemplateIamPolicy>`.
  RefTo<GoogleDataCatalogTagTemplateIamPolicy> get ref =>
      refAs<GoogleDataCatalogTagTemplateIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tag_template` attribute.
  TfRef<String> get tagTemplate =>
      TfRef.attribute<String>(this, 'tag_template');
}
