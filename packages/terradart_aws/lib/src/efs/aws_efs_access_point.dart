// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../efs/aws_efs_file_system.dart' show AwsEfsFileSystem;

/// Sensitive field paths for `aws_efs_access_point`.
const Set<String> _awsEfsAccessPointSensitive = <String>{};

/// Typed helper for the `posix_user` block of
/// `aws_efs_access_point` (derived from provider schema).
@immutable
final class EfsAccessPointPosixUser {
  const EfsAccessPointPosixUser({
    required this.gid,
    this.secondaryGids,
    required this.uid,
  });

  final TfArg<num> gid;

  final TfArg<List<num>>? secondaryGids;

  final TfArg<num> uid;

  @internal
  Map<String, Object?> encode() => {
    'gid': gid.toTfJson(),
    'secondary_gids': ?secondaryGids?.toTfJson(),
    'uid': uid.toTfJson(),
  };
}

/// Typed helper for the `root_directory` block of
/// `aws_efs_access_point` (derived from provider schema).
@immutable
final class EfsAccessPointRootDirectory {
  const EfsAccessPointRootDirectory({this.path, this.creationInfo});

  final TfArg<String>? path;

  final EfsAccessPointCreationInfo? creationInfo;

  @internal
  Map<String, Object?> encode() => {
    'path': ?path?.toTfJson(),
    'creation_info': ?creationInfo?.encode(),
  };
}

/// Typed helper for the `root_directory.creation_info` block of
/// `aws_efs_access_point` (derived from provider schema).
@immutable
final class EfsAccessPointCreationInfo {
  const EfsAccessPointCreationInfo({
    required this.ownerGid,
    required this.ownerUid,
    required this.permissions,
  });

  final TfArg<num> ownerGid;

  final TfArg<num> ownerUid;

  final TfArg<String> permissions;

  @internal
  Map<String, Object?> encode() => {
    'owner_gid': ownerGid.toTfJson(),
    'owner_uid': ownerUid.toTfJson(),
    'permissions': permissions.toTfJson(),
  };
}

/// Factory wrapper for `aws_efs_access_point`.
final class AwsEfsAccessPoint extends Resource {
  AwsEfsAccessPoint(
    super.localName, {
    required RefTo<AwsEfsFileSystem> fileSystemId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    EfsAccessPointPosixUser? posixUser,
    EfsAccessPointRootDirectory? rootDirectory,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'file_system_id': fileSystemId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
           if (posixUser != null)
             'posix_user': TfArg.literal(posixUser.encode()),
           if (rootDirectory != null)
             'root_directory': TfArg.literal(rootDirectory.encode()),
         },
       );

  static const String tfType = 'aws_efs_access_point';

  @override
  Set<String> get sensitiveFields => _awsEfsAccessPointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEfsAccessPoint>`.
  RefTo<AwsEfsAccessPoint> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `file_system_arn` attribute.
  TfRef<String> get fileSystemArn =>
      TfRef.attribute<String>(this, 'file_system_arn');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `file_system_id` attribute.
  TfRef<String> get fileSystemId =>
      TfRef.attribute<String>(this, 'file_system_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
