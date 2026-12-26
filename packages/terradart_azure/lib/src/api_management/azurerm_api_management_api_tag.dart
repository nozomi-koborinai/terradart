// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management_api.dart'
    show AzurermApiManagementApi;

/// Sensitive field paths for `azurerm_api_management_api_tag`.
const Set<String> _azurermApiManagementApiTagSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_api_tag`.
///
/// Manages the Assignment of an API Management API Tag to an API.
final class AzurermApiManagementApiTag extends Resource {
  AzurermApiManagementApiTag(
    super.localName, {
    required RefTo<AzurermApiManagementApi> apiId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'api_id': apiId.encodeAs('id'), 'name': name},
       );

  static const String tfType = 'azurerm_api_management_api_tag';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementApiTagSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementApiTag>`.
  RefTo<AzurermApiManagementApiTag> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');
}
