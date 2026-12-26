// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_image.dart' show GoogleComputeImage;
import '../compute/google_compute_instant_snapshot.dart'
    show GoogleComputeInstantSnapshot;
import '../compute/google_compute_snapshot.dart' show GoogleComputeSnapshot;
import '../compute/google_compute_storage_pool.dart'
    show GoogleComputeStoragePool;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_compute_disk`.
const Set<String> _googleComputeDiskSensitive = <String>{
  'disk_encryption_key.raw_key',
  'disk_encryption_key.raw_key_wo',
  'disk_encryption_key.rsa_encrypted_key',
  'disk_encryption_key.rsa_encrypted_key_wo',
  'source_image_encryption_key.raw_key',
  'source_snapshot_encryption_key.raw_key',
};

/// Compute Disk Access enum for `access_mode`.
extension type const ComputeDiskAccessMode._(TfArg<String> _)
    implements TfArg<String> {
  ComputeDiskAccessMode.variable(String name) : this._(TfArg.variable(name));
  ComputeDiskAccessMode.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeDiskAccessMode.arg(TfArg<String> arg) : this._(arg);

  static const readOnlyMany = ComputeDiskAccessMode._(
    TfArgLiteral('READ_ONLY_MANY'),
  );
  static const readWriteMany = ComputeDiskAccessMode._(
    TfArgLiteral('READ_WRITE_MANY'),
  );
  static const readWriteSingle = ComputeDiskAccessMode._(
    TfArgLiteral('READ_WRITE_SINGLE'),
  );

  static const List<ComputeDiskAccessMode> values = [
    readOnlyMany,
    readWriteMany,
    readWriteSingle,
  ];
}

/// Compute Disk enum for `architecture`.
extension type const ComputeDiskArchitecture._(TfArg<String> _)
    implements TfArg<String> {
  ComputeDiskArchitecture.variable(String name) : this._(TfArg.variable(name));
  ComputeDiskArchitecture.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeDiskArchitecture.arg(TfArg<String> arg) : this._(arg);

  static const arm64 = ComputeDiskArchitecture._(TfArgLiteral('ARM64'));
  static const x8664 = ComputeDiskArchitecture._(TfArgLiteral('X86_64'));

  static const List<ComputeDiskArchitecture> values = [arm64, x8664];
}

/// `guest_os_features[].type` for zonal persistent disks.
extension type const ComputeDiskGuestOsFeatureType._(TfArg<String> _)
    implements TfArg<String> {
  ComputeDiskGuestOsFeatureType.variable(String name)
    : this._(TfArg.variable(name));
  ComputeDiskGuestOsFeatureType.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeDiskGuestOsFeatureType.arg(TfArg<String> arg) : this._(arg);

  static const multiIpSubnet = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('MULTI_IP_SUBNET'),
  );
  static const secureBoot = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SECURE_BOOT'),
  );
  static const sevCapable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SEV_CAPABLE'),
  );
  static const uefiCompatible = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('UEFI_COMPATIBLE'),
  );
  static const virtioScsiMultiqueue = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('VIRTIO_SCSI_MULTIQUEUE'),
  );
  static const windows = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('WINDOWS'),
  );
  static const gVnic = ComputeDiskGuestOsFeatureType._(TfArgLiteral('GVNIC'));
  static const sevLiveMigratable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SEV_LIVE_MIGRATABLE'),
  );
  static const sevSnpCapable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SEV_SNP_CAPABLE'),
  );
  static const tdxCapable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('TDX_CAPABLE'),
  );
  static const sevLiveMigratableV2 = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SEV_LIVE_MIGRATABLE_V2'),
  );
  static const snpSvsmCapable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SNP_SVSM_CAPABLE'),
  );
  static const bareMetalLinuxCompatible = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('BARE_METAL_LINUX_COMPATIBLE'),
  );
  static const bmsaiCapable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('BMSAI_CAPABLE'),
  );
  static const ccaCapable = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('CCA_CAPABLE'),
  );
  static const idpf = ComputeDiskGuestOsFeatureType._(TfArgLiteral('IDPF'));
  static const suspendSafeFpr = ComputeDiskGuestOsFeatureType._(
    TfArgLiteral('SUSPEND_SAFE_FPR'),
  );

  static const List<ComputeDiskGuestOsFeatureType> values = [
    multiIpSubnet,
    secureBoot,
    sevCapable,
    uefiCompatible,
    virtioScsiMultiqueue,
    windows,
    gVnic,
    sevLiveMigratable,
    sevSnpCapable,
    tdxCapable,
    sevLiveMigratableV2,
    snpSvsmCapable,
    bareMetalLinuxCompatible,
    bmsaiCapable,
    ccaCapable,
    idpf,
    suspendSafeFpr,
  ];
}

/// One entry of the `guest_os_features` block (repeatable list).
@immutable
class ComputeDiskGuestOsFeature {
  const ComputeDiskGuestOsFeature({required this.type});

  final ComputeDiskGuestOsFeatureType type;

  Map<String, Object?> toArgMap() => {'type': type.toTfJson()};
}

/// Typed helper for the `async_primary_disk` block of
/// `google_compute_disk` (derived from provider schema).
@immutable
final class ComputeDiskAsyncPrimaryDisk {
  const ComputeDiskAsyncPrimaryDisk({required this.disk});

  final RefTo<GoogleComputeDisk> disk;

  @internal
  Map<String, Object?> encode() => {'disk': disk.encodeAs('id').toTfJson()};
}

/// Typed helper for the `disk_encryption_key` block of
/// `google_compute_disk` (derived from provider schema).
@immutable
final class ComputeDiskEncryptionKey {
  const ComputeDiskEncryptionKey({
    this.kmsKeySelfLink,
    this.kmsKeyServiceAccount,
    this.rawKey,
    this.rawKeyWoVersion,
    this.rsaEncryptedKey,
    this.rsaEncryptedKeyWoVersion,
  });

  final RefTo<GoogleKmsCryptoKey>? kmsKeySelfLink;

  final RefTo<GoogleServiceAccount>? kmsKeyServiceAccount;

  final ComputeDiskRawKey? rawKey;

  final TfArg<String>? rawKeyWoVersion;

  final ComputeDiskRsaEncryptedKey? rsaEncryptedKey;

  final TfArg<String>? rsaEncryptedKeyWoVersion;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_self_link': ?kmsKeySelfLink?.encodeAs('id').toTfJson(),
    'kms_key_service_account': ?kmsKeyServiceAccount
        ?.encodeAs('email')
        .toTfJson(),
    ...?rawKey?.encode(),
    'raw_key_wo_version': ?rawKeyWoVersion?.toTfJson(),
    ...?rsaEncryptedKey?.encode(),
    'rsa_encrypted_key_wo_version': ?rsaEncryptedKeyWoVersion?.toTfJson(),
  };
}

/// At most one of `raw_key`, `raw_key_wo` on the `disk_encryption_key` block of `google_compute_disk`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.rawKey(...)`.
sealed class ComputeDiskRawKey {
  const ComputeDiskRawKey();

