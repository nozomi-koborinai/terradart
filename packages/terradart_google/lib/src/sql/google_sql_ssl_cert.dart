// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sql/google_sql_database_instance.dart'
    show GoogleSqlDatabaseInstance;

/// Sensitive field paths for `google_sql_ssl_cert`.
const Set<String> _googleSqlSslCertSensitive = <String>{
  'cert',
  'private_key',
  'server_ca_cert',
};

/// Factory wrapper for `google_sql_ssl_cert`.
final class GoogleSqlSslCert extends Resource {
  GoogleSqlSslCert(
    super.localName, {
    required TfArg<String> commonName,
    required RefTo<GoogleSqlDatabaseInstance> instance,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'common_name': commonName,
           'instance': instance.encodeAs('name'),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_sql_ssl_cert';

  @override
  Set<String> get sensitiveFields => _googleSqlSslCertSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSqlSslCert>`.
  RefTo<GoogleSqlSslCert> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cert` attribute.
  TfRef<String> get cert => TfRef.attribute<String>(this, 'cert');

  /// Reference to `cert_serial_number` attribute.
  TfRef<String> get certSerialNumber =>
      TfRef.attribute<String>(this, 'cert_serial_number');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `expiration_time` attribute.
  TfRef<String> get expirationTime =>
      TfRef.attribute<String>(this, 'expiration_time');

  /// Reference to `private_key` attribute.
  TfRef<String> get privateKey => TfRef.attribute<String>(this, 'private_key');

  /// Reference to `server_ca_cert` attribute.
  TfRef<String> get serverCaCert =>
      TfRef.attribute<String>(this, 'server_ca_cert');

  /// Reference to `sha1_fingerprint` attribute.
  TfRef<String> get sha1Fingerprint =>
      TfRef.attribute<String>(this, 'sha1_fingerprint');

  /// Reference to `common_name` attribute.
  TfRef<String> get commonName => TfRef.attribute<String>(this, 'common_name');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
