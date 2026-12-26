// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dns_location.dart';

/// Sensitive field paths for `cloudflare_zero_trust_dns_location`.
const Set<String> _cloudflareZeroTrustDnsLocationSensitive = <String>{};

/// Exactly one of `location_id`, `filter` on `data.cloudflare_zero_trust_dns_location`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.locationId(...)`.
sealed class DataZeroTrustDnsLocationLookup {
  const DataZeroTrustDnsLocationLookup();

  /// Sets `location_id`.
  const factory DataZeroTrustDnsLocationLookup.locationId(
    TfArg<String> locationId,
  ) = DataZeroTrustDnsLocationLookupLocationId;

  /// Sets `filter`.
  const factory DataZeroTrustDnsLocationLookup.filter(
    DataZeroTrustDnsLocationFilter filter,
  ) = DataZeroTrustDnsLocationLookupFilter;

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

/// The [DataZeroTrustDnsLocationLookup.locationId] choice: sets `location_id`.
final class DataZeroTrustDnsLocationLookupLocationId
    extends DataZeroTrustDnsLocationLookup {
  const DataZeroTrustDnsLocationLookupLocationId(this.locationId);

  final TfArg<String> locationId;

  @internal
  @override
  String get blockKey => 'location_id';

  @internal
  @override
  Map<String, Object?> encode() => {'location_id': locationId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'location_id': locationId};
}

/// The [DataZeroTrustDnsLocationLookup.filter] choice: sets `filter`.
final class DataZeroTrustDnsLocationLookupFilter
    extends DataZeroTrustDnsLocationLookup {
  const DataZeroTrustDnsLocationLookupFilter(this.filter);

  final DataZeroTrustDnsLocationFilter filter;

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
/// `cloudflare_zero_trust_dns_location` (derived from provider schema).
@immutable
final class DataZeroTrustDnsLocationFilter {
  const DataZeroTrustDnsLocationFilter({
    this.direction,
    this.filter,
    this.orderBy,
    this.search,
  });

  final DataZeroTrustDnsLocationDirection? direction;

  final TfArg<List<String>>? filter;

  final DataZeroTrustDnsLocationOrderBy? orderBy;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'filter': ?filter?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustDnsLocationDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustDnsLocationDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustDnsLocationDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustDnsLocationDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataZeroTrustDnsLocationDirection._(TfArgLiteral('asc'));
  static const desc = DataZeroTrustDnsLocationDirection._(TfArgLiteral('desc'));

  static const List<DataZeroTrustDnsLocationDirection> values = [asc, desc];
}

/// `order_by` — derived from the provider schema description.
extension type const DataZeroTrustDnsLocationOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustDnsLocationOrderBy.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustDnsLocationOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustDnsLocationOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const name = DataZeroTrustDnsLocationOrderBy._(TfArgLiteral('name'));
  static const createdAt = DataZeroTrustDnsLocationOrderBy._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustDnsLocationOrderBy._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustDnsLocationOrderBy> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_dns_location`.
///
/// Accepted Permissions
///
/// - `Cloudflare Zero Trust Secure DNS Locations Write` - `Zero Trust Read` -
/// `Zero Trust Write`
final class DataCloudflareZeroTrustDnsLocation extends Data {
  DataCloudflareZeroTrustDnsLocation(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustDnsLocationLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_dns_location';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustDnsLocationSensitive;

  /// A reference to the `cloudflare_zero_trust_dns_location` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDnsLocation>`.
  RefTo<CloudflareZeroTrustDnsLocation> get ref =>
      refAs<CloudflareZeroTrustDnsLocation>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `client_default` attribute.
  TfRef<bool> get clientDefault =>
      TfRef.attribute<bool>(this, 'client_default');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `dns64_enabled` attribute.
  TfRef<bool> get dns64Enabled => TfRef.attribute<bool>(this, 'dns64_enabled');

  /// Reference to `dns_destination_ips_id` attribute.
  TfRef<String> get dnsDestinationIpsId =>
      TfRef.attribute<String>(this, 'dns_destination_ips_id');

  /// Reference to `dns_destination_ipv6_block_id` attribute.
  TfRef<String> get dnsDestinationIpv6BlockId =>
      TfRef.attribute<String>(this, 'dns_destination_ipv6_block_id');

  /// Reference to `doh_subdomain` attribute.
  TfRef<String> get dohSubdomain =>
      TfRef.attribute<String>(this, 'doh_subdomain');

  /// Reference to `ecs_support` attribute.
  TfRef<bool> get ecsSupport => TfRef.attribute<bool>(this, 'ecs_support');

  /// Reference to `ip` attribute.
  TfRef<String> get ip => TfRef.attribute<String>(this, 'ip');

  /// Reference to `ipv4_destination` attribute.
  TfRef<String> get ipv4Destination =>
      TfRef.attribute<String>(this, 'ipv4_destination');

  /// Reference to `ipv4_destination_backup` attribute.
  TfRef<String> get ipv4DestinationBackup =>
      TfRef.attribute<String>(this, 'ipv4_destination_backup');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `location_id` attribute.
  TfRef<String> get locationId => TfRef.attribute<String>(this, 'location_id');
}
