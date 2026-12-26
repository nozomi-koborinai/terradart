// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../docdb/aws_docdb_global_cluster.dart' show AwsDocdbGlobalCluster;
import '../docdb/aws_docdb_subnet_group.dart' show AwsDocdbSubnetGroup;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_docdb_cluster`.
const Set<String> _awsDocdbClusterSensitive = <String>{
  'master_password',
  'master_password_wo',
};

/// Docdb Cluster Enabled Cloudwatch Logs enum for `enabled_cloudwatch_logs_exports`.
extension type const DocdbClusterEnabledCloudwatchLogsExports._(TfArg<String> _)
    implements TfArg<String> {
  DocdbClusterEnabledCloudwatchLogsExports.variable(String name)
    : this._(TfArg.variable(name));
  DocdbClusterEnabledCloudwatchLogsExports.expression(String template)
    : this._(TfArg.expression(template));
  const DocdbClusterEnabledCloudwatchLogsExports.arg(TfArg<String> arg)
    : this._(arg);
  DocdbClusterEnabledCloudwatchLogsExports.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const audit = DocdbClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('audit'),
  );
  static const profiler = DocdbClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('profiler'),
  );

  static const List<DocdbClusterEnabledCloudwatchLogsExports> values = [
    audit,
    profiler,
  ];
}

/// Docdb Cluster enum for `engine`.
extension type const DocdbClusterEngine._(TfArg<String> _)
    implements TfArg<String> {
  DocdbClusterEngine.variable(String name) : this._(TfArg.variable(name));
  DocdbClusterEngine.expression(String template)
    : this._(TfArg.expression(template));
  const DocdbClusterEngine.arg(TfArg<String> arg) : this._(arg);

  static const docdb = DocdbClusterEngine._(TfArgLiteral('docdb'));

  static const List<DocdbClusterEngine> values = [docdb];
}

/// Docdb Cluster Network enum for `network_type`.
extension type const DocdbClusterNetworkType._(TfArg<String> _)
    implements TfArg<String> {
  DocdbClusterNetworkType.variable(String name) : this._(TfArg.variable(name));
  DocdbClusterNetworkType.expression(String template)
    : this._(TfArg.expression(template));
  const DocdbClusterNetworkType.arg(TfArg<String> arg) : this._(arg);

  static const dual = DocdbClusterNetworkType._(TfArgLiteral('DUAL'));
  static const ipv4 = DocdbClusterNetworkType._(TfArgLiteral('IPV4'));

  static const List<DocdbClusterNetworkType> values = [dual, ipv4];
}

/// Docdb Cluster Storage enum for `storage_type`.
extension type const DocdbClusterStorageType._(TfArg<String> _)
    implements TfArg<String> {
  DocdbClusterStorageType.variable(String name) : this._(TfArg.variable(name));
  DocdbClusterStorageType.expression(String template)
    : this._(TfArg.expression(template));
  const DocdbClusterStorageType.arg(TfArg<String> arg) : this._(arg);

  static const iopt1 = DocdbClusterStorageType._(TfArgLiteral('iopt1'));
  static const standard = DocdbClusterStorageType._(TfArgLiteral('standard'));

  static const List<DocdbClusterStorageType> values = [iopt1, standard];
}

/// At most one of `cluster_identifier`, `cluster_identifier_prefix` on `aws_docdb_cluster`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.clusterIdentifier(...)`.
sealed class DocdbClusterIdentifier {
  const DocdbClusterIdentifier();

  /// Sets `cluster_identifier`.
  const factory DocdbClusterIdentifier.clusterIdentifier(
    TfArg<String> clusterIdentifier,
  ) = DocdbClusterIdentifierChoice;

  /// Sets `cluster_identifier_prefix`.
  const factory DocdbClusterIdentifier.clusterIdentifierPrefix(
    TfArg<String> clusterIdentifierPrefix,
  ) = DocdbClusterIdentifierPrefix;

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

/// The [DocdbClusterIdentifier.clusterIdentifier] choice: sets `cluster_identifier`.
final class DocdbClusterIdentifierChoice extends DocdbClusterIdentifier {
  const DocdbClusterIdentifierChoice(this.clusterIdentifier);

  final TfArg<String> clusterIdentifier;

  @internal
  @override
  String get blockKey => 'cluster_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cluster_identifier': clusterIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'cluster_identifier': clusterIdentifier,
  };
}

