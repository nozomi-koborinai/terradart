// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../notification/azurerm_notification_hub.dart'
    show AzurermNotificationHub;
import '../notification/azurerm_notification_hub_namespace.dart'
    show AzurermNotificationHubNamespace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_notification_hub_authorization_rule`.
const Set<String> _azurermNotificationHubAuthorizationRuleSensitive = <String>{
  'primary_access_key',
  'primary_connection_string',
  'secondary_access_key',
  'secondary_connection_string',
};

/// Factory wrapper for `azurerm_notification_hub_authorization_rule`.
///
/// Manages an Authorization Rule associated with a Notification Hub within a
/// Notification Hub Namespace.
final class AzurermNotificationHubAuthorizationRule extends Resource {
  AzurermNotificationHubAuthorizationRule(
    super.localName, {
    TfArg<bool>? listen,
    TfArg<bool>? manage,
    required TfArg<String> name,
    required RefTo<AzurermNotificationHubNamespace> namespaceName,
    required RefTo<AzurermNotificationHub> notificationHubName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<bool>? send,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'listen': ?listen,
           'manage': ?manage,
           'name': name,
           'namespace_name': namespaceName.encodeAs('name'),
           'notification_hub_name': notificationHubName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'send': ?send,
         },
       );

  static const String tfType = 'azurerm_notification_hub_authorization_rule';

  @override
  Set<String> get sensitiveFields =>
      _azurermNotificationHubAuthorizationRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNotificationHubAuthorizationRule>`.
  RefTo<AzurermNotificationHubAuthorizationRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `primary_access_key` attribute.
  TfRef<String> get primaryAccessKey =>
      TfRef.attribute<String>(this, 'primary_access_key');

  /// Reference to `primary_connection_string` attribute.
  TfRef<String> get primaryConnectionString =>
      TfRef.attribute<String>(this, 'primary_connection_string');

  /// Reference to `secondary_access_key` attribute.
  TfRef<String> get secondaryAccessKey =>
      TfRef.attribute<String>(this, 'secondary_access_key');

  /// Reference to `secondary_connection_string` attribute.
  TfRef<String> get secondaryConnectionString =>
      TfRef.attribute<String>(this, 'secondary_connection_string');

  /// Reference to `listen` attribute.
  TfRef<bool> get listen => TfRef.attribute<bool>(this, 'listen');

  /// Reference to `manage` attribute.
  TfRef<bool> get manage => TfRef.attribute<bool>(this, 'manage');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `notification_hub_name` attribute.
  TfRef<String> get notificationHubName =>
      TfRef.attribute<String>(this, 'notification_hub_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `send` attribute.
  TfRef<bool> get send => TfRef.attribute<bool>(this, 'send');
}
