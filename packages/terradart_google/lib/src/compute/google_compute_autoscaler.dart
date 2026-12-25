// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance_group_manager.dart'
    show GoogleComputeInstanceGroupManager;

/// Sensitive field paths for `google_compute_autoscaler`.
const Set<String> _googleComputeAutoscalerSensitive = <String>{};

// ===========================================================================
// Enums
// ===========================================================================

/// Operating mode for the autoscaling policy. The schema declares this
/// as a free-form string — the enum below pins the API-accepted set so
/// callers cannot mis-spell it. Default is [on] when the field is
/// omitted from the request.
///
/// - [off] — autoscaling is disabled; the MIG stays at its current size.
/// - [onlyUp] — the autoscaler may scale **out** (add replicas) but
///   never scale **in** (remove replicas). The legacy alias
///   [onlyScaleOut] emits the same token; prefer [onlyUp] for new code.
/// - [onlyScaleOut] — alias for [onlyUp]; some GCP samples still use
///   this name. Retained for surface compatibility.
/// - [on] — full bidirectional autoscaling.
extension type const AutoscalerMode._(TfArg<String> _)
    implements TfArg<String> {
  AutoscalerMode.variable(String name) : this._(TfArg.variable(name));
  AutoscalerMode.expression(String template)
    : this._(TfArg.expression(template));
  const AutoscalerMode.arg(TfArg<String> arg) : this._(arg);

  static const off = AutoscalerMode._(TfArgLiteral('OFF'));
  static const onlyUp = AutoscalerMode._(TfArgLiteral('ONLY_UP'));
  static const onlyScaleOut = AutoscalerMode._(TfArgLiteral('ONLY_SCALE_OUT'));
  static const on = AutoscalerMode._(TfArgLiteral('ON'));

  static const List<AutoscalerMode> values = [off, onlyUp, onlyScaleOut, on];
}

/// Predictive autoscaling method for [ComputeAutoscalerCpuUtilization].
///
/// - [none] — disable predictive autoscaling (default).
/// - [optimizeAvailability] — monitor weekly load patterns and scale out
///   ahead of anticipated demand.
extension type const AutoscalerCpuPredictiveMethod._(TfArg<String> _)
    implements TfArg<String> {
  AutoscalerCpuPredictiveMethod.variable(String name)
    : this._(TfArg.variable(name));
  AutoscalerCpuPredictiveMethod.expression(String template)
    : this._(TfArg.expression(template));
  const AutoscalerCpuPredictiveMethod.arg(TfArg<String> arg) : this._(arg);

  static const none = AutoscalerCpuPredictiveMethod._(TfArgLiteral('NONE'));
  static const optimizeAvailability = AutoscalerCpuPredictiveMethod._(
    TfArgLiteral('OPTIMIZE_AVAILABILITY'),
  );

  static const List<AutoscalerCpuPredictiveMethod> values = [
    none,
    optimizeAvailability,
  ];
}

/// Defines how a custom-metric value is interpreted by the autoscaler.
/// Mirrors the API's `utilizationTargetType` enum.
///
/// - [gauge] — the metric is an instantaneous reading; the autoscaler
///   keeps it at [ComputeAutoscalerMetric.target].
/// - [deltaPerSecond] — the metric is a per-second rate.
/// - [deltaPerMinute] — the metric is a per-minute rate.
extension type const AutoscalerMetricType._(TfArg<String> _)
    implements TfArg<String> {
  AutoscalerMetricType.variable(String name) : this._(TfArg.variable(name));
  AutoscalerMetricType.expression(String template)
    : this._(TfArg.expression(template));
  const AutoscalerMetricType.arg(TfArg<String> arg) : this._(arg);

  static const gauge = AutoscalerMetricType._(TfArgLiteral('GAUGE'));
  static const deltaPerSecond = AutoscalerMetricType._(
    TfArgLiteral('DELTA_PER_SECOND'),
  );
  static const deltaPerMinute = AutoscalerMetricType._(
    TfArgLiteral('DELTA_PER_MINUTE'),
  );

  static const List<AutoscalerMetricType> values = [
    gauge,
    deltaPerSecond,
    deltaPerMinute,
  ];
}

