// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../machine_learning/azurerm_machine_learning_registry.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_machine_learning_registry`.
const Set<String> _azurermMachineLearningRegistrySensitive = <String>{};

/// Factory wrapper for `azurerm_machine_learning_registry`.
final class DataAzurermMachineLearningRegistry extends Data {
  static const String tfType = 'azurerm_machine_learning_registry';

  DataAzurermMachineLearningRegistry(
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

  @override
  Set<String> get sensitiveFields => _azurermMachineLearningRegistrySensitive;

  /// A reference to the `azurerm_machine_learning_registry` this data source reads, for
  /// arguments typed `RefTo<AzurermMachineLearningRegistry>`.
  RefTo<AzurermMachineLearningRegistry> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `discovery_url` attribute.
  TfRef<String> get discoveryUrl =>
      TfRef.attribute<String>(this, 'discovery_url');

  /// Reference to `identity` attribute.
  TfRef<List<Map<String, Object?>>> get identity =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'identity');

  /// Reference to `intellectual_property_publisher` attribute.
  TfRef<String> get intellectualPropertyPublisher =>
      TfRef.attribute<String>(this, 'intellectual_property_publisher');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `machine_learning_flow_registry_uri` attribute.
  TfRef<String> get machineLearningFlowRegistryUri =>
      TfRef.attribute<String>(this, 'machine_learning_flow_registry_uri');

  /// Reference to `managed_resource_group_id` attribute.
  TfRef<String> get managedResourceGroupId =>
      TfRef.attribute<String>(this, 'managed_resource_group_id');

  /// Reference to `public_network_access` attribute.
  TfRef<String> get publicNetworkAccess =>
      TfRef.attribute<String>(this, 'public_network_access');

  /// Reference to `replication_regions` attribute.
  TfRef<List<Map<String, Object?>>> get replicationRegions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'replication_regions');

  /// Reference to `system_created_container_registry_id` attribute.
  TfRef<String> get systemCreatedContainerRegistryId =>
      TfRef.attribute<String>(this, 'system_created_container_registry_id');

  /// Reference to `system_created_container_registry_name` attribute.
  TfRef<String> get systemCreatedContainerRegistryName =>
      TfRef.attribute<String>(this, 'system_created_container_registry_name');

  /// Reference to `system_created_storage_account_hierarchical_namespace_enabled` attribute.
  TfRef<bool> get systemCreatedStorageAccountHierarchicalNamespaceEnabled =>
      TfRef.attribute<bool>(
        this,
        'system_created_storage_account_hierarchical_namespace_enabled',
      );

  /// Reference to `system_created_storage_account_id` attribute.
  TfRef<String> get systemCreatedStorageAccountId =>
      TfRef.attribute<String>(this, 'system_created_storage_account_id');

  /// Reference to `system_created_storage_account_name` attribute.
  TfRef<String> get systemCreatedStorageAccountName =>
      TfRef.attribute<String>(this, 'system_created_storage_account_name');

  /// Reference to `system_created_storage_account_type` attribute.
  TfRef<String> get systemCreatedStorageAccountType =>
      TfRef.attribute<String>(this, 'system_created_storage_account_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
