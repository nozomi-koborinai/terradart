// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../directory_service/aws_directory_service_directory.dart'
    show AwsDirectoryServiceDirectory;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../fsx/aws_fsx_backup.dart' show AwsFsxBackup;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_fsx_windows_file_system`.
const Set<String> _awsFsxWindowsFileSystemSensitive = <String>{
  'self_managed_active_directory.password',
  'self_managed_active_directory.password_wo',
};

/// Fsx Windows File System Deployment enum for `deployment_type`.
extension type const FsxWindowsFileSystemDeploymentType._(TfArg<String> _)
    implements TfArg<String> {
  FsxWindowsFileSystemDeploymentType.variable(String name)
    : this._(TfArg.variable(name));
  FsxWindowsFileSystemDeploymentType.expression(String template)
    : this._(TfArg.expression(template));
  const FsxWindowsFileSystemDeploymentType.arg(TfArg<String> arg) : this._(arg);

  static const multiAz1 = FsxWindowsFileSystemDeploymentType._(
    TfArgLiteral('MULTI_AZ_1'),
  );
  static const singleAz1 = FsxWindowsFileSystemDeploymentType._(
    TfArgLiteral('SINGLE_AZ_1'),
  );
  static const singleAz2 = FsxWindowsFileSystemDeploymentType._(
    TfArgLiteral('SINGLE_AZ_2'),
  );

  static const List<FsxWindowsFileSystemDeploymentType> values = [
    multiAz1,
    singleAz1,
    singleAz2,
  ];
}

/// Fsx Windows File System Network enum for `network_type`.
extension type const FsxWindowsFileSystemNetworkType._(TfArg<String> _)
    implements TfArg<String> {
  FsxWindowsFileSystemNetworkType.variable(String name)
    : this._(TfArg.variable(name));
  FsxWindowsFileSystemNetworkType.expression(String template)
    : this._(TfArg.expression(template));
  const FsxWindowsFileSystemNetworkType.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = FsxWindowsFileSystemNetworkType._(TfArgLiteral('IPV4'));
  static const dual = FsxWindowsFileSystemNetworkType._(TfArgLiteral('DUAL'));

  static const List<FsxWindowsFileSystemNetworkType> values = [ipv4, dual];
}

/// Fsx Windows File System Storage enum for `storage_type`.
extension type const FsxWindowsFileSystemStorageType._(TfArg<String> _)
    implements TfArg<String> {
  FsxWindowsFileSystemStorageType.variable(String name)
    : this._(TfArg.variable(name));
  FsxWindowsFileSystemStorageType.expression(String template)
    : this._(TfArg.expression(template));
  const FsxWindowsFileSystemStorageType.arg(TfArg<String> arg) : this._(arg);

  static const ssd = FsxWindowsFileSystemStorageType._(TfArgLiteral('SSD'));
  static const hdd = FsxWindowsFileSystemStorageType._(TfArgLiteral('HDD'));
  static const intelligentTiering = FsxWindowsFileSystemStorageType._(
    TfArgLiteral('INTELLIGENT_TIERING'),
  );

  static const List<FsxWindowsFileSystemStorageType> values = [
    ssd,
    hdd,
    intelligentTiering,
  ];
}

/// At most one of `active_directory_id`, `self_managed_active_directory` on `aws_fsx_windows_file_system`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.activeDirectoryId(...)`.
sealed class FsxWindowsFileSystemActiveDirectory {
  const FsxWindowsFileSystemActiveDirectory();

  /// Sets `active_directory_id`.
  const factory FsxWindowsFileSystemActiveDirectory.activeDirectoryId(
    RefTo<AwsDirectoryServiceDirectory> activeDirectoryId,
  ) = FsxWindowsFileSystemActiveDirectoryId;

  /// Sets `self_managed_active_directory`.
  const factory FsxWindowsFileSystemActiveDirectory.selfManagedActiveDirectory(
    FsxWindowsFileSystemSelfManagedActiveDirectory selfManagedActiveDirectory,
  ) = FsxWindowsFileSystemSelfManagedActiveDirectoryChoice;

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

/// The [FsxWindowsFileSystemActiveDirectory.activeDirectoryId] choice: sets `active_directory_id`.
final class FsxWindowsFileSystemActiveDirectoryId
    extends FsxWindowsFileSystemActiveDirectory {
  const FsxWindowsFileSystemActiveDirectoryId(this.activeDirectoryId);

  final RefTo<AwsDirectoryServiceDirectory> activeDirectoryId;

  @internal
  @override
  String get blockKey => 'active_directory_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'active_directory_id': activeDirectoryId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'active_directory_id': activeDirectoryId.encodeAs('id'),
  };
}

