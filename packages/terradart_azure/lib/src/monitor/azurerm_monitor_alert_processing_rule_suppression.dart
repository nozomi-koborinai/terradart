// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_monitor_alert_processing_rule_suppression`.
const Set<String> _azurermMonitorAlertProcessingRuleSuppressionSensitive =
    <String>{};

/// Typed helper for the `condition` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionCondition {
  const MonitorAlertProcessingRuleSuppressionCondition({
    this.alertContext,
    this.alertRuleId,
    this.alertRuleName,
    this.description,
    this.monitorCondition,
    this.monitorService,
    this.severity,
    this.signalType,
    this.targetResource,
    this.targetResourceGroup,
    this.targetResourceType,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContext? alertContext;

  final MonitorAlertProcessingRuleSuppressionAlertRuleId? alertRuleId;

  final MonitorAlertProcessingRuleSuppressionAlertRuleName? alertRuleName;

  final MonitorAlertProcessingRuleSuppressionConditionDescription? description;

  final MonitorAlertProcessingRuleSuppressionMonitorCondition? monitorCondition;

  final MonitorAlertProcessingRuleSuppressionMonitorService? monitorService;

  final MonitorAlertProcessingRuleSuppressionSeverity? severity;

  final MonitorAlertProcessingRuleSuppressionSignalType? signalType;

  final MonitorAlertProcessingRuleSuppressionTargetResource? targetResource;

  final MonitorAlertProcessingRuleSuppressionTargetResourceGroup?
  targetResourceGroup;

  final MonitorAlertProcessingRuleSuppressionTargetResourceType?
  targetResourceType;

  @internal
  Map<String, Object?> encode() => {
    'alert_context': ?alertContext?.encode(),
    'alert_rule_id': ?alertRuleId?.encode(),
    'alert_rule_name': ?alertRuleName?.encode(),
    'description': ?description?.encode(),
    'monitor_condition': ?monitorCondition?.encode(),
    'monitor_service': ?monitorService?.encode(),
    'severity': ?severity?.encode(),
    'signal_type': ?signalType?.encode(),
    'target_resource': ?targetResource?.encode(),
    'target_resource_group': ?targetResourceGroup?.encode(),
    'target_resource_type': ?targetResourceType?.encode(),
  };
}

/// Typed helper for the `condition.alert_context` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionAlertContext {
  const MonitorAlertProcessingRuleSuppressionAlertContext({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContextOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const MonitorAlertProcessingRuleSuppressionAlertContextOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  MonitorAlertProcessingRuleSuppressionAlertContextOperator.variable(
    String name,
  ) : this._(TfArg.variable(name));
  MonitorAlertProcessingRuleSuppressionAlertContextOperator.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MonitorAlertProcessingRuleSuppressionAlertContextOperator.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const contains =
      MonitorAlertProcessingRuleSuppressionAlertContextOperator._(
        TfArgLiteral('Contains'),
      );
  static const doesNotContain =
      MonitorAlertProcessingRuleSuppressionAlertContextOperator._(
        TfArgLiteral('DoesNotContain'),
      );
  static const equals =
      MonitorAlertProcessingRuleSuppressionAlertContextOperator._(
        TfArgLiteral('Equals'),
      );
  static const notEquals =
      MonitorAlertProcessingRuleSuppressionAlertContextOperator._(
        TfArgLiteral('NotEquals'),
      );

  static const List<MonitorAlertProcessingRuleSuppressionAlertContextOperator>
  values = [contains, doesNotContain, equals, notEquals];
}

/// Typed helper for the `condition.alert_rule_id` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionAlertRuleId {
  const MonitorAlertProcessingRuleSuppressionAlertRuleId({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContextOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `condition.alert_rule_name` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionAlertRuleName {
  const MonitorAlertProcessingRuleSuppressionAlertRuleName({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContextOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `condition.description` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionConditionDescription {
  const MonitorAlertProcessingRuleSuppressionConditionDescription({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContextOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `condition.monitor_condition` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionMonitorCondition {
  const MonitorAlertProcessingRuleSuppressionMonitorCondition({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionMonitorConditionOperator operator;

  final List<MonitorAlertProcessingRuleSuppressionMonitorConditionValues>
  values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const MonitorAlertProcessingRuleSuppressionMonitorConditionOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  MonitorAlertProcessingRuleSuppressionMonitorConditionOperator.variable(
    String name,
  ) : this._(TfArg.variable(name));
  MonitorAlertProcessingRuleSuppressionMonitorConditionOperator.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MonitorAlertProcessingRuleSuppressionMonitorConditionOperator.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const equals =
      MonitorAlertProcessingRuleSuppressionMonitorConditionOperator._(
        TfArgLiteral('Equals'),
      );
  static const notEquals =
      MonitorAlertProcessingRuleSuppressionMonitorConditionOperator._(
        TfArgLiteral('NotEquals'),
      );

  static const List<
    MonitorAlertProcessingRuleSuppressionMonitorConditionOperator
  >
  values = [equals, notEquals];
}

/// `values` — derived from the provider schema description.
extension type const MonitorAlertProcessingRuleSuppressionMonitorConditionValues._(
  TfArg<String> _
)
    implements TfArg<String> {
  MonitorAlertProcessingRuleSuppressionMonitorConditionValues.variable(
    String name,
  ) : this._(TfArg.variable(name));
  MonitorAlertProcessingRuleSuppressionMonitorConditionValues.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MonitorAlertProcessingRuleSuppressionMonitorConditionValues.arg(
    TfArg<String> arg,
  ) : this._(arg);
  MonitorAlertProcessingRuleSuppressionMonitorConditionValues.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const fired =
      MonitorAlertProcessingRuleSuppressionMonitorConditionValues._(
        TfArgLiteral('Fired'),
      );
  static const resolved =
      MonitorAlertProcessingRuleSuppressionMonitorConditionValues._(
        TfArgLiteral('Resolved'),
      );

  static const List<MonitorAlertProcessingRuleSuppressionMonitorConditionValues>
  values = [fired, resolved];
}

/// Typed helper for the `condition.monitor_service` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionMonitorService {
  const MonitorAlertProcessingRuleSuppressionMonitorService({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionMonitorConditionOperator operator;

  final List<MonitorAlertProcessingRuleSuppressionMonitorServiceValues> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `values` — derived from the provider schema description.
extension type const MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
  TfArg<String> _
)
    implements TfArg<String> {
  MonitorAlertProcessingRuleSuppressionMonitorServiceValues.variable(
    String name,
  ) : this._(TfArg.variable(name));
  MonitorAlertProcessingRuleSuppressionMonitorServiceValues.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MonitorAlertProcessingRuleSuppressionMonitorServiceValues.arg(
    TfArg<String> arg,
  ) : this._(arg);
  MonitorAlertProcessingRuleSuppressionMonitorServiceValues.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const activityLogAdministrative =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('ActivityLog Administrative'),
      );
  static const activityLogAutoscale =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('ActivityLog Autoscale'),
      );
  static const activityLogPolicy =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('ActivityLog Policy'),
      );
  static const activityLogRecommendation =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('ActivityLog Recommendation'),
      );
  static const activityLogSecurity =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('ActivityLog Security'),
      );
  static const applicationInsights =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Application Insights'),
      );
  static const azureBackup =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Azure Backup'),
      );
  static const azureStackEdge =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Azure Stack Edge'),
      );
  static const azureStackHub =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Azure Stack Hub'),
      );
  static const custom =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Custom'),
      );
  static const dataBoxGateway =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Data Box Gateway'),
      );
  static const healthPlatform =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Health Platform'),
      );
  static const logAlertsV2 =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Log Alerts V2'),
      );
  static const logAnalytics =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Log Analytics'),
      );
  static const platform =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Platform'),
      );
  static const prometheus =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Prometheus'),
      );
  static const resourceHealth =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Resource Health'),
      );
  static const smartDetector =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('Smart Detector'),
      );
  static const vmInsightsHealth =
      MonitorAlertProcessingRuleSuppressionMonitorServiceValues._(
        TfArgLiteral('VM Insights - Health'),
      );

  static const List<MonitorAlertProcessingRuleSuppressionMonitorServiceValues>
  values = [
    activityLogAdministrative,
    activityLogAutoscale,
    activityLogPolicy,
    activityLogRecommendation,
    activityLogSecurity,
    applicationInsights,
    azureBackup,
    azureStackEdge,
    azureStackHub,
    custom,
    dataBoxGateway,
    healthPlatform,
    logAlertsV2,
    logAnalytics,
    platform,
    prometheus,
    resourceHealth,
    smartDetector,
    vmInsightsHealth,
  ];
}

