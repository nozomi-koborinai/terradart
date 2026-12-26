// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../digital/azurerm_digital_twins_instance.dart'
    show AzurermDigitalTwinsInstance;
import '../eventhub/azurerm_eventhub.dart' show AzurermEventhub;
import '../eventhub/azurerm_eventhub_consumer_group.dart'
    show AzurermEventhubConsumerGroup;
import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../kusto/azurerm_kusto_cluster.dart' show AzurermKustoCluster;
import '../kusto/azurerm_kusto_database.dart' show AzurermKustoDatabase;

/// Sensitive field paths for `azurerm_digital_twins_time_series_database_connection`.
const Set<String> _azurermDigitalTwinsTimeSeriesDatabaseConnectionSensitive =
    <String>{};

/// Factory wrapper for `azurerm_digital_twins_time_series_database_connection`.
final class AzurermDigitalTwinsTimeSeriesDatabaseConnection extends Resource {
  AzurermDigitalTwinsTimeSeriesDatabaseConnection(
    super.localName, {
    required RefTo<AzurermDigitalTwinsInstance> digitalTwinsId,
    RefTo<AzurermEventhubConsumerGroup>? eventhubConsumerGroupName,
    required RefTo<AzurermEventhub> eventhubName,
    required TfArg<String> eventhubNamespaceEndpointUri,
    required RefTo<AzurermEventhubNamespace> eventhubNamespaceId,
    required RefTo<AzurermKustoCluster> kustoClusterId,
    required RefTo<AzurermKustoCluster> kustoClusterUri,
    required RefTo<AzurermKustoDatabase> kustoDatabaseName,
    TfArg<String>? kustoTableName,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'digital_twins_id': digitalTwinsId.encodeAs('id'),
           'eventhub_consumer_group_name': ?eventhubConsumerGroupName?.encodeAs(
             'name',
           ),
           'eventhub_name': eventhubName.encodeAs('name'),
           'eventhub_namespace_endpoint_uri': eventhubNamespaceEndpointUri,
           'eventhub_namespace_id': eventhubNamespaceId.encodeAs('id'),
           'kusto_cluster_id': kustoClusterId.encodeAs('id'),
           'kusto_cluster_uri': kustoClusterUri.encodeAs('uri'),
           'kusto_database_name': kustoDatabaseName.encodeAs('name'),
           'kusto_table_name': ?kustoTableName,
           'name': name,
         },
       );

  static const String tfType =
      'azurerm_digital_twins_time_series_database_connection';

  @override
  Set<String> get sensitiveFields =>
      _azurermDigitalTwinsTimeSeriesDatabaseConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDigitalTwinsTimeSeriesDatabaseConnection>`.
  RefTo<AzurermDigitalTwinsTimeSeriesDatabaseConnection> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `digital_twins_id` attribute.
  TfRef<String> get digitalTwinsId =>
      TfRef.attribute<String>(this, 'digital_twins_id');

  /// Reference to `eventhub_consumer_group_name` attribute.
  TfRef<String> get eventhubConsumerGroupName =>
      TfRef.attribute<String>(this, 'eventhub_consumer_group_name');

  /// Reference to `eventhub_name` attribute.
  TfRef<String> get eventhubName =>
      TfRef.attribute<String>(this, 'eventhub_name');

  /// Reference to `eventhub_namespace_endpoint_uri` attribute.
  TfRef<String> get eventhubNamespaceEndpointUri =>
      TfRef.attribute<String>(this, 'eventhub_namespace_endpoint_uri');

  /// Reference to `eventhub_namespace_id` attribute.
  TfRef<String> get eventhubNamespaceId =>
      TfRef.attribute<String>(this, 'eventhub_namespace_id');

  /// Reference to `kusto_cluster_id` attribute.
  TfRef<String> get kustoClusterId =>
      TfRef.attribute<String>(this, 'kusto_cluster_id');

  /// Reference to `kusto_cluster_uri` attribute.
  TfRef<String> get kustoClusterUri =>
      TfRef.attribute<String>(this, 'kusto_cluster_uri');

  /// Reference to `kusto_database_name` attribute.
  TfRef<String> get kustoDatabaseName =>
      TfRef.attribute<String>(this, 'kusto_database_name');

  /// Reference to `kusto_table_name` attribute.
  TfRef<String> get kustoTableName =>
      TfRef.attribute<String>(this, 'kusto_table_name');
}
