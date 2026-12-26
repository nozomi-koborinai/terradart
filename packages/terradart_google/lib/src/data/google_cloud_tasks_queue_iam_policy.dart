// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloud_tasks/google_cloud_tasks_queue.dart'
    show GoogleCloudTasksQueue;
import '../cloud_tasks/google_cloud_tasks_queue_iam_policy.dart';

/// Sensitive field paths for `google_cloud_tasks_queue_iam_policy`.
const Set<String> _googleCloudTasksQueueIamPolicySensitive = <String>{};

/// Factory wrapper for `google_cloud_tasks_queue_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleCloudTasksQueueIamPolicy extends Data {
  DataGoogleCloudTasksQueueIamPolicy(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleCloudTasksQueue> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'name': name.encodeAs('name'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_cloud_tasks_queue_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleCloudTasksQueueIamPolicySensitive;

  /// A reference to the `google_cloud_tasks_queue_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleCloudTasksQueueIamPolicy>`.
  RefTo<GoogleCloudTasksQueueIamPolicy> get ref =>
      refAs<GoogleCloudTasksQueueIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
