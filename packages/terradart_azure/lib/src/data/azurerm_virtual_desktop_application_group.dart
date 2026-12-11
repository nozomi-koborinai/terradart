// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../virtual_desktop/azurerm_virtual_desktop_application_group.dart';

/// Sensitive field paths for `azurerm_virtual_desktop_application_group`.
const Set<String> _azurermVirtualDesktopApplicationGroupSensitive = <String>{};

/// Factory wrapper for `azurerm_virtual_desktop_application_group`.
final class DataAzurermVirtualDesktopApplicationGroup extends Data {
  DataAzurermVirtualDesktopApplicationGroup(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_virtual_desktop_application_group';

  @override
  Set<String> get sensitiveFields =>
      _azurermVirtualDesktopApplicationGroupSensitive;

  /// A reference to the `azurerm_virtual_desktop_application_group` this data source reads, for
  /// arguments typed `RefTo<AzurermVirtualDesktopApplicationGroup>`.
  RefTo<AzurermVirtualDesktopApplicationGroup> get ref =>
      refAs<AzurermVirtualDesktopApplicationGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `friendly_name` attribute.
  TfRef<String> get friendlyName =>
      TfRef.attribute<String>(this, 'friendly_name');

  /// Reference to `host_pool_id` attribute.
  TfRef<String> get hostPoolId => TfRef.attribute<String>(this, 'host_pool_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
