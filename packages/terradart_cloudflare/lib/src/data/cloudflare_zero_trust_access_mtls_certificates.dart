// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_mtls_certificates`.
const Set<String> _cloudflareZeroTrustAccessMtlsCertificatesSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_mtls_certificates`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessMtlsCertificatesScope {
  const DataZeroTrustAccessMtlsCertificatesScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessMtlsCertificatesScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessMtlsCertificatesScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessMtlsCertificatesScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessMtlsCertificatesScopeZoneId;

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

/// The [DataZeroTrustAccessMtlsCertificatesScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessMtlsCertificatesScopeAccountId
    extends DataZeroTrustAccessMtlsCertificatesScope {
  const DataZeroTrustAccessMtlsCertificatesScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessMtlsCertificatesScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessMtlsCertificatesScopeZoneId
    extends DataZeroTrustAccessMtlsCertificatesScope {
  const DataZeroTrustAccessMtlsCertificatesScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_mtls_certificates`.
///
/// Accepted Permissions
///
/// - `Access: Mutual TLS Certificates Read` - `Access: Mutual TLS Certificates
/// Write` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessMtlsCertificates extends Data {
  DataCloudflareZeroTrustAccessMtlsCertificates(
    super.localName, {
    required DataZeroTrustAccessMtlsCertificatesScope scope,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, 'max_items': ?maxItems},
       );

  static const String tfType = 'cloudflare_zero_trust_access_mtls_certificates';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessMtlsCertificatesSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
