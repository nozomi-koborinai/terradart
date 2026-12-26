// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_dataset.dart' show GoogleBigqueryDataset;
import '../bigquery/google_bigquery_routine.dart' show GoogleBigqueryRoutine;
import '../bigquery/google_bigquery_routine_iam_policy.dart';

/// Sensitive field paths for `google_bigquery_routine_iam_policy`.
const Set<String> _googleBigqueryRoutineIamPolicySensitive = <String>{};

/// Factory wrapper for `google_bigquery_routine_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigqueryRoutineIamPolicy extends Data {
  DataGoogleBigqueryRoutineIamPolicy(
    super.localName, {
    required RefTo<GoogleBigqueryDataset> datasetId,
    TfArg<String>? project,
    required RefTo<GoogleBigqueryRoutine> routineId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dataset_id': datasetId.encodeAs('dataset_id'),
           'project': ?project,
           'routine_id': routineId.encodeAs('routine_id'),
         },
       );

  static const String tfType = 'google_bigquery_routine_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleBigqueryRoutineIamPolicySensitive;

  /// A reference to the `google_bigquery_routine_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigqueryRoutineIamPolicy>`.
  RefTo<GoogleBigqueryRoutineIamPolicy> get ref =>
      refAs<GoogleBigqueryRoutineIamPolicy>();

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

  /// Reference to `routine_id` attribute.
  TfRef<String> get routineId => TfRef.attribute<String>(this, 'routine_id');
}
