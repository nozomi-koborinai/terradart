// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_application.dart'
    show CloudflareZeroTrustAccessApplication;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_short_lived_certificate`.
const Set<String> _cloudflareZeroTrustAccessShortLivedCertificateSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `cloudflare_zero_trust_access_short_lived_certificate`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class ZeroTrustAccessShortLivedCertificateScope {
  const ZeroTrustAccessShortLivedCertificateScope();

  /// Sets `account_id`.
  const factory ZeroTrustAccessShortLivedCertificateScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = ZeroTrustAccessShortLivedCertificateScopeAccountId;

  /// Sets `zone_id`.
  const factory ZeroTrustAccessShortLivedCertificateScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = ZeroTrustAccessShortLivedCertificateScopeZoneId;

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

/// The [ZeroTrustAccessShortLivedCertificateScope.accountId] choice: sets `account_id`.
final class ZeroTrustAccessShortLivedCertificateScopeAccountId
    extends ZeroTrustAccessShortLivedCertificateScope {
  const ZeroTrustAccessShortLivedCertificateScopeAccountId(this.accountId);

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

/// The [ZeroTrustAccessShortLivedCertificateScope.zoneId] choice: sets `zone_id`.
final class ZeroTrustAccessShortLivedCertificateScopeZoneId
    extends ZeroTrustAccessShortLivedCertificateScope {
  const ZeroTrustAccessShortLivedCertificateScopeZoneId(this.zoneId);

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
final class CloudflareZeroTrustAccessShortLivedCertificate extends Resource {
  CloudflareZeroTrustAccessShortLivedCertificate(
    super.localName, {
    required ZeroTrustAccessShortLivedCertificateScope scope,
    required RefTo<CloudflareZeroTrustAccessApplication> appId,
    super.lifecycle,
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

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustAccessShortLivedCertificate>`.
  RefTo<CloudflareZeroTrustAccessShortLivedCertificate> get ref =>
      RefTo.of(this);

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
