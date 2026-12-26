// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cosmosdb/azurerm_cosmosdb_account.dart' show AzurermCosmosdbAccount;
import '../cosmosdb/azurerm_cosmosdb_cassandra_keyspace.dart'
    show AzurermCosmosdbCassandraKeyspace;
import '../cosmosdb/azurerm_cosmosdb_gremlin_database.dart'
    show AzurermCosmosdbGremlinDatabase;
import '../cosmosdb/azurerm_cosmosdb_gremlin_graph.dart'
    show AzurermCosmosdbGremlinGraph;
import '../cosmosdb/azurerm_cosmosdb_mongo_database.dart'
    show AzurermCosmosdbMongoDatabase;
import '../cosmosdb/azurerm_cosmosdb_sql_database.dart'
    show AzurermCosmosdbSqlDatabase;
import '../spring_cloud/azurerm_spring_cloud_app.dart'
    show AzurermSpringCloudApp;

/// Sensitive field paths for `azurerm_spring_cloud_app_cosmosdb_association`.
const Set<String> _azurermSpringCloudAppCosmosdbAssociationSensitive =
    <String>{};

/// Spring Cloud App Cosmosdb Association Api enum for `api_type`.
extension type const SpringCloudAppCosmosdbAssociationApiType._(TfArg<String> _)
    implements TfArg<String> {
  SpringCloudAppCosmosdbAssociationApiType.variable(String name)
    : this._(TfArg.variable(name));
  SpringCloudAppCosmosdbAssociationApiType.expression(String template)
    : this._(TfArg.expression(template));
  const SpringCloudAppCosmosdbAssociationApiType.arg(TfArg<String> arg)
    : this._(arg);

  static const cassandra = SpringCloudAppCosmosdbAssociationApiType._(
    TfArgLiteral('cassandra'),
  );
  static const gremlin = SpringCloudAppCosmosdbAssociationApiType._(
    TfArgLiteral('gremlin'),
  );
  static const mongo = SpringCloudAppCosmosdbAssociationApiType._(
    TfArgLiteral('mongo'),
  );
  static const sql = SpringCloudAppCosmosdbAssociationApiType._(
    TfArgLiteral('sql'),
  );
  static const table = SpringCloudAppCosmosdbAssociationApiType._(
    TfArgLiteral('table'),
  );

  static const List<SpringCloudAppCosmosdbAssociationApiType> values = [
    cassandra,
    gremlin,
    mongo,
    sql,
    table,
  ];
}

/// Factory wrapper for `azurerm_spring_cloud_app_cosmosdb_association`.
///
/// Associates a [Spring Cloud Application](spring_cloud_app.html) with a
/// [CosmosDB Account](cosmosdb_account.html).
final class AzurermSpringCloudAppCosmosdbAssociation extends Resource {
  AzurermSpringCloudAppCosmosdbAssociation(
    super.localName, {
    required SpringCloudAppCosmosdbAssociationApiType apiType,
    required TfArg<String> cosmosdbAccessKey,
    required RefTo<AzurermCosmosdbAccount> cosmosdbAccountId,
    RefTo<AzurermCosmosdbCassandraKeyspace>? cosmosdbCassandraKeyspaceName,
    RefTo<AzurermCosmosdbGremlinDatabase>? cosmosdbGremlinDatabaseName,
    RefTo<AzurermCosmosdbGremlinGraph>? cosmosdbGremlinGraphName,
    RefTo<AzurermCosmosdbMongoDatabase>? cosmosdbMongoDatabaseName,
    RefTo<AzurermCosmosdbSqlDatabase>? cosmosdbSqlDatabaseName,
    required TfArg<String> name,
    required RefTo<AzurermSpringCloudApp> springCloudAppId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_type': apiType,
           'cosmosdb_access_key': cosmosdbAccessKey,
           'cosmosdb_account_id': cosmosdbAccountId.encodeAs('id'),
           'cosmosdb_cassandra_keyspace_name': ?cosmosdbCassandraKeyspaceName
               ?.encodeAs('name'),
           'cosmosdb_gremlin_database_name': ?cosmosdbGremlinDatabaseName
               ?.encodeAs('name'),
           'cosmosdb_gremlin_graph_name': ?cosmosdbGremlinGraphName?.encodeAs(
             'name',
           ),
           'cosmosdb_mongo_database_name': ?cosmosdbMongoDatabaseName?.encodeAs(
             'name',
           ),
           'cosmosdb_sql_database_name': ?cosmosdbSqlDatabaseName?.encodeAs(
             'name',
           ),
           'name': name,
           'spring_cloud_app_id': springCloudAppId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_app_cosmosdb_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudAppCosmosdbAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudAppCosmosdbAssociation>`.
  RefTo<AzurermSpringCloudAppCosmosdbAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_type` attribute.
  TfRef<String> get apiType => TfRef.attribute<String>(this, 'api_type');

  /// Reference to `cosmosdb_access_key` attribute.
  TfRef<String> get cosmosdbAccessKey =>
      TfRef.attribute<String>(this, 'cosmosdb_access_key');

  /// Reference to `cosmosdb_account_id` attribute.
  TfRef<String> get cosmosdbAccountId =>
      TfRef.attribute<String>(this, 'cosmosdb_account_id');

  /// Reference to `cosmosdb_cassandra_keyspace_name` attribute.
  TfRef<String> get cosmosdbCassandraKeyspaceName =>
      TfRef.attribute<String>(this, 'cosmosdb_cassandra_keyspace_name');

  /// Reference to `cosmosdb_gremlin_database_name` attribute.
  TfRef<String> get cosmosdbGremlinDatabaseName =>
      TfRef.attribute<String>(this, 'cosmosdb_gremlin_database_name');

  /// Reference to `cosmosdb_gremlin_graph_name` attribute.
  TfRef<String> get cosmosdbGremlinGraphName =>
      TfRef.attribute<String>(this, 'cosmosdb_gremlin_graph_name');

  /// Reference to `cosmosdb_mongo_database_name` attribute.
  TfRef<String> get cosmosdbMongoDatabaseName =>
      TfRef.attribute<String>(this, 'cosmosdb_mongo_database_name');

  /// Reference to `cosmosdb_sql_database_name` attribute.
  TfRef<String> get cosmosdbSqlDatabaseName =>
      TfRef.attribute<String>(this, 'cosmosdb_sql_database_name');

  /// Reference to `spring_cloud_app_id` attribute.
  TfRef<String> get springCloudAppId =>
      TfRef.attribute<String>(this, 'spring_cloud_app_id');
}
