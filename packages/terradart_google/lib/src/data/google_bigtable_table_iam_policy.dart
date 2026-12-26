// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigtable/google_bigtable_instance.dart' show GoogleBigtableInstance;
import '../bigtable/google_bigtable_table.dart' show GoogleBigtableTable;
import '../bigtable/google_bigtable_table_iam_policy.dart';

/// Sensitive field paths for `google_bigtable_table_iam_policy`.
const Set<String> _googleBigtableTableIamPolicySensitive = <String>{};

/// Factory wrapper for `google_bigtable_table_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigtableTableIamPolicy extends Data {
  DataGoogleBigtableTableIamPolicy(
    super.localName, {
    required RefTo<GoogleBigtableInstance> instanceName,
    TfArg<String>? project,
    required RefTo<GoogleBigtableTable> table,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_name': instanceName.encodeAs('name'),
           'project': ?project,
           'table': table.encodeAs('name'),
         },
       );

  static const String tfType = 'google_bigtable_table_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleBigtableTableIamPolicySensitive;

  /// A reference to the `google_bigtable_table_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigtableTableIamPolicy>`.
  RefTo<GoogleBigtableTableIamPolicy> get ref =>
      refAs<GoogleBigtableTableIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `instance_name` attribute.
  TfRef<String> get instanceName =>
      TfRef.attribute<String>(this, 'instance_name');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `table` attribute.
  TfRef<String> get table => TfRef.attribute<String>(this, 'table');
}
