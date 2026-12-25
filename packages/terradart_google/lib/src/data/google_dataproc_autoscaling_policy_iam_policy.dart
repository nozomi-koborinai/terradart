// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataproc/google_dataproc_autoscaling_policy.dart'
    show GoogleDataprocAutoscalingPolicy;
import '../dataproc/google_dataproc_autoscaling_policy_iam_policy.dart';

/// Sensitive field paths for `google_dataproc_autoscaling_policy_iam_policy`.
const Set<String> _googleDataprocAutoscalingPolicyIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_dataproc_autoscaling_policy_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataprocAutoscalingPolicyIamPolicy extends Data {
  DataGoogleDataprocAutoscalingPolicyIamPolicy(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleDataprocAutoscalingPolicy> policyId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'policy_id': policyId.encodeAs('policy_id'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataproc_autoscaling_policy_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataprocAutoscalingPolicyIamPolicySensitive;

  /// A reference to the `google_dataproc_autoscaling_policy_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataprocAutoscalingPolicyIamPolicy>`.
  RefTo<GoogleDataprocAutoscalingPolicyIamPolicy> get ref =>
      refAs<GoogleDataprocAutoscalingPolicyIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
