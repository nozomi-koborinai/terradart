// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../healthcare/google_healthcare_consent_store.dart'
    show GoogleHealthcareConsentStore;
import '../healthcare/google_healthcare_consent_store_iam_policy.dart';
import '../healthcare/google_healthcare_dataset.dart'
    show GoogleHealthcareDataset;

/// Sensitive field paths for `google_healthcare_consent_store_iam_policy`.
const Set<String> _googleHealthcareConsentStoreIamPolicySensitive = <String>{};

/// Factory wrapper for `google_healthcare_consent_store_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleHealthcareConsentStoreIamPolicy extends Data {
  DataGoogleHealthcareConsentStoreIamPolicy(
    super.localName, {
    required RefTo<GoogleHealthcareConsentStore> consentStoreId,
    required RefTo<GoogleHealthcareDataset> dataset,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'consent_store_id': consentStoreId.encodeAs('name'),
           'dataset': dataset.encodeAs('id'),
         },
       );

  static const String tfType = 'google_healthcare_consent_store_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleHealthcareConsentStoreIamPolicySensitive;

  /// A reference to the `google_healthcare_consent_store_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleHealthcareConsentStoreIamPolicy>`.
  RefTo<GoogleHealthcareConsentStoreIamPolicy> get ref =>
      refAs<GoogleHealthcareConsentStoreIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `consent_store_id` attribute.
  TfRef<String> get consentStoreId =>
      TfRef.attribute<String>(this, 'consent_store_id');

  /// Reference to `dataset` attribute.
  TfRef<String> get dataset => TfRef.attribute<String>(this, 'dataset');
}
