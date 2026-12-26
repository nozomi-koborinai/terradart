// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_application.dart'
    show CloudflareZeroTrustAccessApplication;
import '../zero_trust/cloudflare_zero_trust_access_short_lived_certificate.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_short_lived_certificate`.
const Set<String> _cloudflareZeroTrustAccessShortLivedCertificateSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_short_lived_certificate`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessShortLivedCertificateScope {
  const DataZeroTrustAccessShortLivedCertificateScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessShortLivedCertificateScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessShortLivedCertificateScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessShortLivedCertificateScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessShortLivedCertificateScopeZoneId;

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

/// The [DataZeroTrustAccessShortLivedCertificateScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessShortLivedCertificateScopeAccountId
    extends DataZeroTrustAccessShortLivedCertificateScope {
  const DataZeroTrustAccessShortLivedCertificateScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessShortLivedCertificateScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessShortLivedCertificateScopeZoneId
    extends DataZeroTrustAccessShortLivedCertificateScope {
  const DataZeroTrustAccessShortLivedCertificateScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_short_lived_certificate`.
///
/// Accepted Permissions
///
/// - `Access: Apps Read` - `Access: Apps Write` - `Access: Apps and Policies
/// Read` - `Access: Apps and Policies Write` - `Individual Access App Admin` -
/// `Individual Access App Read` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessShortLivedCertificate extends Data {
  DataCloudflareZeroTrustAccessShortLivedCertificate(
    super.localName, {
    required DataZeroTrustAccessShortLivedCertificateScope scope,
    required RefTo<CloudflareZeroTrustAccessApplication> appId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'app_id': appId.encodeAs('id')},
       );

  static const String tfType =
      'cloudflare_zero_trust_access_short_lived_certificate';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessShortLivedCertificateSensitive;

  /// A reference to the `cloudflare_zero_trust_access_short_lived_certificate` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessShortLivedCertificate>`.
  RefTo<CloudflareZeroTrustAccessShortLivedCertificate> get ref =>
      refAs<CloudflareZeroTrustAccessShortLivedCertificate>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `aud` attribute.
  TfRef<String> get aud => TfRef.attribute<String>(this, 'aud');

  /// Reference to `public_key` attribute.
  TfRef<String> get publicKey => TfRef.attribute<String>(this, 'public_key');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
