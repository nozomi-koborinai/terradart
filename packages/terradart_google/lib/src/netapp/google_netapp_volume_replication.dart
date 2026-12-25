// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../netapp/google_netapp_storage_pool.dart' show GoogleNetappStoragePool;
import '../netapp/google_netapp_volume.dart' show GoogleNetappVolume;

/// Sensitive field paths for `google_netapp_volume_replication`.
const Set<String> _googleNetappVolumeReplicationSensitive = <String>{};

/// Netapp Volume Replication Replication enum for `replication_schedule`.
extension type const NetappVolumeReplicationReplicationSchedule._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetappVolumeReplicationReplicationSchedule.variable(String name)
    : this._(TfArg.variable(name));
  NetappVolumeReplicationReplicationSchedule.expression(String template)
    : this._(TfArg.expression(template));
  const NetappVolumeReplicationReplicationSchedule.arg(TfArg<String> arg)
    : this._(arg);

  static const every10Minutes = NetappVolumeReplicationReplicationSchedule._(
    TfArgLiteral('EVERY_10_MINUTES'),
  );
  static const hourly = NetappVolumeReplicationReplicationSchedule._(
    TfArgLiteral('HOURLY'),
  );
  static const daily = NetappVolumeReplicationReplicationSchedule._(
    TfArgLiteral('DAILY'),
  );

  static const List<NetappVolumeReplicationReplicationSchedule> values = [
    every10Minutes,
    hourly,
    daily,
  ];
}

/// Typed helper for the `destination_volume_parameters` block of
/// `google_netapp_volume_replication` (derived from provider schema).
@immutable
final class NetappVolumeReplicationDestinationVolumeParameters {
  const NetappVolumeReplicationDestinationVolumeParameters({
    this.description,
    this.shareName,
    required this.storagePool,
    this.volumeId,
    this.tieringPolicy,
  });

  final TfArg<String>? description;

  final TfArg<String>? shareName;

  final RefTo<GoogleNetappStoragePool> storagePool;

  final TfArg<String>? volumeId;

  final NetappVolumeReplicationTieringPolicy? tieringPolicy;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'share_name': ?shareName?.toTfJson(),
    'storage_pool': storagePool.encodeAs('id').toTfJson(),
    'volume_id': ?volumeId?.toTfJson(),
    'tiering_policy': ?tieringPolicy?.encode(),
  };
}

/// Typed helper for the `destination_volume_parameters.tiering_policy` block of
/// `google_netapp_volume_replication` (derived from provider schema).
@immutable
final class NetappVolumeReplicationTieringPolicy {
  const NetappVolumeReplicationTieringPolicy({
    this.coolingThresholdDays,
    this.hotTierBypassModeEnabled,
    this.tierAction,
  });

  final TfArg<num>? coolingThresholdDays;

  final TfArg<bool>? hotTierBypassModeEnabled;

  final NetappVolumeReplicationTierAction? tierAction;

  @internal
  Map<String, Object?> encode() => {
    'cooling_threshold_days': ?coolingThresholdDays?.toTfJson(),
    'hot_tier_bypass_mode_enabled': ?hotTierBypassModeEnabled?.toTfJson(),
    'tier_action': ?tierAction?.toTfJson(),
  };
}

/// `tier_action` — derived from the provider schema description.
extension type const NetappVolumeReplicationTierAction._(TfArg<String> _)
    implements TfArg<String> {
  NetappVolumeReplicationTierAction.variable(String name)
    : this._(TfArg.variable(name));
  NetappVolumeReplicationTierAction.expression(String template)
    : this._(TfArg.expression(template));
  const NetappVolumeReplicationTierAction.arg(TfArg<String> arg) : this._(arg);

  static const enabled = NetappVolumeReplicationTierAction._(
    TfArgLiteral('ENABLED'),
  );
  static const paused = NetappVolumeReplicationTierAction._(
    TfArgLiteral('PAUSED'),
  );

  static const List<NetappVolumeReplicationTierAction> values = [
    enabled,
    paused,
  ];
}

