// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management_api.dart'
    show AzurermApiManagementApi;
import '../api_management/azurerm_api_management_gateway.dart'
    show AzurermApiManagementGateway;

/// Sensitive field paths for `azurerm_api_management_gateway_api`.
const Set<String> _azurermApiManagementGatewayApiSensitive = <String>{};

/// Factory wrapper for `azurerm_api_management_gateway_api`.
///
/// Manages an API Management Gateway API.
final class AzurermApiManagementGatewayApi extends Resource {
  AzurermApiManagementGatewayApi(
    super.localName, {
    required RefTo<AzurermApiManagementApi> apiId,
    required RefTo<AzurermApiManagementGateway> gatewayId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'gateway_id': gatewayId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_api_management_gateway_api';

  @override
  Set<String> get sensitiveFields => _azurermApiManagementGatewayApiSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementGatewayApi>`.
  RefTo<AzurermApiManagementGatewayApi> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `gateway_id` attribute.
  TfRef<String> get gatewayId => TfRef.attribute<String>(this, 'gateway_id');
}
