// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../db/aws_db_cluster_snapshot.dart' show AwsDbClusterSnapshot;
import '../db/aws_db_parameter_group.dart' show AwsDbParameterGroup;
import '../db/aws_db_subnet_group.dart' show AwsDbSubnetGroup;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../rds/aws_rds_certificate.dart' show AwsRdsCertificate;
import '../rds/aws_rds_cluster_parameter_group.dart'
    show AwsRdsClusterParameterGroup;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_rds_cluster`.
const Set<String> _awsRdsClusterSensitive = <String>{
  'master_password',
  'master_password_wo',
};

/// Rds Cluster Scalability enum for `cluster_scalability_type`.
extension type const RdsClusterScalabilityType._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterScalabilityType.variable(String name)
    : this._(TfArg.variable(name));
  RdsClusterScalabilityType.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterScalabilityType.arg(TfArg<String> arg) : this._(arg);

  static const standard = RdsClusterScalabilityType._(TfArgLiteral('standard'));
  static const limitless = RdsClusterScalabilityType._(
    TfArgLiteral('limitless'),
  );

  static const List<RdsClusterScalabilityType> values = [standard, limitless];
}

/// Rds Cluster Database Insights enum for `database_insights_mode`.
extension type const RdsClusterDatabaseInsightsMode._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterDatabaseInsightsMode.variable(String name)
    : this._(TfArg.variable(name));
  RdsClusterDatabaseInsightsMode.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterDatabaseInsightsMode.arg(TfArg<String> arg) : this._(arg);

  static const standard = RdsClusterDatabaseInsightsMode._(
    TfArgLiteral('standard'),
  );
  static const advanced = RdsClusterDatabaseInsightsMode._(
    TfArgLiteral('advanced'),
  );

  static const List<RdsClusterDatabaseInsightsMode> values = [
    standard,
    advanced,
  ];
}

/// Rds Cluster Enabled Cloudwatch Logs enum for `enabled_cloudwatch_logs_exports`.
extension type const RdsClusterEnabledCloudwatchLogsExports._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterEnabledCloudwatchLogsExports.variable(String name)
    : this._(TfArg.variable(name));
  RdsClusterEnabledCloudwatchLogsExports.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterEnabledCloudwatchLogsExports.arg(TfArg<String> arg)
    : this._(arg);
  RdsClusterEnabledCloudwatchLogsExports.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const audit = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('audit'),
  );
  static const error = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('error'),
  );
  static const general = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('general'),
  );
  static const iamDbAuthError = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('iam-db-auth-error'),
  );
  static const instance = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('instance'),
  );
  static const postgresql = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('postgresql'),
  );
  static const slowquery = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('slowquery'),
  );
  static const upgrade = RdsClusterEnabledCloudwatchLogsExports._(
    TfArgLiteral('upgrade'),
  );

  static const List<RdsClusterEnabledCloudwatchLogsExports> values = [
    audit,
    error,
    general,
    iamDbAuthError,
    instance,
    postgresql,
    slowquery,
    upgrade,
  ];
}

/// Rds Cluster Engine Lifecycle enum for `engine_lifecycle_support`.
extension type const RdsClusterEngineLifecycleSupport._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterEngineLifecycleSupport.variable(String name)
    : this._(TfArg.variable(name));
  RdsClusterEngineLifecycleSupport.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterEngineLifecycleSupport.arg(TfArg<String> arg) : this._(arg);

  static const openSourceRdsExtendedSupport =
      RdsClusterEngineLifecycleSupport._(
        TfArgLiteral('open-source-rds-extended-support'),
      );
  static const openSourceRdsExtendedSupportDisabled =
      RdsClusterEngineLifecycleSupport._(
        TfArgLiteral('open-source-rds-extended-support-disabled'),
      );

  static const List<RdsClusterEngineLifecycleSupport> values = [
    openSourceRdsExtendedSupport,
    openSourceRdsExtendedSupportDisabled,
  ];
}

/// Rds Cluster Engine enum for `engine_mode`.
extension type const RdsClusterEngineMode._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterEngineMode.variable(String name) : this._(TfArg.variable(name));
  RdsClusterEngineMode.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterEngineMode.arg(TfArg<String> arg) : this._(arg);

  static const global = RdsClusterEngineMode._(TfArgLiteral('global'));
  static const multimaster = RdsClusterEngineMode._(
    TfArgLiteral('multimaster'),
  );
  static const parallelquery = RdsClusterEngineMode._(
    TfArgLiteral('parallelquery'),
  );
  static const provisioned = RdsClusterEngineMode._(
    TfArgLiteral('provisioned'),
  );
  static const serverless = RdsClusterEngineMode._(TfArgLiteral('serverless'));
  static const empty = RdsClusterEngineMode._(TfArgLiteral(''));

  static const List<RdsClusterEngineMode> values = [
    global,
    multimaster,
    parallelquery,
    provisioned,
    serverless,
    empty,
  ];
}

/// Rds Cluster Network enum for `network_type`.
extension type const RdsClusterNetworkType._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterNetworkType.variable(String name) : this._(TfArg.variable(name));
  RdsClusterNetworkType.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterNetworkType.arg(TfArg<String> arg) : this._(arg);

  static const dual = RdsClusterNetworkType._(TfArgLiteral('DUAL'));
  static const ipv4 = RdsClusterNetworkType._(TfArgLiteral('IPV4'));

  static const List<RdsClusterNetworkType> values = [dual, ipv4];
}

/// At most one of `cluster_identifier`, `cluster_identifier_prefix` on `aws_rds_cluster`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.clusterIdentifier(...)`.
sealed class RdsClusterIdentifier {
  const RdsClusterIdentifier();

