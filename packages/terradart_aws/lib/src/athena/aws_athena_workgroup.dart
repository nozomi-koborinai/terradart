// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_athena_workgroup`.
const Set<String> _awsAthenaWorkgroupSensitive = <String>{};

/// Athena Workgroup enum for `state`.
extension type const AthenaWorkgroupState._(TfArg<String> _)
    implements TfArg<String> {
  AthenaWorkgroupState.variable(String name) : this._(TfArg.variable(name));
  AthenaWorkgroupState.expression(String template)
    : this._(TfArg.expression(template));
  const AthenaWorkgroupState.arg(TfArg<String> arg) : this._(arg);

  static const enabled = AthenaWorkgroupState._(TfArgLiteral('ENABLED'));
  static const disabled = AthenaWorkgroupState._(TfArgLiteral('DISABLED'));

  static const List<AthenaWorkgroupState> values = [enabled, disabled];
}

/// Typed helper for the `configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupConfiguration {
  const AthenaWorkgroupConfiguration({
    this.bytesScannedCutoffPerQuery,
    this.enableMinimumEncryptionConfiguration,
    this.enforceWorkgroupConfiguration,
    this.executionRole,
    this.publishCloudwatchMetricsEnabled,
    this.requesterPaysEnabled,
    this.customerContentEncryptionConfiguration,
    this.engineVersion,
    this.identityCenterConfiguration,
    this.managedQueryResultsConfiguration,
    this.monitoringConfiguration,
    this.queryResultsS3AccessGrantsConfiguration,
    this.resultConfiguration,
  });

  final TfArg<num>? bytesScannedCutoffPerQuery;

  final TfArg<bool>? enableMinimumEncryptionConfiguration;

  final TfArg<bool>? enforceWorkgroupConfiguration;

  final RefTo<AwsIamRole>? executionRole;

  final TfArg<bool>? publishCloudwatchMetricsEnabled;

  final TfArg<bool>? requesterPaysEnabled;

  final AthenaWorkgroupCustomerContentEncryptionConfiguration?
  customerContentEncryptionConfiguration;

  final AthenaWorkgroupEngineVersion? engineVersion;

  final AthenaWorkgroupIdentityCenterConfiguration? identityCenterConfiguration;

  final AthenaWorkgroupManagedQueryResultsConfiguration?
  managedQueryResultsConfiguration;

  final AthenaWorkgroupMonitoringConfiguration? monitoringConfiguration;

  final AthenaWorkgroupQueryResultsS3AccessGrantsConfiguration?
  queryResultsS3AccessGrantsConfiguration;

  final AthenaWorkgroupResultConfiguration? resultConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'bytes_scanned_cutoff_per_query': ?bytesScannedCutoffPerQuery?.toTfJson(),
    'enable_minimum_encryption_configuration':
        ?enableMinimumEncryptionConfiguration?.toTfJson(),
    'enforce_workgroup_configuration': ?enforceWorkgroupConfiguration
        ?.toTfJson(),
    'execution_role': ?executionRole?.encodeAs('arn').toTfJson(),
    'publish_cloudwatch_metrics_enabled': ?publishCloudwatchMetricsEnabled
        ?.toTfJson(),
    'requester_pays_enabled': ?requesterPaysEnabled?.toTfJson(),
    'customer_content_encryption_configuration':
        ?customerContentEncryptionConfiguration?.encode(),
    'engine_version': ?engineVersion?.encode(),
    'identity_center_configuration': ?identityCenterConfiguration?.encode(),
    'managed_query_results_configuration': ?managedQueryResultsConfiguration
        ?.encode(),
    'monitoring_configuration': ?monitoringConfiguration?.encode(),
    'query_results_s3_access_grants_configuration':
        ?queryResultsS3AccessGrantsConfiguration?.encode(),
    'result_configuration': ?resultConfiguration?.encode(),
  };
}

/// Typed helper for the `configuration.customer_content_encryption_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupCustomerContentEncryptionConfiguration {
  const AthenaWorkgroupCustomerContentEncryptionConfiguration({this.kmsKey});

  final RefTo<AwsKmsKey>? kmsKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key': ?kmsKey?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `configuration.engine_version` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupEngineVersion {
  const AthenaWorkgroupEngineVersion({this.selectedEngineVersion});

  final TfArg<String>? selectedEngineVersion;

  @internal
  Map<String, Object?> encode() => {
    'selected_engine_version': ?selectedEngineVersion?.toTfJson(),
  };
}

/// Typed helper for the `configuration.identity_center_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupIdentityCenterConfiguration {
  const AthenaWorkgroupIdentityCenterConfiguration({
    this.enableIdentityCenter,
    this.identityCenterInstanceArn,
  });

  final TfArg<bool>? enableIdentityCenter;

  final TfArg<String>? identityCenterInstanceArn;

  @internal
  Map<String, Object?> encode() => {
    'enable_identity_center': ?enableIdentityCenter?.toTfJson(),
    'identity_center_instance_arn': ?identityCenterInstanceArn?.toTfJson(),
  };
}

