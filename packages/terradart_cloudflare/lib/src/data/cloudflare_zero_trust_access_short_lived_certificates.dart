// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_short_lived_certificates`.
const Set<String> _cloudflareZeroTrustAccessShortLivedCertificatesSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_short_lived_certificates`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessShortLivedCertificatesScope {
  const DataZeroTrustAccessShortLivedCertificatesScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessShortLivedCertificatesScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessShortLivedCertificatesScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessShortLivedCertificatesScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessShortLivedCertificatesScopeZoneId;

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

/// The [DataZeroTrustAccessShortLivedCertificatesScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessShortLivedCertificatesScopeAccountId
    extends DataZeroTrustAccessShortLivedCertificatesScope {
  const DataZeroTrustAccessShortLivedCertificatesScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessShortLivedCertificatesScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessShortLivedCertificatesScopeZoneId
    extends DataZeroTrustAccessShortLivedCertificatesScope {
  const DataZeroTrustAccessShortLivedCertificatesScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_short_lived_certificates`.
///
/// Accepted Permissions
///
/// - `Access: Apps Read` - `Access: Apps Write` - `Access: Apps and Policies
/// Read` - `Access: Apps and Policies Write` - `Individual Access App Admin` -
/// `Individual Access App Read` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessShortLivedCertificates extends Data {
  DataCloudflareZeroTrustAccessShortLivedCertificates(
    super.localName, {
    required DataZeroTrustAccessShortLivedCertificatesScope scope,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'max_items': ?maxItems},
       );

  static const String tfType =
      'cloudflare_zero_trust_access_short_lived_certificates';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessShortLivedCertificatesSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
