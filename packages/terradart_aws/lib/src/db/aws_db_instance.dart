// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../db/aws_db_option_group.dart' show AwsDbOptionGroup;
import '../db/aws_db_parameter_group.dart' show AwsDbParameterGroup;
import '../db/aws_db_snapshot.dart' show AwsDbSnapshot;
import '../db/aws_db_subnet_group.dart' show AwsDbSubnetGroup;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../rds/aws_rds_cluster.dart' show AwsRdsCluster;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../secretsmanager/aws_secretsmanager_secret_version.dart'
    show AwsSecretsmanagerSecretVersion;

/// Sensitive field paths for `aws_db_instance`.
const Set<String> _awsDbInstanceSensitive = <String>{'password', 'password_wo'};

/// Db Instance Backup enum for `backup_target`.
extension type const DbInstanceBackupTarget._(TfArg<String> _)
    implements TfArg<String> {
  DbInstanceBackupTarget.variable(String name) : this._(TfArg.variable(name));
  DbInstanceBackupTarget.expression(String template)
    : this._(TfArg.expression(template));
  const DbInstanceBackupTarget.arg(TfArg<String> arg) : this._(arg);

  static const outposts = DbInstanceBackupTarget._(TfArgLiteral('outposts'));
  static const region = DbInstanceBackupTarget._(TfArgLiteral('region'));

  static const List<DbInstanceBackupTarget> values = [outposts, region];
}

/// Db Instance Database Insights enum for `database_insights_mode`.
extension type const DbInstanceDatabaseInsightsMode._(TfArg<String> _)
    implements TfArg<String> {
  DbInstanceDatabaseInsightsMode.variable(String name)
    : this._(TfArg.variable(name));
  DbInstanceDatabaseInsightsMode.expression(String template)
    : this._(TfArg.expression(template));
  const DbInstanceDatabaseInsightsMode.arg(TfArg<String> arg) : this._(arg);

  static const standard = DbInstanceDatabaseInsightsMode._(
    TfArgLiteral('standard'),
  );
  static const advanced = DbInstanceDatabaseInsightsMode._(
    TfArgLiteral('advanced'),
  );

  static const List<DbInstanceDatabaseInsightsMode> values = [
    standard,
    advanced,
  ];
}

/// Db Instance Enabled Cloudwatch Logs enum for `enabled_cloudwatch_logs_exports`.
extension type const DbInstanceEnabledCloudwatchLogsExports._(TfArg<String> _)
    implements TfArg<String> {
  DbInstanceEnabledCloudwatchLogsExports.variable(String name)
    : this._(TfArg.variable(name));
  DbInstanceEnabledCloudwatchLogsExports.expression(String template)
    : this._(TfArg.expression(template));
  const DbInstanceEnabledCloudwatchLogsExports.arg(TfArg<String> arg)
    : this._(arg);
  DbInstanceEnabledCloudwatchLogsExports.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const agent = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('agent'),
  );
  static const alert = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('alert'),
  );
  static const audit = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('audit'),
  );
  static const diagLog = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('diag.log'),
  );
  static const error = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('error'),
  );
  static const general = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('general'),
  );
  static const iamDbAuthError = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('iam-db-auth-error'),
  );
  static const listener = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('listener'),
  );
  static const notifyLog = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('notify.log'),
  );
  static const oemagent = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('oemagent'),
  );
  static const postgresql = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('postgresql'),
  );
  static const slowquery = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('slowquery'),
  );
  static const trace = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('trace'),
  );
  static const upgrade = DbInstanceEnabledCloudwatchLogsExports._(
    TfArgLiteral('upgrade'),
  );

  static const List<DbInstanceEnabledCloudwatchLogsExports> values = [
    agent,
    alert,
    audit,
    diagLog,
    error,
    general,
    iamDbAuthError,
    listener,
    notifyLog,
    oemagent,
    postgresql,
    slowquery,
    trace,
    upgrade,
  ];
}

