// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_identity_providers`.
const Set<String> _cloudflareZeroTrustAccessIdentityProvidersSensitive =
    <String>{'result.config.client_secret', 'result.scim_config.secret'};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_identity_providers`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessIdentityProvidersScope {
  const DataZeroTrustAccessIdentityProvidersScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessIdentityProvidersScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessIdentityProvidersScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessIdentityProvidersScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessIdentityProvidersScopeZoneId;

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

/// The [DataZeroTrustAccessIdentityProvidersScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessIdentityProvidersScopeAccountId
    extends DataZeroTrustAccessIdentityProvidersScope {
  const DataZeroTrustAccessIdentityProvidersScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessIdentityProvidersScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessIdentityProvidersScopeZoneId
    extends DataZeroTrustAccessIdentityProvidersScope {
  const DataZeroTrustAccessIdentityProvidersScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_identity_providers`.
///
/// Accepted Permissions
///
/// - `Access: Identity Providers Read` - `Access: Identity Providers Write` -
/// `Access: Organizations, Identity Providers, and Groups Read` - `Access:
/// Organizations, Identity Providers, and Groups Write` - `Individual Access
/// Identity Provider Admin` - `Individual Access Identity Provider Read` -
/// `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessIdentityProviders extends Data {
  DataCloudflareZeroTrustAccessIdentityProviders(
    super.localName, {
    required DataZeroTrustAccessIdentityProvidersScope scope,
    TfArg<num>? maxItems,
    TfArg<String>? scimEnabled,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'max_items': ?maxItems,
           'scim_enabled': ?scimEnabled,
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_access_identity_providers';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessIdentityProvidersSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `scim_enabled` attribute.
  TfRef<String> get scimEnabled =>
      TfRef.attribute<String>(this, 'scim_enabled');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
