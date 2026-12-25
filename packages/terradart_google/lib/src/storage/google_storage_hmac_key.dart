// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_service_account.dart' show GoogleServiceAccount;

/// Sensitive field paths for `google_storage_hmac_key`.
const Set<String> _googleStorageHmacKeySensitive = <String>{'secret'};

/// Storage Hmac Key enum for `state`.
extension type const StorageHmacKeyState._(TfArg<String> _)
    implements TfArg<String> {
  StorageHmacKeyState.variable(String name) : this._(TfArg.variable(name));
  StorageHmacKeyState.expression(String template)
    : this._(TfArg.expression(template));
  const StorageHmacKeyState.arg(TfArg<String> arg) : this._(arg);

  static const active = StorageHmacKeyState._(TfArgLiteral('ACTIVE'));
  static const inactive = StorageHmacKeyState._(TfArgLiteral('INACTIVE'));

  static const List<StorageHmacKeyState> values = [active, inactive];
}

/// Factory wrapper for `google_storage_hmac_key`.
///
/// The hmacKeys resource represents an HMAC key within Cloud Storage. The
/// resource consists of a secret and HMAC key metadata. HMAC keys can be used
/// as credentials for service accounts.
///
/// HMAC key for S3-compatible interop access to GCS. Bind to a service
/// account email; the secret is available only at create time via the
/// `secret` output attribute.
///
/// Example:
/// ```dart
/// final sa = add(GoogleServiceAccount('sa', accountId: .literal('sa')));
/// GoogleStorageHmacKey(
///   'backup_hmac',
///   serviceAccountEmail: sa.ref,
/// );
/// ```
final class GoogleStorageHmacKey extends Resource {
  GoogleStorageHmacKey(
    super.localName, {
    required RefTo<GoogleServiceAccount> serviceAccountEmail,
    StorageHmacKeyState? state,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service_account_email': serviceAccountEmail.encodeAs('email'),
           'state': ?state,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_storage_hmac_key';

  @override
  Set<String> get sensitiveFields => _googleStorageHmacKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleStorageHmacKey>`.
  RefTo<GoogleStorageHmacKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `access_id` attribute.
  TfRef<String> get accessId => TfRef.attribute<String>(this, 'access_id');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `time_created` attribute.
  TfRef<String> get timeCreated =>
      TfRef.attribute<String>(this, 'time_created');

  /// Reference to `updated` attribute.
  TfRef<String> get updated => TfRef.attribute<String>(this, 'updated');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_account_email` attribute.
  TfRef<String> get serviceAccountEmail =>
      TfRef.attribute<String>(this, 'service_account_email');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');
}
