// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_basic_auth_credential.dart'
    show CloudflareZeroTrustCwsBasicAuthCredential;

/// Sensitive field paths for `cloudflare_zero_trust_cws_basic_auth_secret`.
const Set<String> _cloudflareZeroTrustCwsBasicAuthSecretSensitive = <String>{
  'password',
};

/// Factory wrapper for `cloudflare_zero_trust_cws_basic_auth_secret`.
///
/// Cloudflare keeps only a hash of [password], but Terraform state holds the
/// password itself. Changing any input replaces the secret.
final class CloudflareZeroTrustCwsBasicAuthSecret extends Resource {
  CloudflareZeroTrustCwsBasicAuthSecret(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustCwsBasicAuthCredential> credentialId,
    Sensitive<String>? password,
    TfArg<String>? expiresAt,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'credential_id': credentialId.encodeAs('id'),
           'password': ?password,
           'expires_at': ?expiresAt,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_cws_basic_auth_secret';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsBasicAuthSecretSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustCwsBasicAuthSecret>`.
  RefTo<CloudflareZeroTrustCwsBasicAuthSecret> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `credential_id` attribute.
  TfRef<String> get credentialId =>
      TfRef.attribute<String>(this, 'credential_id');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');
}