/// The [FsxWindowsFileSystemActiveDirectory.selfManagedActiveDirectory] choice: sets `self_managed_active_directory`.
final class FsxWindowsFileSystemSelfManagedActiveDirectoryChoice
    extends FsxWindowsFileSystemActiveDirectory {
  const FsxWindowsFileSystemSelfManagedActiveDirectoryChoice(
    this.selfManagedActiveDirectory,
  );

  final FsxWindowsFileSystemSelfManagedActiveDirectory
  selfManagedActiveDirectory;

  @internal
  @override
  String get blockKey => 'self_managed_active_directory';

  @internal
  @override
  Map<String, Object?> encode() => {
    'self_managed_active_directory': selfManagedActiveDirectory.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'self_managed_active_directory': TfArg.literal(
      selfManagedActiveDirectory.encode(),
    ),
  };
}

/// Typed helper for the `audit_log_configuration` block of
/// `aws_fsx_windows_file_system` (derived from provider schema).
@immutable
final class FsxWindowsFileSystemAuditLogConfiguration {
  const FsxWindowsFileSystemAuditLogConfiguration({
    this.auditLogDestination,
    this.fileAccessAuditLogLevel,
    this.fileShareAccessAuditLogLevel,
  });

  final RefTo<AwsCloudwatchLogGroup>? auditLogDestination;

  final FsxWindowsFileSystemFileAccessAuditLogLevel? fileAccessAuditLogLevel;

  final FsxWindowsFileSystemFileShareAccessAuditLogLevel?
  fileShareAccessAuditLogLevel;

  @internal
  Map<String, Object?> encode() => {
    'audit_log_destination': ?auditLogDestination?.encodeAs('arn').toTfJson(),
    'file_access_audit_log_level': ?fileAccessAuditLogLevel?.toTfJson(),
    'file_share_access_audit_log_level': ?fileShareAccessAuditLogLevel
        ?.toTfJson(),
  };
}

/// `file_access_audit_log_level` — derived from the provider schema description.
extension type const FsxWindowsFileSystemFileAccessAuditLogLevel._(
  TfArg<String> _
)
    implements TfArg<String> {
  FsxWindowsFileSystemFileAccessAuditLogLevel.variable(String name)
    : this._(TfArg.variable(name));
  FsxWindowsFileSystemFileAccessAuditLogLevel.expression(String template)
    : this._(TfArg.expression(template));
  const FsxWindowsFileSystemFileAccessAuditLogLevel.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = FsxWindowsFileSystemFileAccessAuditLogLevel._(
    TfArgLiteral('DISABLED'),
  );
  static const successOnly = FsxWindowsFileSystemFileAccessAuditLogLevel._(
    TfArgLiteral('SUCCESS_ONLY'),
  );
  static const failureOnly = FsxWindowsFileSystemFileAccessAuditLogLevel._(
    TfArgLiteral('FAILURE_ONLY'),
  );
  static const successAndFailure =
      FsxWindowsFileSystemFileAccessAuditLogLevel._(
        TfArgLiteral('SUCCESS_AND_FAILURE'),
      );

  static const List<FsxWindowsFileSystemFileAccessAuditLogLevel> values = [
    disabled,
    successOnly,
    failureOnly,
    successAndFailure,
  ];
}

/// `file_share_access_audit_log_level` — derived from the provider schema description.
extension type const FsxWindowsFileSystemFileShareAccessAuditLogLevel._(
  TfArg<String> _
)
    implements TfArg<String> {
  FsxWindowsFileSystemFileShareAccessAuditLogLevel.variable(String name)
    : this._(TfArg.variable(name));
  FsxWindowsFileSystemFileShareAccessAuditLogLevel.expression(String template)
    : this._(TfArg.expression(template));
  const FsxWindowsFileSystemFileShareAccessAuditLogLevel.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = FsxWindowsFileSystemFileShareAccessAuditLogLevel._(
    TfArgLiteral('DISABLED'),
  );
  static const successOnly = FsxWindowsFileSystemFileShareAccessAuditLogLevel._(
    TfArgLiteral('SUCCESS_ONLY'),
  );
  static const failureOnly = FsxWindowsFileSystemFileShareAccessAuditLogLevel._(
    TfArgLiteral('FAILURE_ONLY'),
  );
  static const successAndFailure =
      FsxWindowsFileSystemFileShareAccessAuditLogLevel._(
        TfArgLiteral('SUCCESS_AND_FAILURE'),
      );

  static const List<FsxWindowsFileSystemFileShareAccessAuditLogLevel> values = [
    disabled,
    successOnly,
    failureOnly,
    successAndFailure,
  ];
}

/// Typed helper for the `disk_iops_configuration` block of
/// `aws_fsx_windows_file_system` (derived from provider schema).
@immutable
final class FsxWindowsFileSystemDiskIopsConfiguration {
  const FsxWindowsFileSystemDiskIopsConfiguration({this.iops, this.mode});

