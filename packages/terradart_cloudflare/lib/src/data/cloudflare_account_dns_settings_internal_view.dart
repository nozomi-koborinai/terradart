// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../account/cloudflare_account_dns_settings_internal_view.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_account_dns_settings_internal_view`.
const Set<String> _cloudflareAccountDnsSettingsInternalViewSensitive =
    <String>{};

/// Exactly one of `view_id`, `filter` on `data.cloudflare_account_dns_settings_internal_view`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.viewId(...)`.
sealed class DataAccountDnsSettingsInternalViewLookup {
  const DataAccountDnsSettingsInternalViewLookup();

  /// Sets `view_id`.
  const factory DataAccountDnsSettingsInternalViewLookup.viewId(
    TfArg<String> viewId,
  ) = DataAccountDnsSettingsInternalViewLookupViewId;

  /// Sets `filter`.
  const factory DataAccountDnsSettingsInternalViewLookup.filter(
    DataAccountDnsSettingsInternalViewFilter filter,
  ) = DataAccountDnsSettingsInternalViewLookupFilter;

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

/// The [DataAccountDnsSettingsInternalViewLookup.viewId] choice: sets `view_id`.
final class DataAccountDnsSettingsInternalViewLookupViewId
    extends DataAccountDnsSettingsInternalViewLookup {
  const DataAccountDnsSettingsInternalViewLookupViewId(this.viewId);

  final TfArg<String> viewId;

  @internal
  @override
  String get blockKey => 'view_id';

  @internal
  @override
  Map<String, Object?> encode() => {'view_id': viewId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'view_id': viewId};
}

/// The [DataAccountDnsSettingsInternalViewLookup.filter] choice: sets `filter`.
final class DataAccountDnsSettingsInternalViewLookupFilter
    extends DataAccountDnsSettingsInternalViewLookup {
  const DataAccountDnsSettingsInternalViewLookupFilter(this.filter);

  final DataAccountDnsSettingsInternalViewFilter filter;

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
/// `cloudflare_account_dns_settings_internal_view` (derived from provider schema).
@immutable
final class DataAccountDnsSettingsInternalViewFilter {
  const DataAccountDnsSettingsInternalViewFilter({
    this.direction,
    this.match,
    this.order,
    this.zoneId,
    this.zoneName,
    this.name,
  });

  final DataAccountDnsSettingsInternalViewDirection? direction;

  final DataAccountDnsSettingsInternalViewMatch? match;

  final DataAccountDnsSettingsInternalViewOrder? order;

  final RefTo<CloudflareZone>? zoneId;

  final RefTo<CloudflareZone>? zoneName;

  final DataAccountDnsSettingsInternalViewFilterName? name;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'match': ?match?.toTfJson(),
    'order': ?order?.toTfJson(),
    'zone_id': ?zoneId?.encodeAs('id').toTfJson(),
    'zone_name': ?zoneName?.encodeAs('name').toTfJson(),
    'name': ?name?.encode(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataAccountDnsSettingsInternalViewDirection._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataAccountDnsSettingsInternalViewDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountDnsSettingsInternalViewDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountDnsSettingsInternalViewDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataAccountDnsSettingsInternalViewDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataAccountDnsSettingsInternalViewDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataAccountDnsSettingsInternalViewDirection> values = [
    asc,
    desc,
  ];
}

/// `match` — derived from the provider schema description.
extension type const DataAccountDnsSettingsInternalViewMatch._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountDnsSettingsInternalViewMatch.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountDnsSettingsInternalViewMatch.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountDnsSettingsInternalViewMatch.arg(TfArg<String> arg)
    : this._(arg);

  static const any = DataAccountDnsSettingsInternalViewMatch._(
    TfArgLiteral('any'),
  );
  static const all = DataAccountDnsSettingsInternalViewMatch._(
    TfArgLiteral('all'),
  );

  static const List<DataAccountDnsSettingsInternalViewMatch> values = [
    any,
    all,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataAccountDnsSettingsInternalViewOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountDnsSettingsInternalViewOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountDnsSettingsInternalViewOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountDnsSettingsInternalViewOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const name = DataAccountDnsSettingsInternalViewOrder._(
    TfArgLiteral('name'),
  );
  static const createdOn = DataAccountDnsSettingsInternalViewOrder._(
    TfArgLiteral('created_on'),
  );
  static const modifiedOn = DataAccountDnsSettingsInternalViewOrder._(
    TfArgLiteral('modified_on'),
  );

  static const List<DataAccountDnsSettingsInternalViewOrder> values = [
    name,
    createdOn,
    modifiedOn,
  ];
}

/// Typed helper for the `filter.name` block of
/// `cloudflare_account_dns_settings_internal_view` (derived from provider schema).
@immutable
final class DataAccountDnsSettingsInternalViewFilterName {
  const DataAccountDnsSettingsInternalViewFilterName({
    this.contains,
    this.endswith,
    this.exact,
    this.startswith,
  });

  final TfArg<String>? contains;

  final TfArg<String>? endswith;

  final TfArg<String>? exact;

  final TfArg<String>? startswith;

  @internal
  Map<String, Object?> encode() => {
    'contains': ?contains?.toTfJson(),
    'endswith': ?endswith?.toTfJson(),
    'exact': ?exact?.toTfJson(),
    'startswith': ?startswith?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_account_dns_settings_internal_view`.
///
/// Accepted Permissions
///
/// - `DNS View Read` - `DNS View Write`
final class DataCloudflareAccountDnsSettingsInternalView extends Data {
  DataCloudflareAccountDnsSettingsInternalView(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataAccountDnsSettingsInternalViewLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_account_dns_settings_internal_view';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareAccountDnsSettingsInternalViewSensitive;

  /// A reference to the `cloudflare_account_dns_settings_internal_view` this data source reads, for
  /// arguments typed `RefTo<CloudflareAccountDnsSettingsInternalView>`.
  RefTo<CloudflareAccountDnsSettingsInternalView> get ref =>
      refAs<CloudflareAccountDnsSettingsInternalView>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_time` attribute.
  TfRef<String> get createdTime =>
      TfRef.attribute<String>(this, 'created_time');

  /// Reference to `modified_time` attribute.
  TfRef<String> get modifiedTime =>
      TfRef.attribute<String>(this, 'modified_time');

  /// Reference to `zones` attribute.
  TfRef<List<String>> get zones => TfRef.attribute<List<String>>(this, 'zones');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `view_id` attribute.
  TfRef<String> get viewId => TfRef.attribute<String>(this, 'view_id');
}
