// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;

/// Sensitive field paths for `azurerm_management_group_subscription_association`.
const Set<String> _azurermManagementGroupSubscriptionAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_management_group_subscription_association`.
///
/// Manages a Management Group Subscription Association.
final class AzurermManagementGroupSubscriptionAssociation extends Resource {
  AzurermManagementGroupSubscriptionAssociation(
    super.localName, {
    required RefTo<AzurermManagementGroup> managementGroupId,
    required TfArg<String> subscriptionId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'management_group_id': managementGroupId.encodeAs('id'),
           'subscription_id': subscriptionId,
         },
       );

  static const String tfType =
      'azurerm_management_group_subscription_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermManagementGroupSubscriptionAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermManagementGroupSubscriptionAssociation>`.
  RefTo<AzurermManagementGroupSubscriptionAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');

  /// Reference to `subscription_id` attribute.
  TfRef<String> get subscriptionId =>
      TfRef.attribute<String>(this, 'subscription_id');
}
