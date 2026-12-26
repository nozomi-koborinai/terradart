// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../timestreaminfluxdb/aws_timestreaminfluxdb_db_backup.dart'
    show AwsTimestreaminfluxdbDbBackup;

/// Sensitive field paths for `aws_timestreaminfluxdb_db_instance`.
const Set<String> _awsTimestreaminfluxdbDbInstanceSensitive = <String>{
  'password',
};

/// Timestreaminfluxdb Db Instance enum for `db_instance_type`.
extension type const TimestreaminfluxdbDbInstanceType._(TfArg<String> _)
    implements TfArg<String> {
  TimestreaminfluxdbDbInstanceType.variable(String name)
    : this._(TfArg.variable(name));
  TimestreaminfluxdbDbInstanceType.expression(String template)
    : this._(TfArg.expression(template));
  const TimestreaminfluxdbDbInstanceType.arg(TfArg<String> arg) : this._(arg);

  static const dbInfluxMedium = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.medium'),
  );
  static const dbInfluxLarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.large'),
  );
  static const dbInfluxXlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.xlarge'),
  );
  static const dbInflux2xlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.2xlarge'),
  );
  static const dbInflux4xlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.4xlarge'),
  );
  static const dbInflux8xlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.8xlarge'),
  );
  static const dbInflux12xlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.12xlarge'),
  );
  static const dbInflux16xlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.16xlarge'),
  );
  static const dbInflux24xlarge = TimestreaminfluxdbDbInstanceType._(
    TfArgLiteral('db.influx.24xlarge'),
  );

  static const List<TimestreaminfluxdbDbInstanceType> values = [
    dbInfluxMedium,
    dbInfluxLarge,
    dbInfluxXlarge,
    dbInflux2xlarge,
    dbInflux4xlarge,
    dbInflux8xlarge,
    dbInflux12xlarge,
    dbInflux16xlarge,
    dbInflux24xlarge,
  ];
}

/// Timestreaminfluxdb Db Instance Db Storage enum for `db_storage_type`.
extension type const TimestreaminfluxdbDbInstanceDbStorageType._(
  TfArg<String> _
)
    implements TfArg<String> {
  TimestreaminfluxdbDbInstanceDbStorageType.variable(String name)
    : this._(TfArg.variable(name));
  TimestreaminfluxdbDbInstanceDbStorageType.expression(String template)
    : this._(TfArg.expression(template));
  const TimestreaminfluxdbDbInstanceDbStorageType.arg(TfArg<String> arg)
    : this._(arg);

  static const influxIoincludedT1 = TimestreaminfluxdbDbInstanceDbStorageType._(
    TfArgLiteral('InfluxIOIncludedT1'),
  );
  static const influxIoincludedT2 = TimestreaminfluxdbDbInstanceDbStorageType._(
    TfArgLiteral('InfluxIOIncludedT2'),
  );
  static const influxIoincludedT3 = TimestreaminfluxdbDbInstanceDbStorageType._(
    TfArgLiteral('InfluxIOIncludedT3'),
  );

  static const List<TimestreaminfluxdbDbInstanceDbStorageType> values = [
    influxIoincludedT1,
    influxIoincludedT2,
    influxIoincludedT3,
  ];
}

/// Timestreaminfluxdb Db Instance Deployment enum for `deployment_type`.
extension type const TimestreaminfluxdbDbInstanceDeploymentType._(
  TfArg<String> _
)
    implements TfArg<String> {
  TimestreaminfluxdbDbInstanceDeploymentType.variable(String name)
    : this._(TfArg.variable(name));
  TimestreaminfluxdbDbInstanceDeploymentType.expression(String template)
    : this._(TfArg.expression(template));
  const TimestreaminfluxdbDbInstanceDeploymentType.arg(TfArg<String> arg)
    : this._(arg);

  static const singleAz = TimestreaminfluxdbDbInstanceDeploymentType._(
    TfArgLiteral('SINGLE_AZ'),
  );
  static const withMultiazStandby =
      TimestreaminfluxdbDbInstanceDeploymentType._(
        TfArgLiteral('WITH_MULTIAZ_STANDBY'),
      );

  static const List<TimestreaminfluxdbDbInstanceDeploymentType> values = [
    singleAz,
    withMultiazStandby,
  ];
}

