// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_iam_workload_identity_pool.dart'
    show GoogleIamWorkloadIdentityPool;
import '../iam/google_iam_workload_identity_pool_iam_policy.dart';

/// Sensitive field paths for `google_iam_workload_identity_pool_iam_policy`.
const Set<String> _googleIamWorkloadIdentityPoolIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iam_workload_identity_pool_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIamWorkloadIdentityPoolIamPolicy extends Data {
  DataGoogleIamWorkloadIdentityPoolIamPolicy(
    super.localName, {
    TfArg<String>? project,
    required RefTo<GoogleIamWorkloadIdentityPool> workloadIdentityPoolId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project': ?project,
           'workload_identity_pool_id': workloadIdentityPoolId.encodeAs(
             'workload_identity_pool_id',
           ),
         },
       );

  static const String tfType = 'google_iam_workload_identity_pool_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIamWorkloadIdentityPoolIamPolicySensitive;

  /// A reference to the `google_iam_workload_identity_pool_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIamWorkloadIdentityPoolIamPolicy>`.
  RefTo<GoogleIamWorkloadIdentityPoolIamPolicy> get ref =>
      refAs<GoogleIamWorkloadIdentityPoolIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `workload_identity_pool_id` attribute.
  TfRef<String> get workloadIdentityPoolId =>
      TfRef.attribute<String>(this, 'workload_identity_pool_id');
}
