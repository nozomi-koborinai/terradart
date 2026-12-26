// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../oracle/azurerm_oracle_cloud_vm_cluster.dart'
    show AzurermOracleCloudVmCluster;

/// Sensitive field paths for `azurerm_oracle_db_nodes`.
const Set<String> _azurermOracleDbNodesSensitive = <String>{};

/// Factory wrapper for `azurerm_oracle_db_nodes`.
final class DataAzurermOracleDbNodes extends Data {
  DataAzurermOracleDbNodes(
    super.localName, {
    required RefTo<AzurermOracleCloudVmCluster> cloudVmClusterId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'cloud_vm_cluster_id': cloudVmClusterId.encodeAs('id')},
       );

  static const String tfType = 'azurerm_oracle_db_nodes';

  @override
  Set<String> get sensitiveFields => _azurermOracleDbNodesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `db_nodes` attribute.
  TfRef<List<Map<String, Object?>>> get dbNodes =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'db_nodes');

  /// Reference to `cloud_vm_cluster_id` attribute.
  TfRef<String> get cloudVmClusterId =>
      TfRef.attribute<String>(this, 'cloud_vm_cluster_id');
}
