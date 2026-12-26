// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;
import '../memorystore/google_memorystore_acl_policy.dart'
    show GoogleMemorystoreAclPolicy;
import '../privateca/google_privateca_ca_pool.dart' show GooglePrivatecaCaPool;

/// Sensitive field paths for `google_memorystore_instance`.
const Set<String> _googleMemorystoreInstanceSensitive = <String>{};

/// Memorystore Instance Authorization enum for `authorization_mode`.
extension type const MemorystoreInstanceAuthorizationMode._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceAuthorizationMode.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceAuthorizationMode.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceAuthorizationMode.arg(TfArg<String> arg)
    : this._(arg);

  static const authDisabled = MemorystoreInstanceAuthorizationMode._(
    TfArgLiteral('AUTH_DISABLED'),
  );
  static const iamAuth = MemorystoreInstanceAuthorizationMode._(
    TfArgLiteral('IAM_AUTH'),
  );
  static const tokenAuth = MemorystoreInstanceAuthorizationMode._(
    TfArgLiteral('TOKEN_AUTH'),
  );

  static const List<MemorystoreInstanceAuthorizationMode> values = [
    authDisabled,
    iamAuth,
    tokenAuth,
  ];
}

/// Memorystore Instance enum for `mode`.
extension type const MemorystoreInstanceMode._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceMode.variable(String name) : this._(TfArg.variable(name));
  MemorystoreInstanceMode.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceMode.arg(TfArg<String> arg) : this._(arg);

  static const cluster = MemorystoreInstanceMode._(TfArgLiteral('CLUSTER'));
  static const clusterDisabled = MemorystoreInstanceMode._(
    TfArgLiteral('CLUSTER_DISABLED'),
  );

  static const List<MemorystoreInstanceMode> values = [
    cluster,
    clusterDisabled,
  ];
}

/// Memorystore Instance Node enum for `node_type`.
extension type const MemorystoreInstanceNodeType._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceNodeType.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceNodeType.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceNodeType.arg(TfArg<String> arg) : this._(arg);

  static const sharedCoreNano = MemorystoreInstanceNodeType._(
    TfArgLiteral('SHARED_CORE_NANO'),
  );
  static const customPico = MemorystoreInstanceNodeType._(
    TfArgLiteral('CUSTOM_PICO'),
  );
  static const customMicro = MemorystoreInstanceNodeType._(
    TfArgLiteral('CUSTOM_MICRO'),
  );
  static const customMini = MemorystoreInstanceNodeType._(
    TfArgLiteral('CUSTOM_MINI'),
  );
  static const highmemMedium = MemorystoreInstanceNodeType._(
    TfArgLiteral('HIGHMEM_MEDIUM'),
  );
  static const highcpuMedium = MemorystoreInstanceNodeType._(
    TfArgLiteral('HIGHCPU_MEDIUM'),
  );
  static const highmemXlarge = MemorystoreInstanceNodeType._(
    TfArgLiteral('HIGHMEM_XLARGE'),
  );
  static const standardSmall = MemorystoreInstanceNodeType._(
    TfArgLiteral('STANDARD_SMALL'),
  );
  static const standardLarge = MemorystoreInstanceNodeType._(
    TfArgLiteral('STANDARD_LARGE'),
  );
  static const highmem2xlarge = MemorystoreInstanceNodeType._(
    TfArgLiteral('HIGHMEM_2XLARGE'),
  );

  static const List<MemorystoreInstanceNodeType> values = [
    sharedCoreNano,
    customPico,
    customMicro,
    customMini,
    highmemMedium,
    highcpuMedium,
    highmemXlarge,
    standardSmall,
    standardLarge,
    highmem2xlarge,
  ];
}

/// Memorystore Instance Server Ca enum for `server_ca_mode`.
extension type const MemorystoreInstanceServerCaMode._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceServerCaMode.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceServerCaMode.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceServerCaMode.arg(TfArg<String> arg) : this._(arg);

  static const googleManagedPerInstanceCa = MemorystoreInstanceServerCaMode._(
    TfArgLiteral('GOOGLE_MANAGED_PER_INSTANCE_CA'),
  );
  static const googleManagedSharedCa = MemorystoreInstanceServerCaMode._(
    TfArgLiteral('GOOGLE_MANAGED_SHARED_CA'),
  );
  static const customerManagedCasCa = MemorystoreInstanceServerCaMode._(
    TfArgLiteral('CUSTOMER_MANAGED_CAS_CA'),
  );
  static const serverCaModeUnspecified = MemorystoreInstanceServerCaMode._(
    TfArgLiteral('SERVER_CA_MODE_UNSPECIFIED'),
  );

  static const List<MemorystoreInstanceServerCaMode> values = [
    googleManagedPerInstanceCa,
    googleManagedSharedCa,
    customerManagedCasCa,
    serverCaModeUnspecified,
  ];
}

