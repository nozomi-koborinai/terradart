// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_warp_connector.dart';

/// Sensitive field paths for `cloudflare_zero_trust_tunnel_warp_connector`.
const Set<String> _cloudflareZeroTrustTunnelWarpConnectorSensitive = <String>{};

/// Exactly one of `tunnel_id`, `filter` on `data.cloudflare_zero_trust_tunnel_warp_connector`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.tunnelId(...)`.
sealed class DataZeroTrustTunnelWarpConnectorLookup {
  const DataZeroTrustTunnelWarpConnectorLookup();

  /// Sets `tunnel_id`.
  const factory DataZeroTrustTunnelWarpConnectorLookup.tunnelId(
    TfArg<String> tunnelId,
  ) = DataZeroTrustTunnelWarpConnectorLookupTunnelId;

  /// Sets `filter`.
  const factory DataZeroTrustTunnelWarpConnectorLookup.filter(
    DataZeroTrustTunnelWarpConnectorFilter filter,
  ) = DataZeroTrustTunnelWarpConnectorLookupFilter;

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

/// The [DataZeroTrustTunnelWarpConnectorLookup.tunnelId] choice: sets `tunnel_id`.
final class DataZeroTrustTunnelWarpConnectorLookupTunnelId
    extends DataZeroTrustTunnelWarpConnectorLookup {
  const DataZeroTrustTunnelWarpConnectorLookupTunnelId(this.tunnelId);

  final TfArg<String> tunnelId;

  @internal
  @override
  String get blockKey => 'tunnel_id';

  @internal
  @override
  Map<String, Object?> encode() => {'tunnel_id': tunnelId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'tunnel_id': tunnelId};
}

/// The [DataZeroTrustTunnelWarpConnectorLookup.filter] choice: sets `filter`.
final class DataZeroTrustTunnelWarpConnectorLookupFilter
    extends DataZeroTrustTunnelWarpConnectorLookup {
  const DataZeroTrustTunnelWarpConnectorLookupFilter(this.filter);

  final DataZeroTrustTunnelWarpConnectorFilter filter;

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
/// `cloudflare_zero_trust_tunnel_warp_connector` (derived from provider schema).
@immutable
final class DataZeroTrustTunnelWarpConnectorFilter {
  const DataZeroTrustTunnelWarpConnectorFilter({
    this.excludePrefix,
    this.existedAt,
    this.includePrefix,
    this.isDeleted,
    this.name,
    this.status,
    this.uuid,
    this.wasActiveAt,
    this.wasInactiveAt,
  });

  final TfArg<String>? excludePrefix;

  final TfArg<String>? existedAt;

  final TfArg<String>? includePrefix;

  final TfArg<bool>? isDeleted;

  final TfArg<String>? name;

  final DataZeroTrustTunnelWarpConnectorFilterStatus? status;

  final TfArg<String>? uuid;

  final TfArg<String>? wasActiveAt;

  final TfArg<String>? wasInactiveAt;

  @internal
  Map<String, Object?> encode() => {
    'exclude_prefix': ?excludePrefix?.toTfJson(),
    'existed_at': ?existedAt?.toTfJson(),
    'include_prefix': ?includePrefix?.toTfJson(),
    'is_deleted': ?isDeleted?.toTfJson(),
    'name': ?name?.toTfJson(),
    'status': ?status?.toTfJson(),
    'uuid': ?uuid?.toTfJson(),
    'was_active_at': ?wasActiveAt?.toTfJson(),
    'was_inactive_at': ?wasInactiveAt?.toTfJson(),
  };
}

/// `status` — derived from the provider schema description.
extension type const DataZeroTrustTunnelWarpConnectorFilterStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustTunnelWarpConnectorFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustTunnelWarpConnectorFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustTunnelWarpConnectorFilterStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const inactive = DataZeroTrustTunnelWarpConnectorFilterStatus._(
    TfArgLiteral('inactive'),
  );
  static const degraded = DataZeroTrustTunnelWarpConnectorFilterStatus._(
    TfArgLiteral('degraded'),
  );
  static const healthy = DataZeroTrustTunnelWarpConnectorFilterStatus._(
    TfArgLiteral('healthy'),
  );
  static const down = DataZeroTrustTunnelWarpConnectorFilterStatus._(
    TfArgLiteral('down'),
  );

  static const List<DataZeroTrustTunnelWarpConnectorFilterStatus> values = [
    inactive,
    degraded,
    healthy,
    down,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_tunnel_warp_connector`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Connector: WARP Read` - `Cloudflare One Connector: WARP
/// Write` - `Cloudflare One Connectors Read` - `Cloudflare One Connectors
/// Write`
final class DataCloudflareZeroTrustTunnelWarpConnector extends Data {
  DataCloudflareZeroTrustTunnelWarpConnector(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustTunnelWarpConnectorLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_tunnel_warp_connector';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustTunnelWarpConnectorSensitive;

  /// A reference to the `cloudflare_zero_trust_tunnel_warp_connector` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustTunnelWarpConnector>`.
  RefTo<CloudflareZeroTrustTunnelWarpConnector> get ref =>
      refAs<CloudflareZeroTrustTunnelWarpConnector>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_tag` attribute.
  TfRef<String> get accountTag => TfRef.attribute<String>(this, 'account_tag');

  /// Reference to `conns_active_at` attribute.
  TfRef<String> get connsActiveAt =>
      TfRef.attribute<String>(this, 'conns_active_at');

  /// Reference to `conns_inactive_at` attribute.
  TfRef<String> get connsInactiveAt =>
      TfRef.attribute<String>(this, 'conns_inactive_at');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `deleted_at` attribute.
  TfRef<String> get deletedAt => TfRef.attribute<String>(this, 'deleted_at');

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tun_type` attribute.
  TfRef<String> get tunType => TfRef.attribute<String>(this, 'tun_type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `tunnel_id` attribute.
  TfRef<String> get tunnelId => TfRef.attribute<String>(this, 'tunnel_id');
}
