// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_resource_policy.dart'
    show GoogleComputeResourcePolicy;
import '../compute/google_compute_target_pool.dart'
    show GoogleComputeTargetPool;

/// Sensitive field paths for `google_compute_instance_group_manager`.
const Set<String> _googleComputeInstanceGroupManagerSensitive = <String>{};

/// `list_managed_instances_results` — pagination for the
/// `listManagedInstances` API on this MIG.
extension type const InstanceGroupManagerListManagedInstancesResults._(
  TfArg<String> _
)
    implements TfArg<String> {
  InstanceGroupManagerListManagedInstancesResults.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerListManagedInstancesResults.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerListManagedInstancesResults.arg(TfArg<String> arg)
    : this._(arg);

  static const pageless = InstanceGroupManagerListManagedInstancesResults._(
    TfArgLiteral('PAGELESS'),
  );
  static const paginated = InstanceGroupManagerListManagedInstancesResults._(
    TfArgLiteral('PAGINATED'),
  );

  static const List<InstanceGroupManagerListManagedInstancesResults> values = [
    pageless,
    paginated,
  ];
}

// ===========================================================================
// Enums for update_policy
// ===========================================================================

/// `update_policy.type`. Controls whether the MIG actively performs
/// the rolling update or waits for an external action (resize,
/// recreate-instances) to apply it.
extension type const InstanceGroupManagerUpdatePolicyType._(TfArg<String> _)
    implements TfArg<String> {
  InstanceGroupManagerUpdatePolicyType.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerUpdatePolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerUpdatePolicyType.arg(TfArg<String> arg)
    : this._(arg);

  static const opportunistic = InstanceGroupManagerUpdatePolicyType._(
    TfArgLiteral('OPPORTUNISTIC'),
  );
  static const proactive = InstanceGroupManagerUpdatePolicyType._(
    TfArgLiteral('PROACTIVE'),
  );

  static const List<InstanceGroupManagerUpdatePolicyType> values = [
    opportunistic,
    proactive,
  ];
}

/// `update_policy.minimal_action` / `update_policy.most_disruptive_allowed_action`.
/// Shared enum — both fields accept the same value set.
extension type const InstanceGroupManagerUpdatePolicyAction._(TfArg<String> _)
    implements TfArg<String> {
  InstanceGroupManagerUpdatePolicyAction.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerUpdatePolicyAction.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerUpdatePolicyAction.arg(TfArg<String> arg)
    : this._(arg);

  static const none = InstanceGroupManagerUpdatePolicyAction._(
    TfArgLiteral('NONE'),
  );
  static const refresh = InstanceGroupManagerUpdatePolicyAction._(
    TfArgLiteral('REFRESH'),
  );
  static const restart = InstanceGroupManagerUpdatePolicyAction._(
    TfArgLiteral('RESTART'),
  );
  static const replace = InstanceGroupManagerUpdatePolicyAction._(
    TfArgLiteral('REPLACE'),
  );

  static const List<InstanceGroupManagerUpdatePolicyAction> values = [
    none,
    refresh,
    restart,
    replace,
  ];
}

/// `update_policy.replacement_method`. `SUBSTITUTE` (default) replaces
/// VMs with newly-named ones; `RECREATE` preserves instance names but
/// requires `max_unavailable_*` > 0.
extension type const InstanceGroupManagerUpdatePolicyReplacementMethod._(
  TfArg<String> _
)
    implements TfArg<String> {
  InstanceGroupManagerUpdatePolicyReplacementMethod.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerUpdatePolicyReplacementMethod.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerUpdatePolicyReplacementMethod.arg(TfArg<String> arg)
    : this._(arg);

  static const substitute = InstanceGroupManagerUpdatePolicyReplacementMethod._(
    TfArgLiteral('SUBSTITUTE'),
  );
  static const recreate = InstanceGroupManagerUpdatePolicyReplacementMethod._(
    TfArgLiteral('RECREATE'),
  );

  static const List<InstanceGroupManagerUpdatePolicyReplacementMethod> values =
      [substitute, recreate];
}

// ===========================================================================
// version block (nesting=list, min_items=1)
// ===========================================================================

