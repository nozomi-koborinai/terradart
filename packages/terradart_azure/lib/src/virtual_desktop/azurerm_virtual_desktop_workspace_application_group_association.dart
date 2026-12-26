// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../virtual_desktop/azurerm_virtual_desktop_application_group.dart'
    show AzurermVirtualDesktopApplicationGroup;
import '../virtual_desktop/azurerm_virtual_desktop_workspace.dart'
    show AzurermVirtualDesktopWorkspace;

/// Sensitive field paths for `azurerm_virtual_desktop_workspace_application_group_association`.
const Set<String>
_azurermVirtualDesktopWorkspaceApplicationGroupAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_virtual_desktop_workspace_application_group_association`.
///
/// Manages a Virtual Desktop Workspace Application Group Association.
final class AzurermVirtualDesktopWorkspaceApplicationGroupAssociation
    extends Resource {
  AzurermVirtualDesktopWorkspaceApplicationGroupAssociation(
    super.localName, {
    required RefTo<AzurermVirtualDesktopApplicationGroup> applicationGroupId,
    required RefTo<AzurermVirtualDesktopWorkspace> workspaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_group_id': applicationGroupId.encodeAs('id'),
           'workspace_id': workspaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_virtual_desktop_workspace_application_group_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermVirtualDesktopWorkspaceApplicationGroupAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermVirtualDesktopWorkspaceApplicationGroupAssociation>`.
  RefTo<AzurermVirtualDesktopWorkspaceApplicationGroupAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application_group_id` attribute.
  TfRef<String> get applicationGroupId =>
      TfRef.attribute<String>(this, 'application_group_id');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
