// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;

/// Sensitive field paths for `azurerm_api_management_tag`.
const Set<String> _azurermApiManagementTagSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_tag`.
///
/// Manages an API Management Tag.
final class AzurermApiManagementTag extends Resource {
  AzurermApiManagementTag(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementId,
    TfArg<String>? displayName,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_id': apiManagementId.encodeAs('id'),
           'display_name': ?displayName,
           'name': name,
         },
       );

  static const String tfType = 'azurerm_api_management_tag';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementTagSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementTag>`.
  RefTo<AzurermApiManagementTag> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_id` attribute.
  TfRef<String> get apiManagementId =>
      TfRef.attribute<String>(this, 'api_management_id');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');
}
