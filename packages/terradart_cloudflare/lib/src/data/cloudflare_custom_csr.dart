// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ssl/cloudflare_custom_csr.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_csr`.
const Set<String> _cloudflareCustomCsrSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_custom_csr`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataCustomCsrScope {
  const DataCustomCsrScope();

  /// Sets `account_id`.
  const factory DataCustomCsrScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataCustomCsrScopeAccountId;

  /// Sets `zone_id`.
  const factory DataCustomCsrScope.zoneId(RefTo<CloudflareZone> zoneId) =
      DataCustomCsrScopeZoneId;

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

/// The [DataCustomCsrScope.accountId] choice: sets `account_id`.
final class DataCustomCsrScopeAccountId extends DataCustomCsrScope {
  const DataCustomCsrScopeAccountId(this.accountId);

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

/// The [DataCustomCsrScope.zoneId] choice: sets `zone_id`.
final class DataCustomCsrScopeZoneId extends DataCustomCsrScope {
  const DataCustomCsrScopeZoneId(this.zoneId);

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

/// Exactly one of `custom_csr_id`, `filter` on `data.cloudflare_custom_csr`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.customCsrId(...)`.
sealed class DataCustomCsrLookup {
  const DataCustomCsrLookup();

  /// Sets `custom_csr_id`.
  const factory DataCustomCsrLookup.customCsrId(TfArg<String> customCsrId) =
      DataCustomCsrLookupCustomCsrId;

  /// Sets `filter`.
  const factory DataCustomCsrLookup.filter([DataCustomCsrFilter filter]) =
      DataCustomCsrLookupFilter;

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

/// The [DataCustomCsrLookup.customCsrId] choice: sets `custom_csr_id`.
final class DataCustomCsrLookupCustomCsrId extends DataCustomCsrLookup {
  const DataCustomCsrLookupCustomCsrId(this.customCsrId);

  final TfArg<String> customCsrId;

  @internal
  @override
  String get blockKey => 'custom_csr_id';

  @internal
  @override
  Map<String, Object?> encode() => {'custom_csr_id': customCsrId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'custom_csr_id': customCsrId};
}

/// The [DataCustomCsrLookup.filter] choice: sets `filter`.
final class DataCustomCsrLookupFilter extends DataCustomCsrLookup {
  const DataCustomCsrLookupFilter([this.filter = const DataCustomCsrFilter()]);

  final DataCustomCsrFilter filter;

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
/// `cloudflare_custom_csr` (derived from provider schema).
@immutable
final class DataCustomCsrFilter {
  const DataCustomCsrFilter();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `cloudflare_custom_csr`.
///
/// Accepted Permissions
///
/// - `Account: SSL and Certificates Read` - `Account: SSL and Certificates
/// Write`
final class DataCloudflareCustomCsr extends Data {
  DataCloudflareCustomCsr(
    super.localName, {
    required DataCustomCsrScope scope,
    required DataCustomCsrLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_custom_csr';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomCsrSensitive;

  /// A reference to the `cloudflare_custom_csr` this data source reads, for
  /// arguments typed `RefTo<CloudflareCustomCsr>`.
  RefTo<CloudflareCustomCsr> get ref => refAs<CloudflareCustomCsr>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_tag` attribute.
  TfRef<String> get accountTag => TfRef.attribute<String>(this, 'account_tag');

  /// Reference to `common_name` attribute.
  TfRef<String> get commonName => TfRef.attribute<String>(this, 'common_name');

  /// Reference to `country` attribute.
  TfRef<String> get country => TfRef.attribute<String>(this, 'country');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `csr` attribute.
  TfRef<String> get csr => TfRef.attribute<String>(this, 'csr');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `key_type` attribute.
  TfRef<String> get keyType => TfRef.attribute<String>(this, 'key_type');

  /// Reference to `locality` attribute.
  TfRef<String> get locality => TfRef.attribute<String>(this, 'locality');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `organizational_unit` attribute.
  TfRef<String> get organizationalUnit =>
      TfRef.attribute<String>(this, 'organizational_unit');

  /// Reference to `sans` attribute.
  TfRef<List<String>> get sans => TfRef.attribute<List<String>>(this, 'sans');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `custom_csr_id` attribute.
  TfRef<String> get customCsrId =>
      TfRef.attribute<String>(this, 'custom_csr_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