/// One entry in [versions]. Each version pins an
/// [instanceTemplate] (a `google_compute_instance_template`
/// self-link, typically a within-batch sibling) and optionally caps how
/// many instances run that version via [targetSize].
///
/// Multiple [ComputeInstanceGroupManagerVersion] entries enable canary
/// rollouts: the MIG splits the total [GoogleComputeInstanceGroupManager.targetSize]
/// across versions based on each version's [targetSize] (fixed count
/// or percentage). A version without [targetSize] absorbs the
/// remainder.
@immutable
class ComputeInstanceGroupManagerVersion {
  const ComputeInstanceGroupManagerVersion({
    required this.instanceTemplate,
    this.name,
    this.targetSize,
  });

  /// Self-link of the `google_compute_instance_template` resource used
  /// to create members of this version.
  final TfArg<String> instanceTemplate;

  /// Optional version label. Used in API listings and logs.
  final TfArg<String>? name;

  /// Cap on how many instances run this version (fixed or percent).
  final ComputeInstanceGroupManagerVersionTargetSize? targetSize;

  Map<String, Object?> toArgMap() => {
    'instance_template': instanceTemplate.toTfJson(),
    if (name != null) 'name': name!.toTfJson(),
    if (targetSize != null) 'target_size': [targetSize!.toArgMap()],
  };
}

/// `version.target_size` (`max_items=1`). Exactly one of [fixed] or
/// [percent] should be set.
@immutable
class ComputeInstanceGroupManagerVersionTargetSize {
  const ComputeInstanceGroupManagerVersionTargetSize({
    this.fixed,
    this.percent,
  });

  /// Fixed number of instances managed for this version.
  final TfArg<int>? fixed;

  /// Percentage (0-100) of total MIG size managed for this version.
  final TfArg<int>? percent;

  Map<String, Object?> toArgMap() => {
    if (fixed != null) 'fixed': fixed!.toTfJson(),
    if (percent != null) 'percent': percent!.toTfJson(),
  };
}

// ===========================================================================
// auto_healing_policies block (max_items=1)
// ===========================================================================

/// `auto_healing_policies` block. When a VM fails its [healthCheck]
/// for longer than the initial-delay window, the MIG recreates it.
/// Schema marks both fields as required.
@immutable
class ComputeInstanceGroupManagerAutoHealingPolicy {
  const ComputeInstanceGroupManagerAutoHealingPolicy({
    required this.healthCheck,
    required this.initialDelaySec,
  });

  /// Self-link of a `google_compute_health_check` (or compatible
  /// regional health check). Typically wired as
  /// `var.health_check_id`.
  final TfArg<String> healthCheck;

  /// Seconds to wait after a VM is created before applying autohealing
  /// to it. Schema range: 0-3600.
  final TfArg<int> initialDelaySec;

  Map<String, Object?> toArgMap() => {
    'health_check': healthCheck.toTfJson(),
    'initial_delay_sec': initialDelaySec.toTfJson(),
  };
}

// ===========================================================================
// update_policy block (max_items=1)
// ===========================================================================

/// `update_policy` block. Drives how the MIG rolls a new
/// [ComputeInstanceGroupManagerVersion] across its members.
@immutable
class ComputeInstanceGroupManagerUpdatePolicy {
  const ComputeInstanceGroupManagerUpdatePolicy({
    required this.minimalAction,
    required this.type,
    this.mostDisruptiveAllowedAction,
    this.maxSurgeFixed,
    this.maxSurgePercent,
    this.maxUnavailableFixed,
    this.maxUnavailablePercent,
    this.replacementMethod,
  });

  /// Required. Minimum action the MIG is allowed to apply to a VM.
  final InstanceGroupManagerUpdatePolicyAction minimalAction;

  /// Required. `OPPORTUNISTIC` waits for resize/recreate-instances
  /// calls; `PROACTIVE` actively rolls.
  final InstanceGroupManagerUpdatePolicyType type;

  /// Maximum action the MIG may escalate to.
  final InstanceGroupManagerUpdatePolicyAction? mostDisruptiveAllowedAction;

