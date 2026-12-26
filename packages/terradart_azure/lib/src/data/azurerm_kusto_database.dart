// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kusto/azurerm_kusto_cluster.dart' show AzurermKustoCluster;
import '../kusto/azurerm_kusto_database.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_kusto_database`.
const Set<String> _azurermKustoDatabaseSensitive = <String>{};

/// Factory wrapper for `azurerm_kusto_database`.
///
/// Use this data source to access information about an existing Kusto Database.
final class DataAzurermKustoDatabase extends Data {
  DataAzurermKustoDatabase(
    super.localName, {
    required RefTo<AzurermKustoCluster> clusterName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_name': clusterName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_kusto_database';

  @override
  Set<String> get sensitiveFields => _azurermKustoDatabaseSensitive;

  /// A reference to the `azurerm_kusto_database` this data source reads, for
  /// arguments typed `RefTo<AzurermKustoDatabase>`.
  RefTo<AzurermKustoDatabase> get ref => refAs<AzurermKustoDatabase>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `hot_cache_period` attribute.
  TfRef<String> get hotCachePeriod =>
      TfRef.attribute<String>(this, 'hot_cache_period');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `size` attribute.
  TfRef<num> get size => TfRef.attribute<num>(this, 'size');

  /// Reference to `soft_delete_period` attribute.
  TfRef<String> get softDeletePeriod =>
      TfRef.attribute<String>(this, 'soft_delete_period');

  /// Reference to `cluster_name` attribute.
  TfRef<String> get clusterName =>
      TfRef.attribute<String>(this, 'cluster_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
