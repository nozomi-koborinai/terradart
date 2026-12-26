// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;

/// Sensitive field paths for `azurerm_sentinel_alert_rule_machine_learning_behavior_analytics`.
const Set<String>
_azurermSentinelAlertRuleMachineLearningBehaviorAnalyticsSensitive = <String>{};

/// Factory wrapper for `azurerm_sentinel_alert_rule_machine_learning_behavior_analytics`.
///
/// Manages a Sentinel Machine Learning Behavior Analytics Alert Rule.
final class AzurermSentinelAlertRuleMachineLearningBehaviorAnalytics
    extends Resource {
  AzurermSentinelAlertRuleMachineLearningBehaviorAnalytics(
    super.localName, {
    required TfArg<String> alertRuleTemplateGuid,
    TfArg<bool>? enabled,
    required RefTo<AzurermLogAnalyticsWorkspace> logAnalyticsWorkspaceId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'alert_rule_template_guid': alertRuleTemplateGuid,
           'enabled': ?enabled,
           'log_analytics_workspace_id': logAnalyticsWorkspaceId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType =
      'azurerm_sentinel_alert_rule_machine_learning_behavior_analytics';

  @override
  Set<String> get sensitiveFields =>
      _azurermSentinelAlertRuleMachineLearningBehaviorAnalyticsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSentinelAlertRuleMachineLearningBehaviorAnalytics>`.
  RefTo<AzurermSentinelAlertRuleMachineLearningBehaviorAnalytics> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `alert_rule_template_guid` attribute.
  TfRef<String> get alertRuleTemplateGuid =>
      TfRef.attribute<String>(this, 'alert_rule_template_guid');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `log_analytics_workspace_id` attribute.
  TfRef<String> get logAnalyticsWorkspaceId =>
      TfRef.attribute<String>(this, 'log_analytics_workspace_id');
}
