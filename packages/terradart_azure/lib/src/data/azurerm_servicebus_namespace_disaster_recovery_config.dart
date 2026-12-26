// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicebus/azurerm_servicebus_namespace.dart'
    show AzurermServicebusNamespace;
import '../servicebus/azurerm_servicebus_namespace_authorization_rule.dart'
    show AzurermServicebusNamespaceAuthorizationRule;
import '../servicebus/azurerm_servicebus_namespace_disaster_recovery_config.dart';

/// Sensitive field paths for `azurerm_servicebus_namespace_disaster_recovery_config`.
const Set<String> _azurermServicebusNamespaceDisasterRecoveryConfigSensitive =
    <String>{
      'default_primary_key',
      'default_secondary_key',
      'primary_connection_string_alias',
      'secondary_connection_string_alias',
    };

/// Factory wrapper for `azurerm_servicebus_namespace_disaster_recovery_config`.
///
/// Use this data source to access information about an existing Service Bus
/// Disaster Recovery Config.
final class DataAzurermServicebusNamespaceDisasterRecoveryConfig extends Data {
  DataAzurermServicebusNamespaceDisasterRecoveryConfig(
    super.localName, {
    RefTo<AzurermServicebusNamespaceAuthorizationRule>?
    aliasAuthorizationRuleId,
    required TfArg<String> name,
    required RefTo<AzurermServicebusNamespace> namespaceId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'alias_authorization_rule_id': ?aliasAuthorizationRuleId?.encodeAs(
             'id',
           ),
           'name': name,
           'namespace_id': namespaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_servicebus_namespace_disaster_recovery_config';

  @override
  Set<String> get sensitiveFields =>
      _azurermServicebusNamespaceDisasterRecoveryConfigSensitive;

  /// A reference to the `azurerm_servicebus_namespace_disaster_recovery_config` this data source reads, for
  /// arguments typed `RefTo<AzurermServicebusNamespaceDisasterRecoveryConfig>`.
  RefTo<AzurermServicebusNamespaceDisasterRecoveryConfig> get ref =>
      refAs<AzurermServicebusNamespaceDisasterRecoveryConfig>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default_primary_key` attribute.
  TfRef<String> get defaultPrimaryKey =>
      TfRef.attribute<String>(this, 'default_primary_key');

  /// Reference to `default_secondary_key` attribute.
  TfRef<String> get defaultSecondaryKey =>
      TfRef.attribute<String>(this, 'default_secondary_key');

  /// Reference to `partner_namespace_id` attribute.
  TfRef<String> get partnerNamespaceId =>
      TfRef.attribute<String>(this, 'partner_namespace_id');

  /// Reference to `primary_connection_string_alias` attribute.
  TfRef<String> get primaryConnectionStringAlias =>
      TfRef.attribute<String>(this, 'primary_connection_string_alias');

  /// Reference to `secondary_connection_string_alias` attribute.
  TfRef<String> get secondaryConnectionStringAlias =>
      TfRef.attribute<String>(this, 'secondary_connection_string_alias');

  /// Reference to `alias_authorization_rule_id` attribute.
  TfRef<String> get aliasAuthorizationRuleId =>
      TfRef.attribute<String>(this, 'alias_authorization_rule_id');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');
}
