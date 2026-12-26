// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_network_manager_network_group.dart'
    show AzurermNetworkManagerNetworkGroup;
import '../network/azurerm_network_manager_security_admin_configuration.dart'
    show AzurermNetworkManagerSecurityAdminConfiguration;

/// Sensitive field paths for `azurerm_network_manager_admin_rule_collection`.
const Set<String> _azurermNetworkManagerAdminRuleCollectionSensitive =
    <String>{};

/// Factory wrapper for `azurerm_network_manager_admin_rule_collection`.
final class AzurermNetworkManagerAdminRuleCollection extends Resource {
  AzurermNetworkManagerAdminRuleCollection(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    required TfArg<List<RefTo<AzurermNetworkManagerNetworkGroup>>>
    networkGroupIds,
    required RefTo<AzurermNetworkManagerSecurityAdminConfiguration>
    securityAdminConfigurationId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'network_group_ids': networkGroupIds.encodeAs('id'),
           'security_admin_configuration_id': securityAdminConfigurationId
               .encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_network_manager_admin_rule_collection';

  @override
  Set<String> get sensitiveFields =>
      _azurermNetworkManagerAdminRuleCollectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetworkManagerAdminRuleCollection>`.
  RefTo<AzurermNetworkManagerAdminRuleCollection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `network_group_ids` attribute.
  TfRef<List<String>> get networkGroupIds =>
      TfRef.attribute<List<String>>(this, 'network_group_ids');

  /// Reference to `security_admin_configuration_id` attribute.
  TfRef<String> get securityAdminConfigurationId =>
      TfRef.attribute<String>(this, 'security_admin_configuration_id');
}
