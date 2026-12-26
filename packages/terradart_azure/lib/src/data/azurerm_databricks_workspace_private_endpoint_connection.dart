// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../databricks/azurerm_databricks_workspace.dart'
    show AzurermDatabricksWorkspace;
import '../network/azurerm_private_endpoint.dart' show AzurermPrivateEndpoint;

/// Sensitive field paths for `azurerm_databricks_workspace_private_endpoint_connection`.
const Set<String>
_azurermDatabricksWorkspacePrivateEndpointConnectionSensitive = <String>{};

/// Factory wrapper for `azurerm_databricks_workspace_private_endpoint_connection`.
///
/// Use this data source to access information on an existing Databricks
/// Workspace Private Endpoint connection state.
final class DataAzurermDatabricksWorkspacePrivateEndpointConnection
    extends Data {
  DataAzurermDatabricksWorkspacePrivateEndpointConnection(
    super.localName, {
    required RefTo<AzurermPrivateEndpoint> privateEndpointId,
    required RefTo<AzurermDatabricksWorkspace> workspaceId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'private_endpoint_id': privateEndpointId.encodeAs('id'),
           'workspace_id': workspaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_databricks_workspace_private_endpoint_connection';

  @override
  Set<String> get sensitiveFields =>
      _azurermDatabricksWorkspacePrivateEndpointConnectionSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connections` attribute.
  TfRef<List<Map<String, Object?>>> get connections =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'connections');

  /// Reference to `private_endpoint_id` attribute.
  TfRef<String> get privateEndpointId =>
      TfRef.attribute<String>(this, 'private_endpoint_id');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