  /// Sets `raw_key`.
  const factory ComputeDiskRawKey.rawKey(Sensitive<String> rawKey) =
      ComputeDiskRawKeyChoice;

  /// Sets `raw_key_wo`.
  const factory ComputeDiskRawKey.rawKeyWo(Sensitive<String> rawKeyWo) =
      ComputeDiskRawKeyWo;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ComputeDiskRawKey.rawKey] choice: sets `raw_key`.
final class ComputeDiskRawKeyChoice extends ComputeDiskRawKey {
  const ComputeDiskRawKeyChoice(this.rawKey);

  final Sensitive<String> rawKey;

  @internal
  @override
  String get blockKey => 'raw_key';

  @internal
  @override
  Map<String, Object?> encode() => {'raw_key': rawKey.toTfJson()};
}

/// The [ComputeDiskRawKey.rawKeyWo] choice: sets `raw_key_wo`.
final class ComputeDiskRawKeyWo extends ComputeDiskRawKey {
  const ComputeDiskRawKeyWo(this.rawKeyWo);

  final Sensitive<String> rawKeyWo;

  @internal
  @override
  String get blockKey => 'raw_key_wo';

  @internal
  @override
  Map<String, Object?> encode() => {'raw_key_wo': rawKeyWo.toTfJson()};
}