/// Db Instance Engine Lifecycle enum for `engine_lifecycle_support`.
extension type const DbInstanceEngineLifecycleSupport._(TfArg<String> _)
    implements TfArg<String> {
  DbInstanceEngineLifecycleSupport.variable(String name)
    : this._(TfArg.variable(name));
  DbInstanceEngineLifecycleSupport.expression(String template)
    : this._(TfArg.expression(template));
  const DbInstanceEngineLifecycleSupport.arg(TfArg<String> arg) : this._(arg);

  static const openSourceRdsExtendedSupport =
      DbInstanceEngineLifecycleSupport._(
        TfArgLiteral('open-source-rds-extended-support'),
      );
  static const openSourceRdsExtendedSupportDisabled =
      DbInstanceEngineLifecycleSupport._(
        TfArgLiteral('open-source-rds-extended-support-disabled'),
      );

  static const List<DbInstanceEngineLifecycleSupport> values = [
    openSourceRdsExtendedSupport,
    openSourceRdsExtendedSupportDisabled,
  ];
}

/// Db Instance Network enum for `network_type`.
extension type const DbInstanceNetworkType._(TfArg<String> _)
    implements TfArg<String> {
  DbInstanceNetworkType.variable(String name) : this._(TfArg.variable(name));
  DbInstanceNetworkType.expression(String template)
    : this._(TfArg.expression(template));
  const DbInstanceNetworkType.arg(TfArg<String> arg) : this._(arg);

  static const dual = DbInstanceNetworkType._(TfArgLiteral('DUAL'));
  static const ipv4 = DbInstanceNetworkType._(TfArgLiteral('IPV4'));

  static const List<DbInstanceNetworkType> values = [dual, ipv4];
}

/// Db Instance Replica enum for `replica_mode`.
extension type const DbInstanceReplicaMode._(TfArg<String> _)
    implements TfArg<String> {
  DbInstanceReplicaMode.variable(String name) : this._(TfArg.variable(name));
  DbInstanceReplicaMode.expression(String template)
    : this._(TfArg.expression(template));
  const DbInstanceReplicaMode.arg(TfArg<String> arg) : this._(arg);

  static const openReadOnly = DbInstanceReplicaMode._(
    TfArgLiteral('open-read-only'),
  );
  static const mounted = DbInstanceReplicaMode._(TfArgLiteral('mounted'));

  static const List<DbInstanceReplicaMode> values = [openReadOnly, mounted];
}

/// At most one of `identifier`, `identifier_prefix` on `aws_db_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.identifier(...)`.
sealed class DbInstanceIdentifier {
  const DbInstanceIdentifier();

  /// Sets `identifier`.
  const factory DbInstanceIdentifier.identifier(TfArg<String> identifier) =
      DbInstanceIdentifierChoice;

  /// Sets `identifier_prefix`.
  const factory DbInstanceIdentifier.identifierPrefix(
    TfArg<String> identifierPrefix,
  ) = DbInstanceIdentifierPrefix;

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

/// The [DbInstanceIdentifier.identifier] choice: sets `identifier`.
final class DbInstanceIdentifierChoice extends DbInstanceIdentifier {
  const DbInstanceIdentifierChoice(this.identifier);

  final TfArg<String> identifier;

  @internal
  @override
  String get blockKey => 'identifier';

  @internal
  @override
  Map<String, Object?> encode() => {'identifier': identifier.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'identifier': identifier};
}

/// The [DbInstanceIdentifier.identifierPrefix] choice: sets `identifier_prefix`.
final class DbInstanceIdentifierPrefix extends DbInstanceIdentifier {
  const DbInstanceIdentifierPrefix(this.identifierPrefix);

  final TfArg<String> identifierPrefix;

  @internal
  @override
  String get blockKey => 'identifier_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {
    'identifier_prefix': identifierPrefix.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'identifier_prefix': identifierPrefix,
  };
}

