// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_eventhub_namespace_disaster_recovery_config`.
const Set<String> _azurermEventhubNamespaceDisasterRecoveryConfigSensitive =
    <String>{};

/// Factory wrapper for `azurerm_eventhub_namespace_disaster_recovery_config`.
///
/// Manages a Disaster Recovery Config for an Event Hub Namespace.
final class AzurermEventhubNamespaceDisasterRecoveryConfig extends Resource {
  AzurermEventhubNamespaceDisasterRecoveryConfig(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermEventhubNamespace> namespaceName,
    required RefTo<AzurermEventhubNamespace> partnerNamespaceId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'namespace_name': namespaceName.encodeAs('name'),
           'partner_namespace_id': partnerNamespaceId.encodeAs('id'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType =
      'azurerm_eventhub_namespace_disaster_recovery_config';

  @override
  Set<String> get sensitiveFields =>
      _azurermEventhubNamespaceDisasterRecoveryConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermEventhubNamespaceDisasterRecoveryConfig>`.
  RefTo<AzurermEventhubNamespaceDisasterRecoveryConfig> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `partner_namespace_id` attribute.
  TfRef<String> get partnerNamespaceId =>
      TfRef.attribute<String>(this, 'partner_namespace_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
