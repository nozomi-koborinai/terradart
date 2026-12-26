// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_dataset.dart' show GoogleBigqueryDataset;
import '../bigquery/google_bigquery_table.dart' show GoogleBigqueryTable;
import '../bigquery/google_bigquery_table_iam_policy.dart';

/// Sensitive field paths for `google_bigquery_table_iam_policy`.
const Set<String> _googleBigqueryTableIamPolicySensitive = <String>{};

/// Factory wrapper for `google_bigquery_table_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigqueryTableIamPolicy extends Data {
  DataGoogleBigqueryTableIamPolicy(
    super.localName, {
    required RefTo<GoogleBigqueryDataset> datasetId,
    TfArg<String>? project,
    required RefTo<GoogleBigqueryTable> tableId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dataset_id': datasetId.encodeAs('dataset_id'),
           'project': ?project,
           'table_id': tableId.encodeAs('table_id'),
         },
       );

  static const String tfType = 'google_bigquery_table_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleBigqueryTableIamPolicySensitive;

  /// A reference to the `google_bigquery_table_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigqueryTableIamPolicy>`.
  RefTo<GoogleBigqueryTableIamPolicy> get ref =>
      refAs<GoogleBigqueryTableIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `dataset_id` attribute.
  TfRef<String> get datasetId => TfRef.attribute<String>(this, 'dataset_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `table_id` attribute.
  TfRef<String> get tableId => TfRef.attribute<String>(this, 'table_id');
}
