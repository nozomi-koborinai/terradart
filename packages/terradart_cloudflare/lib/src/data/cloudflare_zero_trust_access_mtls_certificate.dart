// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_mtls_certificate.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_mtls_certificate`.
const Set<String> _cloudflareZeroTrustAccessMtlsCertificateSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_mtls_certificate`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessMtlsCertificateScope {
  const DataZeroTrustAccessMtlsCertificateScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessMtlsCertificateScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessMtlsCertificateScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessMtlsCertificateScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessMtlsCertificateScopeZoneId;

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

/// The [DataZeroTrustAccessMtlsCertificateScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessMtlsCertificateScopeAccountId
    extends DataZeroTrustAccessMtlsCertificateScope {
  const DataZeroTrustAccessMtlsCertificateScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessMtlsCertificateScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessMtlsCertificateScopeZoneId
    extends DataZeroTrustAccessMtlsCertificateScope {
  const DataZeroTrustAccessMtlsCertificateScopeZoneId(this.zoneId);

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
final class DataCloudflareZeroTrustAccessMtlsCertificate extends Data {
  DataCloudflareZeroTrustAccessMtlsCertificate(
    super.localName, {
    required DataZeroTrustAccessMtlsCertificateScope scope,
    required TfArg<String> certificateId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'certificate_id': certificateId},
       );

  static const String tfType = 'cloudflare_zero_trust_access_mtls_certificate';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessMtlsCertificateSensitive;

  /// A reference to the `cloudflare_zero_trust_access_mtls_certificate` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessMtlsCertificate>`.
  RefTo<CloudflareZeroTrustAccessMtlsCertificate> get ref =>
      refAs<CloudflareZeroTrustAccessMtlsCertificate>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `associated_hostnames` attribute.
  TfRef<List<String>> get associatedHostnames =>
      TfRef.attribute<List<String>>(this, 'associated_hostnames');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `certificate_id` attribute.
  TfRef<String> get certificateId =>
      TfRef.attribute<String>(this, 'certificate_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
