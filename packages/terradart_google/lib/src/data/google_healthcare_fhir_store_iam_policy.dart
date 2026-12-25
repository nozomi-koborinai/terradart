// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../healthcare/google_healthcare_fhir_store.dart'
    show GoogleHealthcareFhirStore;
import '../healthcare/google_healthcare_fhir_store_iam_policy.dart';

/// Sensitive field paths for `google_healthcare_fhir_store_iam_policy`.
const Set<String> _googleHealthcareFhirStoreIamPolicySensitive = <String>{};

/// Factory wrapper for `google_healthcare_fhir_store_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleHealthcareFhirStoreIamPolicy extends Data {
  DataGoogleHealthcareFhirStoreIamPolicy(
    super.localName, {
    required RefTo<GoogleHealthcareFhirStore> fhirStoreId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'fhir_store_id': fhirStoreId.encodeAs('id')},
       );

  static const String tfType = 'google_healthcare_fhir_store_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleHealthcareFhirStoreIamPolicySensitive;

  /// A reference to the `google_healthcare_fhir_store_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleHealthcareFhirStoreIamPolicy>`.
  RefTo<GoogleHealthcareFhirStoreIamPolicy> get ref =>
      refAs<GoogleHealthcareFhirStoreIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `fhir_store_id` attribute.
  TfRef<String> get fhirStoreId =>
      TfRef.attribute<String>(this, 'fhir_store_id');
}
