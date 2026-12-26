// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_mtls_hostname_settings.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_mtls_hostname_settings`.
const Set<String> _cloudflareZeroTrustAccessMtlsHostnameSettingsSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_mtls_hostname_settings`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessMtlsHostnameSettingsScope {
  const DataZeroTrustAccessMtlsHostnameSettingsScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessMtlsHostnameSettingsScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessMtlsHostnameSettingsScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessMtlsHostnameSettingsScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessMtlsHostnameSettingsScopeZoneId;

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

/// The [DataZeroTrustAccessMtlsHostnameSettingsScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessMtlsHostnameSettingsScopeAccountId
    extends DataZeroTrustAccessMtlsHostnameSettingsScope {
  const DataZeroTrustAccessMtlsHostnameSettingsScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessMtlsHostnameSettingsScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessMtlsHostnameSettingsScopeZoneId
    extends DataZeroTrustAccessMtlsHostnameSettingsScope {
  const DataZeroTrustAccessMtlsHostnameSettingsScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_access_mtls_hostname_settings`.
///
/// Accepted Permissions
///
/// - `Access: Mutual TLS Certificates Read` - `Access: Mutual TLS Certificates
/// Write` - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessMtlsHostnameSettings extends Data {
  DataCloudflareZeroTrustAccessMtlsHostnameSettings(
    super.localName, {
    required DataZeroTrustAccessMtlsHostnameSettingsScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...scope.argMap});

  static const String tfType =
      'cloudflare_zero_trust_access_mtls_hostname_settings';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessMtlsHostnameSettingsSensitive;

  /// A reference to the `cloudflare_zero_trust_access_mtls_hostname_settings` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessMtlsHostnameSettings>`.
  RefTo<CloudflareZeroTrustAccessMtlsHostnameSettings> get ref =>
      refAs<CloudflareZeroTrustAccessMtlsHostnameSettings>();

  /// Reference to `china_network` attribute.
  TfRef<bool> get chinaNetwork => TfRef.attribute<bool>(this, 'china_network');

  /// Reference to `client_certificate_forwarding` attribute.
  TfRef<bool> get clientCertificateForwarding =>
      TfRef.attribute<bool>(this, 'client_certificate_forwarding');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
