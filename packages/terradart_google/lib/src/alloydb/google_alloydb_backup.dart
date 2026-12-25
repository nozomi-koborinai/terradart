// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../alloydb/google_alloydb_cluster.dart' show GoogleAlloydbCluster;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_alloydb_backup`.
const Set<String> _googleAlloydbBackupSensitive = <String>{};

/// Alloydb Backup enum for `type`.
extension type const AlloydbBackupType._(TfArg<String> _)
    implements TfArg<String> {
  AlloydbBackupType.variable(String name) : this._(TfArg.variable(name));
  AlloydbBackupType.expression(String template)
    : this._(TfArg.expression(template));
  const AlloydbBackupType.arg(TfArg<String> arg) : this._(arg);

  static const typeUnspecified = AlloydbBackupType._(
    TfArgLiteral('TYPE_UNSPECIFIED'),
  );
  static const onDemand = AlloydbBackupType._(TfArgLiteral('ON_DEMAND'));
  static const automated = AlloydbBackupType._(TfArgLiteral('AUTOMATED'));
  static const continuous = AlloydbBackupType._(TfArgLiteral('CONTINUOUS'));

  static const List<AlloydbBackupType> values = [
    typeUnspecified,
    onDemand,
    automated,
    continuous,
  ];
}

/// Typed helper for the `encryption_config` block of
/// `google_alloydb_backup` (derived from provider schema).
@immutable
final class AlloydbBackupEncryptionConfig {
  const AlloydbBackupEncryptionConfig({this.kmsKeyName});

  final RefTo<GoogleKmsCryptoKey>? kmsKeyName;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_name': ?kmsKeyName?.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_alloydb_backup`.
///
/// An AlloyDB Backup.
///
/// AlloyDB backup — on-demand or scheduled backup of a cluster.
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [backupId]: short backup ID.
/// - [clusterName]: full cluster resource name — `cluster.id`.
/// - [location]: region matching the cluster.
///
/// Example:
/// ```dart
/// final alloyCluster = add(GoogleAlloydbCluster(
///   'alloy',
///   clusterId: .literal('alloy'),
///   location: .literal('asia-northeast1'),
/// ));
/// GoogleAlloydbBackup(
///   'nightly',
///   backupId: TfArg.literal('nightly-backup'),
///   clusterName: alloyCluster.ref,
///   location: TfArg.literal('asia-northeast1'),
/// );
/// ```
final class GoogleAlloydbBackup extends Resource {
  GoogleAlloydbBackup(
    super.localName, {
    required TfArg<String> backupId,
    required RefTo<GoogleAlloydbCluster> clusterName,
    required TfArg<String> location,
    TfArg<Map<String, String>>? labels,
    TfArg<Map<String, String>>? annotations,
    TfArg<String>? description,
    TfArg<String>? displayName,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    AlloydbBackupType? type,
    AlloydbBackupEncryptionConfig? encryptionConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_id': backupId,
           'cluster_name': clusterName.encodeAs('id'),
           'location': location,
           'labels': ?labels,
           'annotations': ?annotations,
           'description': ?description,
           'display_name': ?displayName,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'type': ?type,
           if (encryptionConfig != null)
             'encryption_config': TfArg.literal(encryptionConfig.encode()),
         },
       );

  static const String tfType = 'google_alloydb_backup';

  @override
  Set<String> get sensitiveFields => _googleAlloydbBackupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleAlloydbBackup>`.
  RefTo<GoogleAlloydbBackup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_uid` attribute.
  TfRef<String> get clusterUid => TfRef.attribute<String>(this, 'cluster_uid');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `delete_time` attribute.
  TfRef<String> get deleteTime => TfRef.attribute<String>(this, 'delete_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `encryption_info` attribute.
  TfRef<List<Map<String, Object?>>> get encryptionInfo =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'encryption_info');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `expiry_quantity` attribute.
  TfRef<List<Map<String, Object?>>> get expiryQuantity =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'expiry_quantity');

  /// Reference to `expiry_time` attribute.
  TfRef<String> get expiryTime => TfRef.attribute<String>(this, 'expiry_time');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `size_bytes` attribute.
  TfRef<String> get sizeBytes => TfRef.attribute<String>(this, 'size_bytes');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `backup_id` attribute.
  TfRef<String> get backupId => TfRef.attribute<String>(this, 'backup_id');

  /// Reference to `cluster_name` attribute.
  TfRef<String> get clusterName =>
      TfRef.attribute<String>(this, 'cluster_name');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
