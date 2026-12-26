// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_workspace.dart';

/// Sensitive field paths for `azurerm_api_management_workspace`.
const Set<String> _azurermApiManagementWorkspaceSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_workspace`.
final class DataAzurermApiManagementWorkspace extends Data {
  DataAzurermApiManagementWorkspace(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementId,
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_id': apiManagementId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'azurerm_api_management_workspace';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementWorkspaceSensitive;

  /// A reference to the `azurerm_api_management_workspace` this data source reads, for
  /// arguments typed `RefTo<AzurermApiManagementWorkspace>`.
  RefTo<AzurermApiManagementWorkspace> get ref =>
      refAs<AzurermApiManagementWorkspace>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `api_management_id` attribute.
  TfRef<String> get apiManagementId =>
      TfRef.attribute<String>(this, 'api_management_id');
}
