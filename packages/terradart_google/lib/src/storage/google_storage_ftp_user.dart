// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;
import '../storage/google_storage_ftp_server.dart' show GoogleStorageFtpServer;

/// Sensitive field paths for `google_storage_ftp_user`.
const Set<String> _googleStorageFtpUserSensitive = <String>{};

/// Typed helper for the `storage_directory_mappings` block of
/// `google_storage_ftp_user` (derived from provider schema).
@immutable
final class StorageFtpUserStorageDirectoryMappings {
  const StorageFtpUserStorageDirectoryMappings({
    this.bucket,
    this.bucketPrefix,
    this.directory,
    this.permission,
  });

  final RefTo<GoogleStorageBucket>? bucket;

  final TfArg<String>? bucketPrefix;

  final TfArg<String>? directory;

  final StorageFtpUserPermission? permission;

  @internal
  Map<String, Object?> encode() => {
    'bucket': ?bucket?.encodeAs('name').toTfJson(),
    'bucket_prefix': ?bucketPrefix?.toTfJson(),
    'directory': ?directory?.toTfJson(),
    'permission': ?permission?.toTfJson(),
  };
}

/// `permission` — derived from the provider schema description.
extension type const StorageFtpUserPermission._(TfArg<String> _)
    implements TfArg<String> {
  StorageFtpUserPermission.variable(String name) : this._(TfArg.variable(name));
  StorageFtpUserPermission.expression(String template)
    : this._(TfArg.expression(template));
  const StorageFtpUserPermission.arg(TfArg<String> arg) : this._(arg);

  static const readOnly = StorageFtpUserPermission._(TfArgLiteral('READ_ONLY'));
  static const readWrite = StorageFtpUserPermission._(
    TfArgLiteral('READ_WRITE'),
  );

  static const List<StorageFtpUserPermission> values = [readOnly, readWrite];
}

/// Typed helper for the `user_credentials` block of
/// `google_storage_ftp_user` (derived from provider schema).
@immutable
final class StorageFtpUserCredentials {
  const StorageFtpUserCredentials({
    this.credentialName,
    this.credentialType,
    this.sshPublicKeyBody,
  });

  final TfArg<String>? credentialName;

  final StorageFtpUserCredentialType? credentialType;

  final TfArg<String>? sshPublicKeyBody;

  @internal
  Map<String, Object?> encode() => {
    'credential_name': ?credentialName?.toTfJson(),
    'credential_type': ?credentialType?.toTfJson(),
    'ssh_public_key_body': ?sshPublicKeyBody?.toTfJson(),
  };
}

/// `credential_type` — derived from the provider schema description.
extension type const StorageFtpUserCredentialType._(TfArg<String> _)
    implements TfArg<String> {
  StorageFtpUserCredentialType.variable(String name)
    : this._(TfArg.variable(name));
  StorageFtpUserCredentialType.expression(String template)
    : this._(TfArg.expression(template));
  const StorageFtpUserCredentialType.arg(TfArg<String> arg) : this._(arg);

  static const publicKey = StorageFtpUserCredentialType._(
    TfArgLiteral('PUBLIC_KEY'),
  );

  static const List<StorageFtpUserCredentialType> values = [publicKey];
}

/// Factory wrapper for `google_storage_ftp_user`.
///
/// A Storage FTP User resource supporting directory mappings and user
/// credentials for an SFTP Server.
final class GoogleStorageFtpUser extends Resource {
  GoogleStorageFtpUser(
    super.localName, {
    required RefTo<GoogleStorageFtpServer> serverId,
    required TfArg<String> userId,
    required TfArg<String> location,
    required RefTo<GoogleServiceAccount> customerServiceAccount,
    List<StorageFtpUserStorageDirectoryMappings>? storageDirectoryMappings,
    List<StorageFtpUserCredentials>? userCredentials,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'server_id': serverId.encodeAs('server_id'),
           'user_id': userId,
           'location': location,
           'customer_service_account': customerServiceAccount.encodeAs('email'),
           if (storageDirectoryMappings != null)
             'storage_directory_mappings': TfArg.literal([
               for (final e in storageDirectoryMappings) e.encode(),
             ]),
           if (userCredentials != null)
             'user_credentials': TfArg.literal([
               for (final e in userCredentials) e.encode(),
             ]),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_storage_ftp_user';

  @override
  Set<String> get sensitiveFields => _googleStorageFtpUserSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleStorageFtpUser>`.
  RefTo<GoogleStorageFtpUser> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');

  /// Reference to `customer_service_account` attribute.
  TfRef<String> get customerServiceAccount =>
      TfRef.attribute<String>(this, 'customer_service_account');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
