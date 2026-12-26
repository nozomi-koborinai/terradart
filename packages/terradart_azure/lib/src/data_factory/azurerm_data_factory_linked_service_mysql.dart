// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_factory/azurerm_data_factory.dart' show AzurermDataFactory;

/// Sensitive field paths for `azurerm_data_factory_linked_service_mysql`.
const Set<String> _azurermDataFactoryLinkedServiceMysqlSensitive = <String>{};

/// Data Factory Linked Service Mysql Driver enum for `driver_version`.
extension type const DataFactoryLinkedServiceMysqlDriverVersion._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataFactoryLinkedServiceMysqlDriverVersion.variable(String name)
    : this._(TfArg.variable(name));
  DataFactoryLinkedServiceMysqlDriverVersion.expression(String template)
    : this._(TfArg.expression(template));
  const DataFactoryLinkedServiceMysqlDriverVersion.arg(TfArg<String> arg)
    : this._(arg);

  static const v1 = DataFactoryLinkedServiceMysqlDriverVersion._(
    TfArgLiteral('V1'),
  );
  static const v2 = DataFactoryLinkedServiceMysqlDriverVersion._(
    TfArgLiteral('V2'),
  );

  static const List<DataFactoryLinkedServiceMysqlDriverVersion> values = [
    v1,
    v2,
  ];
}

/// Factory wrapper for `azurerm_data_factory_linked_service_mysql`.
///
/// Manages a Linked Service (connection) between MySQL and Azure Data Factory.
final class AzurermDataFactoryLinkedServiceMysql extends Resource {
  AzurermDataFactoryLinkedServiceMysql(
    super.localName, {
    TfArg<Map<String, String>>? additionalProperties,
    TfArg<List<String>>? annotations,
    required TfArg<String> connectionString,
    required RefTo<AzurermDataFactory> dataFactoryId,
    TfArg<String>? description,
    DataFactoryLinkedServiceMysqlDriverVersion? driverVersion,
    TfArg<String>? integrationRuntimeName,
    required TfArg<String> name,
    TfArg<Map<String, String>>? parameters,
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
           'driver_version': ?driverVersion,
           'integration_runtime_name': ?integrationRuntimeName,
           'name': name,
           'parameters': ?parameters,
         },
       );

  static const String tfType = 'azurerm_data_factory_linked_service_mysql';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataFactoryLinkedServiceMysqlSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactoryLinkedServiceMysql>`.
  RefTo<AzurermDataFactoryLinkedServiceMysql> get ref => RefTo.of(this);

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

  /// Reference to `driver_version` attribute.
  TfRef<String> get driverVersion =>
      TfRef.attribute<String>(this, 'driver_version');

  /// Reference to `integration_runtime_name` attribute.
  TfRef<String> get integrationRuntimeName =>
      TfRef.attribute<String>(this, 'integration_runtime_name');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');
}
