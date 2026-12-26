// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_network_peering.dart'
    show GoogleComputeNetworkPeering;

/// Sensitive field paths for `google_compute_network_peering_routes_config`.
const Set<String> _googleComputeNetworkPeeringRoutesConfigSensitive =
    <String>{};

/// Factory wrapper for `google_compute_network_peering_routes_config`.
final class GoogleComputeNetworkPeeringRoutesConfig extends Resource {
  GoogleComputeNetworkPeeringRoutesConfig(
    super.localName, {
    required RefTo<GoogleComputeNetwork> network,
    required RefTo<GoogleComputeNetworkPeering> peering,
    required TfArg<bool> importCustomRoutes,
    required TfArg<bool> exportCustomRoutes,
    TfArg<bool>? importSubnetRoutesWithPublicIp,
    TfArg<bool>? exportSubnetRoutesWithPublicIp,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'network': network.encodeAs('name'),
           'peering': peering.encodeAs('name'),
           'import_custom_routes': importCustomRoutes,
           'export_custom_routes': exportCustomRoutes,
           'import_subnet_routes_with_public_ip':
               ?importSubnetRoutesWithPublicIp,
           'export_subnet_routes_with_public_ip':
               ?exportSubnetRoutesWithPublicIp,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_network_peering_routes_config';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeNetworkPeeringRoutesConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeNetworkPeeringRoutesConfig>`.
  RefTo<GoogleComputeNetworkPeeringRoutesConfig> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `export_custom_routes` attribute.
  TfRef<bool> get exportCustomRoutes =>
      TfRef.attribute<bool>(this, 'export_custom_routes');

  /// Reference to `export_subnet_routes_with_public_ip` attribute.
  TfRef<bool> get exportSubnetRoutesWithPublicIp =>
      TfRef.attribute<bool>(this, 'export_subnet_routes_with_public_ip');

  /// Reference to `import_custom_routes` attribute.
  TfRef<bool> get importCustomRoutes =>
      TfRef.attribute<bool>(this, 'import_custom_routes');

  /// Reference to `import_subnet_routes_with_public_ip` attribute.
  TfRef<bool> get importSubnetRoutesWithPublicIp =>
      TfRef.attribute<bool>(this, 'import_subnet_routes_with_public_ip');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `peering` attribute.
  TfRef<String> get peering => TfRef.attribute<String>(this, 'peering');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
