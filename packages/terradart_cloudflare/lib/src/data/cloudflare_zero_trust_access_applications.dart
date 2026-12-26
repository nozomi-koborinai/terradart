// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_applications`.
const Set<String> _cloudflareZeroTrustAccessApplicationsSensitive = <String>{
  'result.saas_app.client_secret',
  'result.scim_config.authentication.client_secret',
  'result.scim_config.authentication.token',
};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_applications`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessApplicationsScope {
  const DataZeroTrustAccessApplicationsScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessApplicationsScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessApplicationsScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessApplicationsScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessApplicationsScopeZoneId;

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

/// The [DataZeroTrustAccessApplicationsScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessApplicationsScopeAccountId
    extends DataZeroTrustAccessApplicationsScope {
  const DataZeroTrustAccessApplicationsScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessApplicationsScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessApplicationsScopeZoneId
    extends DataZeroTrustAccessApplicationsScope {
  const DataZeroTrustAccessApplicationsScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_applications`.
final class DataCloudflareZeroTrustAccessApplications extends Data {
  DataCloudflareZeroTrustAccessApplications(
    super.localName, {
    required DataZeroTrustAccessApplicationsScope scope,
    TfArg<String>? aud,
    TfArg<String>? domain,
    TfArg<bool>? exact,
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
           'aud': ?aud,
           'domain': ?domain,
           'exact': ?exact,
           'max_items': ?maxItems,
           'name': ?name,
           'search': ?search,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_access_applications';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessApplicationsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `aud` attribute.
  TfRef<String> get aud => TfRef.attribute<String>(this, 'aud');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `exact` attribute.
  TfRef<bool> get exact => TfRef.attribute<bool>(this, 'exact');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `search` attribute.
  TfRef<String> get search => TfRef.attribute<String>(this, 'search');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
