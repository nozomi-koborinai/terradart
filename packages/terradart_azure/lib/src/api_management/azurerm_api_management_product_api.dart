// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_api.dart'
    show AzurermApiManagementApi;
import '../api_management/azurerm_api_management_product.dart'
    show AzurermApiManagementProduct;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_api_management_product_api`.
const Set<String> _azurermApiManagementProductApiSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_product_api`.
///
/// Manages an API Management API Assignment to a Product.
final class AzurermApiManagementProductApi extends Resource {
  AzurermApiManagementProductApi(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementName,
    required RefTo<AzurermApiManagementApi> apiName,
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
           'api_name': apiName.encodeAs('name'),
           'product_id': productId.encodeAs('product_id'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_api_management_product_api';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementProductApiSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementProductApi>`.
  RefTo<AzurermApiManagementProductApi> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_name` attribute.
  TfRef<String> get apiManagementName =>
      TfRef.attribute<String>(this, 'api_management_name');

  /// Reference to `api_name` attribute.
  TfRef<String> get apiName => TfRef.attribute<String>(this, 'api_name');

  /// Reference to `product_id` attribute.
  TfRef<String> get productId => TfRef.attribute<String>(this, 'product_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