/// At most one of `manage_master_user_password`, `password`, `password_wo` on `aws_db_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.manageMasterUserPassword(...)`.
sealed class DbInstancePassword {
  const DbInstancePassword();

  /// Sets `manage_master_user_password`.
  const factory DbInstancePassword.manageMasterUserPassword(
    TfArg<bool> manageMasterUserPassword,
  ) = DbInstanceManageMasterUserPassword;

  /// Sets `password`.
  const factory DbInstancePassword.password(Sensitive<String> password) =
      DbInstancePasswordChoice;

  /// Sets `password_wo`.
  const factory DbInstancePassword.passwordWo(Sensitive<String> passwordWo) =
      DbInstancePasswordWo;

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

/// The [DbInstancePassword.manageMasterUserPassword] choice: sets `manage_master_user_password`.
final class DbInstanceManageMasterUserPassword extends DbInstancePassword {
  const DbInstanceManageMasterUserPassword(this.manageMasterUserPassword);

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

/// The [DbInstancePassword.password] choice: sets `password`.
final class DbInstancePasswordChoice extends DbInstancePassword {
  const DbInstancePasswordChoice(this.password);

  final Sensitive<String> password;

  @internal
  @override
  String get blockKey => 'password';

  @internal
  @override
  Map<String, Object?> encode() => {'password': password.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'password': password};
}

/// The [DbInstancePassword.passwordWo] choice: sets `password_wo`.
final class DbInstancePasswordWo extends DbInstancePassword {
  const DbInstancePasswordWo(this.passwordWo);

  final Sensitive<String> passwordWo;

  @internal
  @override
  String get blockKey => 'password_wo';

