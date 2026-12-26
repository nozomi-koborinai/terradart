// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../container_registry/azurerm_container_registry.dart'
    show AzurermContainerRegistry;
import '../container_registry/azurerm_container_registry_scope_map.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_container_registry_scope_map`.
const Set<String> _azurermContainerRegistryScopeMapSensitive = <String>{};

/// Factory wrapper for `azurerm_container_registry_scope_map`.
///
/// Use this data source to access information about an existing Container
/// Registry scope map.
final class DataAzurermContainerRegistryScopeMap extends Data {
  DataAzurermContainerRegistryScopeMap(
    super.localName, {
    required RefTo<AzurermContainerRegistry> containerRegistryName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'container_registry_name': containerRegistryName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_container_registry_scope_map';

  @override
  Set<String> get sensitiveFields => _azurermContainerRegistryScopeMapSensitive;

  /// A reference to the `azurerm_container_registry_scope_map` this data source reads, for
  /// arguments typed `RefTo<AzurermContainerRegistryScopeMap>`.
  RefTo<AzurermContainerRegistryScopeMap> get ref =>
      refAs<AzurermContainerRegistryScopeMap>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `actions` attribute.
  TfRef<List<String>> get actions =>
      TfRef.attribute<List<String>>(this, 'actions');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `container_registry_name` attribute.
  TfRef<String> get containerRegistryName =>
      TfRef.attribute<String>(this, 'container_registry_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
