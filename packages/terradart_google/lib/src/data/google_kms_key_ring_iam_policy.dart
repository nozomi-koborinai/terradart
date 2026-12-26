// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_key_ring.dart' show GoogleKmsKeyRing;
import '../kms/google_kms_key_ring_iam_policy.dart';

/// Sensitive field paths for `google_kms_key_ring_iam_policy`.
const Set<String> _googleKmsKeyRingIamPolicySensitive = <String>{};

/// Factory wrapper for `google_kms_key_ring_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleKmsKeyRingIamPolicy extends Data {
  DataGoogleKmsKeyRingIamPolicy(
    super.localName, {
    required RefTo<GoogleKmsKeyRing> keyRingId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'key_ring_id': keyRingId.encodeAs('id')},
       );

  static const String tfType = 'google_kms_key_ring_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleKmsKeyRingIamPolicySensitive;

  /// A reference to the `google_kms_key_ring_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleKmsKeyRingIamPolicy>`.
  RefTo<GoogleKmsKeyRingIamPolicy> get ref =>
      refAs<GoogleKmsKeyRingIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `key_ring_id` attribute.
  TfRef<String> get keyRingId => TfRef.attribute<String>(this, 'key_ring_id');
}
