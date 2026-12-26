// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_api_management_identity_provider_facebook`.
const Set<String> _azurermApiManagementIdentityProviderFacebookSensitive =
    <String>{'app_secret'};

/// Factory wrapper for `azurerm_api_management_identity_provider_facebook`.
///
/// Manages an API Management Facebook Identity Provider.
final class AzurermApiManagementIdentityProviderFacebook extends Resource {
  AzurermApiManagementIdentityProviderFacebook(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementName,
    required TfArg<String> appId,
    required Sensitive<String> appSecret,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_name': apiManagementName.encodeAs('name'),
           'app_id': appId,
           'app_secret': appSecret,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType =
      'azurerm_api_management_identity_provider_facebook';

  @override
  Set<String> get sensitiveFields =>
      _azurermApiManagementIdentityProviderFacebookSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementIdentityProviderFacebook>`.
  RefTo<AzurermApiManagementIdentityProviderFacebook> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_name` attribute.
  TfRef<String> get apiManagementName =>
      TfRef.attribute<String>(this, 'api_management_name');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `app_secret` attribute.
  TfRef<String> get appSecret => TfRef.attribute<String>(this, 'app_secret');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
