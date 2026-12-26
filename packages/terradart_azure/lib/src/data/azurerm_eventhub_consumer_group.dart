// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub.dart' show AzurermEventhub;
import '../eventhub/azurerm_eventhub_consumer_group.dart';
import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_eventhub_consumer_group`.
const Set<String> _azurermEventhubConsumerGroupSensitive = <String>{};

/// Factory wrapper for `azurerm_eventhub_consumer_group`.
///
/// Use this data source to access information about an existing Event Hubs
/// Consumer Group within an Event Hub.
final class DataAzurermEventhubConsumerGroup extends Data {
  DataAzurermEventhubConsumerGroup(
    super.localName, {
    required RefTo<AzurermEventhub> eventhubName,
    required TfArg<String> name,
    required RefTo<AzurermEventhubNamespace> namespaceName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'eventhub_name': eventhubName.encodeAs('name'),
           'name': name,
           'namespace_name': namespaceName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_eventhub_consumer_group';

  @override
  Set<String> get sensitiveFields => _azurermEventhubConsumerGroupSensitive;

  /// A reference to the `azurerm_eventhub_consumer_group` this data source reads, for
  /// arguments typed `RefTo<AzurermEventhubConsumerGroup>`.
  RefTo<AzurermEventhubConsumerGroup> get ref =>
      refAs<AzurermEventhubConsumerGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `user_metadata` attribute.
  TfRef<String> get userMetadata =>
      TfRef.attribute<String>(this, 'user_metadata');

  /// Reference to `eventhub_name` attribute.
  TfRef<String> get eventhubName =>
      TfRef.attribute<String>(this, 'eventhub_name');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
