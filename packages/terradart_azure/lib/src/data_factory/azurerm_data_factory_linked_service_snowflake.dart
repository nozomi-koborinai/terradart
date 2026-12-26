// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../data_factory/azurerm_data_factory.dart' show AzurermDataFactory;
import '../data_factory/azurerm_data_factory_linked_service_key_vault.dart'
    show AzurermDataFactoryLinkedServiceKeyVault;

/// Sensitive field paths for `azurerm_data_factory_linked_service_snowflake`.
const Set<String> _azurermDataFactoryLinkedServiceSnowflakeSensitive =
    <String>{};

/// Typed helper for the `key_vault_password` block of
/// `azurerm_data_factory_linked_service_snowflake` (derived from provider schema).
@immutable
final class DataFactoryLinkedServiceSnowflakeKeyVaultPassword {
  const DataFactoryLinkedServiceSnowflakeKeyVaultPassword({
    required this.linkedServiceName,
    required this.secretName,
  });

  final RefTo<AzurermDataFactoryLinkedServiceKeyVault> linkedServiceName;

  final TfArg<String> secretName;

  @internal
  Map<String, Object?> encode() => {
    'linked_service_name': linkedServiceName.encodeAs('name').toTfJson(),
    'secret_name': secretName.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_data_factory_linked_service_snowflake`.
///
/// Manages a Linked Service (connection) between Snowflake and Azure Data
/// Factory.
final class AzurermDataFactoryLinkedServiceSnowflake extends Resource {
  AzurermDataFactoryLinkedServiceSnowflake(
    super.localName, {
    TfArg<Map<String, String>>? additionalProperties,
    TfArg<List<String>>? annotations,
    required TfArg<String> connectionString,
    required RefTo<AzurermDataFactory> dataFactoryId,
    TfArg<String>? description,
    TfArg<String>? integrationRuntimeName,
    required TfArg<String> name,
    TfArg<Map<String, String>>? parameters,
    DataFactoryLinkedServiceSnowflakeKeyVaultPassword? keyVaultPassword,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'additional_properties': ?additionalProperties,
           'annotations': ?annotations,
           'connection_string': connectionString,
           'data_factory_id': dataFactoryId.encodeAs('id'),
           'description': ?description,
           'integration_runtime_name': ?integrationRuntimeName,
           'name': name,
           'parameters': ?parameters,
           if (keyVaultPassword != null)
             'key_vault_password': TfArg.literal(keyVaultPassword.encode()),
         },
       );

  static const String tfType = 'azurerm_data_factory_linked_service_snowflake';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataFactoryLinkedServiceSnowflakeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactoryLinkedServiceSnowflake>`.
  RefTo<AzurermDataFactoryLinkedServiceSnowflake> get ref => RefTo.of(this);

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

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `integration_runtime_name` attribute.
  TfRef<String> get integrationRuntimeName =>
      TfRef.attribute<String>(this, 'integration_runtime_name');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');
}
