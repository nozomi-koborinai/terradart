// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ebs_volume.dart' show AwsEbsVolume;

/// Sensitive field paths for `aws_ebs_snapshot`.
const Set<String> _awsEbsSnapshotSensitive = <String>{};

/// Ebs Snapshot Storage enum for `storage_tier`.
extension type const EbsSnapshotStorageTier._(TfArg<String> _)
    implements TfArg<String> {
  EbsSnapshotStorageTier.variable(String name) : this._(TfArg.variable(name));
  EbsSnapshotStorageTier.expression(String template)
    : this._(TfArg.expression(template));
  const EbsSnapshotStorageTier.arg(TfArg<String> arg) : this._(arg);

  static const archive = EbsSnapshotStorageTier._(TfArgLiteral('archive'));
  static const standard = EbsSnapshotStorageTier._(TfArgLiteral('standard'));

  static const List<EbsSnapshotStorageTier> values = [archive, standard];
}

/// Factory wrapper for `aws_ebs_snapshot`.
final class AwsEbsSnapshot extends Resource {
  AwsEbsSnapshot(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? outpostArn,
    TfArg<bool>? permanentRestore,
    TfArg<String>? region,
    EbsSnapshotStorageTier? storageTier,
    TfArg<Map<String, String>>? tags,
    TfArg<num>? temporaryRestoreDays,
    required RefTo<AwsEbsVolume> volumeId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'outpost_arn': ?outpostArn,
           'permanent_restore': ?permanentRestore,
           'region': ?region,
           'storage_tier': ?storageTier,
           'tags': ?tags,
           'temporary_restore_days': ?temporaryRestoreDays,
           'volume_id': volumeId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_ebs_snapshot';

  @override
  Set<String> get sensitiveFields => _awsEbsSnapshotSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEbsSnapshot>`.
  RefTo<AwsEbsSnapshot> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `data_encryption_key_id` attribute.
  TfRef<String> get dataEncryptionKeyId =>
      TfRef.attribute<String>(this, 'data_encryption_key_id');

  /// Reference to `encrypted` attribute.
  TfRef<bool> get encrypted => TfRef.attribute<bool>(this, 'encrypted');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `owner_alias` attribute.
  TfRef<String> get ownerAlias => TfRef.attribute<String>(this, 'owner_alias');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `volume_size` attribute.
  TfRef<num> get volumeSize => TfRef.attribute<num>(this, 'volume_size');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `outpost_arn` attribute.
  TfRef<String> get outpostArn => TfRef.attribute<String>(this, 'outpost_arn');

  /// Reference to `permanent_restore` attribute.
  TfRef<bool> get permanentRestore =>
      TfRef.attribute<bool>(this, 'permanent_restore');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `storage_tier` attribute.
  TfRef<String> get storageTier =>
      TfRef.attribute<String>(this, 'storage_tier');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `temporary_restore_days` attribute.
  TfRef<num> get temporaryRestoreDays =>
      TfRef.attribute<num>(this, 'temporary_restore_days');

  /// Reference to `volume_id` attribute.
  TfRef<String> get volumeId => TfRef.attribute<String>(this, 'volume_id');
}
