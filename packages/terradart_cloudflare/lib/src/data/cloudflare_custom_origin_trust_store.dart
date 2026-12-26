// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssl/cloudflare_custom_origin_trust_store.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_origin_trust_store`.
const Set<String> _cloudflareCustomOriginTrustStoreSensitive = <String>{};

/// Exactly one of `custom_origin_trust_store_id`, `filter` on `data.cloudflare_custom_origin_trust_store`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.customOriginTrustStoreId(...)`.
sealed class DataCustomOriginTrustStoreLookup {
  const DataCustomOriginTrustStoreLookup();

  /// Sets `custom_origin_trust_store_id`.
  const factory DataCustomOriginTrustStoreLookup.customOriginTrustStoreId(
    TfArg<String> customOriginTrustStoreId,
  ) = DataCustomOriginTrustStoreLookupCustomOriginTrustStoreId;

  /// Sets `filter`.
  const factory DataCustomOriginTrustStoreLookup.filter(
    DataCustomOriginTrustStoreFilter filter,
  ) = DataCustomOriginTrustStoreLookupFilter;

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

/// The [DataCustomOriginTrustStoreLookup.customOriginTrustStoreId] choice: sets `custom_origin_trust_store_id`.
final class DataCustomOriginTrustStoreLookupCustomOriginTrustStoreId
    extends DataCustomOriginTrustStoreLookup {
  const DataCustomOriginTrustStoreLookupCustomOriginTrustStoreId(
    this.customOriginTrustStoreId,
  );

  final TfArg<String> customOriginTrustStoreId;

  @internal
  @override
  String get blockKey => 'custom_origin_trust_store_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'custom_origin_trust_store_id': customOriginTrustStoreId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'custom_origin_trust_store_id': customOriginTrustStoreId,
  };
}

/// The [DataCustomOriginTrustStoreLookup.filter] choice: sets `filter`.
final class DataCustomOriginTrustStoreLookupFilter
    extends DataCustomOriginTrustStoreLookup {
  const DataCustomOriginTrustStoreLookupFilter(this.filter);

  final DataCustomOriginTrustStoreFilter filter;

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
/// `cloudflare_custom_origin_trust_store` (derived from provider schema).
@immutable
final class DataCustomOriginTrustStoreFilter {
  const DataCustomOriginTrustStoreFilter({this.limit, this.offset});

  final TfArg<num>? limit;

  final TfArg<num>? offset;

  @internal
  Map<String, Object?> encode() => {
    'limit': ?limit?.toTfJson(),
    'offset': ?offset?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_custom_origin_trust_store`.
///
/// Accepted Permissions
///
/// - `SSL and Certificates Read` - `SSL and Certificates Write`
final class DataCloudflareCustomOriginTrustStore extends Data {
  DataCloudflareCustomOriginTrustStore(
    super.localName, {
    required DataCustomOriginTrustStoreLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_custom_origin_trust_store';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomOriginTrustStoreSensitive;

  /// A reference to the `cloudflare_custom_origin_trust_store` this data source reads, for
  /// arguments typed `RefTo<CloudflareCustomOriginTrustStore>`.
  RefTo<CloudflareCustomOriginTrustStore> get ref =>
      refAs<CloudflareCustomOriginTrustStore>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `issuer` attribute.
  TfRef<String> get issuer => TfRef.attribute<String>(this, 'issuer');

  /// Reference to `signature` attribute.
  TfRef<String> get signature => TfRef.attribute<String>(this, 'signature');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `uploaded_on` attribute.
  TfRef<String> get uploadedOn => TfRef.attribute<String>(this, 'uploaded_on');

  /// Reference to `custom_origin_trust_store_id` attribute.
  TfRef<String> get customOriginTrustStoreId =>
      TfRef.attribute<String>(this, 'custom_origin_trust_store_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
