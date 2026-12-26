// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_share/azurerm_data_share.dart' show AzurermDataShare;
import '../data_share/azurerm_data_share_dataset_kusto_cluster.dart';

/// Sensitive field paths for `azurerm_data_share_dataset_kusto_cluster`.
const Set<String> _azurermDataShareDatasetKustoClusterSensitive = <String>{};

/// Factory wrapper for `azurerm_data_share_dataset_kusto_cluster`.
///
/// Use this data source to access information about an existing Data Share
/// Kusto Cluster Dataset.
final class DataAzurermDataShareDatasetKustoCluster extends Data {
  DataAzurermDataShareDatasetKustoCluster(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermDataShare> shareId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'share_id': shareId.encodeAs('id')},
       );

  static const String tfType = 'azurerm_data_share_dataset_kusto_cluster';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataShareDatasetKustoClusterSensitive;

  /// A reference to the `azurerm_data_share_dataset_kusto_cluster` this data source reads, for
  /// arguments typed `RefTo<AzurermDataShareDatasetKustoCluster>`.
  RefTo<AzurermDataShareDatasetKustoCluster> get ref =>
      refAs<AzurermDataShareDatasetKustoCluster>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `kusto_cluster_id` attribute.
  TfRef<String> get kustoClusterId =>
      TfRef.attribute<String>(this, 'kusto_cluster_id');

  /// Reference to `kusto_cluster_location` attribute.
  TfRef<String> get kustoClusterLocation =>
      TfRef.attribute<String>(this, 'kusto_cluster_location');

  /// Reference to `share_id` attribute.
  TfRef<String> get shareId => TfRef.attribute<String>(this, 'share_id');
}
