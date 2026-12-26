// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_product.dart'
    show AzurermApiManagementProduct;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_api_management_product_tag`.
const Set<String> _azurermApiManagementProductTagSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_product_tag`.
///
/// Manages an API Management Product tag.
final class AzurermApiManagementProductTag extends Resource {
  AzurermApiManagementProductTag(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementName,
    required RefTo<AzurermApiManagementProduct> apiManagementProductId,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_name': apiManagementName.encodeAs('name'),
           'api_management_product_id': apiManagementProductId.encodeAs(
             'product_id',
           ),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_api_management_product_tag';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementProductTagSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementProductTag>`.
  RefTo<AzurermApiManagementProductTag> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_name` attribute.
  TfRef<String> get apiManagementName =>
      TfRef.attribute<String>(this, 'api_management_name');

  /// Reference to `api_management_product_id` attribute.
  TfRef<String> get apiManagementProductId =>
      TfRef.attribute<String>(this, 'api_management_product_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
