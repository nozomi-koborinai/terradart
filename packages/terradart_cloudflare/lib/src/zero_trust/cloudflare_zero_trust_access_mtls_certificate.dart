// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_mtls_certificate`.
const Set<String> _cloudflareZeroTrustAccessMtlsCertificateSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `cloudflare_zero_trust_access_mtls_certificate`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class ZeroTrustAccessMtlsCertificateScope {
  const ZeroTrustAccessMtlsCertificateScope();

  /// Sets `account_id`.
  const factory ZeroTrustAccessMtlsCertificateScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = ZeroTrustAccessMtlsCertificateScopeAccountId;

  /// Sets `zone_id`.
  const factory ZeroTrustAccessMtlsCertificateScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = ZeroTrustAccessMtlsCertificateScopeZoneId;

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

/// The [ZeroTrustAccessMtlsCertificateScope.accountId] choice: sets `account_id`.
final class ZeroTrustAccessMtlsCertificateScopeAccountId
    extends ZeroTrustAccessMtlsCertificateScope {
  const ZeroTrustAccessMtlsCertificateScopeAccountId(this.accountId);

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

/// The [ZeroTrustAccessMtlsCertificateScope.zoneId] choice: sets `zone_id`.
final class ZeroTrustAccessMtlsCertificateScopeZoneId
    extends ZeroTrustAccessMtlsCertificateScope {
  const ZeroTrustAccessMtlsCertificateScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_mtls_certificate`.
///
/// Accepted Permissions
///
/// - `Access: Mutual TLS Certificates Read` - `Access: Mutual TLS Certificates
/// Write` - `Zero Trust Read` - `Zero Trust Write`
final class CloudflareZeroTrustAccessMtlsCertificate extends Resource {
  CloudflareZeroTrustAccessMtlsCertificate(
    super.localName, {
    required ZeroTrustAccessMtlsCertificateScope scope,
    TfArg<List<String>>? associatedHostnames,
    required TfArg<String> certificate,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'associated_hostnames': ?associatedHostnames,
           'certificate': certificate,
           'name': name,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_access_mtls_certificate';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessMtlsCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustAccessMtlsCertificate>`.
  RefTo<CloudflareZeroTrustAccessMtlsCertificate> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `associated_hostnames` attribute.
  TfRef<List<String>> get associatedHostnames =>
      TfRef.attribute<List<String>>(this, 'associated_hostnames');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
