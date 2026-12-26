// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cosmosdb/azurerm_cosmosdb_postgresql_cluster.dart'
    show AzurermCosmosdbPostgresqlCluster;

/// Sensitive field paths for `azurerm_cosmosdb_postgresql_role`.
const Set<String> _azurermCosmosdbPostgresqlRoleSensitive = <String>{
  'password',
};

/// Factory wrapper for `azurerm_cosmosdb_postgresql_role`.
final class AzurermCosmosdbPostgresqlRole extends Resource {
  AzurermCosmosdbPostgresqlRole(
    super.localName, {
    required RefTo<AzurermCosmosdbPostgresqlCluster> clusterId,
    required TfArg<String> name,
    required Sensitive<String> password,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_id': clusterId.encodeAs('id'),
           'name': name,
           'password': password,
         },
       );

  static const String tfType = 'azurerm_cosmosdb_postgresql_role';

  @override
  Set<String> get sensitiveFields => _azurermCosmosdbPostgresqlRoleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCosmosdbPostgresqlRole>`.
  RefTo<AzurermCosmosdbPostgresqlRole> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_id` attribute.
  TfRef<String> get clusterId => TfRef.attribute<String>(this, 'cluster_id');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');
}
