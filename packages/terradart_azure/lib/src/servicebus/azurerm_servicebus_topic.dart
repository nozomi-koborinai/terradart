// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../servicebus/azurerm_servicebus_namespace.dart'
    show AzurermServicebusNamespace;

/// Sensitive field paths for `azurerm_servicebus_topic`.
const Set<String> _azurermServicebusTopicSensitive = <String>{};

/// Servicebus Topic enum for `status`.
extension type const ServicebusTopicStatus._(TfArg<String> _)
    implements TfArg<String> {
  ServicebusTopicStatus.variable(String name) : this._(TfArg.variable(name));
  ServicebusTopicStatus.expression(String template)
    : this._(TfArg.expression(template));
  const ServicebusTopicStatus.arg(TfArg<String> arg) : this._(arg);

  static const active = ServicebusTopicStatus._(TfArgLiteral('Active'));
  static const disabled = ServicebusTopicStatus._(TfArgLiteral('Disabled'));

  static const List<ServicebusTopicStatus> values = [active, disabled];
}

/// Factory wrapper for `azurerm_servicebus_topic`.
///
/// Manages a ServiceBus Topic.
final class AzurermServicebusTopic extends Resource {
  AzurermServicebusTopic(
    super.localName, {
    TfArg<String>? autoDeleteOnIdle,
    TfArg<bool>? batchedOperationsEnabled,
    TfArg<String>? defaultMessageTtl,
    TfArg<String>? duplicateDetectionHistoryTimeWindow,
    TfArg<bool>? expressEnabled,
    TfArg<num>? maxMessageSizeInKilobytes,
    TfArg<num>? maxSizeInMegabytes,
    required TfArg<String> name,
    required RefTo<AzurermServicebusNamespace> namespaceId,
    TfArg<bool>? partitioningEnabled,
    TfArg<bool>? requiresDuplicateDetection,
    ServicebusTopicStatus? status,
    TfArg<bool>? supportOrdering,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_delete_on_idle': ?autoDeleteOnIdle,
           'batched_operations_enabled': ?batchedOperationsEnabled,
           'default_message_ttl': ?defaultMessageTtl,
           'duplicate_detection_history_time_window':
               ?duplicateDetectionHistoryTimeWindow,
           'express_enabled': ?expressEnabled,
           'max_message_size_in_kilobytes': ?maxMessageSizeInKilobytes,
           'max_size_in_megabytes': ?maxSizeInMegabytes,
           'name': name,
           'namespace_id': namespaceId.encodeAs('id'),
           'partitioning_enabled': ?partitioningEnabled,
           'requires_duplicate_detection': ?requiresDuplicateDetection,
           'status': ?status,
           'support_ordering': ?supportOrdering,
         },
       );

  static const String tfType = 'azurerm_servicebus_topic';

  @override
  Set<String> get sensitiveFields => _azurermServicebusTopicSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermServicebusTopic>`.
  RefTo<AzurermServicebusTopic> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `auto_delete_on_idle` attribute.
  TfRef<String> get autoDeleteOnIdle =>
      TfRef.attribute<String>(this, 'auto_delete_on_idle');

  /// Reference to `batched_operations_enabled` attribute.
  TfRef<bool> get batchedOperationsEnabled =>
      TfRef.attribute<bool>(this, 'batched_operations_enabled');

  /// Reference to `default_message_ttl` attribute.
  TfRef<String> get defaultMessageTtl =>
      TfRef.attribute<String>(this, 'default_message_ttl');

  /// Reference to `duplicate_detection_history_time_window` attribute.
  TfRef<String> get duplicateDetectionHistoryTimeWindow =>
      TfRef.attribute<String>(this, 'duplicate_detection_history_time_window');

  /// Reference to `express_enabled` attribute.
  TfRef<bool> get expressEnabled =>
      TfRef.attribute<bool>(this, 'express_enabled');

  /// Reference to `max_message_size_in_kilobytes` attribute.
  TfRef<num> get maxMessageSizeInKilobytes =>
      TfRef.attribute<num>(this, 'max_message_size_in_kilobytes');

  /// Reference to `max_size_in_megabytes` attribute.
  TfRef<num> get maxSizeInMegabytes =>
      TfRef.attribute<num>(this, 'max_size_in_megabytes');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');

  /// Reference to `partitioning_enabled` attribute.
  TfRef<bool> get partitioningEnabled =>
      TfRef.attribute<bool>(this, 'partitioning_enabled');

  /// Reference to `requires_duplicate_detection` attribute.
  TfRef<bool> get requiresDuplicateDetection =>
      TfRef.attribute<bool>(this, 'requires_duplicate_detection');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `support_ordering` attribute.
  TfRef<bool> get supportOrdering =>
      TfRef.attribute<bool>(this, 'support_ordering');
}
