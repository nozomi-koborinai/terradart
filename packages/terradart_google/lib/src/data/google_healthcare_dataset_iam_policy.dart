// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../healthcare/google_healthcare_dataset.dart'
    show GoogleHealthcareDataset;
import '../healthcare/google_healthcare_dataset_iam_policy.dart';

/// Sensitive field paths for `google_healthcare_dataset_iam_policy`.
const Set<String> _googleHealthcareDatasetIamPolicySensitive = <String>{};

/// Factory wrapper for `google_healthcare_dataset_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleHealthcareDatasetIamPolicy extends Data {
  DataGoogleHealthcareDatasetIamPolicy(
    super.localName, {
    required RefTo<GoogleHealthcareDataset> datasetId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'dataset_id': datasetId.encodeAs('id')},
       );

  static const String tfType = 'google_healthcare_dataset_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleHealthcareDatasetIamPolicySensitive;

  /// A reference to the `google_healthcare_dataset_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleHealthcareDatasetIamPolicy>`.
  RefTo<GoogleHealthcareDatasetIamPolicy> get ref =>
      refAs<GoogleHealthcareDatasetIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `dataset_id` attribute.
  TfRef<String> get datasetId => TfRef.attribute<String>(this, 'dataset_id');
}
