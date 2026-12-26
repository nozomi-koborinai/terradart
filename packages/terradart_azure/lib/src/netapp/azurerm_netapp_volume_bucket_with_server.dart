// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault.dart' show AzurermKeyVault;
import '../key_vault/azurerm_key_vault_certificate.dart'
    show AzurermKeyVaultCertificate;
import '../netapp/azurerm_netapp_volume.dart' show AzurermNetappVolume;

/// Sensitive field paths for `azurerm_netapp_volume_bucket_with_server`.
const Set<String> _azurermNetappVolumeBucketWithServerSensitive = <String>{
  'server.certificate_pem',
};

/// Netapp Volume Bucket With Server enum for `permissions`.
extension type const NetappVolumeBucketWithServerPermissions._(TfArg<String> _)
    implements TfArg<String> {
  NetappVolumeBucketWithServerPermissions.variable(String name)
    : this._(TfArg.variable(name));
  NetappVolumeBucketWithServerPermissions.expression(String template)
    : this._(TfArg.expression(template));
  const NetappVolumeBucketWithServerPermissions.arg(TfArg<String> arg)
    : this._(arg);

  static const readOnly = NetappVolumeBucketWithServerPermissions._(
    TfArgLiteral('ReadOnly'),
  );
  static const readWrite = NetappVolumeBucketWithServerPermissions._(
    TfArgLiteral('ReadWrite'),
  );

  static const List<NetappVolumeBucketWithServerPermissions> values = [
    readOnly,
    readWrite,
  ];
}

/// Exactly one of `file_system_cifs_username`, `file_system_nfs_user` on `azurerm_netapp_volume_bucket_with_server`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.fileSystemCifsUsername(...)`.
sealed class NetappVolumeBucketWithServerFileSystem {
  const NetappVolumeBucketWithServerFileSystem();

  /// Sets `file_system_cifs_username`.
  const factory NetappVolumeBucketWithServerFileSystem.fileSystemCifsUsername(
    TfArg<String> fileSystemCifsUsername,
  ) = NetappVolumeBucketWithServerFileSystemCifsUsername;

  /// Sets `file_system_nfs_user`.
  const factory NetappVolumeBucketWithServerFileSystem.fileSystemNfsUser(
    NetappVolumeBucketWithServerFileSystemNfsUser fileSystemNfsUser,
  ) = NetappVolumeBucketWithServerFileSystemNfsUserChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [NetappVolumeBucketWithServerFileSystem.fileSystemCifsUsername] choice: sets `file_system_cifs_username`.
final class NetappVolumeBucketWithServerFileSystemCifsUsername
    extends NetappVolumeBucketWithServerFileSystem {
  const NetappVolumeBucketWithServerFileSystemCifsUsername(
    this.fileSystemCifsUsername,
  );

  final TfArg<String> fileSystemCifsUsername;

  @internal
  @override
  String get blockKey => 'file_system_cifs_username';

  @internal
  @override
  Map<String, Object?> encode() => {
    'file_system_cifs_username': fileSystemCifsUsername.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'file_system_cifs_username': fileSystemCifsUsername,
  };
}

/// The [NetappVolumeBucketWithServerFileSystem.fileSystemNfsUser] choice: sets `file_system_nfs_user`.
final class NetappVolumeBucketWithServerFileSystemNfsUserChoice
    extends NetappVolumeBucketWithServerFileSystem {
  const NetappVolumeBucketWithServerFileSystemNfsUserChoice(
    this.fileSystemNfsUser,
  );

  final NetappVolumeBucketWithServerFileSystemNfsUser fileSystemNfsUser;

  @internal
  @override
  String get blockKey => 'file_system_nfs_user';

  @internal
  @override
  Map<String, Object?> encode() => {
    'file_system_nfs_user': fileSystemNfsUser.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'file_system_nfs_user': TfArg.literal(fileSystemNfsUser.encode()),
  };
}

/// Typed helper for the `file_system_nfs_user` block of
/// `azurerm_netapp_volume_bucket_with_server` (derived from provider schema).
@immutable
final class NetappVolumeBucketWithServerFileSystemNfsUser {
  const NetappVolumeBucketWithServerFileSystemNfsUser({
    required this.groupId,
    required this.userId,
  });

  final TfArg<num> groupId;

  final TfArg<num> userId;

  @internal
  Map<String, Object?> encode() => {
    'group_id': groupId.toTfJson(),
    'user_id': userId.toTfJson(),
  };
}

/// Typed helper for the `key_vault` block of
/// `azurerm_netapp_volume_bucket_with_server` (derived from provider schema).
@immutable
final class NetappVolumeBucketWithServerKeyVault {
  const NetappVolumeBucketWithServerKeyVault({
    required this.certificateKeyVaultUri,
    required this.certificateName,
    required this.credentialsKeyVaultUri,
    required this.credentialsSecretName,
  });

