// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../express/azurerm_express_route_port.dart'
    show AzurermExpressRoutePort;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_express_route_port_authorization`.
const Set<String> _azurermExpressRoutePortAuthorizationSensitive = <String>{
  'authorization_key',
};

/// Factory wrapper for `azurerm_express_route_port_authorization`.
///
/// Manages an ExpressRoute Port Authorization.
final class AzurermExpressRoutePortAuthorization extends Resource {
  AzurermExpressRoutePortAuthorization(
    super.localName, {
    required RefTo<AzurermExpressRoutePort> expressRoutePortName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'express_route_port_name': expressRoutePortName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_express_route_port_authorization';

  @override
  Set<String> get sensitiveFields =>
      _azurermExpressRoutePortAuthorizationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermExpressRoutePortAuthorization>`.
  RefTo<AzurermExpressRoutePortAuthorization> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authorization_key` attribute.
  TfRef<String> get authorizationKey =>
      TfRef.attribute<String>(this, 'authorization_key');

  /// Reference to `authorization_use_status` attribute.
  TfRef<String> get authorizationUseStatus =>
      TfRef.attribute<String>(this, 'authorization_use_status');

  /// Reference to `express_route_port_name` attribute.
  TfRef<String> get expressRoutePortName =>
      TfRef.attribute<String>(this, 'express_route_port_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