// ===========================================================================
// autoscaling_policy (max_items=1, required by the schema)
// ===========================================================================

/// `autoscaling_policy` block — the heart of the autoscaler. Combines a
/// replica range ([minReplicas]..[maxReplicas]) with one or more signal
/// sub-blocks ([cpuUtilization], [loadBalancingUtilization], [metrics])
/// and optional smoothing controls ([cooldownPeriod], [scaleInControl],
/// [scalingSchedules]).
///
/// At least one signal sub-block is recommended; if none are set the GCP
/// API falls back to CPU utilization at 0.6 (60%).
@immutable
class ComputeAutoscalerAutoscalingPolicy {
  const ComputeAutoscalerAutoscalingPolicy({
    required this.minReplicas,
    required this.maxReplicas,
    this.cooldownPeriod,
    this.mode,
    this.cpuUtilization,
    this.loadBalancingUtilization,
    this.metrics,
    this.scaleInControl,
    this.scalingSchedules,
  });

  /// Minimum number of replicas the autoscaler may scale **down** to.
  /// Must be `>= 0`. The schema marks this required.
  final TfArg<int> minReplicas;

  /// Maximum number of replicas the autoscaler may scale **up** to.
  /// Must be `>= minReplicas`. The schema marks this required.
  final TfArg<int> maxReplicas;

  /// Number of seconds the autoscaler waits before collecting metrics
  /// from a freshly-launched instance. Defaults to 60 on the API side
  /// when omitted; raise this for workloads with slow startup paths.
  final TfArg<int>? cooldownPeriod;

  /// Operating mode for the policy. Omitted -> API default ([on]).
  final AutoscalerMode? mode;

  /// CPU-utilization signal. Mutually compatible with the other signal
  /// blocks; the autoscaler picks the **highest** recommended size.
  final ComputeAutoscalerCpuUtilization? cpuUtilization;

  /// Load-balancing utilization signal. Requires the target MIG to sit
  /// behind a backend service with `utilization` balancing mode.
  final ComputeAutoscalerLoadBalancingUtilization? loadBalancingUtilization;

  /// Custom Stackdriver / Cloud Monitoring metrics. Each entry defines
  /// one metric the autoscaler will observe; the policy picks the
  /// highest recommendation across all signals.
  final List<ComputeAutoscalerMetric>? metrics;

  /// Smoothing applied to scale-**in** decisions (replica removals).
  /// Prevents the autoscaler from shedding replicas too aggressively
  /// during traffic dips.
  final ComputeAutoscalerScaleInControl? scaleInControl;

  /// Scheduled scaling overrides. Each entry pins a minimum replica
  /// count during a cron-defined time window.
  final List<ComputeAutoscalerScalingSchedule>? scalingSchedules;

  Map<String, Object?> toArgMap() => {
    'min_replicas': minReplicas.toTfJson(),
    'max_replicas': maxReplicas.toTfJson(),
    if (cooldownPeriod != null) 'cooldown_period': cooldownPeriod!.toTfJson(),
    if (mode != null) 'mode': mode!.toTfJson(),
    if (cpuUtilization != null) 'cpu_utilization': [cpuUtilization!.toArgMap()],
    if (loadBalancingUtilization != null)
      'load_balancing_utilization': [loadBalancingUtilization!.toArgMap()],
    if (metrics != null) 'metric': metrics!.map((m) => m.toArgMap()).toList(),
    if (scaleInControl != null)
      'scale_in_control': [scaleInControl!.toArgMap()],
    if (scalingSchedules != null)
      'scaling_schedules': scalingSchedules!.map((s) => s.toArgMap()).toList(),
  };
}

// ===========================================================================
// cpu_utilization (max_items=1)
// ===========================================================================