/// At most one of `rsa_encrypted_key`, `rsa_encrypted_key_wo` on the `disk_encryption_key` block of `google_compute_disk`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.rsaEncryptedKey(...)`.
sealed class ComputeDiskRsaEncryptedKey {
  const ComputeDiskRsaEncryptedKey();

  /// Sets `rsa_encrypted_key`.
  const factory ComputeDiskRsaEncryptedKey.rsaEncryptedKey(
    Sensitive<String> rsaEncryptedKey,
  ) = ComputeDiskRsaEncryptedKeyChoice;

  /// Sets `rsa_encrypted_key_wo`.
  const factory ComputeDiskRsaEncryptedKey.rsaEncryptedKeyWo(
    Sensitive<String> rsaEncryptedKeyWo,
  ) = ComputeDiskRsaEncryptedKeyWo;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ComputeDiskRsaEncryptedKey.rsaEncryptedKey] choice: sets `rsa_encrypted_key`.
final class ComputeDiskRsaEncryptedKeyChoice
    extends ComputeDiskRsaEncryptedKey {
  const ComputeDiskRsaEncryptedKeyChoice(this.rsaEncryptedKey);

  final Sensitive<String> rsaEncryptedKey;

  @internal
  @override
  String get blockKey => 'rsa_encrypted_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rsa_encrypted_key': rsaEncryptedKey.toTfJson(),
  };
}

/// The [ComputeDiskRsaEncryptedKey.rsaEncryptedKeyWo] choice: sets `rsa_encrypted_key_wo`.
final class ComputeDiskRsaEncryptedKeyWo extends ComputeDiskRsaEncryptedKey {
  const ComputeDiskRsaEncryptedKeyWo(this.rsaEncryptedKeyWo);

  final Sensitive<String> rsaEncryptedKeyWo;

  @internal
  @override
  String get blockKey => 'rsa_encrypted_key_wo';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rsa_encrypted_key_wo': rsaEncryptedKeyWo.toTfJson(),
  };
}

/// Typed helper for the `params` block of
/// `google_compute_disk` (derived from provider schema).
@immutable
final class ComputeDiskParams {
  const ComputeDiskParams({this.resourceManagerTags});

  final TfArg<Map<String, String>>? resourceManagerTags;

  @internal
  Map<String, Object?> encode() => {
    'resource_manager_tags': ?resourceManagerTags?.toTfJson(),
  };
}

/// Typed helper for the `source_image_encryption_key` block of
/// `google_compute_disk` (derived from provider schema).
@immutable
final class ComputeDiskSourceImageEncryptionKey {
  const ComputeDiskSourceImageEncryptionKey({
    this.kmsKeySelfLink,
    this.kmsKeyServiceAccount,
    this.rawKey,
  });

  final RefTo<GoogleKmsCryptoKey>? kmsKeySelfLink;

  final TfArg<String>? kmsKeyServiceAccount;

  final Sensitive<String>? rawKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_self_link': ?kmsKeySelfLink?.encodeAs('id').toTfJson(),
    'kms_key_service_account': ?kmsKeyServiceAccount?.toTfJson(),
    'raw_key': ?rawKey?.toTfJson(),
  };
}

/// Typed helper for the `source_snapshot_encryption_key` block of
/// `google_compute_disk` (derived from provider schema).
@immutable
final class ComputeDiskSourceSnapshotEncryptionKey {
  const ComputeDiskSourceSnapshotEncryptionKey({
    this.kmsKeySelfLink,
    this.kmsKeyServiceAccount,
    this.rawKey,
  });

  final RefTo<GoogleKmsCryptoKey>? kmsKeySelfLink;

  final TfArg<String>? kmsKeyServiceAccount;

  final Sensitive<String>? rawKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_self_link': ?kmsKeySelfLink?.encodeAs('id').toTfJson(),
    'kms_key_service_account': ?kmsKeyServiceAccount?.toTfJson(),
    'raw_key': ?rawKey?.toTfJson(),
  };
}