  final RefTo<AzurermKeyVault> certificateKeyVaultUri;

  final RefTo<AzurermKeyVaultCertificate> certificateName;

  final RefTo<AzurermKeyVault> credentialsKeyVaultUri;

  final TfArg<String> credentialsSecretName;

  @internal
  Map<String, Object?> encode() => {
    'certificate_key_vault_uri': certificateKeyVaultUri
        .encodeAs('vault_uri')
        .toTfJson(),
    'certificate_name': certificateName.encodeAs('name').toTfJson(),
    'credentials_key_vault_uri': credentialsKeyVaultUri
        .encodeAs('vault_uri')
        .toTfJson(),
    'credentials_secret_name': credentialsSecretName.toTfJson(),
  };
}

/// Typed helper for the `server` block of
/// `azurerm_netapp_volume_bucket_with_server` (derived from provider schema).
@immutable
final class NetappVolumeBucketWithServer {
  const NetappVolumeBucketWithServer({
    this.certificatePem,
    required this.fqdn,
    this.onCertificateConflictAction,
  });

  final Sensitive<String>? certificatePem;

  final TfArg<String> fqdn;

  final NetappVolumeBucketWithServerOnCertificateConflictAction?
  onCertificateConflictAction;

  @internal
  Map<String, Object?> encode() => {
    'certificate_pem': ?certificatePem?.toTfJson(),
    'fqdn': fqdn.toTfJson(),
    'on_certificate_conflict_action': ?onCertificateConflictAction?.toTfJson(),
  };
}

/// `on_certificate_conflict_action` — derived from the provider schema description.
extension type const NetappVolumeBucketWithServerOnCertificateConflictAction._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetappVolumeBucketWithServerOnCertificateConflictAction.variable(String name)
    : this._(TfArg.variable(name));
  NetappVolumeBucketWithServerOnCertificateConflictAction.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetappVolumeBucketWithServerOnCertificateConflictAction.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const fail = NetappVolumeBucketWithServerOnCertificateConflictAction._(
    TfArgLiteral('Fail'),
  );
  static const update =
      NetappVolumeBucketWithServerOnCertificateConflictAction._(
        TfArgLiteral('Update'),
      );

  static const List<NetappVolumeBucketWithServerOnCertificateConflictAction>
  values = [fail, update];
}

/// Factory wrapper for `azurerm_netapp_volume_bucket_with_server`.
final class AzurermNetappVolumeBucketWithServer extends Resource {
  AzurermNetappVolumeBucketWithServer(
    super.localName, {
    required NetappVolumeBucketWithServerFileSystem fileSystem,
    required TfArg<String> name,
    TfArg<String>? path,
    NetappVolumeBucketWithServerPermissions? permissions,
    required RefTo<AzurermNetappVolume> volumeId,
    NetappVolumeBucketWithServerKeyVault? keyVault,
    required NetappVolumeBucketWithServer server,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...fileSystem.argMap,
           'name': name,
           'path': ?path,
           'permissions': ?permissions,
           'volume_id': volumeId.encodeAs('id'),
           if (keyVault != null) 'key_vault': TfArg.literal(keyVault.encode()),
           'server': TfArg.literal(server.encode()),
         },
       );

  static const String tfType = 'azurerm_netapp_volume_bucket_with_server';

  @override
  Set<String> get sensitiveFields =>
      _azurermNetappVolumeBucketWithServerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetappVolumeBucketWithServer>`.
  RefTo<AzurermNetappVolumeBucketWithServer> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `server_certificate_common_name` attribute.
  TfRef<String> get serverCertificateCommonName =>
      TfRef.attribute<String>(this, 'server_certificate_common_name');

  /// Reference to `server_certificate_expiry_date` attribute.
  TfRef<String> get serverCertificateExpiryDate =>
      TfRef.attribute<String>(this, 'server_certificate_expiry_date');

  /// Reference to `server_ip_address` attribute.
  TfRef<String> get serverIpAddress =>
      TfRef.attribute<String>(this, 'server_ip_address');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `file_system_cifs_username` attribute.
  TfRef<String> get fileSystemCifsUsername =>
      TfRef.attribute<String>(this, 'file_system_cifs_username');

  /// Reference to `path` attribute.
  TfRef<String> get path => TfRef.attribute<String>(this, 'path');

  /// Reference to `permissions` attribute.
  TfRef<String> get permissions => TfRef.attribute<String>(this, 'permissions');

  /// Reference to `volume_id` attribute.
  TfRef<String> get volumeId => TfRef.attribute<String>(this, 'volume_id');
}