  final TfArg<num>? iops;

  final FsxWindowsFileSystemMode? mode;

  @internal
  Map<String, Object?> encode() => {
    'iops': ?iops?.toTfJson(),
    'mode': ?mode?.toTfJson(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const FsxWindowsFileSystemMode._(TfArg<String> _)
    implements TfArg<String> {
  FsxWindowsFileSystemMode.variable(String name) : this._(TfArg.variable(name));
  FsxWindowsFileSystemMode.expression(String template)
    : this._(TfArg.expression(template));
  const FsxWindowsFileSystemMode.arg(TfArg<String> arg) : this._(arg);

  static const automatic = FsxWindowsFileSystemMode._(
    TfArgLiteral('AUTOMATIC'),
  );
  static const userProvisioned = FsxWindowsFileSystemMode._(
    TfArgLiteral('USER_PROVISIONED'),
  );

  static const List<FsxWindowsFileSystemMode> values = [
    automatic,
    userProvisioned,
  ];
}

/// Typed helper for the `self_managed_active_directory` block of
/// `aws_fsx_windows_file_system` (derived from provider schema).
@immutable
final class FsxWindowsFileSystemSelfManagedActiveDirectory {
  const FsxWindowsFileSystemSelfManagedActiveDirectory({
    required this.dnsIps,
    this.domainJoinServiceAccountSecret,
    required this.domainName,
    this.fileSystemAdministratorsGroup,
    this.organizationalUnitDistinguishedName,
    this.password,
    this.passwordWo,
    this.passwordWoVersion,
    this.username,
  });

  final TfArg<List<String>> dnsIps;

  final RefTo<AwsSecretsmanagerSecret>? domainJoinServiceAccountSecret;

  final RefTo<AwsDirectoryServiceDirectory> domainName;

  final TfArg<String>? fileSystemAdministratorsGroup;

  final TfArg<String>? organizationalUnitDistinguishedName;

  final Sensitive<String>? password;

  final Sensitive<String>? passwordWo;

  final TfArg<num>? passwordWoVersion;

  final TfArg<String>? username;

  @internal
  Map<String, Object?> encode() => {
    'dns_ips': dnsIps.toTfJson(),
    'domain_join_service_account_secret': ?domainJoinServiceAccountSecret
        ?.encodeAs('arn')
        .toTfJson(),
    'domain_name': domainName.encodeAs('name').toTfJson(),
    'file_system_administrators_group': ?fileSystemAdministratorsGroup
        ?.toTfJson(),
    'organizational_unit_distinguished_name':
        ?organizationalUnitDistinguishedName?.toTfJson(),
    'password': ?password?.toTfJson(),
    'password_wo': ?passwordWo?.toTfJson(),
    'password_wo_version': ?passwordWoVersion?.toTfJson(),
    'username': ?username?.toTfJson(),
  };
}

/// Factory wrapper for `aws_fsx_windows_file_system`.
final class AwsFsxWindowsFileSystem extends Resource {
  AwsFsxWindowsFileSystem(
    super.localName, {
    FsxWindowsFileSystemActiveDirectory? activeDirectory,
    TfArg<List<String>>? aliases,
    TfArg<num>? automaticBackupRetentionDays,
    RefTo<AwsFsxBackup>? backupId,
    TfArg<bool>? copyTagsToBackups,
    TfArg<String>? dailyAutomaticBackupStartTime,
    FsxWindowsFileSystemDeploymentType? deploymentType,
    TfArg<Map<String, String>>? finalBackupTags,
    RefTo<AwsKmsKey>? kmsKeyId,
    FsxWindowsFileSystemNetworkType? networkType,
    RefTo<AwsSubnet>? preferredSubnetId,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupIds,
    TfArg<bool>? skipFinalBackup,
    TfArg<num>? storageCapacity,
    FsxWindowsFileSystemStorageType? storageType,
    required TfArg<List<RefTo<AwsSubnet>>> subnetIds,
    TfArg<Map<String, String>>? tags,
    required TfArg<num> throughputCapacity,
    TfArg<String>? weeklyMaintenanceStartTime,
    FsxWindowsFileSystemAuditLogConfiguration? auditLogConfiguration,
    FsxWindowsFileSystemDiskIopsConfiguration? diskIopsConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?activeDirectory?.argMap,
           'aliases': ?aliases,
           'automatic_backup_retention_days': ?automaticBackupRetentionDays,
           'backup_id': ?backupId?.encodeAs('id'),
           'copy_tags_to_backups': ?copyTagsToBackups,
           'daily_automatic_backup_start_time': ?dailyAutomaticBackupStartTime,
           'deployment_type': ?deploymentType,
           'final_backup_tags': ?finalBackupTags,
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           'network_type': ?networkType,
           'preferred_subnet_id': ?preferredSubnetId?.encodeAs('id'),
           'region': ?region,
           'security_group_ids': ?securityGroupIds?.encodeAs('id'),
           'skip_final_backup': ?skipFinalBackup,
           'storage_capacity': ?storageCapacity,
           'storage_type': ?storageType,
           'subnet_ids': subnetIds.encodeAs('id'),
           'tags': ?tags,
           'throughput_capacity': throughputCapacity,
           'weekly_maintenance_start_time': ?weeklyMaintenanceStartTime,
           if (auditLogConfiguration != null)
             'audit_log_configuration': TfArg.literal(
               auditLogConfiguration.encode(),
             ),
           if (diskIopsConfiguration != null)
             'disk_iops_configuration': TfArg.literal(
               diskIopsConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_fsx_windows_file_system';

  @override
  Set<String> get sensitiveFields => _awsFsxWindowsFileSystemSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsFsxWindowsFileSystem>`.
  RefTo<AwsFsxWindowsFileSystem> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `dns_name` attribute.
  TfRef<String> get dnsName => TfRef.attribute<String>(this, 'dns_name');

  /// Reference to `network_interface_ids` attribute.
  TfRef<List<String>> get networkInterfaceIds =>
      TfRef.attribute<List<String>>(this, 'network_interface_ids');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `preferred_file_server_ip` attribute.
  TfRef<String> get preferredFileServerIp =>
      TfRef.attribute<String>(this, 'preferred_file_server_ip');

  /// Reference to `remote_administration_endpoint` attribute.
  TfRef<String> get remoteAdministrationEndpoint =>
      TfRef.attribute<String>(this, 'remote_administration_endpoint');

  /// Reference to `vpc_id` attribute.
  TfRef<String> get vpcId => TfRef.attribute<String>(this, 'vpc_id');

  /// Reference to `active_directory_id` attribute.
  TfRef<String> get activeDirectoryId =>
      TfRef.attribute<String>(this, 'active_directory_id');

  /// Reference to `aliases` attribute.
  TfRef<List<String>> get aliases =>
      TfRef.attribute<List<String>>(this, 'aliases');

  /// Reference to `automatic_backup_retention_days` attribute.
  TfRef<num> get automaticBackupRetentionDays =>
      TfRef.attribute<num>(this, 'automatic_backup_retention_days');

  /// Reference to `backup_id` attribute.
  TfRef<String> get backupId => TfRef.attribute<String>(this, 'backup_id');

  /// Reference to `copy_tags_to_backups` attribute.
  TfRef<bool> get copyTagsToBackups =>
      TfRef.attribute<bool>(this, 'copy_tags_to_backups');

  /// Reference to `daily_automatic_backup_start_time` attribute.
  TfRef<String> get dailyAutomaticBackupStartTime =>
      TfRef.attribute<String>(this, 'daily_automatic_backup_start_time');

  /// Reference to `deployment_type` attribute.
  TfRef<String> get deploymentType =>
      TfRef.attribute<String>(this, 'deployment_type');

  /// Reference to `final_backup_tags` attribute.
  TfRef<Map<String, String>> get finalBackupTags =>
      TfRef.attribute<Map<String, String>>(this, 'final_backup_tags');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `network_type` attribute.
  TfRef<String> get networkType =>
      TfRef.attribute<String>(this, 'network_type');

  /// Reference to `preferred_subnet_id` attribute.
  TfRef<String> get preferredSubnetId =>
      TfRef.attribute<String>(this, 'preferred_subnet_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_group_ids` attribute.
  TfRef<List<String>> get securityGroupIds =>
      TfRef.attribute<List<String>>(this, 'security_group_ids');

  /// Reference to `skip_final_backup` attribute.
  TfRef<bool> get skipFinalBackup =>
      TfRef.attribute<bool>(this, 'skip_final_backup');

  /// Reference to `storage_capacity` attribute.
  TfRef<num> get storageCapacity =>
      TfRef.attribute<num>(this, 'storage_capacity');

  /// Reference to `storage_type` attribute.
  TfRef<String> get storageType =>
      TfRef.attribute<String>(this, 'storage_type');

  /// Reference to `subnet_ids` attribute.
  TfRef<List<String>> get subnetIds =>
      TfRef.attribute<List<String>>(this, 'subnet_ids');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `throughput_capacity` attribute.
  TfRef<num> get throughputCapacity =>
      TfRef.attribute<num>(this, 'throughput_capacity');

  /// Reference to `weekly_maintenance_start_time` attribute.
  TfRef<String> get weeklyMaintenanceStartTime =>
      TfRef.attribute<String>(this, 'weekly_maintenance_start_time');
}
