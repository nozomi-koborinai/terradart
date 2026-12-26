// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart' show AwsS3Object;

/// Sensitive field paths for `aws_ebs_snapshot_import`.
const Set<String> _awsEbsSnapshotImportSensitive = <String>{};

/// Ebs Snapshot Import Storage enum for `storage_tier`.
extension type const EbsSnapshotImportStorageTier._(TfArg<String> _)
    implements TfArg<String> {
  EbsSnapshotImportStorageTier.variable(String name)
    : this._(TfArg.variable(name));
  EbsSnapshotImportStorageTier.expression(String template)
    : this._(TfArg.expression(template));
  const EbsSnapshotImportStorageTier.arg(TfArg<String> arg) : this._(arg);

  static const archive = EbsSnapshotImportStorageTier._(
    TfArgLiteral('archive'),
  );
  static const standard = EbsSnapshotImportStorageTier._(
    TfArgLiteral('standard'),
  );

  static const List<EbsSnapshotImportStorageTier> values = [archive, standard];
}

/// Typed helper for the `client_data` block of
/// `aws_ebs_snapshot_import` (derived from provider schema).
@immutable
final class EbsSnapshotImportClientData {
  const EbsSnapshotImportClientData({
    this.comment,
    this.uploadEnd,
    this.uploadSize,
    this.uploadStart,
  });

  final TfArg<String>? comment;

  final TfArg<String>? uploadEnd;

  final TfArg<num>? uploadSize;

  final TfArg<String>? uploadStart;

  @internal
  Map<String, Object?> encode() => {
    'comment': ?comment?.toTfJson(),
    'upload_end': ?uploadEnd?.toTfJson(),
    'upload_size': ?uploadSize?.toTfJson(),
    'upload_start': ?uploadStart?.toTfJson(),
  };
}

/// Typed helper for the `disk_container` block of
/// `aws_ebs_snapshot_import` (derived from provider schema).
@immutable
final class EbsSnapshotImportDiskContainer {
  const EbsSnapshotImportDiskContainer({
    this.description,
    required this.format,
    required this.source,
  });

  final TfArg<String>? description;

  final EbsSnapshotImportFormat format;

  final EbsSnapshotImportSource source;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'format': format.toTfJson(),
    ...source.encode(),
  };
}

/// Exactly one of `url`, `user_bucket` on the `disk_container` block of `aws_ebs_snapshot_import`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.url(...)`.
sealed class EbsSnapshotImportSource {
  const EbsSnapshotImportSource();

  /// Sets `url`.
  const factory EbsSnapshotImportSource.url(TfArg<String> url) =
      EbsSnapshotImportSourceUrl;

  /// Sets `user_bucket`.
  const factory EbsSnapshotImportSource.userBucket(
    EbsSnapshotImportUserBucket userBucket,
  ) = EbsSnapshotImportSourceUserBucket;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [EbsSnapshotImportSource.url] choice: sets `url`.
final class EbsSnapshotImportSourceUrl extends EbsSnapshotImportSource {
  const EbsSnapshotImportSourceUrl(this.url);

  final TfArg<String> url;

  @internal
  @override
  String get blockKey => 'url';

  @internal
  @override
  Map<String, Object?> encode() => {'url': url.toTfJson()};
}

/// The [EbsSnapshotImportSource.userBucket] choice: sets `user_bucket`.
final class EbsSnapshotImportSourceUserBucket extends EbsSnapshotImportSource {
  const EbsSnapshotImportSourceUserBucket(this.userBucket);

  final EbsSnapshotImportUserBucket userBucket;

  @internal
  @override
  String get blockKey => 'user_bucket';

