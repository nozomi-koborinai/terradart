// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_group.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_group`.
const Set<String> _cloudflareZeroTrustAccessGroupSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessGroupScope {
  const DataZeroTrustAccessGroupScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessGroupScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessGroupScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessGroupScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessGroupScopeZoneId;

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

/// The [DataZeroTrustAccessGroupScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessGroupScopeAccountId
    extends DataZeroTrustAccessGroupScope {
  const DataZeroTrustAccessGroupScopeAccountId(this.accountId);

  final RefTo<CloudflareAccount> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'account_id': accountId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'account_id': accountId.encodeAs('id'),
  };
}

/// The [DataZeroTrustAccessGroupScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessGroupScopeZoneId
    extends DataZeroTrustAccessGroupScope {
  const DataZeroTrustAccessGroupScopeZoneId(this.zoneId);

  final RefTo<CloudflareZone> zoneId;

  @internal
  @override
  String get blockKey => 'zone_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'zone_id': zoneId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'zone_id': zoneId.encodeAs('id')};
}

/// Exactly one of `group_id`, `filter` on `data.cloudflare_zero_trust_access_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.groupId(...)`.
sealed class DataZeroTrustAccessGroupLookup {
  const DataZeroTrustAccessGroupLookup();

  /// Sets `group_id`.
  const factory DataZeroTrustAccessGroupLookup.groupId(TfArg<String> groupId) =
      DataZeroTrustAccessGroupLookupGroupId;

  /// Sets `filter`.
  const factory DataZeroTrustAccessGroupLookup.filter(
    DataZeroTrustAccessGroupFilter filter,
  ) = DataZeroTrustAccessGroupLookupFilter;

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

/// The [DataZeroTrustAccessGroupLookup.groupId] choice: sets `group_id`.
final class DataZeroTrustAccessGroupLookupGroupId
    extends DataZeroTrustAccessGroupLookup {
  const DataZeroTrustAccessGroupLookupGroupId(this.groupId);

  final TfArg<String> groupId;

  @internal
  @override
  String get blockKey => 'group_id';

  @internal
  @override
  Map<String, Object?> encode() => {'group_id': groupId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'group_id': groupId};
}

/// The [DataZeroTrustAccessGroupLookup.filter] choice: sets `filter`.
final class DataZeroTrustAccessGroupLookupFilter
    extends DataZeroTrustAccessGroupLookup {
  const DataZeroTrustAccessGroupLookupFilter(this.filter);

  final DataZeroTrustAccessGroupFilter filter;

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
/// `cloudflare_zero_trust_access_group` (derived from provider schema).
@immutable
final class DataZeroTrustAccessGroupFilter {
  const DataZeroTrustAccessGroupFilter({this.name, this.search});

  final TfArg<String>? name;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_access_group`.
///
/// Accepted Permissions
///
/// - `Access: Groups Read` - `Access: Groups Write` - `Access: Organizations,
/// Identity Providers, and Groups Read` - `Access: Organizations, Identity
/// Providers, and Groups Write` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessGroup extends Data {
  DataCloudflareZeroTrustAccessGroup(
    super.localName, {
    required DataZeroTrustAccessGroupScope scope,
    required DataZeroTrustAccessGroupLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_access_group';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustAccessGroupSensitive;

  /// A reference to the `cloudflare_zero_trust_access_group` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessGroup>`.
  RefTo<CloudflareZeroTrustAccessGroup> get ref =>
      refAs<CloudflareZeroTrustAccessGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `group_id` attribute.
  TfRef<String> get groupId => TfRef.attribute<String>(this, 'group_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
