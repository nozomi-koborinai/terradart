// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared_virtual_network.dart';

/// Sensitive field paths for `cloudflare_zero_trust_tunnel_cloudflared_virtual_network`.
const Set<String> _cloudflareZeroTrustTunnelCloudflaredVirtualNetworkSensitive =
    <String>{};

/// Exactly one of `virtual_network_id`, `filter` on `data.cloudflare_zero_trust_tunnel_cloudflared_virtual_network`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.virtualNetworkId(...)`.
sealed class DataZeroTrustTunnelCloudflaredVirtualNetworkLookup {
  const DataZeroTrustTunnelCloudflaredVirtualNetworkLookup();

  /// Sets `virtual_network_id`.
  const factory DataZeroTrustTunnelCloudflaredVirtualNetworkLookup.virtualNetworkId(
    TfArg<String> virtualNetworkId,
  ) = DataZeroTrustTunnelCloudflaredVirtualNetworkLookupVirtualNetworkId;

  /// Sets `filter`.
  const factory DataZeroTrustTunnelCloudflaredVirtualNetworkLookup.filter(
    DataZeroTrustTunnelCloudflaredVirtualNetworkFilter filter,
  ) = DataZeroTrustTunnelCloudflaredVirtualNetworkLookupFilter;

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

/// The [DataZeroTrustTunnelCloudflaredVirtualNetworkLookup.virtualNetworkId] choice: sets `virtual_network_id`.
final class DataZeroTrustTunnelCloudflaredVirtualNetworkLookupVirtualNetworkId
    extends DataZeroTrustTunnelCloudflaredVirtualNetworkLookup {
  const DataZeroTrustTunnelCloudflaredVirtualNetworkLookupVirtualNetworkId(
    this.virtualNetworkId,
  );

  final TfArg<String> virtualNetworkId;

  @internal
  @override
  String get blockKey => 'virtual_network_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'virtual_network_id': virtualNetworkId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'virtual_network_id': virtualNetworkId,
  };
}

/// The [DataZeroTrustTunnelCloudflaredVirtualNetworkLookup.filter] choice: sets `filter`.
final class DataZeroTrustTunnelCloudflaredVirtualNetworkLookupFilter
    extends DataZeroTrustTunnelCloudflaredVirtualNetworkLookup {
  const DataZeroTrustTunnelCloudflaredVirtualNetworkLookupFilter(this.filter);

  final DataZeroTrustTunnelCloudflaredVirtualNetworkFilter filter;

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
/// `cloudflare_zero_trust_tunnel_cloudflared_virtual_network` (derived from provider schema).
@immutable
final class DataZeroTrustTunnelCloudflaredVirtualNetworkFilter {
  const DataZeroTrustTunnelCloudflaredVirtualNetworkFilter({
    this.id,
    this.isDefault,
    this.isDefaultNetwork,
    this.isDeleted,
    this.name,
  });

  final TfArg<String>? id;

  final TfArg<bool>? isDefault;

  final TfArg<bool>? isDefaultNetwork;

  final TfArg<bool>? isDeleted;

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {
    'id': ?id?.toTfJson(),
    'is_default': ?isDefault?.toTfJson(),
    'is_default_network': ?isDefaultNetwork?.toTfJson(),
    'is_deleted': ?isDeleted?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_tunnel_cloudflared_virtual_network`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Networks Read` - `Cloudflare One Networks Write` -
/// `Cloudflare Tunnel Read` - `Cloudflare Tunnel Write`
final class DataCloudflareZeroTrustTunnelCloudflaredVirtualNetwork
    extends Data {
  DataCloudflareZeroTrustTunnelCloudflaredVirtualNetwork(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustTunnelCloudflaredVirtualNetworkLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType =
      'cloudflare_zero_trust_tunnel_cloudflared_virtual_network';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustTunnelCloudflaredVirtualNetworkSensitive;

  /// A reference to the `cloudflare_zero_trust_tunnel_cloudflared_virtual_network` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork>`.
  RefTo<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork> get ref =>
      refAs<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `deleted_at` attribute.
  TfRef<String> get deletedAt => TfRef.attribute<String>(this, 'deleted_at');

  /// Reference to `is_default_network` attribute.
  TfRef<bool> get isDefaultNetwork =>
      TfRef.attribute<bool>(this, 'is_default_network');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `virtual_network_id` attribute.
  TfRef<String> get virtualNetworkId =>
      TfRef.attribute<String>(this, 'virtual_network_id');
}
