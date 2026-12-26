// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_service_tokens`.
const Set<String> _cloudflareZeroTrustAccessServiceTokensSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_service_tokens`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessServiceTokensScope {
  const DataZeroTrustAccessServiceTokensScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessServiceTokensScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessServiceTokensScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessServiceTokensScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessServiceTokensScopeZoneId;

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

/// The [DataZeroTrustAccessServiceTokensScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessServiceTokensScopeAccountId
    extends DataZeroTrustAccessServiceTokensScope {
  const DataZeroTrustAccessServiceTokensScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessServiceTokensScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessServiceTokensScopeZoneId
    extends DataZeroTrustAccessServiceTokensScope {
  const DataZeroTrustAccessServiceTokensScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_service_tokens`.
///
/// Accepted Permissions
///
/// - `Access: Service Tokens Read` - `Access: Service Tokens Write` -
/// `Individual Access Service Token Admin` - `Individual Access Service Token
/// Read` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessServiceTokens extends Data {
  DataCloudflareZeroTrustAccessServiceTokens(
    super.localName, {
    required DataZeroTrustAccessServiceTokensScope scope,
    TfArg<num>? maxItems,
    TfArg<String>? name,
    TfArg<String>? search,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'max_items': ?maxItems,
           'name': ?name,
           'search': ?search,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_access_service_tokens';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessServiceTokensSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `search` attribute.
  TfRef<String> get search => TfRef.attribute<String>(this, 'search');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