/// Timestreaminfluxdb Db Instance Network enum for `network_type`.
extension type const TimestreaminfluxdbDbInstanceNetworkType._(TfArg<String> _)
    implements TfArg<String> {
  TimestreaminfluxdbDbInstanceNetworkType.variable(String name)
    : this._(TfArg.variable(name));
  TimestreaminfluxdbDbInstanceNetworkType.expression(String template)
    : this._(TfArg.expression(template));
  const TimestreaminfluxdbDbInstanceNetworkType.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = TimestreaminfluxdbDbInstanceNetworkType._(
    TfArgLiteral('IPV4'),
  );
  static const dual = TimestreaminfluxdbDbInstanceNetworkType._(
    TfArgLiteral('DUAL'),
  );

  static const List<TimestreaminfluxdbDbInstanceNetworkType> values = [
    ipv4,
    dual,
  ];
}

/// Typed helper for the `db_backup_configuration` block of
/// `aws_timestreaminfluxdb_db_instance` (derived from provider schema).
@immutable
final class TimestreaminfluxdbDbInstanceDbBackupConfiguration {
  const TimestreaminfluxdbDbInstanceDbBackupConfiguration({
    this.customSchedule,
    required this.enabled,
    required this.retentionDays,
    required this.type,
  });

  final TfArg<String>? customSchedule;

  final TfArg<bool> enabled;

  final TfArg<num> retentionDays;

  final TimestreaminfluxdbDbInstanceDbBackupConfigurationType type;

  @internal
  Map<String, Object?> encode() => {
    'custom_schedule': ?customSchedule?.toTfJson(),
    'enabled': enabled.toTfJson(),
    'retention_days': retentionDays.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  TimestreaminfluxdbDbInstanceDbBackupConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  TimestreaminfluxdbDbInstanceDbBackupConfigurationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const TimestreaminfluxdbDbInstanceDbBackupConfigurationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const hourly = TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
    TfArgLiteral('HOURLY'),
  );
  static const daily = TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
    TfArgLiteral('DAILY'),
  );
  static const weekly = TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
    TfArgLiteral('WEEKLY'),
  );
  static const monthly =
      TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
        TfArgLiteral('MONTHLY'),
      );
  static const customSchedule =
      TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
        TfArgLiteral('CUSTOM_SCHEDULE'),
      );
  static const continuous =
      TimestreaminfluxdbDbInstanceDbBackupConfigurationType._(
        TfArgLiteral('CONTINUOUS'),
      );

  static const List<TimestreaminfluxdbDbInstanceDbBackupConfigurationType>
  values = [hourly, daily, weekly, monthly, customSchedule, continuous];
}

/// Typed helper for the `log_delivery_configuration` block of
/// `aws_timestreaminfluxdb_db_instance` (derived from provider schema).
@immutable
final class TimestreaminfluxdbDbInstanceLogDeliveryConfiguration {
  const TimestreaminfluxdbDbInstanceLogDeliveryConfiguration({
    this.s3Configuration,
  });

  final List<TimestreaminfluxdbDbInstanceS3Configuration>? s3Configuration;

  @internal
  Map<String, Object?> encode() => {
    if (s3Configuration != null)
      's3_configuration': [for (final e in s3Configuration!) e.encode()],
  };
}

/// Typed helper for the `log_delivery_configuration.s3_configuration` block of
/// `aws_timestreaminfluxdb_db_instance` (derived from provider schema).
@immutable
final class TimestreaminfluxdbDbInstanceS3Configuration {
  const TimestreaminfluxdbDbInstanceS3Configuration({
    required this.bucketName,
    required this.enabled,
  });

