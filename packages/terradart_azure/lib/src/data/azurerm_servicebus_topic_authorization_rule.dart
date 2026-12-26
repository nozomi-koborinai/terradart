// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../servicebus/azurerm_servicebus_namespace.dart'
    show AzurermServicebusNamespace;
import '../servicebus/azurerm_servicebus_topic.dart'
    show AzurermServicebusTopic;
import '../servicebus/azurerm_servicebus_topic_authorization_rule.dart';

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
/// Use this data source to access information about a ServiceBus Topic
/// Authorization Rule within a ServiceBus Topic.
final class DataAzurermServicebusTopicAuthorizationRule extends Data {
  DataAzurermServicebusTopicAuthorizationRule(
    super.localName, {
    required TfArg<String> name,
    RefTo<AzurermServicebusNamespace>? namespaceName,
    TfArg<String>? queueName,
    RefTo<AzurermResourceGroup>? resourceGroupName,
    RefTo<AzurermServicebusTopic>? topicId,
    RefTo<AzurermServicebusTopic>? topicName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'namespace_name': ?namespaceName?.encodeAs('name'),
           'queue_name': ?queueName,
           'resource_group_name': ?resourceGroupName?.encodeAs('name'),
           'topic_id': ?topicId?.encodeAs('id'),
           'topic_name': ?topicName?.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_servicebus_topic_authorization_rule';

  @override
  Set<String> get sensitiveFields =>
      _azurermServicebusTopicAuthorizationRuleSensitive;

  /// A reference to the `azurerm_servicebus_topic_authorization_rule` this data source reads, for
  /// arguments typed `RefTo<AzurermServicebusTopicAuthorizationRule>`.
  RefTo<AzurermServicebusTopicAuthorizationRule> get ref =>
      refAs<AzurermServicebusTopicAuthorizationRule>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `listen` attribute.
  TfRef<bool> get listen => TfRef.attribute<bool>(this, 'listen');

  /// Reference to `manage` attribute.
  TfRef<bool> get manage => TfRef.attribute<bool>(this, 'manage');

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

  /// Reference to `send` attribute.
  TfRef<bool> get send => TfRef.attribute<bool>(this, 'send');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `topic_id` attribute.
  TfRef<String> get topicId => TfRef.attribute<String>(this, 'topic_id');

  /// Reference to `topic_name` attribute.
  TfRef<String> get topicName => TfRef.attribute<String>(this, 'topic_name');
}
