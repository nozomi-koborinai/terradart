// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management_api.dart'
    show AzurermApiManagementApi;

/// Sensitive field paths for `azurerm_api_management_api_release`.
const Set<String> _azurermApiManagementApiReleaseSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_api_release`.
///
/// Manages an API Management API Release.
final class AzurermApiManagementApiRelease extends Resource {
  AzurermApiManagementApiRelease(
    super.localName, {
    required RefTo<AzurermApiManagementApi> apiId,
    required TfArg<String> name,
    TfArg<String>? notes,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'name': name,
           'notes': ?notes,
         },
       );

  static const String tfType = 'azurerm_api_management_api_release';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementApiReleaseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementApiRelease>`.
  RefTo<AzurermApiManagementApiRelease> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `notes` attribute.
  TfRef<String> get notes => TfRef.attribute<String>(this, 'notes');
}
