// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared_route.dart';
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared_virtual_network.dart'
    show CloudflareZeroTrustTunnelCloudflaredVirtualNetwork;

/// Sensitive field paths for `cloudflare_zero_trust_tunnel_cloudflared_route`.
const Set<String> _cloudflareZeroTrustTunnelCloudflaredRouteSensitive =
    <String>{};

/// Exactly one of `route_id`, `filter` on `data.cloudflare_zero_trust_tunnel_cloudflared_route`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.routeId(...)`.
sealed class DataZeroTrustTunnelCloudflaredRouteLookup {
  const DataZeroTrustTunnelCloudflaredRouteLookup();

  /// Sets `route_id`.
  const factory DataZeroTrustTunnelCloudflaredRouteLookup.routeId(
    TfArg<String> routeId,
  ) = DataZeroTrustTunnelCloudflaredRouteLookupRouteId;

  /// Sets `filter`.
  const factory DataZeroTrustTunnelCloudflaredRouteLookup.filter(
    DataZeroTrustTunnelCloudflaredRouteFilter filter,
  ) = DataZeroTrustTunnelCloudflaredRouteLookupFilter;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataZeroTrustTunnelCloudflaredRouteLookup.routeId] choice: sets `route_id`.
final class DataZeroTrustTunnelCloudflaredRouteLookupRouteId
    extends DataZeroTrustTunnelCloudflaredRouteLookup {
  const DataZeroTrustTunnelCloudflaredRouteLookupRouteId(this.routeId);

  final TfArg<String> routeId;

  @internal
  @override
  String get blockKey => 'route_id';

  @internal
  @override
  Map<String, Object?> encode() => {'route_id': routeId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'route_id': routeId};
}

/// The [DataZeroTrustTunnelCloudflaredRouteLookup.filter] choice: sets `filter`.
final class DataZeroTrustTunnelCloudflaredRouteLookupFilter
    extends DataZeroTrustTunnelCloudflaredRouteLookup {
  const DataZeroTrustTunnelCloudflaredRouteLookupFilter(this.filter);

  final DataZeroTrustTunnelCloudflaredRouteFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_zero_trust_tunnel_cloudflared_route` (derived from provider schema).
@immutable
final class DataZeroTrustTunnelCloudflaredRouteFilter {
  const DataZeroTrustTunnelCloudflaredRouteFilter({
    this.comment,
    this.existedAt,
    this.isDeleted,
    this.networkSubset,
    this.networkSuperset,
    this.tunTypes,
    this.tunnelId,
    this.virtualNetworkId,
  });

  final TfArg<String>? comment;

  final TfArg<String>? existedAt;

  final TfArg<bool>? isDeleted;

  final TfArg<String>? networkSubset;

  final TfArg<String>? networkSuperset;

  final List<DataZeroTrustTunnelCloudflaredRouteTunTypes>? tunTypes;

  final TfArg<String>? tunnelId;

  final RefTo<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork>?
  virtualNetworkId;

  @internal
  Map<String, Object?> encode() => {
    'comment': ?comment?.toTfJson(),
    'existed_at': ?existedAt?.toTfJson(),
    'is_deleted': ?isDeleted?.toTfJson(),
    'network_subset': ?networkSubset?.toTfJson(),
    'network_superset': ?networkSuperset?.toTfJson(),
    'tun_types': ?tunTypes?.toTfJson(),
    'tunnel_id': ?tunnelId?.toTfJson(),
    'virtual_network_id': ?virtualNetworkId?.encodeAs('id').toTfJson(),
  };
}

/// `tun_types` — derived from the provider schema description.
extension type const DataZeroTrustTunnelCloudflaredRouteTunTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustTunnelCloudflaredRouteTunTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustTunnelCloudflaredRouteTunTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustTunnelCloudflaredRouteTunTypes.arg(TfArg<String> arg)
    : this._(arg);
  DataZeroTrustTunnelCloudflaredRouteTunTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const cfdTunnel = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('cfd_tunnel'),
  );
  static const warpConnector = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('warp_connector'),
  );
  static const warp = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('warp'),
  );
  static const magic = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('magic'),
  );
  static const ipSec = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('ip_sec'),
  );
  static const gre = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('gre'),
  );
  static const cni = DataZeroTrustTunnelCloudflaredRouteTunTypes._(
    TfArgLiteral('cni'),
  );

  static const List<DataZeroTrustTunnelCloudflaredRouteTunTypes> values = [
    cfdTunnel,
    warpConnector,
    warp,
    magic,
    ipSec,
    gre,
    cni,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_tunnel_cloudflared_route`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Networks Read` - `Cloudflare One Networks Write` -
/// `Cloudflare Tunnel Read` - `Cloudflare Tunnel Write`
final class DataCloudflareZeroTrustTunnelCloudflaredRoute extends Data {
  DataCloudflareZeroTrustTunnelCloudflaredRoute(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustTunnelCloudflaredRouteLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_tunnel_cloudflared_route';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustTunnelCloudflaredRouteSensitive;

  /// A reference to the `cloudflare_zero_trust_tunnel_cloudflared_route` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustTunnelCloudflaredRoute>`.
  RefTo<CloudflareZeroTrustTunnelCloudflaredRoute> get ref =>
      refAs<CloudflareZeroTrustTunnelCloudflaredRoute>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `deleted_at` attribute.
  TfRef<String> get deletedAt => TfRef.attribute<String>(this, 'deleted_at');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `tunnel_id` attribute.
  TfRef<String> get tunnelId => TfRef.attribute<String>(this, 'tunnel_id');

  /// Reference to `virtual_network_id` attribute.
  TfRef<String> get virtualNetworkId =>
      TfRef.attribute<String>(this, 'virtual_network_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `route_id` attribute.
  TfRef<String> get routeId => TfRef.attribute<String>(this, 'route_id');
}
