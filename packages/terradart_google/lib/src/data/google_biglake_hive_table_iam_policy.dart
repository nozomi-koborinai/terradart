// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../biglake/google_biglake_hive_table.dart' show GoogleBiglakeHiveTable;
import '../biglake/google_biglake_hive_table_iam_policy.dart';

/// Sensitive field paths for `google_biglake_hive_table_iam_policy`.
const Set<String> _googleBiglakeHiveTableIamPolicySensitive = <String>{};

/// Factory wrapper for `google_biglake_hive_table_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBiglakeHiveTableIamPolicy extends Data {
  DataGoogleBiglakeHiveTableIamPolicy(
    super.localName, {
    required TfArg<String> catalog,
    required TfArg<String> database,
    required RefTo<GoogleBiglakeHiveTable> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'catalog': catalog,
           'database': database,
           'name': name.encodeAs('name'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_biglake_hive_table_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleBiglakeHiveTableIamPolicySensitive;

  /// A reference to the `google_biglake_hive_table_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBiglakeHiveTableIamPolicy>`.
  RefTo<GoogleBiglakeHiveTableIamPolicy> get ref =>
      refAs<GoogleBiglakeHiveTableIamPolicy>();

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

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
