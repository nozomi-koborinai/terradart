// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `azurerm_sentinel_alert_rule`.
const Set<String> _azurermSentinelAlertRuleSensitive = <String>{};

/// Factory wrapper for `azurerm_sentinel_alert_rule`.
///
/// Use this data source to access information about an existing Sentinel Alert
/// Rule.
final class DataAzurermSentinelAlertRule extends Data {
  DataAzurermSentinelAlertRule(
    super.localName, {
    required TfArg<String> logAnalyticsWorkspaceId,
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'log_analytics_workspace_id': logAnalyticsWorkspaceId,
           'name': name,
         },
       );

  static const String tfType = 'azurerm_sentinel_alert_rule';

  @override
  Set<String> get sensitiveFields => _azurermSentinelAlertRuleSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `log_analytics_workspace_id` attribute.
  TfRef<String> get logAnalyticsWorkspaceId =>
      TfRef.attribute<String>(this, 'log_analytics_workspace_id');
}
