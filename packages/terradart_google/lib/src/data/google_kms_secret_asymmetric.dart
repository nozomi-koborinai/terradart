// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_crypto_key_version.dart'
    show GoogleKmsCryptoKeyVersion;

/// Sensitive field paths for `google_kms_secret_asymmetric`.
const Set<String> _googleKmsSecretAsymmetricSensitive = <String>{'plaintext'};

/// Factory wrapper for `google_kms_secret_asymmetric`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleKmsSecretAsymmetric extends Data {
  DataGoogleKmsSecretAsymmetric(
    super.localName, {
    required TfArg<String> ciphertext,
    TfArg<String>? crc32,
    required RefTo<GoogleKmsCryptoKeyVersion> cryptoKeyVersion,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ciphertext': ciphertext,
           'crc32': ?crc32,
           'crypto_key_version': cryptoKeyVersion.encodeAs('id'),
         },
       );

  static const String tfType = 'google_kms_secret_asymmetric';

  @override
  Set<String> get sensitiveFields => _googleKmsSecretAsymmetricSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `plaintext` attribute.
  TfRef<String> get plaintext => TfRef.attribute<String>(this, 'plaintext');

  /// Reference to `ciphertext` attribute.
  TfRef<String> get ciphertext => TfRef.attribute<String>(this, 'ciphertext');

  /// Reference to `crc32` attribute.
  TfRef<String> get crc32 => TfRef.attribute<String>(this, 'crc32');

  /// Reference to `crypto_key_version` attribute.
  TfRef<String> get cryptoKeyVersion =>
      TfRef.attribute<String>(this, 'crypto_key_version');
}
