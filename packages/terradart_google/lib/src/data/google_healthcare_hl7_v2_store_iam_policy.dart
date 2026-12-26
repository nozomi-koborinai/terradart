// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../healthcare/google_healthcare_hl7_v2_store.dart'
    show GoogleHealthcareHl7V2Store;
import '../healthcare/google_healthcare_hl7_v2_store_iam_policy.dart';

/// Sensitive field paths for `google_healthcare_hl7_v2_store_iam_policy`.
const Set<String> _googleHealthcareHl7V2StoreIamPolicySensitive = <String>{};

/// Factory wrapper for `google_healthcare_hl7_v2_store_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleHealthcareHl7V2StoreIamPolicy extends Data {
  DataGoogleHealthcareHl7V2StoreIamPolicy(
    super.localName, {
    required RefTo<GoogleHealthcareHl7V2Store> hl7V2StoreId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'hl7_v2_store_id': hl7V2StoreId.encodeAs('id')},
       );

  static const String tfType = 'google_healthcare_hl7_v2_store_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleHealthcareHl7V2StoreIamPolicySensitive;

  /// A reference to the `google_healthcare_hl7_v2_store_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleHealthcareHl7V2StoreIamPolicy>`.
  RefTo<GoogleHealthcareHl7V2StoreIamPolicy> get ref =>
      refAs<GoogleHealthcareHl7V2StoreIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `hl7_v2_store_id` attribute.
  TfRef<String> get hl7V2StoreId =>
      TfRef.attribute<String>(this, 'hl7_v2_store_id');
}