/// Memorystore Instance Transit Encryption enum for `transit_encryption_mode`.
extension type const MemorystoreInstanceTransitEncryptionMode._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceTransitEncryptionMode.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceTransitEncryptionMode.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceTransitEncryptionMode.arg(TfArg<String> arg)
    : this._(arg);

  static const transitEncryptionDisabled =
      MemorystoreInstanceTransitEncryptionMode._(
        TfArgLiteral('TRANSIT_ENCRYPTION_DISABLED'),
      );
  static const serverAuthentication =
      MemorystoreInstanceTransitEncryptionMode._(
        TfArgLiteral('SERVER_AUTHENTICATION'),
      );

  static const List<MemorystoreInstanceTransitEncryptionMode> values = [
    transitEncryptionDisabled,
    serverAuthentication,
  ];
}

/// At most one of `gcs_source`, `managed_backup_source` on `google_memorystore_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.gcsSource(...)`.
sealed class MemorystoreInstanceSource {
  const MemorystoreInstanceSource();

  /// Sets `gcs_source`.
  const factory MemorystoreInstanceSource.gcsSource(
    MemorystoreInstanceGcsSource gcsSource,
  ) = MemorystoreInstanceGcsSourceChoice;

  /// Sets `managed_backup_source`.
  const factory MemorystoreInstanceSource.managedBackupSource(
    MemorystoreInstanceManagedBackupSource managedBackupSource,
  ) = MemorystoreInstanceManagedBackupSourceChoice;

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

/// The [MemorystoreInstanceSource.gcsSource] choice: sets `gcs_source`.
final class MemorystoreInstanceGcsSourceChoice
    extends MemorystoreInstanceSource {
  const MemorystoreInstanceGcsSourceChoice(this.gcsSource);

  final MemorystoreInstanceGcsSource gcsSource;

  @internal
  @override
  String get blockKey => 'gcs_source';

  @internal
  @override
  Map<String, Object?> encode() => {'gcs_source': gcsSource.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'gcs_source': TfArg.literal(gcsSource.encode()),
  };
}

/// The [MemorystoreInstanceSource.managedBackupSource] choice: sets `managed_backup_source`.
final class MemorystoreInstanceManagedBackupSourceChoice
    extends MemorystoreInstanceSource {
  const MemorystoreInstanceManagedBackupSourceChoice(this.managedBackupSource);

  final MemorystoreInstanceManagedBackupSource managedBackupSource;

  @internal
  @override
  String get blockKey => 'managed_backup_source';

  @internal
  @override
  Map<String, Object?> encode() => {
    'managed_backup_source': managedBackupSource.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'managed_backup_source': TfArg.literal(managedBackupSource.encode()),
  };
}

/// Typed helper for the `automated_backup_config` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceAutomatedBackupConfig {
  const MemorystoreInstanceAutomatedBackupConfig({
    required this.retention,
    required this.fixedFrequencySchedule,
  });

  final TfArg<String> retention;

  final MemorystoreInstanceFixedFrequencySchedule fixedFrequencySchedule;

  @internal
  Map<String, Object?> encode() => {
    'retention': retention.toTfJson(),
    'fixed_frequency_schedule': fixedFrequencySchedule.encode(),
  };
}

/// Typed helper for the `automated_backup_config.fixed_frequency_schedule` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceFixedFrequencySchedule {
  const MemorystoreInstanceFixedFrequencySchedule({required this.startTime});

  final MemorystoreInstanceFixedFrequencyScheduleStartTime startTime;

  @internal
  Map<String, Object?> encode() => {'start_time': startTime.encode()};
}

/// Typed helper for the `automated_backup_config.fixed_frequency_schedule.start_time` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceFixedFrequencyScheduleStartTime {
  const MemorystoreInstanceFixedFrequencyScheduleStartTime({
    required this.hours,
  });

  final TfArg<num> hours;

  @internal
  Map<String, Object?> encode() => {'hours': hours.toTfJson()};
}