/// Typed helper for the `configuration.managed_query_results_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupManagedQueryResultsConfiguration {
  const AthenaWorkgroupManagedQueryResultsConfiguration({
    this.enabled,
    this.encryptionConfiguration,
  });

  final TfArg<bool>? enabled;

  final AthenaWorkgroupManagedQueryResultsConfigurationEncryptionConfiguration?
  encryptionConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'encryption_configuration': ?encryptionConfiguration?.encode(),
  };
}

/// Typed helper for the `configuration.managed_query_results_configuration.encryption_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupManagedQueryResultsConfigurationEncryptionConfiguration {
  const AthenaWorkgroupManagedQueryResultsConfigurationEncryptionConfiguration({
    this.kmsKey,
  });

  final RefTo<AwsKmsKey>? kmsKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key': ?kmsKey?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `configuration.monitoring_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupMonitoringConfiguration {
  const AthenaWorkgroupMonitoringConfiguration({
    this.cloudWatchLoggingConfiguration,
    this.managedLoggingConfiguration,
    this.s3LoggingConfiguration,
  });

  final AthenaWorkgroupCloudWatchLoggingConfiguration?
  cloudWatchLoggingConfiguration;

  final AthenaWorkgroupManagedLoggingConfiguration? managedLoggingConfiguration;

  final AthenaWorkgroupS3LoggingConfiguration? s3LoggingConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'cloud_watch_logging_configuration': ?cloudWatchLoggingConfiguration
        ?.encode(),
    'managed_logging_configuration': ?managedLoggingConfiguration?.encode(),
    's3_logging_configuration': ?s3LoggingConfiguration?.encode(),
  };
}

/// Typed helper for the `configuration.monitoring_configuration.cloud_watch_logging_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupCloudWatchLoggingConfiguration {
  const AthenaWorkgroupCloudWatchLoggingConfiguration({
    required this.enabled,
    this.logGroup,
    this.logStreamNamePrefix,
    this.logType,
  });

  final TfArg<bool> enabled;

  final RefTo<AwsCloudwatchLogGroup>? logGroup;

  final TfArg<String>? logStreamNamePrefix;

  final List<AthenaWorkgroupLogType>? logType;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'log_group': ?logGroup?.encodeAs('name').toTfJson(),
    'log_stream_name_prefix': ?logStreamNamePrefix?.toTfJson(),
    if (logType != null) 'log_type': [for (final e in logType!) e.encode()],
  };
}

/// Typed helper for the `configuration.monitoring_configuration.cloud_watch_logging_configuration.log_type` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupLogType {
  const AthenaWorkgroupLogType({required this.key, required this.values});

  final TfArg<String> key;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `configuration.monitoring_configuration.managed_logging_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupManagedLoggingConfiguration {
  const AthenaWorkgroupManagedLoggingConfiguration({
    required this.enabled,
    this.kmsKey,
  });

  final TfArg<bool> enabled;

  final RefTo<AwsKmsKey>? kmsKey;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'kms_key': ?kmsKey?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `configuration.monitoring_configuration.s3_logging_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupS3LoggingConfiguration {
  const AthenaWorkgroupS3LoggingConfiguration({
    required this.enabled,
    this.kmsKey,
    this.logLocation,
  });

  final TfArg<bool> enabled;

  final RefTo<AwsKmsKey>? kmsKey;

  final TfArg<String>? logLocation;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'kms_key': ?kmsKey?.encodeAs('arn').toTfJson(),
    'log_location': ?logLocation?.toTfJson(),
  };
}

/// Typed helper for the `configuration.query_results_s3_access_grants_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupQueryResultsS3AccessGrantsConfiguration {
  const AthenaWorkgroupQueryResultsS3AccessGrantsConfiguration({
    required this.authenticationType,
    this.createUserLevelPrefix,
    required this.enableS3AccessGrants,
  });

  final AthenaWorkgroupAuthenticationType authenticationType;

  final TfArg<bool>? createUserLevelPrefix;

  final TfArg<bool> enableS3AccessGrants;

  @internal
  Map<String, Object?> encode() => {
    'authentication_type': authenticationType.toTfJson(),
    'create_user_level_prefix': ?createUserLevelPrefix?.toTfJson(),
    'enable_s3_access_grants': enableS3AccessGrants.toTfJson(),
  };
}

/// `authentication_type` — derived from the provider schema description.
extension type const AthenaWorkgroupAuthenticationType._(TfArg<String> _)
    implements TfArg<String> {
  AthenaWorkgroupAuthenticationType.variable(String name)
    : this._(TfArg.variable(name));
  AthenaWorkgroupAuthenticationType.expression(String template)
    : this._(TfArg.expression(template));
  const AthenaWorkgroupAuthenticationType.arg(TfArg<String> arg) : this._(arg);

  static const directoryIdentity = AthenaWorkgroupAuthenticationType._(
    TfArgLiteral('DIRECTORY_IDENTITY'),
  );

  static const List<AthenaWorkgroupAuthenticationType> values = [
    directoryIdentity,
  ];
}