/// Factory wrapper for `google_compute_disk`.
///
/// Persistent disks are durable storage devices that function similarly to the
/// physical disks in a desktop or a server. Compute Engine manages the hardware
/// behind these devices to ensure data redundancy and optimize performance for
/// you. Persistent disks are available as either standard hard disk drives
/// (HDD) or solid-state drives (SSD).
///
/// Persistent disks are located independently from your virtual machine
/// instances, so you can detach or move persistent disks to keep your data even
/// after you delete your instances. Persistent disk performance scales
/// automatically with size, so you can resize your existing persistent disks or
/// add more persistent disks to an instance to meet your performance and
/// storage space requirements.
///
/// Add a persistent disk to your instance when you need reliable and affordable
/// storage with consistent performance characteristics.
final class GoogleComputeDisk extends Resource {
  GoogleComputeDisk(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? zone,
    TfArg<String>? type,
    TfArg<num>? size,
    RefTo<GoogleComputeImage>? image,
    RefTo<GoogleComputeSnapshot>? snapshot,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    List<ComputeDiskGuestOsFeature>? guestOsFeatures,
    ComputeDiskAccessMode? accessMode,
    ComputeDiskArchitecture? architecture,
    TfArg<bool>? createSnapshotBeforeDestroy,
    TfArg<String>? createSnapshotBeforeDestroyPrefix,
    TfArg<bool>? enableConfidentialCompute,
    TfArg<List<String>>? licenses,
    TfArg<num>? physicalBlockSizeBytes,
    TfArg<num>? provisionedIops,
    TfArg<num>? provisionedThroughput,
    TfArg<String>? sourceDisk,
    RefTo<GoogleComputeInstantSnapshot>? sourceInstantSnapshot,
    TfArg<String>? sourceStorageObject,
    RefTo<GoogleComputeStoragePool>? storagePool,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    ComputeDiskEncryptionKey? diskEncryptionKey,
    ComputeDiskSourceImageEncryptionKey? sourceImageEncryptionKey,
    ComputeDiskSourceSnapshotEncryptionKey? sourceSnapshotEncryptionKey,
    ComputeDiskAsyncPrimaryDisk? asyncPrimaryDisk,
    ComputeDiskParams? params,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'zone': ?zone,
           'type': ?type,
           'size': ?size,
           'image': ?image?.encodeAs('self_link'),
           'snapshot': ?snapshot?.encodeAs('self_link'),
           'description': ?description,
           'labels': ?labels,
           if (guestOsFeatures != null)
             'guest_os_features': TfArg.literal(
               guestOsFeatures.map((f) => f.toArgMap()).toList(),
             ),
           'access_mode': ?accessMode,
           'architecture': ?architecture,
           'create_snapshot_before_destroy': ?createSnapshotBeforeDestroy,
           'create_snapshot_before_destroy_prefix':
               ?createSnapshotBeforeDestroyPrefix,
           'enable_confidential_compute': ?enableConfidentialCompute,
           'licenses': ?licenses,
           'physical_block_size_bytes': ?physicalBlockSizeBytes,
           'provisioned_iops': ?provisionedIops,
           'provisioned_throughput': ?provisionedThroughput,
           'source_disk': ?sourceDisk,
           'source_instant_snapshot': ?sourceInstantSnapshot?.encodeAs('id'),
           'source_storage_object': ?sourceStorageObject,
           'storage_pool': ?storagePool?.encodeAs('id'),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           if (diskEncryptionKey != null)
             'disk_encryption_key': TfArg.literal(diskEncryptionKey.encode()),
           if (sourceImageEncryptionKey != null)
             'source_image_encryption_key': TfArg.literal(
               sourceImageEncryptionKey.encode(),
             ),
           if (sourceSnapshotEncryptionKey != null)
             'source_snapshot_encryption_key': TfArg.literal(
               sourceSnapshotEncryptionKey.encode(),
             ),
           if (asyncPrimaryDisk != null)
             'async_primary_disk': TfArg.literal(asyncPrimaryDisk.encode()),
           if (params != null) 'params': TfArg.literal(params.encode()),
         },
       );

  static const String tfType = 'google_compute_disk';

  @override
  Set<String> get sensitiveFields => _googleComputeDiskSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeDisk>`.
  RefTo<GoogleComputeDisk> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `disk_id` attribute.
  TfRef<String> get diskId => TfRef.attribute<String>(this, 'disk_id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `label_fingerprint` attribute.
  TfRef<String> get labelFingerprint =>
      TfRef.attribute<String>(this, 'label_fingerprint');

  /// Reference to `last_attach_timestamp` attribute.
  TfRef<String> get lastAttachTimestamp =>
      TfRef.attribute<String>(this, 'last_attach_timestamp');

  /// Reference to `last_detach_timestamp` attribute.
  TfRef<String> get lastDetachTimestamp =>
      TfRef.attribute<String>(this, 'last_detach_timestamp');

  /// Reference to `source_disk_id` attribute.
  TfRef<String> get sourceDiskId =>
      TfRef.attribute<String>(this, 'source_disk_id');

  /// Reference to `source_image_id` attribute.
  TfRef<String> get sourceImageId =>
      TfRef.attribute<String>(this, 'source_image_id');

  /// Reference to `source_instant_snapshot_id` attribute.
  TfRef<String> get sourceInstantSnapshotId =>
      TfRef.attribute<String>(this, 'source_instant_snapshot_id');

  /// Reference to `source_snapshot_id` attribute.
  TfRef<String> get sourceSnapshotId =>
      TfRef.attribute<String>(this, 'source_snapshot_id');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `users` attribute.
  TfRef<List<String>> get users => TfRef.attribute<List<String>>(this, 'users');

  /// Reference to `access_mode` attribute.
  TfRef<String> get accessMode => TfRef.attribute<String>(this, 'access_mode');

  /// Reference to `architecture` attribute.
  TfRef<String> get architecture =>
      TfRef.attribute<String>(this, 'architecture');

  /// Reference to `create_snapshot_before_destroy` attribute.
  TfRef<bool> get createSnapshotBeforeDestroy =>
      TfRef.attribute<bool>(this, 'create_snapshot_before_destroy');

  /// Reference to `create_snapshot_before_destroy_prefix` attribute.
  TfRef<String> get createSnapshotBeforeDestroyPrefix =>
      TfRef.attribute<String>(this, 'create_snapshot_before_destroy_prefix');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enable_confidential_compute` attribute.
  TfRef<bool> get enableConfidentialCompute =>
      TfRef.attribute<bool>(this, 'enable_confidential_compute');

  /// Reference to `image` attribute.
  TfRef<String> get image => TfRef.attribute<String>(this, 'image');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `licenses` attribute.
  TfRef<List<String>> get licenses =>
      TfRef.attribute<List<String>>(this, 'licenses');

  /// Reference to `physical_block_size_bytes` attribute.
  TfRef<num> get physicalBlockSizeBytes =>
      TfRef.attribute<num>(this, 'physical_block_size_bytes');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `provisioned_iops` attribute.
  TfRef<num> get provisionedIops =>
      TfRef.attribute<num>(this, 'provisioned_iops');

  /// Reference to `provisioned_throughput` attribute.
  TfRef<num> get provisionedThroughput =>
      TfRef.attribute<num>(this, 'provisioned_throughput');

  /// Reference to `size` attribute.
  TfRef<num> get size => TfRef.attribute<num>(this, 'size');

  /// Reference to `snapshot` attribute.
  TfRef<String> get snapshot => TfRef.attribute<String>(this, 'snapshot');

  /// Reference to `source_disk` attribute.
  TfRef<String> get sourceDisk => TfRef.attribute<String>(this, 'source_disk');

  /// Reference to `source_instant_snapshot` attribute.
  TfRef<String> get sourceInstantSnapshot =>
      TfRef.attribute<String>(this, 'source_instant_snapshot');

  /// Reference to `source_storage_object` attribute.
  TfRef<String> get sourceStorageObject =>
      TfRef.attribute<String>(this, 'source_storage_object');

  /// Reference to `storage_pool` attribute.
  TfRef<String> get storagePool =>
      TfRef.attribute<String>(this, 'storage_pool');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');
}