  /// Extra VMs the MIG may add over [GoogleComputeInstanceGroupManager.targetSize]
  /// during the rollout. Conflicts with [maxSurgePercent].
  final TfArg<int>? maxSurgeFixed;

  /// Percent equivalent of [maxSurgeFixed].
  final TfArg<int>? maxSurgePercent;

  /// VMs allowed to be unavailable simultaneously. Conflicts with
  /// [maxUnavailablePercent].
  final TfArg<int>? maxUnavailableFixed;

  /// Percent equivalent of [maxUnavailableFixed].
  final TfArg<int>? maxUnavailablePercent;

  /// Whether to keep names (`RECREATE`) or randomise them
  /// (`SUBSTITUTE`, default) when swapping VMs.
  final InstanceGroupManagerUpdatePolicyReplacementMethod? replacementMethod;

  Map<String, Object?> toArgMap() => {
    'minimal_action': minimalAction.toTfJson(),
    'type': type.toTfJson(),
    if (mostDisruptiveAllowedAction != null)
      'most_disruptive_allowed_action': mostDisruptiveAllowedAction!.toTfJson(),
    if (maxSurgeFixed != null) 'max_surge_fixed': maxSurgeFixed!.toTfJson(),
    if (maxSurgePercent != null)
      'max_surge_percent': maxSurgePercent!.toTfJson(),
    if (maxUnavailableFixed != null)
      'max_unavailable_fixed': maxUnavailableFixed!.toTfJson(),
    if (maxUnavailablePercent != null)
      'max_unavailable_percent': maxUnavailablePercent!.toTfJson(),
    if (replacementMethod != null)
      'replacement_method': replacementMethod!.toTfJson(),
  };
}

// ===========================================================================
// named_port block (nesting=set)
// ===========================================================================

/// One entry in [namedPorts]. Backend services that reference this
/// MIG by `port_name` look up the matching [port] number here.
@immutable
class ComputeInstanceGroupManagerNamedPort {
  const ComputeInstanceGroupManagerNamedPort({
    required this.name,
    required this.port,
  });

  /// Port label. 1-63 chars, RFC1035.
  final TfArg<String> name;

  /// Port number (1-65535).
  final TfArg<int> port;

  Map<String, Object?> toArgMap() => {
    'name': name.toTfJson(),
    'port': port.toTfJson(),
  };
}

// ===========================================================================
// stateful_disk / stateful_internal_ip / stateful_external_ip blocks
// ===========================================================================

/// `delete_rule` of the `stateful_disk`, `stateful_internal_ip` and
/// `stateful_external_ip` blocks.
extension type const ComputeInstanceGroupManagerStatefulDeleteRule._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeInstanceGroupManagerStatefulDeleteRule.variable(String name)
    : this._(TfArg.variable(name));
  ComputeInstanceGroupManagerStatefulDeleteRule.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeInstanceGroupManagerStatefulDeleteRule.arg(TfArg<String> arg)
    : this._(arg);

  static const never = ComputeInstanceGroupManagerStatefulDeleteRule._(
    TfArgLiteral('NEVER'),
  );
  static const onPermanentInstanceDeletion =
      ComputeInstanceGroupManagerStatefulDeleteRule._(
        TfArgLiteral('ON_PERMANENT_INSTANCE_DELETION'),
      );

  static const List<ComputeInstanceGroupManagerStatefulDeleteRule> values = [
    never,
    onPermanentInstanceDeletion,
  ];
}

/// One entry in [statefulDisks]. Marks a disk attached at
/// [deviceName] as **stateful** — the MIG preserves the disk across
/// VM recreates per [deleteRule].
@immutable
class ComputeInstanceGroupManagerStatefulDisk {
  const ComputeInstanceGroupManagerStatefulDisk({
    required this.deviceName,
    this.deleteRule,
  });

  /// Device name the disk is attached to on the VM (matches the
  /// `device_name` set on the instance template's `disk` block).
  final TfArg<String> deviceName;

  /// `NEVER` (default — detach but keep the disk) or
  /// `ON_PERMANENT_INSTANCE_DELETION` (delete with the VM).
  final ComputeInstanceGroupManagerStatefulDeleteRule? deleteRule;