/// Typed helper for the `cross_instance_replication_config` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceCrossInstanceReplicationConfig {
  const MemorystoreInstanceCrossInstanceReplicationConfig({
    this.instanceRole,
    this.primaryInstance,
    this.secondaryInstances,
  });

  final MemorystoreInstanceRole? instanceRole;

  final MemorystoreInstancePrimaryInstance? primaryInstance;

  final List<MemorystoreInstanceSecondaryInstances>? secondaryInstances;

  @internal
  Map<String, Object?> encode() => {
    'instance_role': ?instanceRole?.toTfJson(),
    'primary_instance': ?primaryInstance?.encode(),
    if (secondaryInstances != null)
      'secondary_instances': [for (final e in secondaryInstances!) e.encode()],
  };
}

/// `instance_role` — derived from the provider schema description.
extension type const MemorystoreInstanceRole._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceRole.variable(String name) : this._(TfArg.variable(name));
  MemorystoreInstanceRole.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceRole.arg(TfArg<String> arg) : this._(arg);

  static const instanceRoleUnspecified = MemorystoreInstanceRole._(
    TfArgLiteral('INSTANCE_ROLE_UNSPECIFIED'),
  );
  static const none = MemorystoreInstanceRole._(TfArgLiteral('NONE'));
  static const primary = MemorystoreInstanceRole._(TfArgLiteral('PRIMARY'));
  static const secondary = MemorystoreInstanceRole._(TfArgLiteral('SECONDARY'));

  static const List<MemorystoreInstanceRole> values = [
    instanceRoleUnspecified,
    none,
    primary,
    secondary,
  ];
}

/// Typed helper for the `cross_instance_replication_config.primary_instance` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstancePrimaryInstance {
  const MemorystoreInstancePrimaryInstance({this.instance});

  final RefTo<GoogleMemorystoreInstance>? instance;

  @internal
  Map<String, Object?> encode() => {
    'instance': ?instance?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `cross_instance_replication_config.secondary_instances` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceSecondaryInstances {
  const MemorystoreInstanceSecondaryInstances({this.instance});

  final RefTo<GoogleMemorystoreInstance>? instance;

  @internal
  Map<String, Object?> encode() => {
    'instance': ?instance?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `desired_auto_created_endpoints` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceDesiredAutoCreatedEndpoints {
  const MemorystoreInstanceDesiredAutoCreatedEndpoints({
    required this.network,
    required this.projectId,
  });

  final RefTo<GoogleComputeNetwork> network;

  final TfArg<String> projectId;

  @internal
  Map<String, Object?> encode() => {
    'network': network.encodeAs('id').toTfJson(),
    'project_id': projectId.toTfJson(),
  };
}

/// Typed helper for the `desired_psc_auto_connections` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceDesiredPscAutoConnections {
  const MemorystoreInstanceDesiredPscAutoConnections({
    required this.network,
    required this.projectId,
  });

  final RefTo<GoogleComputeNetwork> network;

  final TfArg<String> projectId;

  @internal
  Map<String, Object?> encode() => {
    'network': network.encodeAs('id').toTfJson(),
    'project_id': projectId.toTfJson(),
  };
}

/// Typed helper for the `gcs_source` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceGcsSource {
  const MemorystoreInstanceGcsSource({required this.uris});

  final TfArg<List<String>> uris;

  @internal
  Map<String, Object?> encode() => {'uris': uris.toTfJson()};
}

/// Typed helper for the `maintenance_policy` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceMaintenancePolicy {
  const MemorystoreInstanceMaintenancePolicy({this.weeklyMaintenanceWindow});

  final List<MemorystoreInstanceWeeklyMaintenanceWindow>?
  weeklyMaintenanceWindow;

  @internal
  Map<String, Object?> encode() => {
    if (weeklyMaintenanceWindow != null)
      'weekly_maintenance_window': [
        for (final e in weeklyMaintenanceWindow!) e.encode(),
      ],
  };
}