  final RefTo<AwsS3Bucket> bucketName;

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': bucketName.encodeAs('id').toTfJson(),
    'enabled': enabled.toTfJson(),
  };
}

/// Typed helper for the `maintenance_schedule` block of
/// `aws_timestreaminfluxdb_db_instance` (derived from provider schema).
@immutable
final class TimestreaminfluxdbDbInstanceMaintenanceSchedule {
  const TimestreaminfluxdbDbInstanceMaintenanceSchedule({
    required this.preferredMaintenanceWindow,
    required this.timezone,
  });

  final TfArg<String> preferredMaintenanceWindow;

  final TfArg<String> timezone;

  @internal
  Map<String, Object?> encode() => {
    'preferred_maintenance_window': preferredMaintenanceWindow.toTfJson(),
    'timezone': timezone.toTfJson(),
  };
}

/// Typed helper for the `restore` block of
/// `aws_timestreaminfluxdb_db_instance` (derived from provider schema).
@immutable
final class TimestreaminfluxdbDbInstanceRestore {
  const TimestreaminfluxdbDbInstanceRestore({
    this.restoreMode,
    this.restoreToTime,
    required this.sourceDbBackupId,
  });

  final TimestreaminfluxdbDbInstanceRestoreMode? restoreMode;

  final TfArg<String>? restoreToTime;

  final RefTo<AwsTimestreaminfluxdbDbBackup> sourceDbBackupId;

  @internal
  Map<String, Object?> encode() => {
    'restore_mode': ?restoreMode?.toTfJson(),
    'restore_to_time': ?restoreToTime?.toTfJson(),
    'source_db_backup_id': sourceDbBackupId.encodeAs('id').toTfJson(),
  };
}

/// `restore_mode` — derived from the provider schema description.
extension type const TimestreaminfluxdbDbInstanceRestoreMode._(TfArg<String> _)
    implements TfArg<String> {
  TimestreaminfluxdbDbInstanceRestoreMode.variable(String name)
    : this._(TfArg.variable(name));
  TimestreaminfluxdbDbInstanceRestoreMode.expression(String template)
    : this._(TfArg.expression(template));
  const TimestreaminfluxdbDbInstanceRestoreMode.arg(TfArg<String> arg)
    : this._(arg);

  static const newResource = TimestreaminfluxdbDbInstanceRestoreMode._(
    TfArgLiteral('NEW_RESOURCE'),
  );
  static const replaceExisting = TimestreaminfluxdbDbInstanceRestoreMode._(
    TfArgLiteral('REPLACE_EXISTING'),
  );

  static const List<TimestreaminfluxdbDbInstanceRestoreMode> values = [
    newResource,
    replaceExisting,
  ];
}