  /// Sets `cluster_identifier`.
  const factory RdsClusterIdentifier.clusterIdentifier(
    TfArg<String> clusterIdentifier,
  ) = RdsClusterIdentifierChoice;

  /// Sets `cluster_identifier_prefix`.
  const factory RdsClusterIdentifier.clusterIdentifierPrefix(
    TfArg<String> clusterIdentifierPrefix,
  ) = RdsClusterIdentifierPrefix;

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

/// The [RdsClusterIdentifier.clusterIdentifier] choice: sets `cluster_identifier`.
final class RdsClusterIdentifierChoice extends RdsClusterIdentifier {
  const RdsClusterIdentifierChoice(this.clusterIdentifier);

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

/// The [RdsClusterIdentifier.clusterIdentifierPrefix] choice: sets `cluster_identifier_prefix`.
final class RdsClusterIdentifierPrefix extends RdsClusterIdentifier {
  const RdsClusterIdentifierPrefix(this.clusterIdentifierPrefix);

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

/// At most one of `manage_master_user_password`, `master_password`, `master_password_wo` on `aws_rds_cluster`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.manageMasterUserPassword(...)`.
sealed class RdsClusterMasterPassword {
  const RdsClusterMasterPassword();

  /// Sets `manage_master_user_password`.
  const factory RdsClusterMasterPassword.manageMasterUserPassword(
    TfArg<bool> manageMasterUserPassword,
  ) = RdsClusterMasterPasswordManageMasterUserPassword;

  /// Sets `master_password`.
  const factory RdsClusterMasterPassword.masterPassword(
    Sensitive<String> masterPassword,
  ) = RdsClusterMasterPasswordChoice;

