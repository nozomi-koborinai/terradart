// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../data_factory/azurerm_data_factory.dart' show AzurermDataFactory;

/// Sensitive field paths for `azurerm_data_factory_linked_service_odbc`.
const Set<String> _azurermDataFactoryLinkedServiceOdbcSensitive = <String>{
  'basic_authentication.password',
};

/// Typed helper for the `basic_authentication` block of
/// `azurerm_data_factory_linked_service_odbc` (derived from provider schema).
@immutable
final class DataFactoryLinkedServiceOdbcBasicAuthentication {
  const DataFactoryLinkedServiceOdbcBasicAuthentication({
    required this.password,
    required this.username,
  });

  final Sensitive<String> password;

  final TfArg<String> username;

  @internal
  Map<String, Object?> encode() => {
    'password': password.toTfJson(),
    'username': username.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_data_factory_linked_service_odbc`.
///
/// Manages a Linked Service (connection) between a Database and Azure Data
/// Factory through ODBC protocol.
final class AzurermDataFactoryLinkedServiceOdbc extends Resource {
  AzurermDataFactoryLinkedServiceOdbc(
    super.localName, {
    TfArg<Map<String, String>>? additionalProperties,
    TfArg<List<String>>? annotations,
    required TfArg<String> connectionString,
    required RefTo<AzurermDataFactory> dataFactoryId,
    TfArg<String>? description,
    TfArg<String>? integrationRuntimeName,
    required TfArg<String> name,
    TfArg<Map<String, String>>? parameters,
    DataFactoryLinkedServiceOdbcBasicAuthentication? basicAuthentication,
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
           if (basicAuthentication != null)
             'basic_authentication': TfArg.literal(
               basicAuthentication.encode(),
             ),
         },
       );

  static const String tfType = 'azurerm_data_factory_linked_service_odbc';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataFactoryLinkedServiceOdbcSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactoryLinkedServiceOdbc>`.
  RefTo<AzurermDataFactoryLinkedServiceOdbc> get ref => RefTo.of(this);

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