/// Typed helper for the `maintenance_policy.weekly_maintenance_window` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceWeeklyMaintenanceWindow {
  const MemorystoreInstanceWeeklyMaintenanceWindow({
    required this.day,
    required this.startTime,
  });

  final MemorystoreInstanceDay day;

  final MemorystoreInstanceWeeklyMaintenanceWindowStartTime startTime;

  @internal
  Map<String, Object?> encode() => {
    'day': day.toTfJson(),
    'start_time': startTime.encode(),
  };
}

/// `day` — derived from the provider schema description.
extension type const MemorystoreInstanceDay._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceDay.variable(String name) : this._(TfArg.variable(name));
  MemorystoreInstanceDay.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceDay.arg(TfArg<String> arg) : this._(arg);

  static const dayOfWeekUnspecified = MemorystoreInstanceDay._(
    TfArgLiteral('DAY_OF_WEEK_UNSPECIFIED'),
  );
  static const monday = MemorystoreInstanceDay._(TfArgLiteral('MONDAY'));
  static const tuesday = MemorystoreInstanceDay._(TfArgLiteral('TUESDAY'));
  static const wednesday = MemorystoreInstanceDay._(TfArgLiteral('WEDNESDAY'));
  static const thursday = MemorystoreInstanceDay._(TfArgLiteral('THURSDAY'));
  static const friday = MemorystoreInstanceDay._(TfArgLiteral('FRIDAY'));
  static const saturday = MemorystoreInstanceDay._(TfArgLiteral('SATURDAY'));
  static const sunday = MemorystoreInstanceDay._(TfArgLiteral('SUNDAY'));

  static const List<MemorystoreInstanceDay> values = [
    dayOfWeekUnspecified,
    monday,
    tuesday,
    wednesday,
    thursday,
    friday,
    saturday,
    sunday,
  ];
}

/// Typed helper for the `maintenance_policy.weekly_maintenance_window.start_time` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceWeeklyMaintenanceWindowStartTime {
  const MemorystoreInstanceWeeklyMaintenanceWindowStartTime({
    this.hours,
    this.minutes,
    this.nanos,
    this.seconds,
  });

  final TfArg<num>? hours;

  final TfArg<num>? minutes;

  final TfArg<num>? nanos;

  final TfArg<num>? seconds;

  @internal
  Map<String, Object?> encode() => {
    'hours': ?hours?.toTfJson(),
    'minutes': ?minutes?.toTfJson(),
    'nanos': ?nanos?.toTfJson(),
    'seconds': ?seconds?.toTfJson(),
  };
}

/// Typed helper for the `managed_backup_source` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceManagedBackupSource {
  const MemorystoreInstanceManagedBackupSource({required this.backup});

  final TfArg<String> backup;

  @internal
  Map<String, Object?> encode() => {'backup': backup.toTfJson()};
}

/// Typed helper for the `persistence_config` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstancePersistenceConfig {
  const MemorystoreInstancePersistenceConfig({
    this.mode,
    this.aofConfig,
    this.rdbConfig,
  });

  final MemorystoreInstancePersistenceConfigMode? mode;

  final MemorystoreInstanceAofConfig? aofConfig;

  final MemorystoreInstanceRdbConfig? rdbConfig;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'aof_config': ?aofConfig?.encode(),
    'rdb_config': ?rdbConfig?.encode(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const MemorystoreInstancePersistenceConfigMode._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstancePersistenceConfigMode.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstancePersistenceConfigMode.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstancePersistenceConfigMode.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = MemorystoreInstancePersistenceConfigMode._(
    TfArgLiteral('DISABLED'),
  );
  static const rdb = MemorystoreInstancePersistenceConfigMode._(
    TfArgLiteral('RDB'),
  );
  static const aof = MemorystoreInstancePersistenceConfigMode._(
    TfArgLiteral('AOF'),
  );

  static const List<MemorystoreInstancePersistenceConfigMode> values = [
    disabled,
    rdb,
    aof,
  ];
}

/// Typed helper for the `persistence_config.aof_config` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceAofConfig {
  const MemorystoreInstanceAofConfig({this.appendFsync});

  final MemorystoreInstanceAppendFsync? appendFsync;

  @internal
  Map<String, Object?> encode() => {'append_fsync': ?appendFsync?.toTfJson()};
}

