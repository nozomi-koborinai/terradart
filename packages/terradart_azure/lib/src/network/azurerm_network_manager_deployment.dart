// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_network_manager.dart' show AzurermNetworkManager;

/// Sensitive field paths for `azurerm_network_manager_deployment`.
const Set<String> _azurermNetworkManagerDeploymentSensitive = <String>{};

/// Network Manager Deployment Scope enum for `scope_access`.
extension type const NetworkManagerDeploymentScopeAccess._(TfArg<String> _)
    implements TfArg<String> {
  NetworkManagerDeploymentScopeAccess.variable(String name)
    : this._(TfArg.variable(name));
  NetworkManagerDeploymentScopeAccess.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkManagerDeploymentScopeAccess.arg(TfArg<String> arg)
    : this._(arg);

  static const connectivity = NetworkManagerDeploymentScopeAccess._(
    TfArgLiteral('Connectivity'),
  );
  static const securityadmin = NetworkManagerDeploymentScopeAccess._(
    TfArgLiteral('SecurityAdmin'),
  );
  static const routing = NetworkManagerDeploymentScopeAccess._(
    TfArgLiteral('Routing'),
  );

  static const List<NetworkManagerDeploymentScopeAccess> values = [
    connectivity,
    securityadmin,
    routing,
  ];
}

/// Factory wrapper for `azurerm_network_manager_deployment`.
final class AzurermNetworkManagerDeployment extends Resource {
  AzurermNetworkManagerDeployment(
    super.localName, {
    required TfArg<List<String>> configurationIds,
    required TfArg<String> location,
    required RefTo<AzurermNetworkManager> networkManagerId,
    required NetworkManagerDeploymentScopeAccess scopeAccess,
    TfArg<Map<String, String>>? triggers,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'configuration_ids': configurationIds,
           'location': location,
           'network_manager_id': networkManagerId.encodeAs('id'),
           'scope_access': scopeAccess,
           'triggers': ?triggers,
         },
       );

  static const String tfType = 'azurerm_network_manager_deployment';

  @override
  Set<String> get sensitiveFields => _azurermNetworkManagerDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetworkManagerDeployment>`.
  RefTo<AzurermNetworkManagerDeployment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `configuration_ids` attribute.
  TfRef<List<String>> get configurationIds =>
      TfRef.attribute<List<String>>(this, 'configuration_ids');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `network_manager_id` attribute.
  TfRef<String> get networkManagerId =>
      TfRef.attribute<String>(this, 'network_manager_id');

  /// Reference to `scope_access` attribute.
  TfRef<String> get scopeAccess =>
      TfRef.attribute<String>(this, 'scope_access');

  /// Reference to `triggers` attribute.
  TfRef<Map<String, String>> get triggers =>
      TfRef.attribute<Map<String, String>>(this, 'triggers');
}