  Map<String, Object?> toArgMap() => {
    'device_name': deviceName.toTfJson(),
    if (deleteRule != null) 'delete_rule': deleteRule!.toTfJson(),
  };
}

/// One entry in [statefulInternalIps] / [statefulExternalIps].
/// Both blocks share the same shape.
@immutable
class ComputeInstanceGroupManagerStatefulIp {
  const ComputeInstanceGroupManagerStatefulIp({
    this.interfaceName,
    this.deleteRule,
  });

  /// Name of the VM network interface the IP is attached to.
  final TfArg<String>? interfaceName;

  /// `NEVER` (default — detach but keep the Address) or
  /// `ON_PERMANENT_INSTANCE_DELETION` (delete with the VM).
  final ComputeInstanceGroupManagerStatefulDeleteRule? deleteRule;

  Map<String, Object?> toArgMap() => {
    if (interfaceName != null) 'interface_name': interfaceName!.toTfJson(),
    if (deleteRule != null) 'delete_rule': deleteRule!.toTfJson(),
  };
}

// ===========================================================================
// all_instances_config block (max_items=1)
// ===========================================================================

/// `all_instances_config` block. Patches labels and metadata onto
/// every VM the MIG manages, overlaying the instance template's
/// values.
@immutable
class ComputeInstanceGroupManagerAllInstancesConfig {
  const ComputeInstanceGroupManagerAllInstancesConfig({
    this.labels,
    this.metadata,
  });

  final TfArg<Map<String, String>>? labels;
  final TfArg<Map<String, String>>? metadata;

  Map<String, Object?> toArgMap() => {
    if (labels != null) 'labels': labels!.toTfJson(),
    if (metadata != null) 'metadata': metadata!.toTfJson(),
  };
}

// ===========================================================================
// instance_lifecycle_policy block (max_items=1)
// ===========================================================================

/// `instance_lifecycle_policy.default_action_on_failure`: what the MIG
/// does with a failed VM.
extension type const InstanceGroupManagerDefaultActionOnFailure._(
  TfArg<String> _
)
    implements TfArg<String> {
  InstanceGroupManagerDefaultActionOnFailure.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerDefaultActionOnFailure.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerDefaultActionOnFailure.arg(TfArg<String> arg)
    : this._(arg);

  static const repair = InstanceGroupManagerDefaultActionOnFailure._(
    TfArgLiteral('REPAIR'),
  );
  static const doNothing = InstanceGroupManagerDefaultActionOnFailure._(
    TfArgLiteral('DO_NOTHING'),
  );

  static const List<InstanceGroupManagerDefaultActionOnFailure> values = [
    repair,
    doNothing,
  ];
}

/// `instance_lifecycle_policy.on_failed_health_check`: what the MIG does
/// with a VM that fails a health check. `defaultAction` follows
/// `default_action_on_failure`.
extension type const InstanceGroupManagerOnFailedHealthCheck._(TfArg<String> _)
    implements TfArg<String> {
  InstanceGroupManagerOnFailedHealthCheck.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerOnFailedHealthCheck.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerOnFailedHealthCheck.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultAction = InstanceGroupManagerOnFailedHealthCheck._(
    TfArgLiteral('DEFAULT_ACTION'),
  );
  static const doNothing = InstanceGroupManagerOnFailedHealthCheck._(
    TfArgLiteral('DO_NOTHING'),
  );
  static const repair = InstanceGroupManagerOnFailedHealthCheck._(
    TfArgLiteral('REPAIR'),
  );

  static const List<InstanceGroupManagerOnFailedHealthCheck> values = [
    defaultAction,
    doNothing,
    repair,
  ];
}

/// `instance_lifecycle_policy.force_update_on_repair`: whether a repair
/// applies the latest template and per-instance configuration.
extension type const InstanceGroupManagerForceUpdateOnRepair._(TfArg<String> _)
    implements TfArg<String> {
  InstanceGroupManagerForceUpdateOnRepair.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerForceUpdateOnRepair.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerForceUpdateOnRepair.arg(TfArg<String> arg)
    : this._(arg);

  static const yes = InstanceGroupManagerForceUpdateOnRepair._(
    TfArgLiteral('YES'),
  );
  static const no = InstanceGroupManagerForceUpdateOnRepair._(
    TfArgLiteral('NO'),
  );

  static const List<InstanceGroupManagerForceUpdateOnRepair> values = [yes, no];
}