/// Factory wrapper for `google_netapp_volume_replication`.
///
/// Volume replication creates an asynchronous mirror of a volume in a different
/// location. This capability lets you use the replicated volume for critical
/// application activity in case of a location-wide outage or disaster.
///
/// A new destination volume is created as part of the replication resource.
/// It's content is updated on a schedule with content of the source volume. It
/// can be used as a read-only copy while the mirror is enabled, or as an
/// independent read-write volume while the mirror is stopped. A destination
/// volume will also contain the snapshots of the source volume. Resuming a
/// mirror will overwrite all changes on the destination volume with the content
/// of the source volume. While is mirror is enabled, all configuration changes
/// done to source or destination volumes are automatically done to both. Please
/// note that the destination volume is not a resource managed by Terraform.
///
/// Reversing the replication direction is not supported through the provider.
///
/// NetApp Volumes **volume replication** (cross-zone / hybrid mirror).
///
/// **Cost / apply:** Inter Zone Replication Usage Iowa SKU `1432-4402-7168`
/// **$0.11/GiBy** and External Replication Usage `832F-38DB-A8C1`
/// **$0.11/GiBy** (service `FC86-5113-7C81`), plus destination volume
/// capacity on a never_apply [GoogleNetappStoragePool]. Debt-only on
/// `terradart-validate`. **Never** wire into apply-smoke.
final class GoogleNetappVolumeReplication extends Resource {
  GoogleNetappVolumeReplication(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required RefTo<GoogleNetappVolume> volumeName,
    required NetappVolumeReplicationReplicationSchedule replicationSchedule,
    NetappVolumeReplicationDestinationVolumeParameters?
    destinationVolumeParameters,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<bool>? replicationEnabled,
    TfArg<bool>? waitForMirror,
    TfArg<bool>? forceStopping,
    TfArg<bool>? deleteDestinationVolume,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'location': location,
           'volume_name': volumeName.encodeAs('name'),
           'replication_schedule': replicationSchedule,
           if (destinationVolumeParameters != null)
             'destination_volume_parameters': TfArg.literal(
               destinationVolumeParameters.encode(),
             ),
           'description': ?description,
           'labels': ?labels,
           'replication_enabled': ?replicationEnabled,
           'wait_for_mirror': ?waitForMirror,
           'force_stopping': ?forceStopping,
           'delete_destination_volume': ?deleteDestinationVolume,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_netapp_volume_replication';

  @override
  Set<String> get sensitiveFields => _googleNetappVolumeReplicationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetappVolumeReplication>`.
  RefTo<GoogleNetappVolumeReplication> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `destination_volume` attribute.
  TfRef<String> get destinationVolume =>
      TfRef.attribute<String>(this, 'destination_volume');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `healthy` attribute.
  TfRef<bool> get healthy => TfRef.attribute<bool>(this, 'healthy');

  /// Reference to `hybrid_peering_details` attribute.
  TfRef<List<Map<String, Object?>>> get hybridPeeringDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'hybrid_peering_details',
      );

  /// Reference to `hybrid_replication_type` attribute.
  TfRef<String> get hybridReplicationType =>
      TfRef.attribute<String>(this, 'hybrid_replication_type');

  /// Reference to `hybrid_replication_user_commands` attribute.
  TfRef<List<Map<String, Object?>>> get hybridReplicationUserCommands =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'hybrid_replication_user_commands',
      );

  /// Reference to `mirror_state` attribute.
  TfRef<String> get mirrorState =>
      TfRef.attribute<String>(this, 'mirror_state');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');

  /// Reference to `source_volume` attribute.
  TfRef<String> get sourceVolume =>
      TfRef.attribute<String>(this, 'source_volume');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_details` attribute.
  TfRef<String> get stateDetails =>
      TfRef.attribute<String>(this, 'state_details');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `transfer_stats` attribute.
  TfRef<List<Map<String, Object?>>> get transferStats =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'transfer_stats');

  /// Reference to `delete_destination_volume` attribute.
  TfRef<bool> get deleteDestinationVolume =>
      TfRef.attribute<bool>(this, 'delete_destination_volume');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `force_stopping` attribute.
  TfRef<bool> get forceStopping =>
      TfRef.attribute<bool>(this, 'force_stopping');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `replication_enabled` attribute.
  TfRef<bool> get replicationEnabled =>
      TfRef.attribute<bool>(this, 'replication_enabled');

  /// Reference to `replication_schedule` attribute.
  TfRef<String> get replicationSchedule =>
      TfRef.attribute<String>(this, 'replication_schedule');

  /// Reference to `volume_name` attribute.
  TfRef<String> get volumeName => TfRef.attribute<String>(this, 'volume_name');

  /// Reference to `wait_for_mirror` attribute.
  TfRef<bool> get waitForMirror =>
      TfRef.attribute<bool>(this, 'wait_for_mirror');
}