/// Typed helper for the `configuration.result_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupResultConfiguration {
  const AthenaWorkgroupResultConfiguration({
    this.expectedBucketOwner,
    this.outputLocation,
    this.aclConfiguration,
    this.encryptionConfiguration,
  });

  final TfArg<String>? expectedBucketOwner;

  final TfArg<String>? outputLocation;

  final AthenaWorkgroupAclConfiguration? aclConfiguration;

  final AthenaWorkgroupResultConfigurationEncryptionConfiguration?
  encryptionConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'expected_bucket_owner': ?expectedBucketOwner?.toTfJson(),
    'output_location': ?outputLocation?.toTfJson(),
    'acl_configuration': ?aclConfiguration?.encode(),
    'encryption_configuration': ?encryptionConfiguration?.encode(),
  };
}

/// Typed helper for the `configuration.result_configuration.acl_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupAclConfiguration {
  const AthenaWorkgroupAclConfiguration({required this.s3AclOption});

  final AthenaWorkgroupS3AclOption s3AclOption;

  @internal
  Map<String, Object?> encode() => {'s3_acl_option': s3AclOption.toTfJson()};
}

/// `s3_acl_option` — derived from the provider schema description.
extension type const AthenaWorkgroupS3AclOption._(TfArg<String> _)
    implements TfArg<String> {
  AthenaWorkgroupS3AclOption.variable(String name)
    : this._(TfArg.variable(name));
  AthenaWorkgroupS3AclOption.expression(String template)
    : this._(TfArg.expression(template));
  const AthenaWorkgroupS3AclOption.arg(TfArg<String> arg) : this._(arg);

  static const bucketOwnerFullControl = AthenaWorkgroupS3AclOption._(
    TfArgLiteral('BUCKET_OWNER_FULL_CONTROL'),
  );

  static const List<AthenaWorkgroupS3AclOption> values = [
    bucketOwnerFullControl,
  ];
}

/// Typed helper for the `configuration.result_configuration.encryption_configuration` block of
/// `aws_athena_workgroup` (derived from provider schema).
@immutable
final class AthenaWorkgroupResultConfigurationEncryptionConfiguration {
  const AthenaWorkgroupResultConfigurationEncryptionConfiguration({
    this.encryptionOption,
    this.kmsKeyArn,
  });

  final AthenaWorkgroupEncryptionOption? encryptionOption;

  final RefTo<AwsKmsKey>? kmsKeyArn;

  @internal
  Map<String, Object?> encode() => {
    'encryption_option': ?encryptionOption?.toTfJson(),
    'kms_key_arn': ?kmsKeyArn?.encodeAs('arn').toTfJson(),
  };
}

/// `encryption_option` — derived from the provider schema description.
extension type const AthenaWorkgroupEncryptionOption._(TfArg<String> _)
    implements TfArg<String> {
  AthenaWorkgroupEncryptionOption.variable(String name)
    : this._(TfArg.variable(name));
  AthenaWorkgroupEncryptionOption.expression(String template)
    : this._(TfArg.expression(template));
  const AthenaWorkgroupEncryptionOption.arg(TfArg<String> arg) : this._(arg);

  static const sseS3 = AthenaWorkgroupEncryptionOption._(
    TfArgLiteral('SSE_S3'),
  );
  static const sseKms = AthenaWorkgroupEncryptionOption._(
    TfArgLiteral('SSE_KMS'),
  );
  static const cseKms = AthenaWorkgroupEncryptionOption._(
    TfArgLiteral('CSE_KMS'),
  );

  static const List<AthenaWorkgroupEncryptionOption> values = [
    sseS3,
    sseKms,
    cseKms,
  ];
}

/// Factory wrapper for `aws_athena_workgroup`.
final class AwsAthenaWorkgroup extends Resource {
  AwsAthenaWorkgroup(
    super.localName, {
    TfArg<String>? description,
    TfArg<bool>? forceDestroy,
    required TfArg<String> name,
    TfArg<String>? region,
    AthenaWorkgroupState? state,
    TfArg<Map<String, String>>? tags,
    AthenaWorkgroupConfiguration? configuration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'force_destroy': ?forceDestroy,
           'name': name,
           'region': ?region,
           'state': ?state,
           'tags': ?tags,
           if (configuration != null)
             'configuration': TfArg.literal(configuration.encode()),
         },
       );

  static const String tfType = 'aws_athena_workgroup';

  @override
  Set<String> get sensitiveFields => _awsAthenaWorkgroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAthenaWorkgroup>`.
  RefTo<AwsAthenaWorkgroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `force_destroy` attribute.
  TfRef<bool> get forceDestroy => TfRef.attribute<bool>(this, 'force_destroy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
