// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../data_factory/azurerm_data_factory.dart' show AzurermDataFactory;

/// Sensitive field paths for `azurerm_data_factory_linked_custom_service`.
const Set<String> _azurermDataFactoryLinkedCustomServiceSensitive = <String>{};

/// Typed helper for the `integration_runtime` block of
/// `azurerm_data_factory_linked_custom_service` (derived from provider schema).
@immutable
final class DataFactoryLinkedCustomServiceIntegrationRuntime {
  const DataFactoryLinkedCustomServiceIntegrationRuntime({
    required this.name,
    this.parameters,
  });

  final TfArg<String> name;

  final TfArg<Map<String, String>>? parameters;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'parameters': ?parameters?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_data_factory_linked_custom_service`.
///
/// Manages a Linked Service (connection) between a resource and Azure Data
/// Factory. This is a generic resource that supports all different Linked
/// Service Types.
final class AzurermDataFactoryLinkedCustomService extends Resource {
  AzurermDataFactoryLinkedCustomService(
    super.localName, {
    TfArg<Map<String, String>>? additionalProperties,
    TfArg<List<String>>? annotations,
    required RefTo<AzurermDataFactory> dataFactoryId,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<Map<String, String>>? parameters,
    required TfArg<String> type,
    required TfArg<String> typePropertiesJson,
    DataFactoryLinkedCustomServiceIntegrationRuntime? integrationRuntime,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'additional_properties': ?additionalProperties,
           'annotations': ?annotations,
           'data_factory_id': dataFactoryId.encodeAs('id'),
           'description': ?description,
           'name': name,
           'parameters': ?parameters,
           'type': type,
           'type_properties_json': typePropertiesJson,
           if (integrationRuntime != null)
             'integration_runtime': TfArg.literal(integrationRuntime.encode()),
         },
       );

  static const String tfType = 'azurerm_data_factory_linked_custom_service';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataFactoryLinkedCustomServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactoryLinkedCustomService>`.
  RefTo<AzurermDataFactoryLinkedCustomService> get ref => RefTo.of(this);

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

  /// Reference to `data_factory_id` attribute.
  TfRef<String> get dataFactoryId =>
      TfRef.attribute<String>(this, 'data_factory_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `type_properties_json` attribute.
  TfRef<String> get typePropertiesJson =>
      TfRef.attribute<String>(this, 'type_properties_json');
}