/// `append_fsync` — derived from the provider schema description.
extension type const MemorystoreInstanceAppendFsync._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceAppendFsync.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceAppendFsync.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceAppendFsync.arg(TfArg<String> arg) : this._(arg);

  static const never = MemorystoreInstanceAppendFsync._(TfArgLiteral('NEVER'));
  static const everySec = MemorystoreInstanceAppendFsync._(
    TfArgLiteral('EVERY_SEC'),
  );
  static const always = MemorystoreInstanceAppendFsync._(
    TfArgLiteral('ALWAYS'),
  );

  static const List<MemorystoreInstanceAppendFsync> values = [
    never,
    everySec,
    always,
  ];
}

/// Typed helper for the `persistence_config.rdb_config` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceRdbConfig {
  const MemorystoreInstanceRdbConfig({
    this.rdbSnapshotPeriod,
    this.rdbSnapshotStartTime,
  });

  final MemorystoreInstanceRdbSnapshotPeriod? rdbSnapshotPeriod;

  final TfArg<String>? rdbSnapshotStartTime;

  @internal
  Map<String, Object?> encode() => {
    'rdb_snapshot_period': ?rdbSnapshotPeriod?.toTfJson(),
    'rdb_snapshot_start_time': ?rdbSnapshotStartTime?.toTfJson(),
  };
}

/// `rdb_snapshot_period` — derived from the provider schema description.
extension type const MemorystoreInstanceRdbSnapshotPeriod._(TfArg<String> _)
    implements TfArg<String> {
  MemorystoreInstanceRdbSnapshotPeriod.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceRdbSnapshotPeriod.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceRdbSnapshotPeriod.arg(TfArg<String> arg)
    : this._(arg);

  static const oneHour = MemorystoreInstanceRdbSnapshotPeriod._(
    TfArgLiteral('ONE_HOUR'),
  );
  static const sixHours = MemorystoreInstanceRdbSnapshotPeriod._(
    TfArgLiteral('SIX_HOURS'),
  );
  static const twelveHours = MemorystoreInstanceRdbSnapshotPeriod._(
    TfArgLiteral('TWELVE_HOURS'),
  );
  static const twentyFourHours = MemorystoreInstanceRdbSnapshotPeriod._(
    TfArgLiteral('TWENTY_FOUR_HOURS'),
  );

  static const List<MemorystoreInstanceRdbSnapshotPeriod> values = [
    oneHour,
    sixHours,
    twelveHours,
    twentyFourHours,
  ];
}

/// Typed helper for the `zone_distribution_config` block of
/// `google_memorystore_instance` (derived from provider schema).
@immutable
final class MemorystoreInstanceZoneDistributionConfig {
  const MemorystoreInstanceZoneDistributionConfig({
    this.mode,
    this.zone,
    this.zones,
  });

  final MemorystoreInstanceZoneDistributionConfigMode? mode;

  final TfArg<String>? zone;

