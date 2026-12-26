// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_group.dart'
    show AzurermApiManagementGroup;
import '../api_management/azurerm_api_management_product.dart'
    show AzurermApiManagementProduct;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_api_management_product_group`.
const Set<String> _azurermApiManagementProductGroupSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_product_group`.
///
/// Manages an API Management Product Assignment to a Group.
final class AzurermApiManagementProductGroup extends Resource {
  AzurermApiManagementProductGroup(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementName,
    required RefTo<AzurermApiManagementGroup> groupName,
    required RefTo<AzurermApiManagementProduct> productId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_name': apiManagementName.encodeAs('name'),
           'group_name': groupName.encodeAs('name'),
           'product_id': productId.encodeAs('product_id'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_api_management_product_group';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementProductGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementProductGroup>`.
  RefTo<AzurermApiManagementProductGroup> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_name` attribute.
  TfRef<String> get apiManagementName =>
      TfRef.attribute<String>(this, 'api_management_name');

  /// Reference to `group_name` attribute.
  TfRef<String> get groupName => TfRef.attribute<String>(this, 'group_name');

  /// Reference to `product_id` attribute.
  TfRef<String> get productId => TfRef.attribute<String>(this, 'product_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
