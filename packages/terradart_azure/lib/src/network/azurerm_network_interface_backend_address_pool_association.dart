// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lb/azurerm_lb_backend_address_pool.dart'
    show AzurermLbBackendAddressPool;
import '../network/azurerm_network_interface.dart' show AzurermNetworkInterface;

/// Sensitive field paths for `azurerm_network_interface_backend_address_pool_association`.
const Set<String>
_azurermNetworkInterfaceBackendAddressPoolAssociationSensitive = <String>{};

/// Factory wrapper for `azurerm_network_interface_backend_address_pool_association`.
///
/// Manages the association between a Network Interface and a Load Balancer's
/// Backend Address Pool.
final class AzurermNetworkInterfaceBackendAddressPoolAssociation
    extends Resource {
  AzurermNetworkInterfaceBackendAddressPoolAssociation(
    super.localName, {
    required RefTo<AzurermLbBackendAddressPool> backendAddressPoolId,
    required TfArg<String> ipConfigurationName,
    required RefTo<AzurermNetworkInterface> networkInterfaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backend_address_pool_id': backendAddressPoolId.encodeAs('id'),
           'ip_configuration_name': ipConfigurationName,
           'network_interface_id': networkInterfaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_network_interface_backend_address_pool_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermNetworkInterfaceBackendAddressPoolAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetworkInterfaceBackendAddressPoolAssociation>`.
  RefTo<AzurermNetworkInterfaceBackendAddressPoolAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `backend_address_pool_id` attribute.
  TfRef<String> get backendAddressPoolId =>
      TfRef.attribute<String>(this, 'backend_address_pool_id');

  /// Reference to `ip_configuration_name` attribute.
  TfRef<String> get ipConfigurationName =>
      TfRef.attribute<String>(this, 'ip_configuration_name');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');
}