  @internal
  @override
  Map<String, Object?> encode() => {'password_wo': passwordWo.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'password_wo': passwordWo};
}

/// Typed helper for the `blue_green_update` block of
/// `aws_db_instance` (derived from provider schema).
@immutable
final class DbInstanceBlueGreenUpdate {
  const DbInstanceBlueGreenUpdate({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Typed helper for the `restore_to_point_in_time` block of
/// `aws_db_instance` (derived from provider schema).
@immutable
final class DbInstanceRestoreToPointInTime {
  const DbInstanceRestoreToPointInTime({
    this.target,
    this.sourceDbInstanceAutomatedBackupsArn,
    this.sourceDbInstanceIdentifier,
    this.sourceDbiResourceId,
  });

  final DbInstanceTarget? target;

  final TfArg<String>? sourceDbInstanceAutomatedBackupsArn;

  final TfArg<String>? sourceDbInstanceIdentifier;

  final RefTo<AwsDbInstance>? sourceDbiResourceId;

  @internal
  Map<String, Object?> encode() => {
    ...?target?.encode(),
    'source_db_instance_automated_backups_arn':
        ?sourceDbInstanceAutomatedBackupsArn?.toTfJson(),
    'source_db_instance_identifier': ?sourceDbInstanceIdentifier?.toTfJson(),
    'source_dbi_resource_id': ?sourceDbiResourceId
        ?.encodeAs('resource_id')
        .toTfJson(),
  };
}

/// At most one of `restore_time`, `use_latest_restorable_time` on the `restore_to_point_in_time` block of `aws_db_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.restoreTime(...)`.
sealed class DbInstanceTarget {
  const DbInstanceTarget();

  /// Sets `restore_time`.
  const factory DbInstanceTarget.restoreTime(TfArg<String> restoreTime) =
      DbInstanceTargetRestoreTime;

  /// Sets `use_latest_restorable_time`.
  const factory DbInstanceTarget.useLatestRestorableTime(
    TfArg<bool> useLatestRestorableTime,
  ) = DbInstanceTargetUseLatestRestorableTime;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DbInstanceTarget.restoreTime] choice: sets `restore_time`.
final class DbInstanceTargetRestoreTime extends DbInstanceTarget {
  const DbInstanceTargetRestoreTime(this.restoreTime);

  final TfArg<String> restoreTime;

  @internal
  @override
  String get blockKey => 'restore_time';

  @internal
  @override
  Map<String, Object?> encode() => {'restore_time': restoreTime.toTfJson()};
}

/// The [DbInstanceTarget.useLatestRestorableTime] choice: sets `use_latest_restorable_time`.
final class DbInstanceTargetUseLatestRestorableTime extends DbInstanceTarget {
  const DbInstanceTargetUseLatestRestorableTime(this.useLatestRestorableTime);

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

/// Typed helper for the `s3_import` block of
/// `aws_db_instance` (derived from provider schema).
@immutable
final class DbInstanceS3Import {
  const DbInstanceS3Import({
    required this.bucketName,
    this.bucketPrefix,
    required this.ingestionRole,
    required this.sourceEngine,
    required this.sourceEngineVersion,
  });

  final RefTo<AwsS3Bucket> bucketName;

  final TfArg<String>? bucketPrefix;

  final RefTo<AwsIamRole> ingestionRole;

  final TfArg<String> sourceEngine;

  final TfArg<String> sourceEngineVersion;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': bucketName.encodeAs('id').toTfJson(),
    'bucket_prefix': ?bucketPrefix?.toTfJson(),
    'ingestion_role': ingestionRole.encodeAs('arn').toTfJson(),
    'source_engine': sourceEngine.toTfJson(),
    'source_engine_version': sourceEngineVersion.toTfJson(),
  };
}

/// Factory wrapper for `aws_db_instance`.
final class AwsDbInstance extends Resource {
  AwsDbInstance(
    super.localName, {
    TfArg<num>? allocatedStorage,
    TfArg<bool>? allowMajorVersionUpgrade,
    TfArg<bool>? applyImmediately,
    TfArg<bool>? autoMinorVersionUpgrade,
    TfArg<String>? availabilityZone,
    TfArg<num>? backupRetentionPeriod,
    DbInstanceBackupTarget? backupTarget,
    TfArg<String>? backupWindow,
    TfArg<String>? caCertIdentifier,
    TfArg<String>? characterSetName,
    TfArg<bool>? copyTagsToSnapshot,
    TfArg<String>? customIamInstanceProfile,
    TfArg<bool>? customerOwnedIpEnabled,
    DbInstanceDatabaseInsightsMode? databaseInsightsMode,
    TfArg<String>? dbName,
    RefTo<AwsDbSubnetGroup>? dbSubnetGroupName,
    TfArg<bool>? dedicatedLogVolume,
    TfArg<bool>? deleteAutomatedBackups,
    TfArg<bool>? deletionProtection,
    TfArg<String>? domain,
    RefTo<AwsSecretsmanagerSecretVersion>? domainAuthSecretArn,
    TfArg<List<String>>? domainDnsIps,
    TfArg<String>? domainFqdn,
    RefTo<AwsIamRole>? domainIamRoleName,
    TfArg<String>? domainOu,
    List<DbInstanceEnabledCloudwatchLogsExports>? enabledCloudwatchLogsExports,
    TfArg<String>? engine,
    DbInstanceEngineLifecycleSupport? engineLifecycleSupport,
    TfArg<String>? engineVersion,
    TfArg<String>? finalSnapshotIdentifier,
    TfArg<bool>? iamDatabaseAuthenticationEnabled,
    DbInstanceIdentifier? identifier,
    required TfArg<String> instanceClass,
    TfArg<num>? iops,
    RefTo<AwsKmsKey>? kmsKeyId,
    TfArg<String>? licenseModel,
    TfArg<String>? maintenanceWindow,
    DbInstancePassword? password,
    TfArg<String>? masterUserSecretKmsKeyId,
    TfArg<num>? maxAllocatedStorage,
    TfArg<num>? monitoringInterval,
    RefTo<AwsIamRole>? monitoringRoleArn,
    TfArg<bool>? multiAz,
    TfArg<bool>? multiTenant,
    TfArg<String>? ncharCharacterSetName,
    DbInstanceNetworkType? networkType,
    RefTo<AwsDbOptionGroup>? optionGroupName,
    RefTo<AwsDbParameterGroup>? parameterGroupName,
    TfArg<num>? passwordWoVersion,
    TfArg<bool>? performanceInsightsEnabled,
    RefTo<AwsKmsKey>? performanceInsightsKmsKeyId,
    TfArg<num>? performanceInsightsRetentionPeriod,
    TfArg<num>? port,
    TfArg<bool>? publiclyAccessible,
    TfArg<String>? region,
    DbInstanceReplicaMode? replicaMode,
    TfArg<String>? replicateSourceDb,
    RefTo<AwsRdsCluster>? replicateSourceDbCluster,
    TfArg<bool>? skipFinalSnapshot,
    RefTo<AwsDbSnapshot>? snapshotIdentifier,
    TfArg<bool>? storageEncrypted,
    TfArg<num>? storageThroughput,
    TfArg<String>? storageType,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? timezone,
    TfArg<bool>? upgradeStorageConfig,
    TfArg<String>? username,
    List<RefTo<AwsSecurityGroup>>? vpcSecurityGroupIds,
    TfArg<List<String>>? warningEventCategories,
    DbInstanceBlueGreenUpdate? blueGreenUpdate,
    DbInstanceRestoreToPointInTime? restoreToPointInTime,
    DbInstanceS3Import? s3Import,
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
           'availability_zone': ?availabilityZone,
           'backup_retention_period': ?backupRetentionPeriod,
           'backup_target': ?backupTarget,
           'backup_window': ?backupWindow,
           'ca_cert_identifier': ?caCertIdentifier,
           'character_set_name': ?characterSetName,
           'copy_tags_to_snapshot': ?copyTagsToSnapshot,
           'custom_iam_instance_profile': ?customIamInstanceProfile,
           'customer_owned_ip_enabled': ?customerOwnedIpEnabled,
           'database_insights_mode': ?databaseInsightsMode,
           'db_name': ?dbName,
           'db_subnet_group_name': ?dbSubnetGroupName?.encodeAs('name'),
           'dedicated_log_volume': ?dedicatedLogVolume,
           'delete_automated_backups': ?deleteAutomatedBackups,
           'deletion_protection': ?deletionProtection,
           'domain': ?domain,
           'domain_auth_secret_arn': ?domainAuthSecretArn?.encodeAs('arn'),
           'domain_dns_ips': ?domainDnsIps,
           'domain_fqdn': ?domainFqdn,
           'domain_iam_role_name': ?domainIamRoleName?.encodeAs('name'),
           'domain_ou': ?domainOu,
           'enabled_cloudwatch_logs_exports': ?enabledCloudwatchLogsExports
               ?.encode(),
           'engine': ?engine,
           'engine_lifecycle_support': ?engineLifecycleSupport,
           'engine_version': ?engineVersion,
           'final_snapshot_identifier': ?finalSnapshotIdentifier,
           'iam_database_authentication_enabled':
               ?iamDatabaseAuthenticationEnabled,
           ...?identifier?.argMap,
           'instance_class': instanceClass,
           'iops': ?iops,
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           'license_model': ?licenseModel,
           'maintenance_window': ?maintenanceWindow,
           ...?password?.argMap,
           'master_user_secret_kms_key_id': ?masterUserSecretKmsKeyId,
           'max_allocated_storage': ?maxAllocatedStorage,
           'monitoring_interval': ?monitoringInterval,
           'monitoring_role_arn': ?monitoringRoleArn?.encodeAs('arn'),
           'multi_az': ?multiAz,
           'multi_tenant': ?multiTenant,
           'nchar_character_set_name': ?ncharCharacterSetName,
           'network_type': ?networkType,
           'option_group_name': ?optionGroupName?.encodeAs('name'),
           'parameter_group_name': ?parameterGroupName?.encodeAs('name'),
           'password_wo_version': ?passwordWoVersion,
           'performance_insights_enabled': ?performanceInsightsEnabled,
           'performance_insights_kms_key_id': ?performanceInsightsKmsKeyId
               ?.encodeAs('arn'),
           'performance_insights_retention_period':
               ?performanceInsightsRetentionPeriod,
           'port': ?port,
           'publicly_accessible': ?publiclyAccessible,
           'region': ?region,
           'replica_mode': ?replicaMode,
           'replicate_source_db': ?replicateSourceDb,
           'replicate_source_db_cluster': ?replicateSourceDbCluster?.encodeAs(
             'cluster_identifier',
           ),
           'skip_final_snapshot': ?skipFinalSnapshot,
           'snapshot_identifier': ?snapshotIdentifier?.encodeAs('id'),
           'storage_encrypted': ?storageEncrypted,
           'storage_throughput': ?storageThroughput,
           'storage_type': ?storageType,
           'tags': ?tags,
           'timezone': ?timezone,
           'upgrade_storage_config': ?upgradeStorageConfig,
           'username': ?username,
           'vpc_security_group_ids': ?vpcSecurityGroupIds?.encodeAs('id'),
           'warning_event_categories': ?warningEventCategories,
           if (blueGreenUpdate != null)
             'blue_green_update': TfArg.literal(blueGreenUpdate.encode()),
           if (restoreToPointInTime != null)
             'restore_to_point_in_time': TfArg.literal(
               restoreToPointInTime.encode(),
             ),
           if (s3Import != null) 's3_import': TfArg.literal(s3Import.encode()),
         },
       );

  static const String tfType = 'aws_db_instance';

  @override
  Set<String> get sensitiveFields => _awsDbInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDbInstance>`.
  RefTo<AwsDbInstance> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `address` attribute.
  TfRef<String> get address => TfRef.attribute<String>(this, 'address');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `engine_version_actual` attribute.
  TfRef<String> get engineVersionActual =>
      TfRef.attribute<String>(this, 'engine_version_actual');

  /// Reference to `hosted_zone_id` attribute.
  TfRef<String> get hostedZoneId =>
      TfRef.attribute<String>(this, 'hosted_zone_id');

  /// Reference to `latest_restorable_time` attribute.
  TfRef<String> get latestRestorableTime =>
      TfRef.attribute<String>(this, 'latest_restorable_time');

  /// Reference to `listener_endpoint` attribute.
  TfRef<List<Map<String, Object?>>> get listenerEndpoint =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'listener_endpoint');

  /// Reference to `master_user_secret` attribute.
  TfRef<List<Map<String, Object?>>> get masterUserSecret =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'master_user_secret');

  /// Reference to `replicas` attribute.
  TfRef<List<String>> get replicas =>
      TfRef.attribute<List<String>>(this, 'replicas');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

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

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `backup_retention_period` attribute.
  TfRef<num> get backupRetentionPeriod =>
      TfRef.attribute<num>(this, 'backup_retention_period');

  /// Reference to `backup_target` attribute.
  TfRef<String> get backupTarget =>
      TfRef.attribute<String>(this, 'backup_target');

  /// Reference to `backup_window` attribute.
  TfRef<String> get backupWindow =>
      TfRef.attribute<String>(this, 'backup_window');

  /// Reference to `ca_cert_identifier` attribute.
  TfRef<String> get caCertIdentifier =>
      TfRef.attribute<String>(this, 'ca_cert_identifier');

  /// Reference to `character_set_name` attribute.
  TfRef<String> get characterSetName =>
      TfRef.attribute<String>(this, 'character_set_name');

  /// Reference to `copy_tags_to_snapshot` attribute.
  TfRef<bool> get copyTagsToSnapshot =>
      TfRef.attribute<bool>(this, 'copy_tags_to_snapshot');

  /// Reference to `custom_iam_instance_profile` attribute.
  TfRef<String> get customIamInstanceProfile =>
      TfRef.attribute<String>(this, 'custom_iam_instance_profile');

  /// Reference to `customer_owned_ip_enabled` attribute.
  TfRef<bool> get customerOwnedIpEnabled =>
      TfRef.attribute<bool>(this, 'customer_owned_ip_enabled');

  /// Reference to `database_insights_mode` attribute.
  TfRef<String> get databaseInsightsMode =>
      TfRef.attribute<String>(this, 'database_insights_mode');

  /// Reference to `db_name` attribute.
  TfRef<String> get dbName => TfRef.attribute<String>(this, 'db_name');

  /// Reference to `db_subnet_group_name` attribute.
  TfRef<String> get dbSubnetGroupName =>
      TfRef.attribute<String>(this, 'db_subnet_group_name');

  /// Reference to `dedicated_log_volume` attribute.
  TfRef<bool> get dedicatedLogVolume =>
      TfRef.attribute<bool>(this, 'dedicated_log_volume');

  /// Reference to `delete_automated_backups` attribute.
  TfRef<bool> get deleteAutomatedBackups =>
      TfRef.attribute<bool>(this, 'delete_automated_backups');

  /// Reference to `deletion_protection` attribute.
  TfRef<bool> get deletionProtection =>
      TfRef.attribute<bool>(this, 'deletion_protection');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `domain_auth_secret_arn` attribute.
  TfRef<String> get domainAuthSecretArn =>
      TfRef.attribute<String>(this, 'domain_auth_secret_arn');

  /// Reference to `domain_dns_ips` attribute.
  TfRef<List<String>> get domainDnsIps =>
      TfRef.attribute<List<String>>(this, 'domain_dns_ips');

  /// Reference to `domain_fqdn` attribute.
  TfRef<String> get domainFqdn => TfRef.attribute<String>(this, 'domain_fqdn');

  /// Reference to `domain_iam_role_name` attribute.
  TfRef<String> get domainIamRoleName =>
      TfRef.attribute<String>(this, 'domain_iam_role_name');

  /// Reference to `domain_ou` attribute.
  TfRef<String> get domainOu => TfRef.attribute<String>(this, 'domain_ou');

  /// Reference to `enabled_cloudwatch_logs_exports` attribute.
  TfRef<List<String>> get enabledCloudwatchLogsExports =>
      TfRef.attribute<List<String>>(this, 'enabled_cloudwatch_logs_exports');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `engine_lifecycle_support` attribute.
  TfRef<String> get engineLifecycleSupport =>
      TfRef.attribute<String>(this, 'engine_lifecycle_support');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `final_snapshot_identifier` attribute.
  TfRef<String> get finalSnapshotIdentifier =>
      TfRef.attribute<String>(this, 'final_snapshot_identifier');

  /// Reference to `iam_database_authentication_enabled` attribute.
  TfRef<bool> get iamDatabaseAuthenticationEnabled =>
      TfRef.attribute<bool>(this, 'iam_database_authentication_enabled');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');

  /// Reference to `identifier_prefix` attribute.
  TfRef<String> get identifierPrefix =>
      TfRef.attribute<String>(this, 'identifier_prefix');

  /// Reference to `instance_class` attribute.
  TfRef<String> get instanceClass =>
      TfRef.attribute<String>(this, 'instance_class');

  /// Reference to `iops` attribute.
  TfRef<num> get iops => TfRef.attribute<num>(this, 'iops');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `license_model` attribute.
  TfRef<String> get licenseModel =>
      TfRef.attribute<String>(this, 'license_model');

  /// Reference to `maintenance_window` attribute.
  TfRef<String> get maintenanceWindow =>
      TfRef.attribute<String>(this, 'maintenance_window');

  /// Reference to `manage_master_user_password` attribute.
  TfRef<bool> get manageMasterUserPassword =>
      TfRef.attribute<bool>(this, 'manage_master_user_password');

  /// Reference to `master_user_secret_kms_key_id` attribute.
  TfRef<String> get masterUserSecretKmsKeyId =>
      TfRef.attribute<String>(this, 'master_user_secret_kms_key_id');

  /// Reference to `max_allocated_storage` attribute.
  TfRef<num> get maxAllocatedStorage =>
      TfRef.attribute<num>(this, 'max_allocated_storage');

  /// Reference to `monitoring_interval` attribute.
  TfRef<num> get monitoringInterval =>
      TfRef.attribute<num>(this, 'monitoring_interval');

  /// Reference to `monitoring_role_arn` attribute.
  TfRef<String> get monitoringRoleArn =>
      TfRef.attribute<String>(this, 'monitoring_role_arn');

  /// Reference to `multi_az` attribute.
  TfRef<bool> get multiAz => TfRef.attribute<bool>(this, 'multi_az');

  /// Reference to `multi_tenant` attribute.
  TfRef<bool> get multiTenant => TfRef.attribute<bool>(this, 'multi_tenant');

  /// Reference to `nchar_character_set_name` attribute.
  TfRef<String> get ncharCharacterSetName =>
      TfRef.attribute<String>(this, 'nchar_character_set_name');

  /// Reference to `network_type` attribute.
  TfRef<String> get networkType =>
      TfRef.attribute<String>(this, 'network_type');

  /// Reference to `option_group_name` attribute.
  TfRef<String> get optionGroupName =>
      TfRef.attribute<String>(this, 'option_group_name');

  /// Reference to `parameter_group_name` attribute.
  TfRef<String> get parameterGroupName =>
      TfRef.attribute<String>(this, 'parameter_group_name');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `password_wo_version` attribute.
  TfRef<num> get passwordWoVersion =>
      TfRef.attribute<num>(this, 'password_wo_version');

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

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `replica_mode` attribute.
  TfRef<String> get replicaMode =>
      TfRef.attribute<String>(this, 'replica_mode');

  /// Reference to `replicate_source_db` attribute.
  TfRef<String> get replicateSourceDb =>
      TfRef.attribute<String>(this, 'replicate_source_db');

  /// Reference to `replicate_source_db_cluster` attribute.
  TfRef<String> get replicateSourceDbCluster =>
      TfRef.attribute<String>(this, 'replicate_source_db_cluster');

  /// Reference to `skip_final_snapshot` attribute.
  TfRef<bool> get skipFinalSnapshot =>
      TfRef.attribute<bool>(this, 'skip_final_snapshot');

  /// Reference to `snapshot_identifier` attribute.
  TfRef<String> get snapshotIdentifier =>
      TfRef.attribute<String>(this, 'snapshot_identifier');

  /// Reference to `storage_encrypted` attribute.
  TfRef<bool> get storageEncrypted =>
      TfRef.attribute<bool>(this, 'storage_encrypted');

  /// Reference to `storage_throughput` attribute.
  TfRef<num> get storageThroughput =>
      TfRef.attribute<num>(this, 'storage_throughput');

  /// Reference to `storage_type` attribute.
  TfRef<String> get storageType =>
      TfRef.attribute<String>(this, 'storage_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `timezone` attribute.
  TfRef<String> get timezone => TfRef.attribute<String>(this, 'timezone');

  /// Reference to `upgrade_storage_config` attribute.
  TfRef<bool> get upgradeStorageConfig =>
      TfRef.attribute<bool>(this, 'upgrade_storage_config');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');

  /// Reference to `vpc_security_group_ids` attribute.
  TfRef<List<String>> get vpcSecurityGroupIds =>
      TfRef.attribute<List<String>>(this, 'vpc_security_group_ids');

  /// Reference to `warning_event_categories` attribute.
  TfRef<List<String>> get warningEventCategories =>
      TfRef.attribute<List<String>>(this, 'warning_event_categories');
}
