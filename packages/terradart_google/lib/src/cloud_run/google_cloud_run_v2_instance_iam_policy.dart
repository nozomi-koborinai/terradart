// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloud_run/google_cloud_run_v2_instance.dart'
    show GoogleCloudRunV2Instance;

/// Sensitive field paths for `google_cloud_run_v2_instance_iam_policy`.
const Set<String> _googleCloudRunV2InstanceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_cloud_run_v2_instance_iam_policy`.
///
/// Authoritative IAM policy for a Cloud Run v2 instance.
///
/// `policy_data` replaces the entire IAM policy, also grants made outside
/// this stack. Prefer [GoogleCloudRunV2InstanceIamMember] for
/// single-principal grants.
final class GoogleCloudRunV2InstanceIamPolicy extends Resource {
  GoogleCloudRunV2InstanceIamPolicy(
    super.localName, {
    required RefTo<GoogleCloudRunV2Instance> instance,
    required TfArg<String> policyData,
    TfArg<String>? location,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': instance.encodeAs('name'),
           'policy_data': policyData,
           'location': ?(location ?? instance.alsoAs('location')),
           'project': ?(project ?? instance.alsoAs('project')),
         },
       );

  static const String tfType = 'google_cloud_run_v2_instance_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleCloudRunV2InstanceIamPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudRunV2InstanceIamPolicy>`.
  RefTo<GoogleCloudRunV2InstanceIamPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
