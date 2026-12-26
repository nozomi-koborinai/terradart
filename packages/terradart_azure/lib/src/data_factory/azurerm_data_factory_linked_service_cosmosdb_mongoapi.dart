// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_factory/azurerm_data_factory.dart' show AzurermDataFactory;

/// Sensitive field paths for `azurerm_data_factory_linked_service_cosmosdb_mongoapi`.
const Set<String> _azurermDataFactoryLinkedServiceCosmosdbMongoapiSensitive =
    <String>{'connection_string'};

/// Factory wrapper for `azurerm_data_factory_linked_service_cosmosdb_mongoapi`.
///
/// Manages a Linked Service (connection) between a CosmosDB and Azure Data
/// Factory using Mongo API.
final class AzurermDataFactoryLinkedServiceCosmosdbMongoapi extends Resource {
  AzurermDataFactoryLinkedServiceCosmosdbMongoapi(
    super.localName, {
    TfArg<Map<String, String>>? additionalProperties,
    TfArg<List<String>>? annotations,
    Sensitive<String>? connectionString,
    required RefTo<AzurermDataFactory> dataFactoryId,
    TfArg<String>? database,
    TfArg<String>? description,
    TfArg<String>? integrationRuntimeName,
    required TfArg<String> name,
    TfArg<Map<String, String>>? parameters,
    TfArg<bool>? serverVersionIs32OrHigher,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'additional_properties': ?additionalProperties,
           'annotations': ?annotations,
           'connection_string': ?connectionString,
           'data_factory_id': dataFactoryId.encodeAs('id'),
           'database': ?database,
           'description': ?description,
           'integration_runtime_name': ?integrationRuntimeName,
           'name': name,
           'parameters': ?parameters,
           'server_version_is_32_or_higher': ?serverVersionIs32OrHigher,
         },
       );

  static const String tfType =
      'azurerm_data_factory_linked_service_cosmosdb_mongoapi';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataFactoryLinkedServiceCosmosdbMongoapiSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactoryLinkedServiceCosmosdbMongoapi>`.
  RefTo<AzurermDataFactoryLinkedServiceCosmosdbMongoapi> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `additional_properties` attribute.
  TfRef<Map<String, String>> get additionalProperties =>
      TfRef.attribute<Map<String, String>>(this, 'additional_properties');

  /// Reference to `annotations` attribute.
  TfRef<List<String>> get annotations =>
      TfRef.attribute<List<String>>(this, 'annotations');

  /// Reference to `connection_string` attribute.
  TfRef<String> get connectionString =>
      TfRef.attribute<String>(this, 'connection_string');

  /// Reference to `data_factory_id` attribute.
  TfRef<String> get dataFactoryId =>
      TfRef.attribute<String>(this, 'data_factory_id');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `integration_runtime_name` attribute.
  TfRef<String> get integrationRuntimeName =>
      TfRef.attribute<String>(this, 'integration_runtime_name');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');

  /// Reference to `server_version_is_32_or_higher` attribute.
  TfRef<bool> get serverVersionIs32OrHigher =>
      TfRef.attribute<bool>(this, 'server_version_is_32_or_higher');
}