  @internal
  @override
  Map<String, Object?> encode() => {'user_bucket': userBucket.encode()};
}

/// `format` — derived from the provider schema description.
extension type const EbsSnapshotImportFormat._(TfArg<String> _)
    implements TfArg<String> {
  EbsSnapshotImportFormat.variable(String name) : this._(TfArg.variable(name));
  EbsSnapshotImportFormat.expression(String template)
    : this._(TfArg.expression(template));
  const EbsSnapshotImportFormat.arg(TfArg<String> arg) : this._(arg);

  static const vmdk = EbsSnapshotImportFormat._(TfArgLiteral('VMDK'));
  static const raw = EbsSnapshotImportFormat._(TfArgLiteral('RAW'));
  static const vhd = EbsSnapshotImportFormat._(TfArgLiteral('VHD'));

  static const List<EbsSnapshotImportFormat> values = [vmdk, raw, vhd];
}

/// Typed helper for the `disk_container.user_bucket` block of
/// `aws_ebs_snapshot_import` (derived from provider schema).
@immutable
final class EbsSnapshotImportUserBucket {
  const EbsSnapshotImportUserBucket({
    required this.s3Bucket,
    required this.s3Key,
  });

  final RefTo<AwsS3Bucket> s3Bucket;

  final RefTo<AwsS3Object> s3Key;

  @internal
  Map<String, Object?> encode() => {
    's3_bucket': s3Bucket.encodeAs('id').toTfJson(),
    's3_key': s3Key.encodeAs('key').toTfJson(),
  };
}

/// Factory wrapper for `aws_ebs_snapshot_import`.
final class AwsEbsSnapshotImport extends Resource {
  AwsEbsSnapshotImport(
    super.localName, {
    TfArg<String>? description,
    TfArg<bool>? encrypted,
    RefTo<AwsKmsKey>? kmsKeyId,
    TfArg<bool>? permanentRestore,
    TfArg<String>? region,
    RefTo<AwsIamRole>? roleName,
    EbsSnapshotImportStorageTier? storageTier,
    TfArg<Map<String, String>>? tags,
    TfArg<num>? temporaryRestoreDays,
    EbsSnapshotImportClientData? clientData,
    required EbsSnapshotImportDiskContainer diskContainer,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'encrypted': ?encrypted,
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           'permanent_restore': ?permanentRestore,
           'region': ?region,
           'role_name': ?roleName?.encodeAs('name'),
           'storage_tier': ?storageTier,
           'tags': ?tags,
           'temporary_restore_days': ?temporaryRestoreDays,
           if (clientData != null)
             'client_data': TfArg.literal(clientData.encode()),
           'disk_container': TfArg.literal(diskContainer.encode()),
         },
       );

  static const String tfType = 'aws_ebs_snapshot_import';

  @override
  Set<String> get sensitiveFields => _awsEbsSnapshotImportSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEbsSnapshotImport>`.
  RefTo<AwsEbsSnapshotImport> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `data_encryption_key_id` attribute.
  TfRef<String> get dataEncryptionKeyId =>
      TfRef.attribute<String>(this, 'data_encryption_key_id');

  /// Reference to `outpost_arn` attribute.
  TfRef<String> get outpostArn => TfRef.attribute<String>(this, 'outpost_arn');

  /// Reference to `owner_alias` attribute.
  TfRef<String> get ownerAlias => TfRef.attribute<String>(this, 'owner_alias');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `volume_id` attribute.
  TfRef<String> get volumeId => TfRef.attribute<String>(this, 'volume_id');

  /// Reference to `volume_size` attribute.
  TfRef<num> get volumeSize => TfRef.attribute<num>(this, 'volume_size');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `encrypted` attribute.
  TfRef<bool> get encrypted => TfRef.attribute<bool>(this, 'encrypted');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `permanent_restore` attribute.
  TfRef<bool> get permanentRestore =>
      TfRef.attribute<bool>(this, 'permanent_restore');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_name` attribute.
  TfRef<String> get roleName => TfRef.attribute<String>(this, 'role_name');

  /// Reference to `storage_tier` attribute.
  TfRef<String> get storageTier =>
      TfRef.attribute<String>(this, 'storage_tier');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `temporary_restore_days` attribute.
  TfRef<num> get temporaryRestoreDays =>
      TfRef.attribute<num>(this, 'temporary_restore_days');
}
