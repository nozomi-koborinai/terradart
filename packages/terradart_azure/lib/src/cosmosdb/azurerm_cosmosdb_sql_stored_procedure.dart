// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_cosmosdb_sql_stored_procedure`.
const Set<String> _azurermCosmosdbSqlStoredProcedureSensitive = <String>{};

/// Factory wrapper for `azurerm_cosmosdb_sql_stored_procedure`.
///
/// Manages a SQL Stored Procedure within a Cosmos DB Account SQL Database.
final class AzurermCosmosdbSqlStoredProcedure extends Resource {
  static const String tfType = 'azurerm_cosmosdb_sql_stored_procedure';

  AzurermCosmosdbSqlStoredProcedure(
    super.localName, {
    required TfArg<String> accountName,
    required TfArg<String> body,
    required TfArg<String> containerName,
    required TfArg<String> databaseName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_name': accountName,
           'body': body,
           'container_name': containerName,
           'database_name': databaseName,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _azurermCosmosdbSqlStoredProcedureSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCosmosdbSqlStoredProcedure>`.
  RefTo<AzurermCosmosdbSqlStoredProcedure> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_name` attribute.
  TfRef<String> get accountName =>
      TfRef.attribute<String>(this, 'account_name');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `container_name` attribute.
  TfRef<String> get containerName =>
      TfRef.attribute<String>(this, 'container_name');

  /// Reference to `database_name` attribute.
  TfRef<String> get databaseName =>
      TfRef.attribute<String>(this, 'database_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
