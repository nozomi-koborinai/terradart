// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_site.dart';

/// Sensitive field paths for `cloudflare_magic_transit_site`.
const Set<String> _cloudflareMagicTransitSiteSensitive = <String>{};

/// Exactly one of `site_id`, `filter` on `data.cloudflare_magic_transit_site`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.siteId(...)`.
sealed class DataMagicTransitSiteLookup {
  const DataMagicTransitSiteLookup();

  /// Sets `site_id`.
  const factory DataMagicTransitSiteLookup.siteId(TfArg<String> siteId) =
      DataMagicTransitSiteLookupSiteId;

  /// Sets `filter`.
  const factory DataMagicTransitSiteLookup.filter(
    DataMagicTransitSiteFilter filter,
  ) = DataMagicTransitSiteLookupFilter;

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

/// The [DataMagicTransitSiteLookup.siteId] choice: sets `site_id`.
final class DataMagicTransitSiteLookupSiteId
    extends DataMagicTransitSiteLookup {
  const DataMagicTransitSiteLookupSiteId(this.siteId);

  final TfArg<String> siteId;

  @internal
  @override
  String get blockKey => 'site_id';

  @internal
  @override
  Map<String, Object?> encode() => {'site_id': siteId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'site_id': siteId};
}

/// The [DataMagicTransitSiteLookup.filter] choice: sets `filter`.
final class DataMagicTransitSiteLookupFilter
    extends DataMagicTransitSiteLookup {
  const DataMagicTransitSiteLookupFilter(this.filter);

  final DataMagicTransitSiteFilter filter;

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
/// `cloudflare_magic_transit_site` (derived from provider schema).
@immutable
final class DataMagicTransitSiteFilter {
  const DataMagicTransitSiteFilter({this.connectorid});

  final TfArg<String>? connectorid;

  @internal
  Map<String, Object?> encode() => {'connectorid': ?connectorid?.toTfJson()};
}

/// Factory wrapper for `cloudflare_magic_transit_site`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class DataCloudflareMagicTransitSite extends Data {
  DataCloudflareMagicTransitSite(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataMagicTransitSiteLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_magic_transit_site';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitSiteSensitive;

  /// A reference to the `cloudflare_magic_transit_site` this data source reads, for
  /// arguments typed `RefTo<CloudflareMagicTransitSite>`.
  RefTo<CloudflareMagicTransitSite> get ref =>
      refAs<CloudflareMagicTransitSite>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connector_id` attribute.
  TfRef<String> get connectorId =>
      TfRef.attribute<String>(this, 'connector_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `ha_mode` attribute.
  TfRef<bool> get haMode => TfRef.attribute<bool>(this, 'ha_mode');

  /// Reference to `secondary_connector_id` attribute.
  TfRef<String> get secondaryConnectorId =>
      TfRef.attribute<String>(this, 'secondary_connector_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');
}
