// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../biglake/google_biglake_iceberg_catalog.dart'
    show GoogleBiglakeIcebergCatalog;
import '../biglake/google_biglake_iceberg_catalog_iam_policy.dart';

/// Sensitive field paths for `google_biglake_iceberg_catalog_iam_policy`.
const Set<String> _googleBiglakeIcebergCatalogIamPolicySensitive = <String>{};

/// Factory wrapper for `google_biglake_iceberg_catalog_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBiglakeIcebergCatalogIamPolicy extends Data {
  DataGoogleBiglakeIcebergCatalogIamPolicy(
    super.localName, {
    required RefTo<GoogleBiglakeIcebergCatalog> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name.encodeAs('name'), 'project': ?project},
       );

  static const String tfType = 'google_biglake_iceberg_catalog_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBiglakeIcebergCatalogIamPolicySensitive;

  /// A reference to the `google_biglake_iceberg_catalog_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBiglakeIcebergCatalogIamPolicy>`.
  RefTo<GoogleBiglakeIcebergCatalogIamPolicy> get ref =>
      refAs<GoogleBiglakeIcebergCatalogIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