/// Typed helper for the `condition.severity` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionSeverity {
  const MonitorAlertProcessingRuleSuppressionSeverity({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionMonitorConditionOperator operator;

  final List<MonitorAlertProcessingRuleSuppressionSeverityValues> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `values` — derived from the provider schema description.
extension type const MonitorAlertProcessingRuleSuppressionSeverityValues._(
  TfArg<String> _
)
    implements TfArg<String> {
  MonitorAlertProcessingRuleSuppressionSeverityValues.variable(String name)
    : this._(TfArg.variable(name));
  MonitorAlertProcessingRuleSuppressionSeverityValues.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MonitorAlertProcessingRuleSuppressionSeverityValues.arg(
    TfArg<String> arg,
  ) : this._(arg);
  MonitorAlertProcessingRuleSuppressionSeverityValues.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const sev0 = MonitorAlertProcessingRuleSuppressionSeverityValues._(
    TfArgLiteral('Sev0'),
  );
  static const sev1 = MonitorAlertProcessingRuleSuppressionSeverityValues._(
    TfArgLiteral('Sev1'),
  );
  static const sev2 = MonitorAlertProcessingRuleSuppressionSeverityValues._(
    TfArgLiteral('Sev2'),
  );
  static const sev3 = MonitorAlertProcessingRuleSuppressionSeverityValues._(
    TfArgLiteral('Sev3'),
  );
  static const sev4 = MonitorAlertProcessingRuleSuppressionSeverityValues._(
    TfArgLiteral('Sev4'),
  );

  static const List<MonitorAlertProcessingRuleSuppressionSeverityValues>
  values = [sev0, sev1, sev2, sev3, sev4];
}

/// Typed helper for the `condition.signal_type` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionSignalType {
  const MonitorAlertProcessingRuleSuppressionSignalType({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionMonitorConditionOperator operator;

  final List<MonitorAlertProcessingRuleSuppressionSignalTypeValues> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `values` — derived from the provider schema description.
extension type const MonitorAlertProcessingRuleSuppressionSignalTypeValues._(
  TfArg<String> _
)
    implements TfArg<String> {
  MonitorAlertProcessingRuleSuppressionSignalTypeValues.variable(String name)
    : this._(TfArg.variable(name));
  MonitorAlertProcessingRuleSuppressionSignalTypeValues.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MonitorAlertProcessingRuleSuppressionSignalTypeValues.arg(
    TfArg<String> arg,
  ) : this._(arg);
  MonitorAlertProcessingRuleSuppressionSignalTypeValues.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const metric = MonitorAlertProcessingRuleSuppressionSignalTypeValues._(
    TfArgLiteral('Metric'),
  );
  static const log = MonitorAlertProcessingRuleSuppressionSignalTypeValues._(
    TfArgLiteral('Log'),
  );
  static const unknown =
      MonitorAlertProcessingRuleSuppressionSignalTypeValues._(
        TfArgLiteral('Unknown'),
      );
  static const health = MonitorAlertProcessingRuleSuppressionSignalTypeValues._(
    TfArgLiteral('Health'),
  );

  static const List<MonitorAlertProcessingRuleSuppressionSignalTypeValues>
  values = [metric, log, unknown, health];
}

/// Typed helper for the `condition.target_resource` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionTargetResource {
  const MonitorAlertProcessingRuleSuppressionTargetResource({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContextOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `condition.target_resource_group` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionTargetResourceGroup {
  const MonitorAlertProcessingRuleSuppressionTargetResourceGroup({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionAlertContextOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `condition.target_resource_type` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionTargetResourceType {
  const MonitorAlertProcessingRuleSuppressionTargetResourceType({
    required this.operator,
    required this.values,
  });

  final MonitorAlertProcessingRuleSuppressionMonitorConditionOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `schedule` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionSchedule {
  const MonitorAlertProcessingRuleSuppressionSchedule({
    this.effectiveFrom,
    this.effectiveUntil,
    this.timeZone,
    this.recurrence,
  });

  final TfArg<String>? effectiveFrom;

  final TfArg<String>? effectiveUntil;

  final TfArg<String>? timeZone;

  final MonitorAlertProcessingRuleSuppressionRecurrence? recurrence;

  @internal
  Map<String, Object?> encode() => {
    'effective_from': ?effectiveFrom?.toTfJson(),
    'effective_until': ?effectiveUntil?.toTfJson(),
    'time_zone': ?timeZone?.toTfJson(),
    'recurrence': ?recurrence?.encode(),
  };
}

/// Typed helper for the `schedule.recurrence` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionRecurrence {
  const MonitorAlertProcessingRuleSuppressionRecurrence({
    this.daily,
    this.monthly,
    this.weekly,
  });

  final List<MonitorAlertProcessingRuleSuppressionDaily>? daily;

  final List<MonitorAlertProcessingRuleSuppressionMonthly>? monthly;

  final List<MonitorAlertProcessingRuleSuppressionWeekly>? weekly;

  @internal
  Map<String, Object?> encode() => {
    if (daily != null) 'daily': [for (final e in daily!) e.encode()],
    if (monthly != null) 'monthly': [for (final e in monthly!) e.encode()],
    if (weekly != null) 'weekly': [for (final e in weekly!) e.encode()],
  };
}

/// Typed helper for the `schedule.recurrence.daily` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionDaily {
  const MonitorAlertProcessingRuleSuppressionDaily({
    required this.endTime,
    required this.startTime,
  });

  final TfArg<String> endTime;

  final TfArg<String> startTime;

  @internal
  Map<String, Object?> encode() => {
    'end_time': endTime.toTfJson(),
    'start_time': startTime.toTfJson(),
  };
}

/// Typed helper for the `schedule.recurrence.monthly` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionMonthly {
  const MonitorAlertProcessingRuleSuppressionMonthly({
    required this.daysOfMonth,
    this.endTime,
    this.startTime,
  });

  final TfArg<List<num>> daysOfMonth;

  final TfArg<String>? endTime;

  final TfArg<String>? startTime;

  @internal
  Map<String, Object?> encode() => {
    'days_of_month': daysOfMonth.toTfJson(),
    'end_time': ?endTime?.toTfJson(),
    'start_time': ?startTime?.toTfJson(),
  };
}

/// Typed helper for the `schedule.recurrence.weekly` block of
/// `azurerm_monitor_alert_processing_rule_suppression` (derived from provider schema).
@immutable
final class MonitorAlertProcessingRuleSuppressionWeekly {
  const MonitorAlertProcessingRuleSuppressionWeekly({
    required this.daysOfWeek,
    this.endTime,
    this.startTime,
  });

  final TfArg<List<String>> daysOfWeek;

  final TfArg<String>? endTime;

  final TfArg<String>? startTime;

  @internal
  Map<String, Object?> encode() => {
    'days_of_week': daysOfWeek.toTfJson(),
    'end_time': ?endTime?.toTfJson(),
    'start_time': ?startTime?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_monitor_alert_processing_rule_suppression`.
final class AzurermMonitorAlertProcessingRuleSuppression extends Resource {
  AzurermMonitorAlertProcessingRuleSuppression(
    super.localName, {
    TfArg<String>? description,
    TfArg<bool>? enabled,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required TfArg<List<String>> scopes,
    TfArg<Map<String, String>>? tags,
    MonitorAlertProcessingRuleSuppressionCondition? condition,
    MonitorAlertProcessingRuleSuppressionSchedule? schedule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'enabled': ?enabled,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'scopes': scopes,
           'tags': ?tags,
           if (condition != null)
             'condition': TfArg.literal(condition.encode()),
           if (schedule != null) 'schedule': TfArg.literal(schedule.encode()),
         },
       );

  static const String tfType =
      'azurerm_monitor_alert_processing_rule_suppression';

  @override
  Set<String> get sensitiveFields =>
      _azurermMonitorAlertProcessingRuleSuppressionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMonitorAlertProcessingRuleSuppression>`.
  RefTo<AzurermMonitorAlertProcessingRuleSuppression> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `scopes` attribute.
  TfRef<List<String>> get scopes =>
      TfRef.attribute<List<String>>(this, 'scopes');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
