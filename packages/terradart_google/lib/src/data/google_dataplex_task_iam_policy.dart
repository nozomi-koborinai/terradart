// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_task.dart' show GoogleDataplexTask;
import '../dataplex/google_dataplex_task_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_task_iam_policy`.
const Set<String> _googleDataplexTaskIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_task_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexTaskIamPolicy extends Data {
  DataGoogleDataplexTaskIamPolicy(
    super.localName, {
    required TfArg<String> lake,
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleDataplexTask> taskId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'lake': lake,
           'location': ?location,
           'project': ?project,
           'task_id': taskId.encodeAs('task_id'),
         },
       );

  static const String tfType = 'google_dataplex_task_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDataplexTaskIamPolicySensitive;

  /// A reference to the `google_dataplex_task_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexTaskIamPolicy>`.
  RefTo<GoogleDataplexTaskIamPolicy> get ref =>
      refAs<GoogleDataplexTaskIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `lake` attribute.
  TfRef<String> get lake => TfRef.attribute<String>(this, 'lake');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `task_id` attribute.
  TfRef<String> get taskId => TfRef.attribute<String>(this, 'task_id');
}
