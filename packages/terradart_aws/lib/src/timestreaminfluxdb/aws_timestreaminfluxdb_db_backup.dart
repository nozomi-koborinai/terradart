// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_timestreaminfluxdb_db_backup`.
const Set<String> _awsTimestreaminfluxdbDbBackupSensitive = <String>{};

/// Factory wrapper for `aws_timestreaminfluxdb_db_backup`.
final class AwsTimestreaminfluxdbDbBackup extends Resource {
  static const String tfType = 'aws_timestreaminfluxdb_db_backup';

  AwsTimestreaminfluxdbDbBackup(
    super.localName, {
    required TfArg<String> dbResourceId,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<num>? retentionDays,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'db_resource_id': dbResourceId,
           'name': name,
           'region': ?region,
           'retention_days': ?retentionDays,
           'tags': ?tags,
         },
       );

  @override
  Set<String> get sensitiveFields => _awsTimestreaminfluxdbDbBackupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsTimestreaminfluxdbDbBackup>`.
  RefTo<AwsTimestreaminfluxdbDbBackup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `allocated_storage` attribute.
  TfRef<num> get allocatedStorage =>
      TfRef.attribute<num>(this, 'allocated_storage');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `db_instance_type` attribute.
  TfRef<String> get dbInstanceType =>
      TfRef.attribute<String>(this, 'db_instance_type');

  /// Reference to `db_parameter_group_id` attribute.
  TfRef<String> get dbParameterGroupId =>
      TfRef.attribute<String>(this, 'db_parameter_group_id');

  /// Reference to `db_storage_type` attribute.
  TfRef<String> get dbStorageType =>
      TfRef.attribute<String>(this, 'db_storage_type');

  /// Reference to `deployment_type` attribute.
  TfRef<String> get deploymentType =>
      TfRef.attribute<String>(this, 'deployment_type');

  /// Reference to `engine_type` attribute.
  TfRef<String> get engineType => TfRef.attribute<String>(this, 'engine_type');

  /// Reference to `expires_after` attribute.
  TfRef<String> get expiresAfter =>
      TfRef.attribute<String>(this, 'expires_after');

  /// Reference to `failover_mode` attribute.
  TfRef<String> get failoverMode =>
      TfRef.attribute<String>(this, 'failover_mode');

  /// Reference to `influx_auth_parameters_secret_arn` attribute.
  TfRef<String> get influxAuthParametersSecretArn =>
      TfRef.attribute<String>(this, 'influx_auth_parameters_secret_arn');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `network_type` attribute.
  TfRef<String> get networkType =>
      TfRef.attribute<String>(this, 'network_type');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `vpc_security_group_ids` attribute.
  TfRef<List<String>> get vpcSecurityGroupIds =>
      TfRef.attribute<List<String>>(this, 'vpc_security_group_ids');

  /// Reference to `vpc_subnet_ids` attribute.
  TfRef<List<String>> get vpcSubnetIds =>
      TfRef.attribute<List<String>>(this, 'vpc_subnet_ids');

  /// Reference to `db_resource_id` attribute.
  TfRef<String> get dbResourceId =>
      TfRef.attribute<String>(this, 'db_resource_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `retention_days` attribute.
  TfRef<num> get retentionDays => TfRef.attribute<num>(this, 'retention_days');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
