// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_private_endpoint_connection`.
const Set<String> _azurermPrivateEndpointConnectionSensitive = <String>{};

/// Factory wrapper for `azurerm_private_endpoint_connection`.
///
/// Use this data source to access the connection status information about an
/// existing Private Endpoint Connection.
final class DataAzurermPrivateEndpointConnection extends Data {
  static const String tfType = 'azurerm_private_endpoint_connection';

  DataAzurermPrivateEndpointConnection(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  @override
  Set<String> get sensitiveFields => _azurermPrivateEndpointConnectionSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `network_interface` attribute.
  TfRef<List<Map<String, Object?>>> get networkInterface =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'network_interface');

  /// Reference to `private_service_connection` attribute.
  TfRef<List<Map<String, Object?>>> get privateServiceConnection =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'private_service_connection',
      );

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
