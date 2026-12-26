// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../biglake/google_biglake_iceberg_catalog.dart'
    show GoogleBiglakeIcebergCatalog;
import '../biglake/google_biglake_iceberg_table.dart'
    show GoogleBiglakeIcebergTable;
import '../biglake/google_biglake_iceberg_table_iam_policy.dart';

/// Sensitive field paths for `google_biglake_iceberg_table_iam_policy`.
const Set<String> _googleBiglakeIcebergTableIamPolicySensitive = <String>{};

/// Factory wrapper for `google_biglake_iceberg_table_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBiglakeIcebergTableIamPolicy extends Data {
  DataGoogleBiglakeIcebergTableIamPolicy(
    super.localName, {
    required RefTo<GoogleBiglakeIcebergCatalog> catalog,
    required RefTo<GoogleBiglakeIcebergTable> name,
    required TfArg<String> namespace,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'catalog': catalog.encodeAs('name'),
           'name': name.encodeAs('name'),
           'namespace': namespace,
           'project': ?project,
         },
       );

  static const String tfType = 'google_biglake_iceberg_table_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBiglakeIcebergTableIamPolicySensitive;

  /// A reference to the `google_biglake_iceberg_table_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBiglakeIcebergTableIamPolicy>`.
  RefTo<GoogleBiglakeIcebergTableIamPolicy> get ref =>
      refAs<GoogleBiglakeIcebergTableIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `catalog` attribute.
  TfRef<String> get catalog => TfRef.attribute<String>(this, 'catalog');

  /// Reference to `namespace` attribute.
  TfRef<String> get namespace => TfRef.attribute<String>(this, 'namespace');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
