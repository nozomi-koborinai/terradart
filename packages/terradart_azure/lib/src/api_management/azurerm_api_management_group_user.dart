// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_group.dart'
    show AzurermApiManagementGroup;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_api_management_group_user`.
const Set<String> _azurermApiManagementGroupUserSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_group_user`.
///
/// Manages an API Management User Assignment to a Group.
final class AzurermApiManagementGroupUser extends Resource {
  AzurermApiManagementGroupUser(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementName,
    required RefTo<AzurermApiManagementGroup> groupName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required TfArg<String> userId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_name': apiManagementName.encodeAs('name'),
           'group_name': groupName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'user_id': userId,
         },
       );

  static const String tfType = 'azurerm_api_management_group_user';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementGroupUserSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementGroupUser>`.
  RefTo<AzurermApiManagementGroupUser> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_name` attribute.
  TfRef<String> get apiManagementName =>
      TfRef.attribute<String>(this, 'api_management_name');

  /// Reference to `group_name` attribute.
  TfRef<String> get groupName => TfRef.attribute<String>(this, 'group_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