/// `instance_lifecycle_policy` block — fine-grained behavior on
/// failures and template updates.
@immutable
class ComputeInstanceGroupManagerInstanceLifecyclePolicy {
  const ComputeInstanceGroupManagerInstanceLifecyclePolicy({
    this.defaultActionOnFailure,
    this.forceUpdateOnRepair,
    this.onFailedHealthCheck,
  });

  /// Default behavior for instance or health check failures.
  final InstanceGroupManagerDefaultActionOnFailure? defaultActionOnFailure;

  /// `yes` to apply the latest template when repairing a VM; `no`
  /// (default) to honor the update policy.
  final InstanceGroupManagerForceUpdateOnRepair? forceUpdateOnRepair;

  /// Behavior for a VM that fails a health check.
  final InstanceGroupManagerOnFailedHealthCheck? onFailedHealthCheck;

  Map<String, Object?> toArgMap() => {
    if (defaultActionOnFailure != null)
      'default_action_on_failure': defaultActionOnFailure!.toTfJson(),
    if (forceUpdateOnRepair != null)
      'force_update_on_repair': forceUpdateOnRepair!.toTfJson(),
    if (onFailedHealthCheck != null)
      'on_failed_health_check': onFailedHealthCheck!.toTfJson(),
  };
}

// ===========================================================================
// standby_policy block (max_items=1)
// ===========================================================================

/// `standby_policy.mode`. How the MIG resumes standby VMs.
extension type const InstanceGroupManagerStandbyPolicyMode._(TfArg<String> _)
    implements TfArg<String> {
  InstanceGroupManagerStandbyPolicyMode.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerStandbyPolicyMode.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerStandbyPolicyMode.arg(TfArg<String> arg)
    : this._(arg);

  /// The MIG resumes or starts standby VMs only on an explicit resize.
  static const manual = InstanceGroupManagerStandbyPolicyMode._(
    TfArgLiteral('MANUAL'),
  );

  /// The MIG resumes or starts standby VMs as it scales out.
  static const scaleOutPool = InstanceGroupManagerStandbyPolicyMode._(
    TfArgLiteral('SCALE_OUT_POOL'),
  );

  static const List<InstanceGroupManagerStandbyPolicyMode> values = [
    manual,
    scaleOutPool,
  ];
}

/// `standby_policy` block — controls how the MIG resumes VMs from a
/// standby pool during scale-out.
@immutable
class ComputeInstanceGroupManagerStandbyPolicy {
  const ComputeInstanceGroupManagerStandbyPolicy({
    this.initialDelaySec,
    this.mode,
  });

  /// Seconds to wait after creating a VM before allowing standby
  /// transitions (0-3600, default 0).
  final TfArg<int>? initialDelaySec;

  /// Standby mode. Defaults to [InstanceGroupManagerStandbyPolicyMode.manual].
  final InstanceGroupManagerStandbyPolicyMode? mode;

  Map<String, Object?> toArgMap() => {
    if (initialDelaySec != null)
      'initial_delay_sec': initialDelaySec!.toTfJson(),
    if (mode != null) 'mode': mode!.toTfJson(),
  };
}

// ===========================================================================
// target_size_policy block (nesting=list, no max_items)
// ===========================================================================

/// `target_size_policy.mode`. How the MIG creates VMs to reach its target size.
extension type const InstanceGroupManagerTargetSizePolicyMode._(TfArg<String> _)
    implements TfArg<String> {
  InstanceGroupManagerTargetSizePolicyMode.variable(String name)
    : this._(TfArg.variable(name));
  InstanceGroupManagerTargetSizePolicyMode.expression(String template)
    : this._(TfArg.expression(template));
  const InstanceGroupManagerTargetSizePolicyMode.arg(TfArg<String> arg)
    : this._(arg);

  /// All VMs at once; the MIG creates none until it can create every one.
  static const bulk = InstanceGroupManagerTargetSizePolicyMode._(
    TfArgLiteral('BULK'),
  );

  /// Each VM on its own, as soon as it can be created.
  static const individual = InstanceGroupManagerTargetSizePolicyMode._(
    TfArgLiteral('INDIVIDUAL'),
  );

  static const List<InstanceGroupManagerTargetSizePolicyMode> values = [
    bulk,
    individual,
  ];
}