/// Factory wrapper for `aws_timestreaminfluxdb_db_instance`.
final class AwsTimestreaminfluxdbDbInstance extends Resource {
  AwsTimestreaminfluxdbDbInstance(
    super.localName, {
    TfArg<num>? allocatedStorage,
    TfArg<String>? bucket,
    TimestreaminfluxdbDbInstanceType? dbInstanceType,
    TfArg<String>? dbParameterGroupIdentifier,
    TimestreaminfluxdbDbInstanceDbStorageType? dbStorageType,
    TimestreaminfluxdbDbInstanceDeploymentType? deploymentType,
    required TfArg<String> name,
    TimestreaminfluxdbDbInstanceNetworkType? networkType,
    TfArg<String>? organization,
    Sensitive<String>? password,
    TfArg<num>? port,
    TfArg<bool>? publiclyAccessible,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? username,
    TfArg<List<RefTo<AwsSecurityGroup>>>? vpcSecurityGroupIds,
    TfArg<List<RefTo<AwsSubnet>>>? vpcSubnetIds,
    List<TimestreaminfluxdbDbInstanceDbBackupConfiguration>?
    dbBackupConfiguration,
    List<TimestreaminfluxdbDbInstanceLogDeliveryConfiguration>?
    logDeliveryConfiguration,
    List<TimestreaminfluxdbDbInstanceMaintenanceSchedule>? maintenanceSchedule,
    List<TimestreaminfluxdbDbInstanceRestore>? restore,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allocated_storage': ?allocatedStorage,
           'bucket': ?bucket,
           'db_instance_type': ?dbInstanceType,
           'db_parameter_group_identifier': ?dbParameterGroupIdentifier,
           'db_storage_type': ?dbStorageType,
           'deployment_type': ?deploymentType,
           'name': name,
           'network_type': ?networkType,
           'organization': ?organization,
           'password': ?password,
           'port': ?port,
           'publicly_accessible': ?publiclyAccessible,
           'region': ?region,
           'tags': ?tags,
           'username': ?username,
           'vpc_security_group_ids': ?vpcSecurityGroupIds?.encodeAs('id'),
           'vpc_subnet_ids': ?vpcSubnetIds?.encodeAs('id'),
           if (dbBackupConfiguration != null)
             'db_backup_configuration': TfArg.literal([
               for (final e in dbBackupConfiguration) e.encode(),
             ]),
           if (logDeliveryConfiguration != null)
             'log_delivery_configuration': TfArg.literal([
               for (final e in logDeliveryConfiguration) e.encode(),
             ]),
           if (maintenanceSchedule != null)
             'maintenance_schedule': TfArg.literal([
               for (final e in maintenanceSchedule) e.encode(),
             ]),
           if (restore != null)
             'restore': TfArg.literal([for (final e in restore) e.encode()]),
         },
       );

  static const String tfType = 'aws_timestreaminfluxdb_db_instance';

  @override
  Set<String> get sensitiveFields => _awsTimestreaminfluxdbDbInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsTimestreaminfluxdbDbInstance>`.
  RefTo<AwsTimestreaminfluxdbDbInstance> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `influx_auth_parameters_secret_arn` attribute.
  TfRef<String> get influxAuthParametersSecretArn =>
      TfRef.attribute<String>(this, 'influx_auth_parameters_secret_arn');

  /// Reference to `restored_from_db_backup_id` attribute.
  TfRef<String> get restoredFromDbBackupId =>
      TfRef.attribute<String>(this, 'restored_from_db_backup_id');

  /// Reference to `secondary_availability_zone` attribute.
  TfRef<String> get secondaryAvailabilityZone =>
      TfRef.attribute<String>(this, 'secondary_availability_zone');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `allocated_storage` attribute.
  TfRef<num> get allocatedStorage =>
      TfRef.attribute<num>(this, 'allocated_storage');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `db_instance_type` attribute.
  TfRef<String> get dbInstanceType =>
      TfRef.attribute<String>(this, 'db_instance_type');

  /// Reference to `db_parameter_group_identifier` attribute.
  TfRef<String> get dbParameterGroupIdentifier =>
      TfRef.attribute<String>(this, 'db_parameter_group_identifier');

  /// Reference to `db_storage_type` attribute.
  TfRef<String> get dbStorageType =>
      TfRef.attribute<String>(this, 'db_storage_type');

  /// Reference to `deployment_type` attribute.
  TfRef<String> get deploymentType =>
      TfRef.attribute<String>(this, 'deployment_type');

  /// Reference to `network_type` attribute.
  TfRef<String> get networkType =>
      TfRef.attribute<String>(this, 'network_type');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');

  /// Reference to `vpc_security_group_ids` attribute.
  TfRef<List<String>> get vpcSecurityGroupIds =>
      TfRef.attribute<List<String>>(this, 'vpc_security_group_ids');

  /// Reference to `vpc_subnet_ids` attribute.
  TfRef<List<String>> get vpcSubnetIds =>
      TfRef.attribute<List<String>>(this, 'vpc_subnet_ids');
}
