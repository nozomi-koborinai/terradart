// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared.dart';

/// Sensitive field paths for `cloudflare_zero_trust_tunnel_cloudflared`.
const Set<String> _cloudflareZeroTrustTunnelCloudflaredSensitive = <String>{};

/// Exactly one of `tunnel_id`, `filter` on `data.cloudflare_zero_trust_tunnel_cloudflared`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.tunnelId(...)`.
sealed class DataZeroTrustTunnelCloudflaredLookup {
  const DataZeroTrustTunnelCloudflaredLookup();

  /// Sets `tunnel_id`.
  const factory DataZeroTrustTunnelCloudflaredLookup.tunnelId(
    TfArg<String> tunnelId,
  ) = DataZeroTrustTunnelCloudflaredLookupTunnelId;

  /// Sets `filter`.
  const factory DataZeroTrustTunnelCloudflaredLookup.filter(
    DataZeroTrustTunnelCloudflaredFilter filter,
  ) = DataZeroTrustTunnelCloudflaredLookupFilter;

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

/// The [DataZeroTrustTunnelCloudflaredLookup.tunnelId] choice: sets `tunnel_id`.
final class DataZeroTrustTunnelCloudflaredLookupTunnelId
    extends DataZeroTrustTunnelCloudflaredLookup {
  const DataZeroTrustTunnelCloudflaredLookupTunnelId(this.tunnelId);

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

/// The [DataZeroTrustTunnelCloudflaredLookup.filter] choice: sets `filter`.
final class DataZeroTrustTunnelCloudflaredLookupFilter
    extends DataZeroTrustTunnelCloudflaredLookup {
  const DataZeroTrustTunnelCloudflaredLookupFilter(this.filter);

  final DataZeroTrustTunnelCloudflaredFilter filter;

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
/// `cloudflare_zero_trust_tunnel_cloudflared` (derived from provider schema).
@immutable
final class DataZeroTrustTunnelCloudflaredFilter {
  const DataZeroTrustTunnelCloudflaredFilter({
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

  final DataZeroTrustTunnelCloudflaredFilterStatus? status;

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
extension type const DataZeroTrustTunnelCloudflaredFilterStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustTunnelCloudflaredFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustTunnelCloudflaredFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustTunnelCloudflaredFilterStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const inactive = DataZeroTrustTunnelCloudflaredFilterStatus._(
    TfArgLiteral('inactive'),
  );
  static const degraded = DataZeroTrustTunnelCloudflaredFilterStatus._(
    TfArgLiteral('degraded'),
  );
  static const healthy = DataZeroTrustTunnelCloudflaredFilterStatus._(
    TfArgLiteral('healthy'),
  );
  static const down = DataZeroTrustTunnelCloudflaredFilterStatus._(
    TfArgLiteral('down'),
  );

  static const List<DataZeroTrustTunnelCloudflaredFilterStatus> values = [
    inactive,
    degraded,
    healthy,
    down,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_tunnel_cloudflared`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Connector: cloudflared Read` - `Cloudflare One Connector:
/// cloudflared Write` - `Cloudflare One Connectors Read` - `Cloudflare One
/// Connectors Write` - `Cloudflare Tunnel Read` - `Cloudflare Tunnel Write` -
/// `Connectivity Directory Admin` - `Connectivity Directory Bind` -
/// `Connectivity Directory Read`
final class DataCloudflareZeroTrustTunnelCloudflared extends Data {
  DataCloudflareZeroTrustTunnelCloudflared(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustTunnelCloudflaredLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_tunnel_cloudflared';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustTunnelCloudflaredSensitive;

  /// A reference to the `cloudflare_zero_trust_tunnel_cloudflared` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustTunnelCloudflared>`.
  RefTo<CloudflareZeroTrustTunnelCloudflared> get ref =>
      refAs<CloudflareZeroTrustTunnelCloudflared>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_tag` attribute.
  TfRef<String> get accountTag => TfRef.attribute<String>(this, 'account_tag');

  /// Reference to `config_src` attribute.
  TfRef<String> get configSrc => TfRef.attribute<String>(this, 'config_src');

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

  /// Reference to `remote_config` attribute.
  TfRef<bool> get remoteConfig => TfRef.attribute<bool>(this, 'remote_config');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tun_type` attribute.
  TfRef<String> get tunType => TfRef.attribute<String>(this, 'tun_type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `tunnel_id` attribute.
  TfRef<String> get tunnelId => TfRef.attribute<String>(this, 'tunnel_id');
}