/// One entry in [targetSizePolicies]. Configures whether the MIG
/// creates VMs individually or all at once to reach
/// [GoogleComputeInstanceGroupManager.targetSize].
@immutable
class ComputeInstanceGroupManagerTargetSizePolicy {
  const ComputeInstanceGroupManagerTargetSizePolicy({required this.mode});

  /// Required. The provisioning mode.
  final InstanceGroupManagerTargetSizePolicyMode mode;

  Map<String, Object?> toArgMap() => {'mode': mode};
}

// ===========================================================================
// resource_policies block (max_items=1)
// ===========================================================================

/// `resource_policies` block — wires the MIG to a
/// `google_compute_resource_policy` workload policy.
@immutable
class ComputeInstanceGroupManagerResourcePolicies {
  const ComputeInstanceGroupManagerResourcePolicies({this.workloadPolicy});

  /// Full or partial URL of the workload policy.
  final RefTo<GoogleComputeResourcePolicy>? workloadPolicy;

  Map<String, Object?> toArgMap() => {
    if (workloadPolicy != null)
      'workload_policy': workloadPolicy!.encodeAs('self_link').toTfJson(),
  };
}

/// Factory wrapper for `google_compute_instance_group_manager`.
///
/// Creates a managed instance group using the information that you specify in
/// the request. After the group is created, it schedules an action to create
/// instances in the group using the specified instance template. This operation
/// is marked as DONE when the group is created even if the instances in the
/// group have not yet been created. You must separately verify the status of
/// the individual instances.
///
/// A managed instance group can have up to 1000 VM instances per group.
///
/// A **zonal** Managed Instance Group (MIG). The MIG schedules and
/// maintains a fleet of VM instances inside a single GCP zone using one
/// or more [version] blocks, each pointing at a
/// `google_compute_instance_template`. The MIG drives the lifecycle of
/// its members: it creates and resizes VMs to match [targetSize],
/// recreates unhealthy VMs per [autoHealingPolicies], rolls new
/// templates out under [updatePolicy], and (optionally) preserves
/// per-instance state via [statefulDisk] / [statefulInternalIp] /
/// [statefulExternalIp].
///
/// For multi-zone (regional) MIGs use
/// `google_compute_region_instance_group_manager` (curated separately).
/// The two resources share most fields; the regional variant adds
/// `distribution_policy_*` zone-spread controls and
/// `update_policy.instance_redistribution_type`, and replaces this
/// resource's [zone] with `region`.
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_compute_instance_group_manager.`).
/// - `name`: GCP resource name (1-63 chars, lowercase RFC1035).
/// - `zone`: GCP zone. The Terraform schema lists this as
///   optional+computed (the provider falls back to the provider-level
///   zone), but it is wrapped as required here to keep cross-zone
///   composition explicit.
/// - `base_instance_name`: 1-58 chars; each VM the MIG creates is named
///   `<base_instance_name>-<random4>`.
/// - At least one [ComputeInstanceGroupManagerVersion] in [versions]; each
///   version requires an `instance_template` self-link.
///
/// Cross-resource references (typical wiring):
/// - [ComputeInstanceGroupManagerVersion.instanceTemplate]: self-link of a
///   `google_compute_instance_template` resource (curated as a sibling
///   in the same batch). The MIG creates members from this template.
/// - [ComputeInstanceGroupManagerAutoHealingPolicy.healthCheck]: self-link of a
///   `google_compute_health_check` (or `google_compute_region_health_check`
///   for compatible types). When a VM fails this health check for
///   longer than [ComputeInstanceGroupManagerAutoHealingPolicy.initialDelaySec],
///   the MIG recreates it.
/// - [targetPools]: self-links of `google_compute_target_pool`. New VMs
///   are added to these target pools; pre-existing VMs are not
///   retroactively rebalanced.
/// - Outbound: reference `instanceGroup` as the `backend.group` of a
///   `google_compute_backend_service` to put the MIG behind a load
///   balancer.
///
/// Example (single-version zonal MIG with autohealing and a rolling
/// proactive update policy):
/// ```dart
/// final mig = GoogleComputeInstanceGroupManager(
///   'web',
///   name: TfArg.literal('web-mig'),
///   zone: TfArg.literal('asia-northeast1-a'),
///   baseInstanceName: TfArg.literal('web'),
///   targetSize: TfArg.literal(3),
///   versions: [
///     ComputeInstanceGroupManagerVersion(
///       name: TfArg.literal('canary'),
///       instanceTemplate: TfArg.literal(
///         // var.instance_template_id — within-batch sibling self-link.
///         'projects/p/global/instanceTemplates/web-v2',
///       ),
///     ),
///   ],
///   namedPorts: [
///     ComputeInstanceGroupManagerNamedPort(
///       name: TfArg.literal('http'),
///       port: TfArg.literal(80),
///     ),
///   ],
///   autoHealingPolicies: ComputeInstanceGroupManagerAutoHealingPolicy(
///     healthCheck: TfArg.literal(
///       // var.health_check_id — typically a Batch 4 health check.
///       'projects/p/global/healthChecks/web-hc',
///     ),
///     initialDelaySec: TfArg.literal(300),
///   ),
///   updatePolicy: ComputeInstanceGroupManagerUpdatePolicy(
///     type: InstanceGroupManagerUpdatePolicyType.proactive,
///     minimalAction: InstanceGroupManagerUpdatePolicyAction.replace,
///     maxSurgeFixed: TfArg.literal(1),
///     maxUnavailableFixed: TfArg.literal(0),
///     replacementMethod:
///         InstanceGroupManagerUpdatePolicyReplacementMethod.substitute,
///   ),
/// );
/// ```
///
/// Sensitive fields: none. The MIG carries no secrets in its schema.
final class GoogleComputeInstanceGroupManager extends Resource {
  GoogleComputeInstanceGroupManager(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? zone,
    TfArg<String>? description,
    required TfArg<String> baseInstanceName,
    TfArg<num>? targetSize,
    TfArg<num>? targetStoppedSize,
    TfArg<num>? targetSuspendedSize,
    InstanceGroupManagerListManagedInstancesResults?
    listManagedInstancesResults,
    TfArg<bool>? waitForInstances,
    TfArg<String>? waitForInstancesStatus,
    TfArg<List<RefTo<GoogleComputeTargetPool>>>? targetPools,
    required List<ComputeInstanceGroupManagerVersion> versions,
    List<ComputeInstanceGroupManagerNamedPort>? namedPorts,
    ComputeInstanceGroupManagerAutoHealingPolicy? autoHealingPolicies,
    ComputeInstanceGroupManagerUpdatePolicy? updatePolicy,
    ComputeInstanceGroupManagerInstanceLifecyclePolicy? instanceLifecyclePolicy,
    ComputeInstanceGroupManagerStandbyPolicy? standbyPolicy,
    List<ComputeInstanceGroupManagerTargetSizePolicy>? targetSizePolicies,
    ComputeInstanceGroupManagerResourcePolicies? resourcePolicies,
    ComputeInstanceGroupManagerAllInstancesConfig? allInstancesConfig,
    List<ComputeInstanceGroupManagerStatefulDisk>? statefulDisks,
    List<ComputeInstanceGroupManagerStatefulIp>? statefulInternalIps,
    List<ComputeInstanceGroupManagerStatefulIp>? statefulExternalIps,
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
           'zone': ?zone,
           'description': ?description,
           'base_instance_name': baseInstanceName,
           'target_size': ?targetSize,
           'target_stopped_size': ?targetStoppedSize,
           'target_suspended_size': ?targetSuspendedSize,
           'list_managed_instances_results': ?listManagedInstancesResults,
           'wait_for_instances': ?waitForInstances,
           'wait_for_instances_status': ?waitForInstancesStatus,
           'target_pools': ?targetPools?.encodeAs('self_link'),
           'version': TfArg.literal(versions.map((v) => v.toArgMap()).toList()),
           if (namedPorts != null)
             'named_port': TfArg.literal(
               namedPorts.map((p) => p.toArgMap()).toList(),
             ),
           if (autoHealingPolicies != null)
             'auto_healing_policies': TfArg.literal([
               autoHealingPolicies.toArgMap(),
             ]),
           if (updatePolicy != null)
             'update_policy': TfArg.literal([updatePolicy.toArgMap()]),
           if (instanceLifecyclePolicy != null)
             'instance_lifecycle_policy': TfArg.literal([
               instanceLifecyclePolicy.toArgMap(),
             ]),
           if (standbyPolicy != null)
             'standby_policy': TfArg.literal([standbyPolicy.toArgMap()]),
           if (targetSizePolicies != null)
             'target_size_policy': TfArg.literal(
               targetSizePolicies.map((p) => p.toArgMap()).toList(),
             ),
           if (resourcePolicies != null)
             'resource_policies': TfArg.literal([resourcePolicies.toArgMap()]),
           if (allInstancesConfig != null)
             'all_instances_config': TfArg.literal([
               allInstancesConfig.toArgMap(),
             ]),
           if (statefulDisks != null)
             'stateful_disk': TfArg.literal(
               statefulDisks.map((d) => d.toArgMap()).toList(),
             ),
           if (statefulInternalIps != null)
             'stateful_internal_ip': TfArg.literal(
               statefulInternalIps.map((i) => i.toArgMap()).toList(),
             ),
           if (statefulExternalIps != null)
             'stateful_external_ip': TfArg.literal(
               statefulExternalIps.map((i) => i.toArgMap()).toList(),
             ),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_instance_group_manager';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeInstanceGroupManagerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeInstanceGroupManager>`.
  RefTo<GoogleComputeInstanceGroupManager> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `instance_group` attribute.
  TfRef<String> get instanceGroup =>
      TfRef.attribute<String>(this, 'instance_group');

  /// Reference to `operation` attribute.
  TfRef<String> get operation => TfRef.attribute<String>(this, 'operation');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `status` attribute.
  TfRef<List<Map<String, Object?>>> get status =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'status');

