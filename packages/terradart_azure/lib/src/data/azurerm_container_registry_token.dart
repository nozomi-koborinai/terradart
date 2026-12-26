// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../container_registry/azurerm_container_registry.dart'
    show AzurermContainerRegistry;
import '../container_registry/azurerm_container_registry_token.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_container_registry_token`.
const Set<String> _azurermContainerRegistryTokenSensitive = <String>{};

/// Factory wrapper for `azurerm_container_registry_token`.
///
/// Use this data source to access information about an existing Container
/// Registry token.
final class DataAzurermContainerRegistryToken extends Data {
  DataAzurermContainerRegistryToken(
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

  static const String tfType = 'azurerm_container_registry_token';

  @override
  Set<String> get sensitiveFields => _azurermContainerRegistryTokenSensitive;

  /// A reference to the `azurerm_container_registry_token` this data source reads, for
  /// arguments typed `RefTo<AzurermContainerRegistryToken>`.
  RefTo<AzurermContainerRegistryToken> get ref =>
      refAs<AzurermContainerRegistryToken>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `scope_map_id` attribute.
  TfRef<String> get scopeMapId => TfRef.attribute<String>(this, 'scope_map_id');

  /// Reference to `container_registry_name` attribute.
  TfRef<String> get containerRegistryName =>
      TfRef.attribute<String>(this, 'container_registry_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