/// The [DocdbClusterIdentifier.clusterIdentifierPrefix] choice: sets `cluster_identifier_prefix`.
final class DocdbClusterIdentifierPrefix extends DocdbClusterIdentifier {
  const DocdbClusterIdentifierPrefix(this.clusterIdentifierPrefix);

  final TfArg<String> clusterIdentifierPrefix;

  @internal
  @override
  String get blockKey => 'cluster_identifier_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cluster_identifier_prefix': clusterIdentifierPrefix.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'cluster_identifier_prefix': clusterIdentifierPrefix,
  };
}

/// At most one of `manage_master_user_password`, `master_password`, `master_password_wo` on `aws_docdb_cluster`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.manageMasterUserPassword(...)`.
sealed class DocdbClusterMasterPassword {
  const DocdbClusterMasterPassword();

  /// Sets `manage_master_user_password`.
  const factory DocdbClusterMasterPassword.manageMasterUserPassword(
    TfArg<bool> manageMasterUserPassword,
  ) = DocdbClusterMasterPasswordManageMasterUserPassword;

  /// Sets `master_password`.
  const factory DocdbClusterMasterPassword.masterPassword(
    Sensitive<String> masterPassword,
  ) = DocdbClusterMasterPasswordChoice;

  /// Sets `master_password_wo`.
  const factory DocdbClusterMasterPassword.masterPasswordWo(
    Sensitive<String> masterPasswordWo,
  ) = DocdbClusterMasterPasswordWo;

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

/// The [DocdbClusterMasterPassword.manageMasterUserPassword] choice: sets `manage_master_user_password`.
final class DocdbClusterMasterPasswordManageMasterUserPassword
    extends DocdbClusterMasterPassword {
  const DocdbClusterMasterPasswordManageMasterUserPassword(
    this.manageMasterUserPassword,
  );

  final TfArg<bool> manageMasterUserPassword;

  @internal
  @override
  String get blockKey => 'manage_master_user_password';

  @internal
  @override
  Map<String, Object?> encode() => {
    'manage_master_user_password': manageMasterUserPassword.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'manage_master_user_password': manageMasterUserPassword,
  };
}

/// The [DocdbClusterMasterPassword.masterPassword] choice: sets `master_password`.
final class DocdbClusterMasterPasswordChoice
    extends DocdbClusterMasterPassword {
  const DocdbClusterMasterPasswordChoice(this.masterPassword);

  final Sensitive<String> masterPassword;

  @internal
  @override
  String get blockKey => 'master_password';

  @internal
  @override
  Map<String, Object?> encode() => {
    'master_password': masterPassword.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'master_password': masterPassword};
}

/// The [DocdbClusterMasterPassword.masterPasswordWo] choice: sets `master_password_wo`.
final class DocdbClusterMasterPasswordWo extends DocdbClusterMasterPassword {
  const DocdbClusterMasterPasswordWo(this.masterPasswordWo);

  final Sensitive<String> masterPasswordWo;

  @internal
  @override
  String get blockKey => 'master_password_wo';

  @internal
  @override
  Map<String, Object?> encode() => {
    'master_password_wo': masterPasswordWo.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'master_password_wo': masterPasswordWo,
  };
}

/// At most one of `restore_to_point_in_time`, `snapshot_identifier` on `aws_docdb_cluster`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.restoreToPointInTime(...)`.
sealed class DocdbClusterRestoreSource {
  const DocdbClusterRestoreSource();

  /// Sets `restore_to_point_in_time`.
  const factory DocdbClusterRestoreSource.restoreToPointInTime(
    DocdbClusterRestoreToPointInTime restoreToPointInTime,
  ) = DocdbClusterRestoreSourceRestoreToPointInTime;

