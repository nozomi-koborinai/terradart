// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;
import '../kms/google_kms_crypto_key_iam_policy.dart';

/// Sensitive field paths for `google_kms_crypto_key_iam_policy`.
const Set<String> _googleKmsCryptoKeyIamPolicySensitive = <String>{};

/// Factory wrapper for `google_kms_crypto_key_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleKmsCryptoKeyIamPolicy extends Data {
  DataGoogleKmsCryptoKeyIamPolicy(
    super.localName, {
    required RefTo<GoogleKmsCryptoKey> cryptoKeyId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'crypto_key_id': cryptoKeyId.encodeAs('id')},
       );

  static const String tfType = 'google_kms_crypto_key_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleKmsCryptoKeyIamPolicySensitive;

  /// A reference to the `google_kms_crypto_key_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleKmsCryptoKeyIamPolicy>`.
  RefTo<GoogleKmsCryptoKeyIamPolicy> get ref =>
      refAs<GoogleKmsCryptoKeyIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `crypto_key_id` attribute.
  TfRef<String> get cryptoKeyId =>
      TfRef.attribute<String>(this, 'crypto_key_id');
}
