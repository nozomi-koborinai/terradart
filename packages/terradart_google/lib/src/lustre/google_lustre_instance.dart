// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_resource_policy.dart'
    show GoogleComputeResourcePolicy;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_lustre_instance`.
const Set<String> _googleLustreInstanceSensitive = <String>{};

/// Lustre Instance Per Unit Storage enum for `per_unit_storage_throughput`.
extension type const LustreInstancePerUnitStorageThroughput._(TfArg<String> _)
    implements TfArg<String> {
  LustreInstancePerUnitStorageThroughput.variable(String name)
    : this._(TfArg.variable(name));
  LustreInstancePerUnitStorageThroughput.expression(String template)
    : this._(TfArg.expression(template));
  const LustreInstancePerUnitStorageThroughput.arg(TfArg<String> arg)
    : this._(arg);

  static const v125 = LustreInstancePerUnitStorageThroughput._(
    TfArgLiteral('125'),
  );
  static const v250 = LustreInstancePerUnitStorageThroughput._(
    TfArgLiteral('250'),
  );
  static const v500 = LustreInstancePerUnitStorageThroughput._(
    TfArgLiteral('500'),
  );
  static const v1000 = LustreInstancePerUnitStorageThroughput._(
    TfArgLiteral('1000'),
  );

  static const List<LustreInstancePerUnitStorageThroughput> values = [
    v125,
    v250,
    v500,
    v1000,
  ];
}

/// Typed helper for the `access_rules_options` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceAccessRulesOptions {
  const LustreInstanceAccessRulesOptions({
    this.defaultSquashGid,
    required this.defaultSquashMode,
    this.defaultSquashUid,
    this.accessRules,
  });

  final TfArg<num>? defaultSquashGid;

  final LustreInstanceDefaultSquashMode defaultSquashMode;

  final TfArg<num>? defaultSquashUid;

  final List<LustreInstanceAccessRules>? accessRules;

  @internal
  Map<String, Object?> encode() => {
    'default_squash_gid': ?defaultSquashGid?.toTfJson(),
    'default_squash_mode': defaultSquashMode.toTfJson(),
    'default_squash_uid': ?defaultSquashUid?.toTfJson(),
    if (accessRules != null)
      'access_rules': [for (final e in accessRules!) e.encode()],
  };
}

/// `default_squash_mode` — derived from the provider schema description.
extension type const LustreInstanceDefaultSquashMode._(TfArg<String> _)
    implements TfArg<String> {
  LustreInstanceDefaultSquashMode.variable(String name)
    : this._(TfArg.variable(name));
  LustreInstanceDefaultSquashMode.expression(String template)
    : this._(TfArg.expression(template));
  const LustreInstanceDefaultSquashMode.arg(TfArg<String> arg) : this._(arg);

  static const noSquash = LustreInstanceDefaultSquashMode._(
    TfArgLiteral('NO_SQUASH'),
  );
  static const rootSquash = LustreInstanceDefaultSquashMode._(
    TfArgLiteral('ROOT_SQUASH'),
  );

  static const List<LustreInstanceDefaultSquashMode> values = [
    noSquash,
    rootSquash,
  ];
}

/// Typed helper for the `access_rules_options.access_rules` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceAccessRules {
  const LustreInstanceAccessRules({
    required this.ipAddressRanges,
    required this.name,
    required this.squashMode,
  });

  final TfArg<List<String>> ipAddressRanges;

  final TfArg<String> name;

  final LustreInstanceSquashMode squashMode;

  @internal
  Map<String, Object?> encode() => {
    'ip_address_ranges': ipAddressRanges.toTfJson(),
    'name': name.toTfJson(),
    'squash_mode': squashMode.toTfJson(),
  };
}

/// `squash_mode` — derived from the provider schema description.
extension type const LustreInstanceSquashMode._(TfArg<String> _)
    implements TfArg<String> {
  LustreInstanceSquashMode.variable(String name) : this._(TfArg.variable(name));
  LustreInstanceSquashMode.expression(String template)
    : this._(TfArg.expression(template));
  const LustreInstanceSquashMode.arg(TfArg<String> arg) : this._(arg);

  static const noSquash = LustreInstanceSquashMode._(TfArgLiteral('NO_SQUASH'));
  static const rootSquash = LustreInstanceSquashMode._(
    TfArgLiteral('ROOT_SQUASH'),
  );

  static const List<LustreInstanceSquashMode> values = [noSquash, rootSquash];
}

/// Typed helper for the `dynamic_tier_options` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceDynamicTierOptions {
  const LustreInstanceDynamicTierOptions({required this.mode});

  final LustreInstanceMode mode;

  @internal
  Map<String, Object?> encode() => {'mode': mode.toTfJson()};
}

/// `mode` — derived from the provider schema description.
extension type const LustreInstanceMode._(TfArg<String> _)
    implements TfArg<String> {
  LustreInstanceMode.variable(String name) : this._(TfArg.variable(name));
  LustreInstanceMode.expression(String template)
    : this._(TfArg.expression(template));
  const LustreInstanceMode.arg(TfArg<String> arg) : this._(arg);

  static const disabled = LustreInstanceMode._(TfArgLiteral('DISABLED'));
  static const defaultCache = LustreInstanceMode._(
    TfArgLiteral('DEFAULT_CACHE'),
  );

  static const List<LustreInstanceMode> values = [disabled, defaultCache];
}

/// Typed helper for the `maintenance_policy` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceMaintenancePolicy {
  const LustreInstanceMaintenancePolicy({
    this.maintenanceExclusionWindow,
    required this.weeklyMaintenanceWindows,
  });

  final LustreInstanceMaintenanceExclusionWindow? maintenanceExclusionWindow;

  final LustreInstanceWeeklyMaintenanceWindows weeklyMaintenanceWindows;

  @internal
  Map<String, Object?> encode() => {
    'maintenance_exclusion_window': ?maintenanceExclusionWindow?.encode(),
    'weekly_maintenance_windows': weeklyMaintenanceWindows.encode(),
  };
}

/// Typed helper for the `maintenance_policy.maintenance_exclusion_window` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceMaintenanceExclusionWindow {
  const LustreInstanceMaintenanceExclusionWindow({
    required this.endDate,
    required this.startDate,
    required this.time,
  });

  final LustreInstanceEndDate endDate;

  final LustreInstanceStartDate startDate;

  final LustreInstanceTime time;

  @internal
  Map<String, Object?> encode() => {
    'end_date': endDate.encode(),
    'start_date': startDate.encode(),
    'time': time.encode(),
  };
}

/// Typed helper for the `maintenance_policy.maintenance_exclusion_window.end_date` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceEndDate {
  const LustreInstanceEndDate({this.day, this.month, this.year});

  final TfArg<num>? day;

  final TfArg<num>? month;

  final TfArg<num>? year;

  @internal
  Map<String, Object?> encode() => {
    'day': ?day?.toTfJson(),
    'month': ?month?.toTfJson(),
    'year': ?year?.toTfJson(),
  };
}

/// Typed helper for the `maintenance_policy.maintenance_exclusion_window.start_date` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceStartDate {
  const LustreInstanceStartDate({this.day, this.month, this.year});

  final TfArg<num>? day;

  final TfArg<num>? month;

  final TfArg<num>? year;

  @internal
  Map<String, Object?> encode() => {
    'day': ?day?.toTfJson(),
    'month': ?month?.toTfJson(),
    'year': ?year?.toTfJson(),
  };
}

/// Typed helper for the `maintenance_policy.maintenance_exclusion_window.time` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceTime {
  const LustreInstanceTime({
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

/// Typed helper for the `maintenance_policy.weekly_maintenance_windows` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceWeeklyMaintenanceWindows {
  const LustreInstanceWeeklyMaintenanceWindows({
    required this.dayOfWeek,
    required this.startTime,
  });

  final LustreInstanceDayOfWeek dayOfWeek;

  final LustreInstanceStartTime startTime;

  @internal
  Map<String, Object?> encode() => {
    'day_of_week': dayOfWeek.toTfJson(),
    'start_time': startTime.encode(),
  };
}

/// `day_of_week` — derived from the provider schema description.
extension type const LustreInstanceDayOfWeek._(TfArg<String> _)
    implements TfArg<String> {
  LustreInstanceDayOfWeek.variable(String name) : this._(TfArg.variable(name));
  LustreInstanceDayOfWeek.expression(String template)
    : this._(TfArg.expression(template));
  const LustreInstanceDayOfWeek.arg(TfArg<String> arg) : this._(arg);

  static const monday = LustreInstanceDayOfWeek._(TfArgLiteral('MONDAY'));
  static const tuesday = LustreInstanceDayOfWeek._(TfArgLiteral('TUESDAY'));
  static const wednesday = LustreInstanceDayOfWeek._(TfArgLiteral('WEDNESDAY'));
  static const thursday = LustreInstanceDayOfWeek._(TfArgLiteral('THURSDAY'));
  static const friday = LustreInstanceDayOfWeek._(TfArgLiteral('FRIDAY'));
  static const saturday = LustreInstanceDayOfWeek._(TfArgLiteral('SATURDAY'));
  static const sunday = LustreInstanceDayOfWeek._(TfArgLiteral('SUNDAY'));

  static const List<LustreInstanceDayOfWeek> values = [
    monday,
    tuesday,
    wednesday,
    thursday,
    friday,
    saturday,
    sunday,
  ];
}

/// Typed helper for the `maintenance_policy.weekly_maintenance_windows.start_time` block of
/// `google_lustre_instance` (derived from provider schema).
@immutable
final class LustreInstanceStartTime {
  const LustreInstanceStartTime({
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

/// Factory wrapper for `google_lustre_instance`.
///
/// A Managed Lustre instance
///
/// Managed Lustre **instance** — Google-managed Lustre parallel file
/// system capacity.
///
/// **Cost:** Managed Lustre `B384-1FDE-A709` bills provisioned capacity
/// while the instance exists — e.g. Capacity 125-Perf us-central1
/// (Iowa) SKU `517C-E77D-C11A` **$0.145/GiBy·mo** (250/500/1000-Perf and
/// Dynamic-Perf SKUs also listed). Destroy stops capacity charges. TiB-scale
/// minimums make this too expensive for apply-smoke — ships without a
/// quickstart (`tool/example_debt.yaml`).
///
/// Enable `lustre.googleapis.com` via [GoogleProjectService] before apply.
/// [network] is a VPC network self-link / id; [capacityGib] is provisioned
/// size.
final class GoogleLustreInstance extends Resource {
  GoogleLustreInstance(
    super.localName, {
    required TfArg<String> instanceId,
    required TfArg<String> location,
    required TfArg<String> filesystem,
    required TfArg<String> capacityGib,
    required RefTo<GoogleComputeNetwork> network,
    TfArg<String>? description,
    LustreInstancePerUnitStorageThroughput? perUnitStorageThroughput,
    TfArg<bool>? gkeSupportEnabled,
    RefTo<GoogleKmsCryptoKey>? kmsKey,
    RefTo<GoogleComputeResourcePolicy>? placementPolicy,
    LustreInstanceAccessRulesOptions? accessRulesOptions,
    LustreInstanceDynamicTierOptions? dynamicTierOptions,
    LustreInstanceMaintenancePolicy? maintenancePolicy,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? targetVersion,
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
           'filesystem': filesystem,
           'capacity_gib': capacityGib,
           'network': network.encodeAs('id'),
           'description': ?description,
           'per_unit_storage_throughput': ?perUnitStorageThroughput,
           'gke_support_enabled': ?gkeSupportEnabled,
           'kms_key': ?kmsKey?.encodeAs('id'),
           'placement_policy': ?placementPolicy?.encodeAs('id'),
           if (accessRulesOptions != null)
             'access_rules_options': TfArg.literal(accessRulesOptions.encode()),
           if (dynamicTierOptions != null)
             'dynamic_tier_options': TfArg.literal(dynamicTierOptions.encode()),
           if (maintenancePolicy != null)
             'maintenance_policy': TfArg.literal(maintenancePolicy.encode()),
           'labels': ?labels,
           'target_version': ?targetVersion,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_lustre_instance';

  @override
  Set<String> get sensitiveFields => _googleLustreInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleLustreInstance>`.
  RefTo<GoogleLustreInstance> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `available_version` attribute.
  TfRef<String> get availableVersion =>
      TfRef.attribute<String>(this, 'available_version');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `effective_version` attribute.
  TfRef<String> get effectiveVersion =>
      TfRef.attribute<String>(this, 'effective_version');

  /// Reference to `mount_point` attribute.
  TfRef<String> get mountPoint => TfRef.attribute<String>(this, 'mount_point');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_reason` attribute.
  TfRef<String> get stateReason =>
      TfRef.attribute<String>(this, 'state_reason');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `upcoming_maintenance_schedule` attribute.
  TfRef<List<Map<String, Object?>>> get upcomingMaintenanceSchedule =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'upcoming_maintenance_schedule',
      );

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `capacity_gib` attribute.
  TfRef<String> get capacityGib =>
      TfRef.attribute<String>(this, 'capacity_gib');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `filesystem` attribute.
  TfRef<String> get filesystem => TfRef.attribute<String>(this, 'filesystem');

  /// Reference to `gke_support_enabled` attribute.
  TfRef<bool> get gkeSupportEnabled =>
      TfRef.attribute<bool>(this, 'gke_support_enabled');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `kms_key` attribute.
  TfRef<String> get kmsKey => TfRef.attribute<String>(this, 'kms_key');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `per_unit_storage_throughput` attribute.
  TfRef<String> get perUnitStorageThroughput =>
      TfRef.attribute<String>(this, 'per_unit_storage_throughput');

  /// Reference to `placement_policy` attribute.
  TfRef<String> get placementPolicy =>
      TfRef.attribute<String>(this, 'placement_policy');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `target_version` attribute.
  TfRef<String> get targetVersion =>
      TfRef.attribute<String>(this, 'target_version');
}
