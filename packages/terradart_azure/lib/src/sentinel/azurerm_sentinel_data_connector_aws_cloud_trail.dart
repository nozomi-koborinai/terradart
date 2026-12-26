// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;

/// Sensitive field paths for `azurerm_sentinel_data_connector_aws_cloud_trail`.
const Set<String> _azurermSentinelDataConnectorAwsCloudTrailSensitive =
    <String>{};

/// Factory wrapper for `azurerm_sentinel_data_connector_aws_cloud_trail`.
///
/// Manages an AWS CloudTrail Data Connector.
final class AzurermSentinelDataConnectorAwsCloudTrail extends Resource {
  AzurermSentinelDataConnectorAwsCloudTrail(
    super.localName, {
    required TfArg<String> awsRoleArn,
    required RefTo<AzurermLogAnalyticsWorkspace> logAnalyticsWorkspaceId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'aws_role_arn': awsRoleArn,
           'log_analytics_workspace_id': logAnalyticsWorkspaceId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType =
      'azurerm_sentinel_data_connector_aws_cloud_trail';

  @override
  Set<String> get sensitiveFields =>
      _azurermSentinelDataConnectorAwsCloudTrailSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSentinelDataConnectorAwsCloudTrail>`.
  RefTo<AzurermSentinelDataConnectorAwsCloudTrail> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `aws_role_arn` attribute.
  TfRef<String> get awsRoleArn => TfRef.attribute<String>(this, 'aws_role_arn');

  /// Reference to `log_analytics_workspace_id` attribute.
  TfRef<String> get logAnalyticsWorkspaceId =>
      TfRef.attribute<String>(this, 'log_analytics_workspace_id');
}
