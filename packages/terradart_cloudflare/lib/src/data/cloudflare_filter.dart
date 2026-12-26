// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../rules/cloudflare_filter.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_filter`.
const Set<String> _cloudflareFilterSensitive = <String>{};

/// Exactly one of `filter_id`, `filter` on `data.cloudflare_filter`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.filterId(...)`.
sealed class DataFilterLookup {
  const DataFilterLookup();

  /// Sets `filter_id`.
  const factory DataFilterLookup.filterId(TfArg<String> filterId) =
      DataFilterLookupFilterId;

  /// Sets `filter`.
  const factory DataFilterLookup.filter(DataFilter filter) =
      DataFilterLookupFilter;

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

/// The [DataFilterLookup.filterId] choice: sets `filter_id`.
final class DataFilterLookupFilterId extends DataFilterLookup {
  const DataFilterLookupFilterId(this.filterId);

  final TfArg<String> filterId;

  @internal
  @override
  String get blockKey => 'filter_id';

  @internal
  @override
  Map<String, Object?> encode() => {'filter_id': filterId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'filter_id': filterId};
}

/// The [DataFilterLookup.filter] choice: sets `filter`.
final class DataFilterLookupFilter extends DataFilterLookup {
  const DataFilterLookupFilter(this.filter);

  final DataFilter filter;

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
/// `cloudflare_filter` (derived from provider schema).
@immutable
final class DataFilter {
  const DataFilter({
    this.description,
    this.expression,
    this.id,
    this.paused,
    this.ref,
  });

  final TfArg<String>? description;

  final TfArg<String>? expression;

  final TfArg<String>? id;

  final TfArg<bool>? paused;

  final TfArg<String>? ref;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'expression': ?expression?.toTfJson(),
    'id': ?id?.toTfJson(),
    'paused': ?paused?.toTfJson(),
    'ref': ?ref?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_filter`.
///
/// Accepted Permissions
///
/// - `Firewall Services Read` - `Firewall Services Write`
final class DataCloudflareFilter extends Data {
  DataCloudflareFilter(
    super.localName, {
    required DataFilterLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_filter';

  @override
  Set<String> get sensitiveFields => _cloudflareFilterSensitive;

  /// A reference to the `cloudflare_filter` this data source reads, for
  /// arguments typed `RefTo<CloudflareFilter>`.
  RefTo<CloudflareFilter> get ref => refAs<CloudflareFilter>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `expression` attribute.
  TfRef<String> get expression => TfRef.attribute<String>(this, 'expression');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `ref` attribute.
  TfRef<String> get refAttr => TfRef.attribute<String>(this, 'ref');

  /// Reference to `filter_id` attribute.
  TfRef<String> get filterId => TfRef.attribute<String>(this, 'filter_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
