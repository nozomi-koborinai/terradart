// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared_virtual_network.dart'
    show CloudflareZeroTrustTunnelCloudflaredVirtualNetwork;

/// Sensitive field paths for `cloudflare_zero_trust_tunnel_cloudflared_routes`.
const Set<String> _cloudflareZeroTrustTunnelCloudflaredRoutesSensitive =
    <String>{};

/// Data Zero Trust Tunnel Cloudflared Routes Tun enum for `tun_types`.
extension type const DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustTunnelCloudflaredRoutesTunTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustTunnelCloudflaredRoutesTunTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustTunnelCloudflaredRoutesTunTypes.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustTunnelCloudflaredRoutesTunTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const cfdTunnel = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('cfd_tunnel'),
  );
  static const warpConnector = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('warp_connector'),
  );
  static const warp = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('warp'),
  );
  static const magic = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('magic'),
  );
  static const ipSec = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('ip_sec'),
  );
  static const gre = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('gre'),
  );
  static const cni = DataZeroTrustTunnelCloudflaredRoutesTunTypes._(
    TfArgLiteral('cni'),
  );

  static const List<DataZeroTrustTunnelCloudflaredRoutesTunTypes> values = [
    cfdTunnel,
    warpConnector,
    warp,
    magic,
    ipSec,
    gre,
    cni,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_tunnel_cloudflared_routes`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Networks Read` - `Cloudflare One Networks Write` -
/// `Cloudflare Tunnel Read` - `Cloudflare Tunnel Write`
final class DataCloudflareZeroTrustTunnelCloudflaredRoutes extends Data {
  DataCloudflareZeroTrustTunnelCloudflaredRoutes(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? comment,
    TfArg<String>? existedAt,
    TfArg<bool>? isDeleted,
    TfArg<num>? maxItems,
    TfArg<String>? networkSubset,
    TfArg<String>? networkSuperset,
    TfArg<String>? routeId,
    List<DataZeroTrustTunnelCloudflaredRoutesTunTypes>? tunTypes,
    TfArg<String>? tunnelId,
    RefTo<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork>? virtualNetworkId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'comment': ?comment,
           'existed_at': ?existedAt,
           'is_deleted': ?isDeleted,
           'max_items': ?maxItems,
           'network_subset': ?networkSubset,
           'network_superset': ?networkSuperset,
           'route_id': ?routeId,
           'tun_types': ?tunTypes?.encode(),
           'tunnel_id': ?tunnelId,
           'virtual_network_id': ?virtualNetworkId?.encodeAs('id'),
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_tunnel_cloudflared_routes';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustTunnelCloudflaredRoutesSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `existed_at` attribute.
  TfRef<String> get existedAt => TfRef.attribute<String>(this, 'existed_at');

  /// Reference to `is_deleted` attribute.
  TfRef<bool> get isDeleted => TfRef.attribute<bool>(this, 'is_deleted');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `network_subset` attribute.
  TfRef<String> get networkSubset =>
      TfRef.attribute<String>(this, 'network_subset');

  /// Reference to `network_superset` attribute.
  TfRef<String> get networkSuperset =>
      TfRef.attribute<String>(this, 'network_superset');

  /// Reference to `route_id` attribute.
  TfRef<String> get routeId => TfRef.attribute<String>(this, 'route_id');

  /// Reference to `tun_types` attribute.
  TfRef<List<String>> get tunTypes =>
      TfRef.attribute<List<String>>(this, 'tun_types');

  /// Reference to `tunnel_id` attribute.
  TfRef<String> get tunnelId => TfRef.attribute<String>(this, 'tunnel_id');

  /// Reference to `virtual_network_id` attribute.
  TfRef<String> get virtualNetworkId =>
      TfRef.attribute<String>(this, 'virtual_network_id');
}
