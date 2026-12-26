// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cosmosdb/azurerm_cosmosdb_account.dart' show AzurermCosmosdbAccount;
import '../cosmosdb/azurerm_cosmosdb_sql_database.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_cosmosdb_sql_database`.
const Set<String> _azurermCosmosdbSqlDatabaseSensitive = <String>{};

/// Factory wrapper for `azurerm_cosmosdb_sql_database`.
///
/// Use this data source to access information about an existing CosmosDB SQL
/// Database.
final class DataAzurermCosmosdbSqlDatabase extends Data {
  DataAzurermCosmosdbSqlDatabase(
    super.localName, {
    required RefTo<AzurermCosmosdbAccount> accountName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_name': accountName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_cosmosdb_sql_database';

  @override
  Set<String> get sensitiveFields => _azurermCosmosdbSqlDatabaseSensitive;

  /// A reference to the `azurerm_cosmosdb_sql_database` this data source reads, for
  /// arguments typed `RefTo<AzurermCosmosdbSqlDatabase>`.
  RefTo<AzurermCosmosdbSqlDatabase> get ref =>
      refAs<AzurermCosmosdbSqlDatabase>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `autoscale_settings` attribute.
  TfRef<List<Map<String, Object?>>> get autoscaleSettings =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'autoscale_settings');

  /// Reference to `throughput` attribute.
  TfRef<num> get throughput => TfRef.attribute<num>(this, 'throughput');

  /// Reference to `account_name` attribute.
  TfRef<String> get accountName =>
      TfRef.attribute<String>(this, 'account_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