  /// Sets `snapshot_identifier`.
  const factory DocdbClusterRestoreSource.snapshotIdentifier(
    TfArg<String> snapshotIdentifier,
  ) = DocdbClusterRestoreSourceSnapshotIdentifier;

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

/// The [DocdbClusterRestoreSource.restoreToPointInTime] choice: sets `restore_to_point_in_time`.
final class DocdbClusterRestoreSourceRestoreToPointInTime
    extends DocdbClusterRestoreSource {
  const DocdbClusterRestoreSourceRestoreToPointInTime(
    this.restoreToPointInTime,
  );

  final DocdbClusterRestoreToPointInTime restoreToPointInTime;

  @internal
  @override
  String get blockKey => 'restore_to_point_in_time';

  @internal
  @override
  Map<String, Object?> encode() => {
    'restore_to_point_in_time': restoreToPointInTime.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'restore_to_point_in_time': TfArg.literal(restoreToPointInTime.encode()),
  };
}

/// The [DocdbClusterRestoreSource.snapshotIdentifier] choice: sets `snapshot_identifier`.
final class DocdbClusterRestoreSourceSnapshotIdentifier
    extends DocdbClusterRestoreSource {
  const DocdbClusterRestoreSourceSnapshotIdentifier(this.snapshotIdentifier);

  final TfArg<String> snapshotIdentifier;

  @internal
  @override
  String get blockKey => 'snapshot_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'snapshot_identifier': snapshotIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'snapshot_identifier': snapshotIdentifier,
  };
}

/// Typed helper for the `restore_to_point_in_time` block of
/// `aws_docdb_cluster` (derived from provider schema).
@immutable
final class DocdbClusterRestoreToPointInTime {
  const DocdbClusterRestoreToPointInTime({
    this.target,
    this.restoreType,
    required this.sourceClusterIdentifier,
  });

  final DocdbClusterTarget? target;

  final DocdbClusterRestoreType? restoreType;

  final RefTo<AwsDocdbCluster> sourceClusterIdentifier;

  @internal
  Map<String, Object?> encode() => {
    ...?target?.encode(),
    'restore_type': ?restoreType?.toTfJson(),
    'source_cluster_identifier': sourceClusterIdentifier
        .encodeAs('cluster_identifier')
        .toTfJson(),
  };
}

/// At most one of `restore_to_time`, `use_latest_restorable_time` on the `restore_to_point_in_time` block of `aws_docdb_cluster`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.restoreToTime(...)`.
sealed class DocdbClusterTarget {
  const DocdbClusterTarget();

  /// Sets `restore_to_time`.
  const factory DocdbClusterTarget.restoreToTime(TfArg<String> restoreToTime) =
      DocdbClusterTargetRestoreToTime;

  /// Sets `use_latest_restorable_time`.
  const factory DocdbClusterTarget.useLatestRestorableTime(
    TfArg<bool> useLatestRestorableTime,
  ) = DocdbClusterTargetUseLatestRestorableTime;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DocdbClusterTarget.restoreToTime] choice: sets `restore_to_time`.
final class DocdbClusterTargetRestoreToTime extends DocdbClusterTarget {
  const DocdbClusterTargetRestoreToTime(this.restoreToTime);

  final TfArg<String> restoreToTime;

  @internal
  @override
  String get blockKey => 'restore_to_time';

  @internal
  @override
  Map<String, Object?> encode() => {
    'restore_to_time': restoreToTime.toTfJson(),
  };
}

/// The [DocdbClusterTarget.useLatestRestorableTime] choice: sets `use_latest_restorable_time`.
final class DocdbClusterTargetUseLatestRestorableTime
    extends DocdbClusterTarget {
  const DocdbClusterTargetUseLatestRestorableTime(this.useLatestRestorableTime);

  final TfArg<bool> useLatestRestorableTime;

  @internal
  @override
  String get blockKey => 'use_latest_restorable_time';

  @internal
  @override
  Map<String, Object?> encode() => {
    'use_latest_restorable_time': useLatestRestorableTime.toTfJson(),
  };
}

/// `restore_type` — derived from the provider schema description.
extension type const DocdbClusterRestoreType._(TfArg<String> _)
    implements TfArg<String> {
  DocdbClusterRestoreType.variable(String name) : this._(TfArg.variable(name));
  DocdbClusterRestoreType.expression(String template)
    : this._(TfArg.expression(template));
  const DocdbClusterRestoreType.arg(TfArg<String> arg) : this._(arg);

  static const copyOnWrite = DocdbClusterRestoreType._(
    TfArgLiteral('copy-on-write'),
  );
  static const fullCopy = DocdbClusterRestoreType._(TfArgLiteral('full-copy'));

  static const List<DocdbClusterRestoreType> values = [copyOnWrite, fullCopy];
}

/// Typed helper for the `serverless_v2_scaling_configuration` block of
/// `aws_docdb_cluster` (derived from provider schema).
@immutable
final class DocdbClusterServerlessV2ScalingConfiguration {
  const DocdbClusterServerlessV2ScalingConfiguration({
    required this.maxCapacity,
    required this.minCapacity,
  });

  final TfArg<num> maxCapacity;

  final TfArg<num> minCapacity;

