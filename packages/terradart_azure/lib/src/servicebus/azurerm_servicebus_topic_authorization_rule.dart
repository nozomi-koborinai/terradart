// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicebus/azurerm_servicebus_topic.dart'
    show AzurermServicebusTopic;

/// Sensitive field paths for `azurerm_servicebus_topic_authorization_rule`.
const Set<String> _azurermServicebusTopicAuthorizationRuleSensitive = <String>{
  'primary_connection_string',
  'primary_connection_string_alias',
  'primary_key',
  'secondary_connection_string',
  'secondary_connection_string_alias',
  'secondary_key',
};

/// Factory wrapper for `azurerm_servicebus_topic_authorization_rule`.
///
/// Manages a ServiceBus Topic authorization Rule within a ServiceBus Topic.
final class AzurermServicebusTopicAuthorizationRule extends Resource {
  AzurermServicebusTopicAuthorizationRule(
    super.localName, {
    TfArg<bool>? listen,
    TfArg<bool>? manage,
    required TfArg<String> name,
    TfArg<bool>? send,
    required RefTo<AzurermServicebusTopic> topicId,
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
           'send': ?send,
           'topic_id': topicId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_servicebus_topic_authorization_rule';

  @override
  Set<String> get sensitiveFields =>
      _azurermServicebusTopicAuthorizationRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermServicebusTopicAuthorizationRule>`.
  RefTo<AzurermServicebusTopicAuthorizationRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `primary_connection_string` attribute.
  TfRef<String> get primaryConnectionString =>
      TfRef.attribute<String>(this, 'primary_connection_string');

  /// Reference to `primary_connection_string_alias` attribute.
  TfRef<String> get primaryConnectionStringAlias =>
      TfRef.attribute<String>(this, 'primary_connection_string_alias');

  /// Reference to `primary_key` attribute.
  TfRef<String> get primaryKey => TfRef.attribute<String>(this, 'primary_key');

  /// Reference to `secondary_connection_string` attribute.
  TfRef<String> get secondaryConnectionString =>
      TfRef.attribute<String>(this, 'secondary_connection_string');

  /// Reference to `secondary_connection_string_alias` attribute.
  TfRef<String> get secondaryConnectionStringAlias =>
      TfRef.attribute<String>(this, 'secondary_connection_string_alias');

  /// Reference to `secondary_key` attribute.
  TfRef<String> get secondaryKey =>
      TfRef.attribute<String>(this, 'secondary_key');

  /// Reference to `listen` attribute.
  TfRef<bool> get listen => TfRef.attribute<bool>(this, 'listen');

  /// Reference to `manage` attribute.
  TfRef<bool> get manage => TfRef.attribute<bool>(this, 'manage');

  /// Reference to `send` attribute.
  TfRef<bool> get send => TfRef.attribute<bool>(this, 'send');

  /// Reference to `topic_id` attribute.
  TfRef<String> get topicId => TfRef.attribute<String>(this, 'topic_id');
}
