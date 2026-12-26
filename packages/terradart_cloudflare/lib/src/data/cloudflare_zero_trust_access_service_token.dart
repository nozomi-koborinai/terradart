// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_service_token.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_service_token`.
const Set<String> _cloudflareZeroTrustAccessServiceTokenSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_service_token`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessServiceTokenScope {
  const DataZeroTrustAccessServiceTokenScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessServiceTokenScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessServiceTokenScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessServiceTokenScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessServiceTokenScopeZoneId;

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

/// The [DataZeroTrustAccessServiceTokenScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessServiceTokenScopeAccountId
    extends DataZeroTrustAccessServiceTokenScope {
  const DataZeroTrustAccessServiceTokenScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessServiceTokenScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessServiceTokenScopeZoneId
    extends DataZeroTrustAccessServiceTokenScope {
  const DataZeroTrustAccessServiceTokenScopeZoneId(this.zoneId);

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

/// Exactly one of `service_token_id`, `filter` on `data.cloudflare_zero_trust_access_service_token`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.serviceTokenId(...)`.
sealed class DataZeroTrustAccessServiceTokenLookup {
  const DataZeroTrustAccessServiceTokenLookup();

  /// Sets `service_token_id`.
  const factory DataZeroTrustAccessServiceTokenLookup.serviceTokenId(
    TfArg<String> serviceTokenId,
  ) = DataZeroTrustAccessServiceTokenLookupServiceTokenId;

  /// Sets `filter`.
  const factory DataZeroTrustAccessServiceTokenLookup.filter(
    DataZeroTrustAccessServiceTokenFilter filter,
  ) = DataZeroTrustAccessServiceTokenLookupFilter;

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

/// The [DataZeroTrustAccessServiceTokenLookup.serviceTokenId] choice: sets `service_token_id`.
final class DataZeroTrustAccessServiceTokenLookupServiceTokenId
    extends DataZeroTrustAccessServiceTokenLookup {
  const DataZeroTrustAccessServiceTokenLookupServiceTokenId(
    this.serviceTokenId,
  );

  final TfArg<String> serviceTokenId;

  @internal
  @override
  String get blockKey => 'service_token_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'service_token_id': serviceTokenId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'service_token_id': serviceTokenId,
  };
}

/// The [DataZeroTrustAccessServiceTokenLookup.filter] choice: sets `filter`.
final class DataZeroTrustAccessServiceTokenLookupFilter
    extends DataZeroTrustAccessServiceTokenLookup {
  const DataZeroTrustAccessServiceTokenLookupFilter(this.filter);

  final DataZeroTrustAccessServiceTokenFilter filter;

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
/// `cloudflare_zero_trust_access_service_token` (derived from provider schema).
@immutable
final class DataZeroTrustAccessServiceTokenFilter {
  const DataZeroTrustAccessServiceTokenFilter({this.name, this.search});

  final TfArg<String>? name;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_access_service_token`.
///
/// Accepted Permissions
///
/// - `Access: Service Tokens Read` - `Access: Service Tokens Write` -
/// `Individual Access Service Token Admin` - `Individual Access Service Token
/// Read` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessServiceToken extends Data {
  DataCloudflareZeroTrustAccessServiceToken(
    super.localName, {
    required DataZeroTrustAccessServiceTokenScope scope,
    required DataZeroTrustAccessServiceTokenLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_access_service_token';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessServiceTokenSensitive;

  /// A reference to the `cloudflare_zero_trust_access_service_token` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessServiceToken>`.
  RefTo<CloudflareZeroTrustAccessServiceToken> get ref =>
      refAs<CloudflareZeroTrustAccessServiceToken>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `client_id` attribute.
  TfRef<String> get clientId => TfRef.attribute<String>(this, 'client_id');

  /// Reference to `duration` attribute.
  TfRef<String> get duration => TfRef.attribute<String>(this, 'duration');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `leak_report_url` attribute.
  TfRef<String> get leakReportUrl =>
      TfRef.attribute<String>(this, 'leak_report_url');

  /// Reference to `leak_reported_at` attribute.
  TfRef<String> get leakReportedAt =>
      TfRef.attribute<String>(this, 'leak_reported_at');

  /// Reference to `leak_reporter` attribute.
  TfRef<String> get leakReporter =>
      TfRef.attribute<String>(this, 'leak_reporter');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `service_token_id` attribute.
  TfRef<String> get serviceTokenId =>
      TfRef.attribute<String>(this, 'service_token_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
