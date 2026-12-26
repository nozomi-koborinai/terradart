// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;
import '../zone/cloudflare_zone_lockdown.dart';

/// Sensitive field paths for `cloudflare_zone_lockdown`.
const Set<String> _cloudflareZoneLockdownSensitive = <String>{};

/// Exactly one of `lock_downs_id`, `filter` on `data.cloudflare_zone_lockdown`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.lockDownsId(...)`.
sealed class DataZoneLockdownLookup {
  const DataZoneLockdownLookup();

  /// Sets `lock_downs_id`.
  const factory DataZoneLockdownLookup.lockDownsId(TfArg<String> lockDownsId) =
      DataZoneLockdownLookupLockDownsId;

  /// Sets `filter`.
  const factory DataZoneLockdownLookup.filter(DataZoneLockdownFilter filter) =
      DataZoneLockdownLookupFilter;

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

/// The [DataZoneLockdownLookup.lockDownsId] choice: sets `lock_downs_id`.
final class DataZoneLockdownLookupLockDownsId extends DataZoneLockdownLookup {
  const DataZoneLockdownLookupLockDownsId(this.lockDownsId);

  final TfArg<String> lockDownsId;

  @internal
  @override
  String get blockKey => 'lock_downs_id';

  @internal
  @override
  Map<String, Object?> encode() => {'lock_downs_id': lockDownsId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'lock_downs_id': lockDownsId};
}

/// The [DataZoneLockdownLookup.filter] choice: sets `filter`.
final class DataZoneLockdownLookupFilter extends DataZoneLockdownLookup {
  const DataZoneLockdownLookupFilter(this.filter);

  final DataZoneLockdownFilter filter;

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
/// `cloudflare_zone_lockdown` (derived from provider schema).
@immutable
final class DataZoneLockdownFilter {
  const DataZoneLockdownFilter({
    this.createdOn,
    this.description,
    this.descriptionSearch,
    this.ip,
    this.ipRangeSearch,
    this.ipSearch,
    this.modifiedOn,
    this.priority,
    this.uriSearch,
  });

  final TfArg<String>? createdOn;

  final TfArg<String>? description;

  final TfArg<String>? descriptionSearch;

  final TfArg<String>? ip;

  final TfArg<String>? ipRangeSearch;

  final TfArg<String>? ipSearch;

  final TfArg<String>? modifiedOn;

  final TfArg<num>? priority;

  final TfArg<String>? uriSearch;

  @internal
  Map<String, Object?> encode() => {
    'created_on': ?createdOn?.toTfJson(),
    'description': ?description?.toTfJson(),
    'description_search': ?descriptionSearch?.toTfJson(),
    'ip': ?ip?.toTfJson(),
    'ip_range_search': ?ipRangeSearch?.toTfJson(),
    'ip_search': ?ipSearch?.toTfJson(),
    'modified_on': ?modifiedOn?.toTfJson(),
    'priority': ?priority?.toTfJson(),
    'uri_search': ?uriSearch?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zone_lockdown`.
///
/// Accepted Permissions
///
/// - `Firewall Services Read` - `Firewall Services Write`
final class DataCloudflareZoneLockdown extends Data {
  DataCloudflareZoneLockdown(
    super.localName, {
    required DataZoneLockdownLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_zone_lockdown';

  @override
  Set<String> get sensitiveFields => _cloudflareZoneLockdownSensitive;

  /// A reference to the `cloudflare_zone_lockdown` this data source reads, for
  /// arguments typed `RefTo<CloudflareZoneLockdown>`.
  RefTo<CloudflareZoneLockdown> get ref => refAs<CloudflareZoneLockdown>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `urls` attribute.
  TfRef<List<String>> get urls => TfRef.attribute<List<String>>(this, 'urls');

  /// Reference to `lock_downs_id` attribute.
  TfRef<String> get lockDownsId =>
      TfRef.attribute<String>(this, 'lock_downs_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