  /// Sets `master_password_wo`.
  const factory RdsClusterMasterPassword.masterPasswordWo(
    Sensitive<String> masterPasswordWo,
  ) = RdsClusterMasterPasswordWo;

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

/// The [RdsClusterMasterPassword.manageMasterUserPassword] choice: sets `manage_master_user_password`.
final class RdsClusterMasterPasswordManageMasterUserPassword
    extends RdsClusterMasterPassword {
  const RdsClusterMasterPasswordManageMasterUserPassword(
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

/// The [RdsClusterMasterPassword.masterPassword] choice: sets `master_password`.
final class RdsClusterMasterPasswordChoice extends RdsClusterMasterPassword {
  const RdsClusterMasterPasswordChoice(this.masterPassword);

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

/// The [RdsClusterMasterPassword.masterPasswordWo] choice: sets `master_password_wo`.
final class RdsClusterMasterPasswordWo extends RdsClusterMasterPassword {
  const RdsClusterMasterPasswordWo(this.masterPasswordWo);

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

/// Typed helper for the `restore_to_point_in_time` block of
/// `aws_rds_cluster` (derived from provider schema).
@immutable
final class RdsClusterRestoreToPointInTime {
  const RdsClusterRestoreToPointInTime({
    required this.target,
    this.restoreType,
    required this.sourceCluster,
  });

  final RdsClusterTarget target;

  final RdsClusterRestoreType? restoreType;

  final RdsClusterSourceCluster sourceCluster;

  @internal
  Map<String, Object?> encode() => {
    ...target.encode(),
    'restore_type': ?restoreType?.toTfJson(),
    ...sourceCluster.encode(),
  };
}

/// Exactly one of `restore_to_time`, `use_latest_restorable_time` on the `restore_to_point_in_time` block of `aws_rds_cluster`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.restoreToTime(...)`.
sealed class RdsClusterTarget {
  const RdsClusterTarget();

  /// Sets `restore_to_time`.
  const factory RdsClusterTarget.restoreToTime(TfArg<String> restoreToTime) =
      RdsClusterTargetRestoreToTime;

  /// Sets `use_latest_restorable_time`.
  const factory RdsClusterTarget.useLatestRestorableTime(
    TfArg<bool> useLatestRestorableTime,
  ) = RdsClusterTargetUseLatestRestorableTime;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [RdsClusterTarget.restoreToTime] choice: sets `restore_to_time`.
final class RdsClusterTargetRestoreToTime extends RdsClusterTarget {
  const RdsClusterTargetRestoreToTime(this.restoreToTime);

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

/// The [RdsClusterTarget.useLatestRestorableTime] choice: sets `use_latest_restorable_time`.
final class RdsClusterTargetUseLatestRestorableTime extends RdsClusterTarget {
  const RdsClusterTargetUseLatestRestorableTime(this.useLatestRestorableTime);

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

/// Exactly one of `source_cluster_identifier`, `source_cluster_resource_id` on the `restore_to_point_in_time` block of `aws_rds_cluster`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.sourceClusterIdentifier(...)`.
sealed class RdsClusterSourceCluster {
  const RdsClusterSourceCluster();

  /// Sets `source_cluster_identifier`.
  const factory RdsClusterSourceCluster.sourceClusterIdentifier(
    RefTo<AwsRdsCluster> sourceClusterIdentifier,
  ) = RdsClusterSourceClusterIdentifier;

  /// Sets `source_cluster_resource_id`.
  const factory RdsClusterSourceCluster.sourceClusterResourceId(
    RefTo<AwsRdsCluster> sourceClusterResourceId,
  ) = RdsClusterSourceClusterResourceId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [RdsClusterSourceCluster.sourceClusterIdentifier] choice: sets `source_cluster_identifier`.
final class RdsClusterSourceClusterIdentifier extends RdsClusterSourceCluster {
  const RdsClusterSourceClusterIdentifier(this.sourceClusterIdentifier);

  final RefTo<AwsRdsCluster> sourceClusterIdentifier;

  @internal
  @override
  String get blockKey => 'source_cluster_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_cluster_identifier': sourceClusterIdentifier
        .encodeAs('cluster_identifier')
        .toTfJson(),
  };
}

/// The [RdsClusterSourceCluster.sourceClusterResourceId] choice: sets `source_cluster_resource_id`.
final class RdsClusterSourceClusterResourceId extends RdsClusterSourceCluster {
  const RdsClusterSourceClusterResourceId(this.sourceClusterResourceId);

  final RefTo<AwsRdsCluster> sourceClusterResourceId;

  @internal
  @override
  String get blockKey => 'source_cluster_resource_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_cluster_resource_id': sourceClusterResourceId
        .encodeAs('cluster_resource_id')
        .toTfJson(),
  };
}

/// `restore_type` — derived from the provider schema description.
extension type const RdsClusterRestoreType._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterRestoreType.variable(String name) : this._(TfArg.variable(name));
  RdsClusterRestoreType.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterRestoreType.arg(TfArg<String> arg) : this._(arg);

  static const copyOnWrite = RdsClusterRestoreType._(
    TfArgLiteral('copy-on-write'),
  );
  static const fullCopy = RdsClusterRestoreType._(TfArgLiteral('full-copy'));

  static const List<RdsClusterRestoreType> values = [copyOnWrite, fullCopy];
}

/// Typed helper for the `s3_import` block of
/// `aws_rds_cluster` (derived from provider schema).
@immutable
final class RdsClusterS3Import {
  const RdsClusterS3Import({
    required this.bucketName,
    this.bucketPrefix,
    required this.ingestionRole,
    required this.sourceEngine,
    required this.sourceEngineVersion,
  });

  final RefTo<AwsS3Bucket> bucketName;

  final TfArg<String>? bucketPrefix;

  final TfArg<String> ingestionRole;

  final TfArg<String> sourceEngine;

  final TfArg<String> sourceEngineVersion;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': bucketName.encodeAs('id').toTfJson(),
    'bucket_prefix': ?bucketPrefix?.toTfJson(),
    'ingestion_role': ingestionRole.toTfJson(),
    'source_engine': sourceEngine.toTfJson(),
    'source_engine_version': sourceEngineVersion.toTfJson(),
  };
}

/// Typed helper for the `scaling_configuration` block of
/// `aws_rds_cluster` (derived from provider schema).
@immutable
final class RdsClusterScalingConfiguration {
  const RdsClusterScalingConfiguration({
    this.autoPause,
    this.maxCapacity,
    this.minCapacity,
    this.secondsBeforeTimeout,
    this.secondsUntilAutoPause,
    this.timeoutAction,
  });

  final TfArg<bool>? autoPause;

  final TfArg<num>? maxCapacity;

  final TfArg<num>? minCapacity;

  final TfArg<num>? secondsBeforeTimeout;

  final TfArg<num>? secondsUntilAutoPause;

  final RdsClusterTimeoutAction? timeoutAction;

  @internal
  Map<String, Object?> encode() => {
    'auto_pause': ?autoPause?.toTfJson(),
    'max_capacity': ?maxCapacity?.toTfJson(),
    'min_capacity': ?minCapacity?.toTfJson(),
    'seconds_before_timeout': ?secondsBeforeTimeout?.toTfJson(),
    'seconds_until_auto_pause': ?secondsUntilAutoPause?.toTfJson(),
    'timeout_action': ?timeoutAction?.toTfJson(),
  };
}

/// `timeout_action` — derived from the provider schema description.
extension type const RdsClusterTimeoutAction._(TfArg<String> _)
    implements TfArg<String> {
  RdsClusterTimeoutAction.variable(String name) : this._(TfArg.variable(name));
  RdsClusterTimeoutAction.expression(String template)
    : this._(TfArg.expression(template));
  const RdsClusterTimeoutAction.arg(TfArg<String> arg) : this._(arg);

  static const forceapplycapacitychange = RdsClusterTimeoutAction._(
    TfArgLiteral('ForceApplyCapacityChange'),
  );
  static const rollbackcapacitychange = RdsClusterTimeoutAction._(
    TfArgLiteral('RollbackCapacityChange'),
  );

  static const List<RdsClusterTimeoutAction> values = [
    forceapplycapacitychange,
    rollbackcapacitychange,
  ];
}

/// Typed helper for the `serverlessv2_scaling_configuration` block of
/// `aws_rds_cluster` (derived from provider schema).
@immutable
final class RdsClusterServerlessv2ScalingConfiguration {
  const RdsClusterServerlessv2ScalingConfiguration({
    required this.maxCapacity,
    required this.minCapacity,
    this.secondsUntilAutoPause,
  });

  final TfArg<num> maxCapacity;

  final TfArg<num> minCapacity;

  final TfArg<num>? secondsUntilAutoPause;

  @internal
  Map<String, Object?> encode() => {
    'max_capacity': maxCapacity.toTfJson(),
    'min_capacity': minCapacity.toTfJson(),
    'seconds_until_auto_pause': ?secondsUntilAutoPause?.toTfJson(),
  };
}

/// Factory wrapper for `aws_rds_cluster`.
final class AwsRdsCluster extends Resource {
  AwsRdsCluster(
    super.localName, {
    TfArg<num>? allocatedStorage,
    TfArg<bool>? allowMajorVersionUpgrade,
    TfArg<bool>? applyImmediately,
    TfArg<bool>? autoMinorVersionUpgrade,
    TfArg<List<String>>? availabilityZones,
    TfArg<num>? backtrackWindow,
    TfArg<num>? backupRetentionPeriod,
    RefTo<AwsRdsCertificate>? caCertificateIdentifier,
    RdsClusterIdentifier? clusterIdentifier,
    TfArg<List<String>>? clusterMembers,
    RdsClusterScalabilityType? clusterScalabilityType,
    TfArg<bool>? copyTagsToSnapshot,
    RdsClusterDatabaseInsightsMode? databaseInsightsMode,
    TfArg<String>? databaseName,
    TfArg<String>? dbClusterInstanceClass,
    RefTo<AwsRdsClusterParameterGroup>? dbClusterParameterGroupName,
    RefTo<AwsDbParameterGroup>? dbInstanceParameterGroupName,
    RefTo<AwsDbSubnetGroup>? dbSubnetGroupName,
    TfArg<String>? dbSystemId,
    TfArg<bool>? deleteAutomatedBackups,
    TfArg<bool>? deletionProtection,
    TfArg<String>? domain,
    RefTo<AwsIamRole>? domainIamRoleName,
    TfArg<bool>? enableGlobalWriteForwarding,
    TfArg<bool>? enableHttpEndpoint,
    TfArg<bool>? enableLocalWriteForwarding,
    List<RdsClusterEnabledCloudwatchLogsExports>? enabledCloudwatchLogsExports,
    required TfArg<String> engine,
    RdsClusterEngineLifecycleSupport? engineLifecycleSupport,
    RdsClusterEngineMode? engineMode,
    TfArg<String>? engineVersion,
    TfArg<String>? finalSnapshotIdentifier,
    TfArg<String>? globalClusterIdentifier,
    TfArg<bool>? iamDatabaseAuthenticationEnabled,
    List<RefTo<AwsIamRole>>? iamRoles,
    TfArg<num>? iops,
    RefTo<AwsKmsKey>? kmsKeyId,
    RdsClusterMasterPassword? masterPassword,
    TfArg<num>? masterPasswordWoVersion,
    TfArg<String>? masterUserSecretKmsKeyId,
    TfArg<String>? masterUsername,
    TfArg<num>? monitoringInterval,
    RefTo<AwsIamRole>? monitoringRoleArn,
    RdsClusterNetworkType? networkType,
    TfArg<bool>? performanceInsightsEnabled,
    RefTo<AwsKmsKey>? performanceInsightsKmsKeyId,
    TfArg<num>? performanceInsightsRetentionPeriod,
    TfArg<num>? port,
    TfArg<String>? preferredBackupWindow,
    TfArg<String>? preferredMaintenanceWindow,
    TfArg<bool>? publiclyAccessible,
    TfArg<String>? region,
    TfArg<String>? replicationSourceIdentifier,
    TfArg<bool>? skipFinalSnapshot,
    RefTo<AwsDbClusterSnapshot>? snapshotIdentifier,
    TfArg<String>? sourceRegion,
    TfArg<bool>? storageEncrypted,
    TfArg<String>? storageType,
    TfArg<Map<String, String>>? tags,
    List<RefTo<AwsSecurityGroup>>? vpcSecurityGroupIds,
    TfArg<List<String>>? warningEventCategories,
    RdsClusterRestoreToPointInTime? restoreToPointInTime,
    RdsClusterS3Import? s3Import,
    RdsClusterScalingConfiguration? scalingConfiguration,
    RdsClusterServerlessv2ScalingConfiguration?
    serverlessv2ScalingConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allocated_storage': ?allocatedStorage,
           'allow_major_version_upgrade': ?allowMajorVersionUpgrade,
           'apply_immediately': ?applyImmediately,
           'auto_minor_version_upgrade': ?autoMinorVersionUpgrade,
           'availability_zones': ?availabilityZones,
           'backtrack_window': ?backtrackWindow,
           'backup_retention_period': ?backupRetentionPeriod,
           'ca_certificate_identifier': ?caCertificateIdentifier?.encodeAs(
             'id',
           ),
           ...?clusterIdentifier?.argMap,
           'cluster_members': ?clusterMembers,
           'cluster_scalability_type': ?clusterScalabilityType,
           'copy_tags_to_snapshot': ?copyTagsToSnapshot,
           'database_insights_mode': ?databaseInsightsMode,
           'database_name': ?databaseName,
           'db_cluster_instance_class': ?dbClusterInstanceClass,
           'db_cluster_parameter_group_name': ?dbClusterParameterGroupName
               ?.encodeAs('name'),
           'db_instance_parameter_group_name': ?dbInstanceParameterGroupName
               ?.encodeAs('name'),
           'db_subnet_group_name': ?dbSubnetGroupName?.encodeAs('name'),
           'db_system_id': ?dbSystemId,
           'delete_automated_backups': ?deleteAutomatedBackups,
           'deletion_protection': ?deletionProtection,
           'domain': ?domain,
           'domain_iam_role_name': ?domainIamRoleName?.encodeAs('name'),
           'enable_global_write_forwarding': ?enableGlobalWriteForwarding,
           'enable_http_endpoint': ?enableHttpEndpoint,
           'enable_local_write_forwarding': ?enableLocalWriteForwarding,
           'enabled_cloudwatch_logs_exports': ?enabledCloudwatchLogsExports
               ?.encode(),
           'engine': engine,
           'engine_lifecycle_support': ?engineLifecycleSupport,
           'engine_mode': ?engineMode,
           'engine_version': ?engineVersion,
           'final_snapshot_identifier': ?finalSnapshotIdentifier,
           'global_cluster_identifier': ?globalClusterIdentifier,
           'iam_database_authentication_enabled':
               ?iamDatabaseAuthenticationEnabled,
           'iam_roles': ?iamRoles?.encodeAs('arn'),
           'iops': ?iops,
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           ...?masterPassword?.argMap,
           'master_password_wo_version': ?masterPasswordWoVersion,
           'master_user_secret_kms_key_id': ?masterUserSecretKmsKeyId,
           'master_username': ?masterUsername,
           'monitoring_interval': ?monitoringInterval,
           'monitoring_role_arn': ?monitoringRoleArn?.encodeAs('arn'),
           'network_type': ?networkType,
           'performance_insights_enabled': ?performanceInsightsEnabled,
           'performance_insights_kms_key_id': ?performanceInsightsKmsKeyId
               ?.encodeAs('arn'),
           'performance_insights_retention_period':
               ?performanceInsightsRetentionPeriod,
           'port': ?port,
           'preferred_backup_window': ?preferredBackupWindow,
           'preferred_maintenance_window': ?preferredMaintenanceWindow,
           'publicly_accessible': ?publiclyAccessible,
           'region': ?region,
           'replication_source_identifier': ?replicationSourceIdentifier,
           'skip_final_snapshot': ?skipFinalSnapshot,
           'snapshot_identifier': ?snapshotIdentifier?.encodeAs('id'),
           'source_region': ?sourceRegion,
           'storage_encrypted': ?storageEncrypted,
           'storage_type': ?storageType,
           'tags': ?tags,
           'vpc_security_group_ids': ?vpcSecurityGroupIds?.encodeAs('id'),
           'warning_event_categories': ?warningEventCategories,
           if (restoreToPointInTime != null)
             'restore_to_point_in_time': TfArg.literal(
               restoreToPointInTime.encode(),
             ),
           if (s3Import != null) 's3_import': TfArg.literal(s3Import.encode()),
           if (scalingConfiguration != null)
             'scaling_configuration': TfArg.literal(
               scalingConfiguration.encode(),
             ),
           if (serverlessv2ScalingConfiguration != null)
             'serverlessv2_scaling_configuration': TfArg.literal(
               serverlessv2ScalingConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_rds_cluster';

  @override
  Set<String> get sensitiveFields => _awsRdsClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRdsCluster>`.
  RefTo<AwsRdsCluster> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `ca_certificate_valid_till` attribute.
  TfRef<String> get caCertificateValidTill =>
      TfRef.attribute<String>(this, 'ca_certificate_valid_till');

  /// Reference to `cluster_resource_id` attribute.
  TfRef<String> get clusterResourceId =>
      TfRef.attribute<String>(this, 'cluster_resource_id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `engine_version_actual` attribute.
  TfRef<String> get engineVersionActual =>
      TfRef.attribute<String>(this, 'engine_version_actual');

  /// Reference to `hosted_zone_id` attribute.
  TfRef<String> get hostedZoneId =>
      TfRef.attribute<String>(this, 'hosted_zone_id');

  /// Reference to `master_user_secret` attribute.
  TfRef<List<Map<String, Object?>>> get masterUserSecret =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'master_user_secret');

  /// Reference to `reader_endpoint` attribute.
  TfRef<String> get readerEndpoint =>
      TfRef.attribute<String>(this, 'reader_endpoint');

  /// Reference to `upgrade_rollout_order` attribute.
  TfRef<String> get upgradeRolloutOrder =>
      TfRef.attribute<String>(this, 'upgrade_rollout_order');

  /// Reference to `allocated_storage` attribute.
  TfRef<num> get allocatedStorage =>
      TfRef.attribute<num>(this, 'allocated_storage');

  /// Reference to `allow_major_version_upgrade` attribute.
  TfRef<bool> get allowMajorVersionUpgrade =>
      TfRef.attribute<bool>(this, 'allow_major_version_upgrade');

  /// Reference to `apply_immediately` attribute.
  TfRef<bool> get applyImmediately =>
      TfRef.attribute<bool>(this, 'apply_immediately');

  /// Reference to `auto_minor_version_upgrade` attribute.
  TfRef<bool> get autoMinorVersionUpgrade =>
      TfRef.attribute<bool>(this, 'auto_minor_version_upgrade');

  /// Reference to `availability_zones` attribute.
  TfRef<List<String>> get availabilityZones =>
      TfRef.attribute<List<String>>(this, 'availability_zones');

  /// Reference to `backtrack_window` attribute.
  TfRef<num> get backtrackWindow =>
      TfRef.attribute<num>(this, 'backtrack_window');

  /// Reference to `backup_retention_period` attribute.
  TfRef<num> get backupRetentionPeriod =>
      TfRef.attribute<num>(this, 'backup_retention_period');

  /// Reference to `ca_certificate_identifier` attribute.
  TfRef<String> get caCertificateIdentifier =>
      TfRef.attribute<String>(this, 'ca_certificate_identifier');

  /// Reference to `cluster_identifier` attribute.
  TfRef<String> get clusterIdentifier =>
      TfRef.attribute<String>(this, 'cluster_identifier');

  /// Reference to `cluster_identifier_prefix` attribute.
  TfRef<String> get clusterIdentifierPrefix =>
      TfRef.attribute<String>(this, 'cluster_identifier_prefix');

  /// Reference to `cluster_members` attribute.
  TfRef<List<String>> get clusterMembers =>
      TfRef.attribute<List<String>>(this, 'cluster_members');

  /// Reference to `cluster_scalability_type` attribute.
  TfRef<String> get clusterScalabilityType =>
      TfRef.attribute<String>(this, 'cluster_scalability_type');

  /// Reference to `copy_tags_to_snapshot` attribute.
  TfRef<bool> get copyTagsToSnapshot =>
      TfRef.attribute<bool>(this, 'copy_tags_to_snapshot');

  /// Reference to `database_insights_mode` attribute.
  TfRef<String> get databaseInsightsMode =>
      TfRef.attribute<String>(this, 'database_insights_mode');

  /// Reference to `database_name` attribute.
  TfRef<String> get databaseName =>
      TfRef.attribute<String>(this, 'database_name');

  /// Reference to `db_cluster_instance_class` attribute.
  TfRef<String> get dbClusterInstanceClass =>
      TfRef.attribute<String>(this, 'db_cluster_instance_class');

  /// Reference to `db_cluster_parameter_group_name` attribute.
  TfRef<String> get dbClusterParameterGroupName =>
      TfRef.attribute<String>(this, 'db_cluster_parameter_group_name');

  /// Reference to `db_instance_parameter_group_name` attribute.
  TfRef<String> get dbInstanceParameterGroupName =>
      TfRef.attribute<String>(this, 'db_instance_parameter_group_name');

  /// Reference to `db_subnet_group_name` attribute.
  TfRef<String> get dbSubnetGroupName =>
      TfRef.attribute<String>(this, 'db_subnet_group_name');

  /// Reference to `db_system_id` attribute.
  TfRef<String> get dbSystemId => TfRef.attribute<String>(this, 'db_system_id');

  /// Reference to `delete_automated_backups` attribute.
  TfRef<bool> get deleteAutomatedBackups =>
      TfRef.attribute<bool>(this, 'delete_automated_backups');

  /// Reference to `deletion_protection` attribute.
  TfRef<bool> get deletionProtection =>
      TfRef.attribute<bool>(this, 'deletion_protection');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `domain_iam_role_name` attribute.
  TfRef<String> get domainIamRoleName =>
      TfRef.attribute<String>(this, 'domain_iam_role_name');

  /// Reference to `enable_global_write_forwarding` attribute.
  TfRef<bool> get enableGlobalWriteForwarding =>
      TfRef.attribute<bool>(this, 'enable_global_write_forwarding');

  /// Reference to `enable_http_endpoint` attribute.
  TfRef<bool> get enableHttpEndpoint =>
      TfRef.attribute<bool>(this, 'enable_http_endpoint');

  /// Reference to `enable_local_write_forwarding` attribute.
  TfRef<bool> get enableLocalWriteForwarding =>
      TfRef.attribute<bool>(this, 'enable_local_write_forwarding');

  /// Reference to `enabled_cloudwatch_logs_exports` attribute.
  TfRef<List<String>> get enabledCloudwatchLogsExports =>
      TfRef.attribute<List<String>>(this, 'enabled_cloudwatch_logs_exports');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `engine_lifecycle_support` attribute.
  TfRef<String> get engineLifecycleSupport =>
      TfRef.attribute<String>(this, 'engine_lifecycle_support');

  /// Reference to `engine_mode` attribute.
  TfRef<String> get engineMode => TfRef.attribute<String>(this, 'engine_mode');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `final_snapshot_identifier` attribute.
  TfRef<String> get finalSnapshotIdentifier =>
      TfRef.attribute<String>(this, 'final_snapshot_identifier');

  /// Reference to `global_cluster_identifier` attribute.
  TfRef<String> get globalClusterIdentifier =>
      TfRef.attribute<String>(this, 'global_cluster_identifier');

  /// Reference to `iam_database_authentication_enabled` attribute.
  TfRef<bool> get iamDatabaseAuthenticationEnabled =>
      TfRef.attribute<bool>(this, 'iam_database_authentication_enabled');

  /// Reference to `iam_roles` attribute.
  TfRef<List<String>> get iamRoles =>
      TfRef.attribute<List<String>>(this, 'iam_roles');

  /// Reference to `iops` attribute.
  TfRef<num> get iops => TfRef.attribute<num>(this, 'iops');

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

  /// Reference to `master_user_secret_kms_key_id` attribute.
  TfRef<String> get masterUserSecretKmsKeyId =>
      TfRef.attribute<String>(this, 'master_user_secret_kms_key_id');

  /// Reference to `master_username` attribute.
  TfRef<String> get masterUsername =>
      TfRef.attribute<String>(this, 'master_username');

  /// Reference to `monitoring_interval` attribute.
  TfRef<num> get monitoringInterval =>
      TfRef.attribute<num>(this, 'monitoring_interval');

  /// Reference to `monitoring_role_arn` attribute.
  TfRef<String> get monitoringRoleArn =>
      TfRef.attribute<String>(this, 'monitoring_role_arn');

  /// Reference to `network_type` attribute.
  TfRef<String> get networkType =>
      TfRef.attribute<String>(this, 'network_type');

  /// Reference to `performance_insights_enabled` attribute.
  TfRef<bool> get performanceInsightsEnabled =>
      TfRef.attribute<bool>(this, 'performance_insights_enabled');

  /// Reference to `performance_insights_kms_key_id` attribute.
  TfRef<String> get performanceInsightsKmsKeyId =>
      TfRef.attribute<String>(this, 'performance_insights_kms_key_id');

  /// Reference to `performance_insights_retention_period` attribute.
  TfRef<num> get performanceInsightsRetentionPeriod =>
      TfRef.attribute<num>(this, 'performance_insights_retention_period');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `preferred_backup_window` attribute.
  TfRef<String> get preferredBackupWindow =>
      TfRef.attribute<String>(this, 'preferred_backup_window');

  /// Reference to `preferred_maintenance_window` attribute.
  TfRef<String> get preferredMaintenanceWindow =>
      TfRef.attribute<String>(this, 'preferred_maintenance_window');

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `replication_source_identifier` attribute.
  TfRef<String> get replicationSourceIdentifier =>
      TfRef.attribute<String>(this, 'replication_source_identifier');

  /// Reference to `skip_final_snapshot` attribute.
  TfRef<bool> get skipFinalSnapshot =>
      TfRef.attribute<bool>(this, 'skip_final_snapshot');

  /// Reference to `snapshot_identifier` attribute.
  TfRef<String> get snapshotIdentifier =>
      TfRef.attribute<String>(this, 'snapshot_identifier');

  /// Reference to `source_region` attribute.
  TfRef<String> get sourceRegion =>
      TfRef.attribute<String>(this, 'source_region');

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

  /// Reference to `warning_event_categories` attribute.
  TfRef<List<String>> get warningEventCategories =>
      TfRef.attribute<List<String>>(this, 'warning_event_categories');
}
