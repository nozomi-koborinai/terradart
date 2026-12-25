// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../chronicle/google_chronicle_rule.dart' show GoogleChronicleRule;

/// Sensitive field paths for `google_chronicle_rule_deployment`.
const Set<String> _googleChronicleRuleDeploymentSensitive = <String>{};

/// Chronicle Rule Deployment Run enum for `run_frequency`.
extension type const ChronicleRuleDeploymentRunFrequency._(TfArg<String> _)
    implements TfArg<String> {
  ChronicleRuleDeploymentRunFrequency.variable(String name)
    : this._(TfArg.variable(name));
  ChronicleRuleDeploymentRunFrequency.expression(String template)
    : this._(TfArg.expression(template));
  const ChronicleRuleDeploymentRunFrequency.arg(TfArg<String> arg)
    : this._(arg);

  static const live = ChronicleRuleDeploymentRunFrequency._(
    TfArgLiteral('LIVE'),
  );
  static const hourly = ChronicleRuleDeploymentRunFrequency._(
    TfArgLiteral('HOURLY'),
  );
  static const daily = ChronicleRuleDeploymentRunFrequency._(
    TfArgLiteral('DAILY'),
  );
  static const liveCustomizable = ChronicleRuleDeploymentRunFrequency._(
    TfArgLiteral('LIVE_CUSTOMIZABLE'),
  );
  static const hourlyCustomizable = ChronicleRuleDeploymentRunFrequency._(
    TfArgLiteral('HOURLY_CUSTOMIZABLE'),
  );

  static const List<ChronicleRuleDeploymentRunFrequency> values = [
    live,
    hourly,
    daily,
    liveCustomizable,
    hourlyCustomizable,
  ];
}

/// Typed helper for the `schedule_customizations` block of
/// `google_chronicle_rule_deployment` (derived from provider schema).
@immutable
final class ChronicleRuleDeploymentScheduleCustomizations {
  const ChronicleRuleDeploymentScheduleCustomizations({
    this.ensureEnrichmentCompleteness,
    this.lateArrivingDataAdjustment,
  });

  final TfArg<bool>? ensureEnrichmentCompleteness;

  final TfArg<String>? lateArrivingDataAdjustment;

  @internal
  Map<String, Object?> encode() => {
    'ensure_enrichment_completeness': ?ensureEnrichmentCompleteness?.toTfJson(),
    'late_arriving_data_adjustment': ?lateArrivingDataAdjustment?.toTfJson(),
  };
}

/// Factory wrapper for `google_chronicle_rule_deployment`.
///
/// The RuleDeployment resource represents the deployment state of a Rule.
///
/// Chronicle (Google SecOps) **rule deployment** — enables / archives a
/// compiled [GoogleChronicleRule] (live detection + alerting).
///
/// **Cost / apply:** gcp-cost: Chronicle `144D-4907-2A21` Bytes of data
/// ingested in US for the Enterprise Plus package SKU `0310-AEE4-5DC1`
/// **$6.58/GBy** (plus dollar-based SecOps commitments). billing-behavior:
/// enabling a deployment runs detection against entitlement-gated SecOps
/// ingestion; alerting and live evaluation accrue while enabled. Not
/// applyable on `terradart-validate`. **Never** wire into apply-smoke.
///
/// Enable `chronicle.googleapis.com` before apply. [rule] is the rule
/// resource name; [instance] / [location] must match the parent rule.
final class GoogleChronicleRuleDeployment extends Resource {
  GoogleChronicleRuleDeployment(
    super.localName, {
    required RefTo<GoogleChronicleRule> rule,
    required TfArg<String> location,
    required TfArg<String> instance,
    TfArg<bool>? enabled,
    TfArg<bool>? alerting,
    TfArg<bool>? archived,
    ChronicleRuleDeploymentRunFrequency? runFrequency,
    TfArg<String>? project,
    ChronicleRuleDeploymentScheduleCustomizations? scheduleCustomizations,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'rule': rule.encodeAs('rule_id'),
           'location': location,
           'instance': instance,
           'enabled': ?enabled,
           'alerting': ?alerting,
           'archived': ?archived,
           'run_frequency': ?runFrequency,
           'project': ?project,
           if (scheduleCustomizations != null)
             'schedule_customizations': TfArg.literal(
               scheduleCustomizations.encode(),
             ),
         },
       );

  static const String tfType = 'google_chronicle_rule_deployment';

  @override
  Set<String> get sensitiveFields => _googleChronicleRuleDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleChronicleRuleDeployment>`.
  RefTo<GoogleChronicleRuleDeployment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `archive_time` attribute.
  TfRef<String> get archiveTime =>
      TfRef.attribute<String>(this, 'archive_time');

  /// Reference to `consumer_rules` attribute.
  TfRef<List<String>> get consumerRules =>
      TfRef.attribute<List<String>>(this, 'consumer_rules');

  /// Reference to `execution_state` attribute.
  TfRef<String> get executionState =>
      TfRef.attribute<String>(this, 'execution_state');

  /// Reference to `last_alert_status_change_time` attribute.
  TfRef<String> get lastAlertStatusChangeTime =>
      TfRef.attribute<String>(this, 'last_alert_status_change_time');

  /// Reference to `producer_rules` attribute.
  TfRef<List<String>> get producerRules =>
      TfRef.attribute<List<String>>(this, 'producer_rules');

  /// Reference to `alerting` attribute.
  TfRef<bool> get alerting => TfRef.attribute<bool>(this, 'alerting');

  /// Reference to `archived` attribute.
  TfRef<bool> get archived => TfRef.attribute<bool>(this, 'archived');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `rule` attribute.
  TfRef<String> get rule => TfRef.attribute<String>(this, 'rule');

  /// Reference to `run_frequency` attribute.
  TfRef<String> get runFrequency =>
      TfRef.attribute<String>(this, 'run_frequency');
}