  /// Reference to `base_instance_name` attribute.
  TfRef<String> get baseInstanceName =>
      TfRef.attribute<String>(this, 'base_instance_name');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `list_managed_instances_results` attribute.
  TfRef<String> get listManagedInstancesResults =>
      TfRef.attribute<String>(this, 'list_managed_instances_results');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `target_pools` attribute.
  TfRef<List<String>> get targetPools =>
      TfRef.attribute<List<String>>(this, 'target_pools');

  /// Reference to `target_size` attribute.
  TfRef<num> get targetSize => TfRef.attribute<num>(this, 'target_size');

  /// Reference to `target_stopped_size` attribute.
  TfRef<num> get targetStoppedSize =>
      TfRef.attribute<num>(this, 'target_stopped_size');

  /// Reference to `target_suspended_size` attribute.
  TfRef<num> get targetSuspendedSize =>
      TfRef.attribute<num>(this, 'target_suspended_size');

  /// Reference to `wait_for_instances` attribute.
  TfRef<bool> get waitForInstances =>
      TfRef.attribute<bool>(this, 'wait_for_instances');

  /// Reference to `wait_for_instances_status` attribute.
  TfRef<String> get waitForInstancesStatus =>
      TfRef.attribute<String>(this, 'wait_for_instances_status');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');

  /// Reference to `id` attribute
  /// (`projects/{project}/zones/{zone}/instanceGroupManagers/{name}`).
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to the server-assigned numeric `instance_group_manager_id`.
  /// Kept at `TfRef<int>` — schema type is `number` (derived would widen
  /// to `TfRef<num>`).
  TfRef<int> get instanceGroupManagerId =>
      TfRef.attribute<int>(this, 'instance_group_manager_id');
}