  final TfArg<List<String>>? zones;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'zone': ?zone?.toTfJson(),
    'zones': ?zones?.toTfJson(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const MemorystoreInstanceZoneDistributionConfigMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  MemorystoreInstanceZoneDistributionConfigMode.variable(String name)
    : this._(TfArg.variable(name));
  MemorystoreInstanceZoneDistributionConfigMode.expression(String template)
    : this._(TfArg.expression(template));
  const MemorystoreInstanceZoneDistributionConfigMode.arg(TfArg<String> arg)
    : this._(arg);

  static const multiZone = MemorystoreInstanceZoneDistributionConfigMode._(
    TfArgLiteral('MULTI_ZONE'),
  );
  static const singleZone = MemorystoreInstanceZoneDistributionConfigMode._(
    TfArgLiteral('SINGLE_ZONE'),
  );

  static const List<MemorystoreInstanceZoneDistributionConfigMode> values = [
    multiZone,
    singleZone,
  ];
}

/// Factory wrapper for `google_memorystore_instance`.
///
/// A Google Cloud Memorystore instance.
///
/// Memorystore for Valkey **instance** — sharded Valkey with PSC
/// networking (`memorystore.googleapis.com`).
///
/// **Cost:** Cloud Billing Catalog service `A2B5-E0F1-B0F3` bills **per
/// node-hour** while the instance exists (us-central1 Shared Core Nano
/// SKU `1E97-7EC7-226D` **$0.0318/h**; Standard Small `7054-E9DE-8B60`
/// **$0.1425/h**) × shards × (1 + replicas). Destroy stops node charges.
/// Too expensive for apply-smoke — factories ship without a quickstart.
///
/// Requires [instanceId], [location], and [shardCount]. Prefer
/// [desiredAutoCreatedEndpoints] (or the sibling
/// [GoogleMemorystoreInstanceDesiredUserCreatedEndpoints]) over the
/// deprecated `psc_auto_connections` / `discovery_endpoints` outputs.
/// Enable `memorystore.googleapis.com` via [GoogleProjectService]
/// before apply.
///
/// Example:
/// ```dart
/// final network = add(GoogleComputeNetwork('network', name: .literal('network')));
/// const projectId = 'my-project';
/// GoogleMemorystoreInstance(
///   'valkey',
///   instanceId: TfArg.literal('terradart-valkey'),
///   location: TfArg.literal('us-central1'),
///   shardCount: TfArg.literal(1),
///   replicaCount: TfArg.literal(0),
///   nodeType: .sharedCoreNano,
///   desiredAutoCreatedEndpoints: [
///     MemorystoreInstanceDesiredAutoCreatedEndpoints(
///       network: network.ref,
///       projectId: TfArg.literal(projectId),
///     ),
///   ],
///   deletionProtectionEnabled: TfArg.literal(false),
/// );
/// ```
final class GoogleMemorystoreInstance extends Resource {
  GoogleMemorystoreInstance(
    super.localName, {
    required TfArg<String> instanceId,
    required TfArg<String> location,
    required TfArg<num> shardCount,
    TfArg<num>? replicaCount,
    MemorystoreInstanceNodeType? nodeType,
    MemorystoreInstanceMode? mode,
    TfArg<String>? engineVersion,
    MemorystoreInstanceAuthorizationMode? authorizationMode,
    MemorystoreInstanceTransitEncryptionMode? transitEncryptionMode,
    List<MemorystoreInstanceDesiredAutoCreatedEndpoints>?
    desiredAutoCreatedEndpoints,
    List<MemorystoreInstanceDesiredPscAutoConnections>?
    desiredPscAutoConnections,
    MemorystoreInstancePersistenceConfig? persistenceConfig,
    MemorystoreInstanceZoneDistributionConfig? zoneDistributionConfig,
    MemorystoreInstanceMaintenancePolicy? maintenancePolicy,
    MemorystoreInstanceAutomatedBackupConfig? automatedBackupConfig,
    MemorystoreInstanceCrossInstanceReplicationConfig?
    crossInstanceReplicationConfig,
    MemorystoreInstanceSource? source,
    RefTo<GoogleKmsCryptoKey>? kmsKey,
    TfArg<Map<String, String>>? labels,
    TfArg<bool>? deletionProtectionEnabled,
    RefTo<GoogleMemorystoreAclPolicy>? aclPolicy,
    TfArg<Map<String, String>>? engineConfigs,
    TfArg<String>? maintenanceVersion,
    MemorystoreInstanceServerCaMode? serverCaMode,
    RefTo<GooglePrivatecaCaPool>? serverCaPool,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId,
           'location': location,
           'shard_count': shardCount,
           'replica_count': ?replicaCount,
           'node_type': ?nodeType,
           'mode': ?mode,
           'engine_version': ?engineVersion,
           'authorization_mode': ?authorizationMode,
           'transit_encryption_mode': ?transitEncryptionMode,
           if (desiredAutoCreatedEndpoints != null)
             'desired_auto_created_endpoints': TfArg.literal([
               for (final e in desiredAutoCreatedEndpoints) e.encode(),
             ]),
           if (desiredPscAutoConnections != null)
             'desired_psc_auto_connections': TfArg.literal([
               for (final e in desiredPscAutoConnections) e.encode(),
             ]),
           if (persistenceConfig != null)
             'persistence_config': TfArg.literal(persistenceConfig.encode()),
           if (zoneDistributionConfig != null)
             'zone_distribution_config': TfArg.literal(
               zoneDistributionConfig.encode(),
             ),
           if (maintenancePolicy != null)
             'maintenance_policy': TfArg.literal(maintenancePolicy.encode()),
           if (automatedBackupConfig != null)
             'automated_backup_config': TfArg.literal(
               automatedBackupConfig.encode(),
             ),
           if (crossInstanceReplicationConfig != null)
             'cross_instance_replication_config': TfArg.literal(
               crossInstanceReplicationConfig.encode(),
             ),
           ...?source?.argMap,
           'kms_key': ?kmsKey?.encodeAs('id'),
           'labels': ?labels,
           'deletion_protection_enabled': ?deletionProtectionEnabled,
           'acl_policy': ?aclPolicy?.encodeAs('id'),
           'engine_configs': ?engineConfigs,
           'maintenance_version': ?maintenanceVersion,
           'server_ca_mode': ?serverCaMode,
           'server_ca_pool': ?serverCaPool?.encodeAs('id'),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_memorystore_instance';

  @override
  Set<String> get sensitiveFields => _googleMemorystoreInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleMemorystoreInstance>`.
  RefTo<GoogleMemorystoreInstance> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `available_maintenance_versions` attribute.
  TfRef<List<String>> get availableMaintenanceVersions =>
      TfRef.attribute<List<String>>(this, 'available_maintenance_versions');

  /// Reference to `backup_collection` attribute.
  TfRef<String> get backupCollection =>
      TfRef.attribute<String>(this, 'backup_collection');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `discovery_endpoints` attribute.
  TfRef<List<Map<String, Object?>>> get discoveryEndpoints =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'discovery_endpoints');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `effective_maintenance_version` attribute.
  TfRef<String> get effectiveMaintenanceVersion =>
      TfRef.attribute<String>(this, 'effective_maintenance_version');

  /// Reference to `endpoints` attribute.
  TfRef<List<Map<String, Object?>>> get endpoints =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'endpoints');

  /// Reference to `is_acl_policy_in_sync` attribute.
  TfRef<bool> get isAclPolicyInSync =>
      TfRef.attribute<bool>(this, 'is_acl_policy_in_sync');

  /// Reference to `maintenance_schedule` attribute.
  TfRef<List<Map<String, Object?>>> get maintenanceSchedule =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'maintenance_schedule');

  /// Reference to `managed_server_ca` attribute.
  TfRef<List<Map<String, Object?>>> get managedServerCa =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'managed_server_ca');

  /// Reference to `node_config` attribute.
  TfRef<List<Map<String, Object?>>> get nodeConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'node_config');

  /// Reference to `psc_attachment_details` attribute.
  TfRef<List<Map<String, Object?>>> get pscAttachmentDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'psc_attachment_details',
      );

  /// Reference to `psc_auto_connections` attribute.
  TfRef<List<Map<String, Object?>>> get pscAutoConnections =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'psc_auto_connections');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_info` attribute.
  TfRef<List<Map<String, Object?>>> get stateInfo =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'state_info');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `acl_policy` attribute.
  TfRef<String> get aclPolicy => TfRef.attribute<String>(this, 'acl_policy');

  /// Reference to `authorization_mode` attribute.
  TfRef<String> get authorizationMode =>
      TfRef.attribute<String>(this, 'authorization_mode');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `deletion_protection_enabled` attribute.
  TfRef<bool> get deletionProtectionEnabled =>
      TfRef.attribute<bool>(this, 'deletion_protection_enabled');

  /// Reference to `engine_configs` attribute.
  TfRef<Map<String, String>> get engineConfigs =>
      TfRef.attribute<Map<String, String>>(this, 'engine_configs');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `kms_key` attribute.
  TfRef<String> get kmsKey => TfRef.attribute<String>(this, 'kms_key');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `maintenance_version` attribute.
  TfRef<String> get maintenanceVersion =>
      TfRef.attribute<String>(this, 'maintenance_version');

  /// Reference to `mode` attribute.
  TfRef<String> get mode => TfRef.attribute<String>(this, 'mode');

  /// Reference to `node_type` attribute.
  TfRef<String> get nodeType => TfRef.attribute<String>(this, 'node_type');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `replica_count` attribute.
  TfRef<num> get replicaCount => TfRef.attribute<num>(this, 'replica_count');

  /// Reference to `server_ca_mode` attribute.
  TfRef<String> get serverCaMode =>
      TfRef.attribute<String>(this, 'server_ca_mode');

  /// Reference to `server_ca_pool` attribute.
  TfRef<String> get serverCaPool =>
      TfRef.attribute<String>(this, 'server_ca_pool');

  /// Reference to `shard_count` attribute.
  TfRef<num> get shardCount => TfRef.attribute<num>(this, 'shard_count');

  /// Reference to `transit_encryption_mode` attribute.
  TfRef<String> get transitEncryptionMode =>
      TfRef.attribute<String>(this, 'transit_encryption_mode');
}
