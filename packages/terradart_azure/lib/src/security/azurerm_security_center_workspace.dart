// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;

/// Sensitive field paths for `azurerm_security_center_workspace`.
const Set<String> _azurermSecurityCenterWorkspaceSensitive = <String>{};

/// Factory wrapper for `azurerm_security_center_workspace`.
///
/// Manages the subscription's Security Center Workspace.
final class AzurermSecurityCenterWorkspace extends Resource {
  AzurermSecurityCenterWorkspace(
    super.localName, {
    required TfArg<String> scope,
    required RefTo<AzurermLogAnalyticsWorkspace> workspaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'scope': scope, 'workspace_id': workspaceId.encodeAs('id')},
       );

  static const String tfType = 'azurerm_security_center_workspace';

  @override
  Set<String> get sensitiveFields => _azurermSecurityCenterWorkspaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSecurityCenterWorkspace>`.
  RefTo<AzurermSecurityCenterWorkspace> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
