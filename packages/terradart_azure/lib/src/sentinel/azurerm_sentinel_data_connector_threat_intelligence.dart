// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;

/// Sensitive field paths for `azurerm_sentinel_data_connector_threat_intelligence`.
const Set<String> _azurermSentinelDataConnectorThreatIntelligenceSensitive =
    <String>{};

/// Factory wrapper for `azurerm_sentinel_data_connector_threat_intelligence`.
///
/// Manages a Threat Intelligence Data Connector.
final class AzurermSentinelDataConnectorThreatIntelligence extends Resource {
  AzurermSentinelDataConnectorThreatIntelligence(
    super.localName, {
    required RefTo<AzurermLogAnalyticsWorkspace> logAnalyticsWorkspaceId,
    TfArg<String>? lookbackDate,
    required TfArg<String> name,
    TfArg<String>? tenantId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'log_analytics_workspace_id': logAnalyticsWorkspaceId.encodeAs('id'),
           'lookback_date': ?lookbackDate,
           'name': name,
           'tenant_id': ?tenantId,
         },
       );

  static const String tfType =
      'azurerm_sentinel_data_connector_threat_intelligence';

  @override
  Set<String> get sensitiveFields =>
      _azurermSentinelDataConnectorThreatIntelligenceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSentinelDataConnectorThreatIntelligence>`.
  RefTo<AzurermSentinelDataConnectorThreatIntelligence> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `log_analytics_workspace_id` attribute.
  TfRef<String> get logAnalyticsWorkspaceId =>
      TfRef.attribute<String>(this, 'log_analytics_workspace_id');

  /// Reference to `lookback_date` attribute.
  TfRef<String> get lookbackDate =>
      TfRef.attribute<String>(this, 'lookback_date');

  /// Reference to `tenant_id` attribute.
  TfRef<String> get tenantId => TfRef.attribute<String>(this, 'tenant_id');
}