/// `cpu_utilization` block. Drives autoscaling against the average CPU
/// usage of instances in the target MIG.
@immutable
class ComputeAutoscalerCpuUtilization {
  const ComputeAutoscalerCpuUtilization({
    required this.target,
    this.predictiveMethod,
  });

  /// Target average CPU utilization, in the range `(0.0, 1.0]`. For
  /// example, `0.6` means "keep instances at ~60% CPU on average". The
  /// schema marks this required.
  final TfArg<double> target;

  /// Optional predictive method. Omitted -> API default
  /// ([AutoscalerCpuPredictiveMethod.none]).
  final AutoscalerCpuPredictiveMethod? predictiveMethod;

  Map<String, Object?> toArgMap() => {
    'target': target.toTfJson(),
    if (predictiveMethod != null)
      'predictive_method': predictiveMethod!.toTfJson(),
  };
}

// ===========================================================================
// load_balancing_utilization (max_items=1)
// ===========================================================================

/// `load_balancing_utilization` block. Drives autoscaling against
/// backend-capacity utilization (HTTP(S) load balancer with
/// `utilization` balancing mode).
@immutable
class ComputeAutoscalerLoadBalancingUtilization {
  const ComputeAutoscalerLoadBalancingUtilization({required this.target});

  /// Target fraction of backend capacity utilization (0.0..1.0). The
  /// schema marks this required; defaults to 0.8 on the API side.
  final TfArg<double> target;

  Map<String, Object?> toArgMap() => {'target': target.toTfJson()};
}

// ===========================================================================
// metric[] (list, unbounded)
// ===========================================================================

/// One `metric` entry — a custom Stackdriver / Cloud Monitoring signal.
/// Exactly one of [target] / [singleInstanceAssignment] is typically
/// set; the GCP API enforces the constraint at apply time.
@immutable
class ComputeAutoscalerMetric {
  const ComputeAutoscalerMetric({
    required this.name,
    this.target,
    this.type,
    this.singleInstanceAssignment,
    this.filter,
  });

  /// Stackdriver metric identifier (e.g.
  /// `'pubsub.googleapis.com/subscription/num_undelivered_messages'`).
  /// The metric must emit `INT64` or `DOUBLE` values; negative values
  /// are not supported.
  final TfArg<String> name;

  /// Target value the autoscaler maintains for this metric. Mutually
  /// exclusive in practice with [singleInstanceAssignment].
  final TfArg<double>? target;

  /// How the metric value is interpreted ([gauge] / [deltaPerSecond] /
  /// [deltaPerMinute]).
  final AutoscalerMetricType? type;

  /// Per-instance assignment for **per-group** metrics: the metric
  /// reports the total amount of work; this value is the amount one
  /// instance can handle. Mutually exclusive with [target].
  final TfArg<double>? singleInstanceAssignment;

  /// Optional Monitoring TimeSeries filter. The default
  /// (`'resource.type = gce_instance'`) selects per-instance gauges; set
  /// a custom filter for per-group metrics on other resource types.
  final TfArg<String>? filter;

  Map<String, Object?> toArgMap() => {
    'name': name.toTfJson(),
    if (target != null) 'target': target!.toTfJson(),
    if (type != null) 'type': type!.toTfJson(),
    if (singleInstanceAssignment != null)
      'single_instance_assignment': singleInstanceAssignment!.toTfJson(),
    if (filter != null) 'filter': filter!.toTfJson(),
  };
}

// ===========================================================================
// scale_in_control (max_items=1)
// ===========================================================================

/// `scale_in_control` block. Caps how aggressively the autoscaler may
/// shed replicas inside a [timeWindowSec]-second sliding window — useful
/// for stateful workloads that need warm capacity to drain gracefully.
@immutable
class ComputeAutoscalerScaleInControl {
  const ComputeAutoscalerScaleInControl({
    this.maxScaledInReplicas,
    this.timeWindowSec,
  });

  /// Upper bound on replicas removed within [timeWindowSec]. The schema
  /// requires at least one of [maxScaledInReplicas] / [timeWindowSec];
  /// both are typically set together.
  final ComputeAutoscalerScaleInReplicas? maxScaledInReplicas;