  @internal
  Map<String, Object?> encode() => {
    'max_capacity': maxCapacity.toTfJson(),
    'min_capacity': minCapacity.toTfJson(),
  };
}

/// Factory wrapper for `aws_docdb_cluster`.
final class AwsDocdbCluster extends Resource {
  AwsDocdbCluster(
    super.localName, {
    TfArg<bool>? allowMajorVersionUpgrade,
    TfArg<bool>? applyImmediately,
    TfArg<List<String>>? availabilityZones,
    TfArg<num>? backupRetentionPeriod,
    DocdbClusterIdentifier? clusterIdentifier,
    TfArg<List<String>>? clusterMembers,
    TfArg<String>? dbClusterParameterGroupName,
    RefTo<AwsDocdbSubnetGroup>? dbSubnetGroupName,
    TfArg<bool>? deletionProtection,
    List<DocdbClusterEnabledCloudwatchLogsExports>?
    enabledCloudwatchLogsExports,
    DocdbClusterEngine? engine,
    TfArg<String>? engineVersion,
    TfArg<String>? finalSnapshotIdentifier,
    RefTo<AwsDocdbGlobalCluster>? globalClusterIdentifier,
    RefTo<AwsKmsKey>? kmsKeyId,
    DocdbClusterMasterPassword? masterPassword,
    TfArg<num>? masterPasswordWoVersion,
    TfArg<String>? masterUsername,
    DocdbClusterNetworkType? networkType,
    TfArg<num>? port,
    TfArg<String>? preferredBackupWindow,
    TfArg<String>? preferredMaintenanceWindow,
    TfArg<String>? region,
    TfArg<bool>? skipFinalSnapshot,
    DocdbClusterRestoreSource? restoreSource,
    TfArg<bool>? storageEncrypted,
    DocdbClusterStorageType? storageType,
    TfArg<Map<String, String>>? tags,
    List<RefTo<AwsSecurityGroup>>? vpcSecurityGroupIds,
    DocdbClusterServerlessV2ScalingConfiguration?
    serverlessV2ScalingConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allow_major_version_upgrade': ?allowMajorVersionUpgrade,
           'apply_immediately': ?applyImmediately,
           'availability_zones': ?availabilityZones,
           'backup_retention_period': ?backupRetentionPeriod,
           ...?clusterIdentifier?.argMap,
           'cluster_members': ?clusterMembers,
           'db_cluster_parameter_group_name': ?dbClusterParameterGroupName,
           'db_subnet_group_name': ?dbSubnetGroupName?.encodeAs('name'),
           'deletion_protection': ?deletionProtection,
           'enabled_cloudwatch_logs_exports': ?enabledCloudwatchLogsExports
               ?.encode(),
           'engine': ?engine,
           'engine_version': ?engineVersion,
           'final_snapshot_identifier': ?finalSnapshotIdentifier,
           'global_cluster_identifier': ?globalClusterIdentifier?.encodeAs(
             'id',
           ),
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           ...?masterPassword?.argMap,
           'master_password_wo_version': ?masterPasswordWoVersion,
           'master_username': ?masterUsername,
           'network_type': ?networkType,
           'port': ?port,
           'preferred_backup_window': ?preferredBackupWindow,
           'preferred_maintenance_window': ?preferredMaintenanceWindow,
           'region': ?region,
           'skip_final_snapshot': ?skipFinalSnapshot,
           ...?restoreSource?.argMap,
           'storage_encrypted': ?storageEncrypted,
           'storage_type': ?storageType,
           'tags': ?tags,
           'vpc_security_group_ids': ?vpcSecurityGroupIds?.encodeAs('id'),
           if (serverlessV2ScalingConfiguration != null)
             'serverless_v2_scaling_configuration': TfArg.literal(
               serverlessV2ScalingConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_docdb_cluster';

  @override
  Set<String> get sensitiveFields => _awsDocdbClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDocdbCluster>`.
  RefTo<AwsDocdbCluster> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `cluster_resource_id` attribute.
  TfRef<String> get clusterResourceId =>
      TfRef.attribute<String>(this, 'cluster_resource_id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `hosted_zone_id` attribute.
  TfRef<String> get hostedZoneId =>
      TfRef.attribute<String>(this, 'hosted_zone_id');

  /// Reference to `master_user_secret` attribute.
  TfRef<List<Map<String, Object?>>> get masterUserSecret =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'master_user_secret');

  /// Reference to `reader_endpoint` attribute.
  TfRef<String> get readerEndpoint =>
      TfRef.attribute<String>(this, 'reader_endpoint');

  /// Reference to `allow_major_version_upgrade` attribute.
  TfRef<bool> get allowMajorVersionUpgrade =>
      TfRef.attribute<bool>(this, 'allow_major_version_upgrade');

  /// Reference to `apply_immediately` attribute.
  TfRef<bool> get applyImmediately =>
      TfRef.attribute<bool>(this, 'apply_immediately');

  /// Reference to `availability_zones` attribute.
  TfRef<List<String>> get availabilityZones =>
      TfRef.attribute<List<String>>(this, 'availability_zones');

  /// Reference to `backup_retention_period` attribute.
  TfRef<num> get backupRetentionPeriod =>
      TfRef.attribute<num>(this, 'backup_retention_period');

  /// Reference to `cluster_identifier` attribute.
  TfRef<String> get clusterIdentifier =>
      TfRef.attribute<String>(this, 'cluster_identifier');

  /// Reference to `cluster_identifier_prefix` attribute.
  TfRef<String> get clusterIdentifierPrefix =>
      TfRef.attribute<String>(this, 'cluster_identifier_prefix');

  /// Reference to `cluster_members` attribute.
  TfRef<List<String>> get clusterMembers =>
      TfRef.attribute<List<String>>(this, 'cluster_members');

  /// Reference to `db_cluster_parameter_group_name` attribute.
  TfRef<String> get dbClusterParameterGroupName =>
      TfRef.attribute<String>(this, 'db_cluster_parameter_group_name');

  /// Reference to `db_subnet_group_name` attribute.
  TfRef<String> get dbSubnetGroupName =>
      TfRef.attribute<String>(this, 'db_subnet_group_name');

  /// Reference to `deletion_protection` attribute.
  TfRef<bool> get deletionProtection =>
      TfRef.attribute<bool>(this, 'deletion_protection');

  /// Reference to `enabled_cloudwatch_logs_exports` attribute.
  TfRef<List<String>> get enabledCloudwatchLogsExports =>
      TfRef.attribute<List<String>>(this, 'enabled_cloudwatch_logs_exports');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `final_snapshot_identifier` attribute.
  TfRef<String> get finalSnapshotIdentifier =>
      TfRef.attribute<String>(this, 'final_snapshot_identifier');

  /// Reference to `global_cluster_identifier` attribute.
  TfRef<String> get globalClusterIdentifier =>
      TfRef.attribute<String>(this, 'global_cluster_identifier');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `manage_master_user_password` attribute.
  TfRef<bool> get manageMasterUserPassword =>
      TfRef.attribute<bool>(this, 'manage_master_user_password');

  /// Reference to `master_password` attribute.
  TfRef<String> get masterPassword =>
      TfRef.attribute<String>(this, 'master_password');

  /// Reference to `master_password_wo_version` attribute.
  TfRef<num> get masterPasswordWoVersion =>
      TfRef.attribute<num>(this, 'master_password_wo_version');

  /// Reference to `master_username` attribute.
  TfRef<String> get masterUsername =>
      TfRef.attribute<String>(this, 'master_username');

  /// Reference to `network_type` attribute.
  TfRef<String> get networkType =>
      TfRef.attribute<String>(this, 'network_type');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `preferred_backup_window` attribute.
  TfRef<String> get preferredBackupWindow =>
      TfRef.attribute<String>(this, 'preferred_backup_window');

  /// Reference to `preferred_maintenance_window` attribute.
  TfRef<String> get preferredMaintenanceWindow =>
      TfRef.attribute<String>(this, 'preferred_maintenance_window');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `skip_final_snapshot` attribute.
  TfRef<bool> get skipFinalSnapshot =>
      TfRef.attribute<bool>(this, 'skip_final_snapshot');

  /// Reference to `snapshot_identifier` attribute.
  TfRef<String> get snapshotIdentifier =>
      TfRef.attribute<String>(this, 'snapshot_identifier');

  /// Reference to `storage_encrypted` attribute.
  TfRef<bool> get storageEncrypted =>
      TfRef.attribute<bool>(this, 'storage_encrypted');

  /// Reference to `storage_type` attribute.
  TfRef<String> get storageType =>
      TfRef.attribute<String>(this, 'storage_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vpc_security_group_ids` attribute.
  TfRef<List<String>> get vpcSecurityGroupIds =>
      TfRef.attribute<List<String>>(this, 'vpc_security_group_ids');
}
