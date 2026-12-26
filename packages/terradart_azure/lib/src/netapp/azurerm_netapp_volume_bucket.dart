// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../netapp/azurerm_netapp_volume.dart' show AzurermNetappVolume;

/// Sensitive field paths for `azurerm_netapp_volume_bucket`.
const Set<String> _azurermNetappVolumeBucketSensitive = <String>{};

/// Netapp Volume Bucket enum for `permissions`.
extension type const NetappVolumeBucketPermissions._(TfArg<String> _)
    implements TfArg<String> {
  NetappVolumeBucketPermissions.variable(String name)
    : this._(TfArg.variable(name));
  NetappVolumeBucketPermissions.expression(String template)
    : this._(TfArg.expression(template));
  const NetappVolumeBucketPermissions.arg(TfArg<String> arg) : this._(arg);

  static const readOnly = NetappVolumeBucketPermissions._(
    TfArgLiteral('ReadOnly'),
  );
  static const readWrite = NetappVolumeBucketPermissions._(
    TfArgLiteral('ReadWrite'),
  );

  static const List<NetappVolumeBucketPermissions> values = [
    readOnly,
    readWrite,
  ];
}

/// Exactly one of `file_system_cifs_username`, `file_system_nfs_user` on `azurerm_netapp_volume_bucket`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.fileSystemCifsUsername(...)`.
sealed class NetappVolumeBucketFileSystem {
  const NetappVolumeBucketFileSystem();

  /// Sets `file_system_cifs_username`.
  const factory NetappVolumeBucketFileSystem.fileSystemCifsUsername(
    TfArg<String> fileSystemCifsUsername,
  ) = NetappVolumeBucketFileSystemCifsUsername;

  /// Sets `file_system_nfs_user`.
  const factory NetappVolumeBucketFileSystem.fileSystemNfsUser(
    NetappVolumeBucketFileSystemNfsUser fileSystemNfsUser,
  ) = NetappVolumeBucketFileSystemNfsUserChoice;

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

/// The [NetappVolumeBucketFileSystem.fileSystemCifsUsername] choice: sets `file_system_cifs_username`.
final class NetappVolumeBucketFileSystemCifsUsername
    extends NetappVolumeBucketFileSystem {
  const NetappVolumeBucketFileSystemCifsUsername(this.fileSystemCifsUsername);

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

/// The [NetappVolumeBucketFileSystem.fileSystemNfsUser] choice: sets `file_system_nfs_user`.
final class NetappVolumeBucketFileSystemNfsUserChoice
    extends NetappVolumeBucketFileSystem {
  const NetappVolumeBucketFileSystemNfsUserChoice(this.fileSystemNfsUser);

  final NetappVolumeBucketFileSystemNfsUser fileSystemNfsUser;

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
/// `azurerm_netapp_volume_bucket` (derived from provider schema).
@immutable
final class NetappVolumeBucketFileSystemNfsUser {
  const NetappVolumeBucketFileSystemNfsUser({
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
/// `azurerm_netapp_volume_bucket` (derived from provider schema).
@immutable
final class NetappVolumeBucketKeyVault {
  const NetappVolumeBucketKeyVault({
    required this.certificateKeyVaultUri,
    required this.certificateName,
    required this.credentialsKeyVaultUri,
    required this.credentialsSecretName,
  });

  final TfArg<String> certificateKeyVaultUri;

  final TfArg<String> certificateName;

  final TfArg<String> credentialsKeyVaultUri;

  final TfArg<String> credentialsSecretName;

  @internal
  Map<String, Object?> encode() => {
    'certificate_key_vault_uri': certificateKeyVaultUri.toTfJson(),
    'certificate_name': certificateName.toTfJson(),
    'credentials_key_vault_uri': credentialsKeyVaultUri.toTfJson(),
    'credentials_secret_name': credentialsSecretName.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_netapp_volume_bucket`.
final class AzurermNetappVolumeBucket extends Resource {
  AzurermNetappVolumeBucket(
    super.localName, {
    required NetappVolumeBucketFileSystem fileSystem,
    required TfArg<String> name,
    TfArg<String>? path,
    NetappVolumeBucketPermissions? permissions,
    required RefTo<AzurermNetappVolume> volumeId,
    NetappVolumeBucketKeyVault? keyVault,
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
         },
       );

  static const String tfType = 'azurerm_netapp_volume_bucket';

  @override
  Set<String> get sensitiveFields => _azurermNetappVolumeBucketSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetappVolumeBucket>`.
  RefTo<AzurermNetappVolumeBucket> get ref => RefTo.of(this);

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