  /// Lookback window, in seconds. The autoscaler computes a moving
  /// total of scale-in events over this duration and refuses to exceed
  /// [maxScaledInReplicas] within it.
  final TfArg<int>? timeWindowSec;

  Map<String, Object?> toArgMap() => {
    if (maxScaledInReplicas != null)
      'max_scaled_in_replicas': [maxScaledInReplicas!.toArgMap()],
    if (timeWindowSec != null) 'time_window_sec': timeWindowSec!.toTfJson(),
  };
}

/// `max_scaled_in_replicas` sub-block. Express the cap as either a
/// [fixed] count or a [percent] of the current MIG size; the schema
/// requires at least one of the two.
@immutable
class ComputeAutoscalerScaleInReplicas {
  const ComputeAutoscalerScaleInReplicas({this.fixed, this.percent});

  /// Fixed maximum number of VM instances that may be removed inside
  /// the parent [ComputeAutoscalerScaleInControl.timeWindowSec] window. Must
  /// be a positive integer.
  final TfArg<int>? fixed;

  /// Percentage of the current MIG size that may be removed (0..100).
  final TfArg<int>? percent;

  Map<String, Object?> toArgMap() => {
    if (fixed != null) 'fixed': fixed!.toTfJson(),
    if (percent != null) 'percent': percent!.toTfJson(),
  };
}

// ===========================================================================
// scaling_schedules (set, unbounded)
// ===========================================================================

/// One `scaling_schedules` entry, identified by its [name].
///
/// Each schedule pins a [minRequiredReplicas] floor for instances during
/// a cron-defined time window. Multiple schedules may overlap; the
/// effective floor is the maximum across all active schedules.
@immutable
class ComputeAutoscalerScalingSchedule {
  const ComputeAutoscalerScalingSchedule({
    required this.name,
    required this.minRequiredReplicas,
    required this.schedule,
    required this.durationSec,
    this.timeZone,
    this.disabled,
    this.description,
  });

  /// The schedule's name, unique within the policy.
  final TfArg<String> name;

  /// Minimum replica count the autoscaler will recommend while this
  /// schedule is active.
  final TfArg<int> minRequiredReplicas;

  /// Cron-format start times (extended cron, with optional year). E.g.
  /// `'0 9 * * MON-FRI'` for weekday mornings.
  final TfArg<String> schedule;

  /// Duration of each scheduled window, in seconds. Minimum: 300.
  final TfArg<int> durationSec;

  /// IANA time-zone name (e.g. `'Asia/Tokyo'`). Defaults to `'UTC'`.
  final TfArg<String>? timeZone;

  /// When `true`, the schedule is recorded but has no effect on
  /// recommendations. Useful for parking a schedule without deleting it.
  final TfArg<bool>? disabled;

  /// Free-form description.
  final TfArg<String>? description;

  Map<String, Object?> toArgMap() => {
    'name': name.toTfJson(),
    'min_required_replicas': minRequiredReplicas.toTfJson(),
    'schedule': schedule.toTfJson(),
    'duration_sec': durationSec.toTfJson(),
    if (timeZone != null) 'time_zone': timeZone!.toTfJson(),
    if (disabled != null) 'disabled': disabled!.toTfJson(),
    if (description != null) 'description': description!.toTfJson(),
  };
}

// ===========================================================================
// Factory
// ===========================================================================

