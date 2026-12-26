// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../web_analytics/cloudflare_web_analytics_site.dart';

/// Sensitive field paths for `cloudflare_web_analytics_site`.
const Set<String> _cloudflareWebAnalyticsSiteSensitive = <String>{};

/// Exactly one of `site_id`, `filter` on `data.cloudflare_web_analytics_site`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.siteId(...)`.
sealed class DataWebAnalyticsSiteLookup {
  const DataWebAnalyticsSiteLookup();

  /// Sets `site_id`.
  const factory DataWebAnalyticsSiteLookup.siteId(TfArg<String> siteId) =
      DataWebAnalyticsSiteLookupSiteId;

  /// Sets `filter`.
  const factory DataWebAnalyticsSiteLookup.filter(
    DataWebAnalyticsSiteFilter filter,
  ) = DataWebAnalyticsSiteLookupFilter;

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

/// The [DataWebAnalyticsSiteLookup.siteId] choice: sets `site_id`.
final class DataWebAnalyticsSiteLookupSiteId
    extends DataWebAnalyticsSiteLookup {
  const DataWebAnalyticsSiteLookupSiteId(this.siteId);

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

/// The [DataWebAnalyticsSiteLookup.filter] choice: sets `filter`.
final class DataWebAnalyticsSiteLookupFilter
    extends DataWebAnalyticsSiteLookup {
  const DataWebAnalyticsSiteLookupFilter(this.filter);

  final DataWebAnalyticsSiteFilter filter;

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
/// `cloudflare_web_analytics_site` (derived from provider schema).
@immutable
final class DataWebAnalyticsSiteFilter {
  const DataWebAnalyticsSiteFilter({this.orderBy});

  final DataWebAnalyticsSiteOrderBy? orderBy;

  @internal
  Map<String, Object?> encode() => {'order_by': ?orderBy?.toTfJson()};
}

/// `order_by` — derived from the provider schema description.
extension type const DataWebAnalyticsSiteOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataWebAnalyticsSiteOrderBy.variable(String name)
    : this._(TfArg.variable(name));
  DataWebAnalyticsSiteOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataWebAnalyticsSiteOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const host = DataWebAnalyticsSiteOrderBy._(TfArgLiteral('host'));
  static const created = DataWebAnalyticsSiteOrderBy._(TfArgLiteral('created'));

  static const List<DataWebAnalyticsSiteOrderBy> values = [host, created];
}

/// Factory wrapper for `cloudflare_web_analytics_site`.
///
/// Accepted Permissions
///
/// - `Account Settings Read`
final class DataCloudflareWebAnalyticsSite extends Data {
  DataCloudflareWebAnalyticsSite(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataWebAnalyticsSiteLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_web_analytics_site';

  @override
  Set<String> get sensitiveFields => _cloudflareWebAnalyticsSiteSensitive;

  /// A reference to the `cloudflare_web_analytics_site` this data source reads, for
  /// arguments typed `RefTo<CloudflareWebAnalyticsSite>`.
  RefTo<CloudflareWebAnalyticsSite> get ref =>
      refAs<CloudflareWebAnalyticsSite>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `auto_install` attribute.
  TfRef<bool> get autoInstall => TfRef.attribute<bool>(this, 'auto_install');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `site_tag` attribute.
  TfRef<String> get siteTag => TfRef.attribute<String>(this, 'site_tag');

  /// Reference to `site_token` attribute.
  TfRef<String> get siteToken => TfRef.attribute<String>(this, 'site_token');

  /// Reference to `snippet` attribute.
  TfRef<String> get snippet => TfRef.attribute<String>(this, 'snippet');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');
}
