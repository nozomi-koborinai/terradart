// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_datapolicyv2_data_policy.dart'
    show GoogleBigqueryDatapolicyv2DataPolicy;
import '../bigquery/google_bigquery_datapolicyv2_data_policy_iam_policy.dart';

/// Sensitive field paths for `google_bigquery_datapolicyv2_data_policy_iam_policy`.
const Set<String> _googleBigqueryDatapolicyv2DataPolicyIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_bigquery_datapolicyv2_data_policy_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigqueryDatapolicyv2DataPolicyIamPolicy extends Data {
  DataGoogleBigqueryDatapolicyv2DataPolicyIamPolicy(
    super.localName, {
    required RefTo<GoogleBigqueryDatapolicyv2DataPolicy> dataPolicyId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_policy_id': dataPolicyId.encodeAs('data_policy_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_bigquery_datapolicyv2_data_policy_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBigqueryDatapolicyv2DataPolicyIamPolicySensitive;

  /// A reference to the `google_bigquery_datapolicyv2_data_policy_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigqueryDatapolicyv2DataPolicyIamPolicy>`.
  RefTo<GoogleBigqueryDatapolicyv2DataPolicyIamPolicy> get ref =>
      refAs<GoogleBigqueryDatapolicyv2DataPolicyIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `data_policy_id` attribute.
  TfRef<String> get dataPolicyId =>
      TfRef.attribute<String>(this, 'data_policy_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