/// Factory wrapper for `google_compute_autoscaler`.
///
/// Represents an Autoscaler resource.
///
/// Autoscalers allow you to automatically scale virtual machine instances in
/// managed instance groups according to an autoscaling policy that you define.
///
/// A **zonal** autoscaler attached to a
/// `google_compute_instance_group_manager` (zonal MIG). The autoscaler
/// observes one or more signals (CPU utilization, load-balancing
/// utilization, or a custom Stackdriver metric) and resizes the target
/// MIG within `[minReplicas, maxReplicas]`. For regional MIGs, use the
/// sibling `google_compute_region_autoscaler` resource (curated
/// separately).
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_compute_autoscaler.`).
/// - `name`: GCP autoscaler name. 1-63 chars, RFC 1035
///   (`[a-z]([-a-z0-9]*[a-z0-9])?`). Forces replacement when changed.
/// - [zone]: GCP zone the autoscaler lives in (e.g. `'us-central1-a'`).
///   Required in practice — without it the provider falls back to the
///   provider-level default zone, which makes the stack non-portable
///   across environments and silently scales the wrong MIG when callers
///   re-target. Pass `TfArg.literal('asia-northeast1-a')` or
///   `...` against a tfvar.
/// - [target]: self-link to the `google_compute_instance_group_manager`
///   this autoscaler will scale. Pass
///   `igm.selfLink` — `igm.name` (just the bare name) is
///   **not** sufficient because the API requires the full
///   `projects/{project}/zones/{zone}/instanceGroupManagers/{name}` URL.
///   Both resources must live in the **same zone**.
/// - [autoscalingPolicy]: the scaling rule itself. Required by the
///   schema; the GCP API rejects an autoscaler with no policy block.
///
/// Cross-resource chain:
/// ```text
/// google_compute_instance_template  (the per-VM blueprint)
///   -> google_compute_instance_group_manager  (zonal MIG)
///        -> google_compute_autoscaler  (this resource)
/// ```
/// The IGM is a sibling Batch 3 resource; this autoscaler must reference
/// its `self_link` (NOT `id`) and run in the matching zone.
///
/// Example (CPU-only autoscaler with cooldown):
/// ```dart
/// final template = add(GoogleComputeInstanceTemplate(
///   'template',
///   machineType: .literal('e2-micro'),
///   disk: [ComputeInstanceTemplateDisk()],
/// ));
/// final igm = GoogleComputeInstanceGroupManager(
///   'web_igm',
///   name: TfArg.literal('web-igm'),
///   zone: TfArg.literal('asia-northeast1-a'),
///   baseInstanceName: .literal('web'),
///   versions: [
///     ComputeInstanceGroupManagerVersion(
///       instanceTemplate: template.selfLink,
///     ),
///   ],
/// );
/// final autoscaler = GoogleComputeAutoscaler(
///   'web_autoscaler',
///   name: TfArg.literal('web-autoscaler'),
///   zone: TfArg.literal('asia-northeast1-a'),
///   target: igm.ref,
///   autoscalingPolicy: ComputeAutoscalerAutoscalingPolicy(
///     minReplicas: .literal(1),
///     maxReplicas: .literal(10),
///     cooldownPeriod: .literal(60),
///     cpuUtilization: .new(target: .literal(0.6)),
///   ),
/// );
/// ```
///
/// Naming convention: ALL nested helper types in this resource are
/// prefixed `Autoscaler...` (e.g. [ComputeAutoscalerAutoscalingPolicy],
/// [ComputeAutoscalerCpuUtilization], [ComputeAutoscalerScaleInControl],
/// [ComputeAutoscalerMetric], [ComputeAutoscalerScalingSchedule]) to avoid colliding
/// with the parallel `RegionAutoscaler...` family on the regional
/// sibling.
final class GoogleComputeAutoscaler extends Resource {
  GoogleComputeAutoscaler(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> zone,
    required RefTo<GoogleComputeInstanceGroupManager> target,
    required ComputeAutoscalerAutoscalingPolicy autoscalingPolicy,
    TfArg<String>? description,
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
           'zone': zone,
           'target': target.encodeAs('self_link'),
           'autoscaling_policy': TfArg.literal([autoscalingPolicy.toArgMap()]),
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_autoscaler';

  @override
  Set<String> get sensitiveFields => _googleComputeAutoscalerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeAutoscaler>`.
  RefTo<GoogleComputeAutoscaler> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `target` attribute.
  TfRef<String> get target => TfRef.attribute<String>(this, 'target');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');

  /// Reference to `id` attribute (full path
  /// `projects/{project}/zones/{zone}/autoscalers/{name}`).
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
