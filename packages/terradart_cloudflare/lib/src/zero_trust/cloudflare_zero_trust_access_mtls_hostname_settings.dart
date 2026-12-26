// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_mtls_hostname_settings`.
const Set<String> _cloudflareZeroTrustAccessMtlsHostnameSettingsSensitive =
    <String>{};

/// Exactly one of `account_id`, `zone_id` on `cloudflare_zero_trust_access_mtls_hostname_settings`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class ZeroTrustAccessMtlsHostnameSettingsScope {
  const ZeroTrustAccessMtlsHostnameSettingsScope();

  /// Sets `account_id`.
  const factory ZeroTrustAccessMtlsHostnameSettingsScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = ZeroTrustAccessMtlsHostnameSettingsScopeAccountId;

  /// Sets `zone_id`.
  const factory ZeroTrustAccessMtlsHostnameSettingsScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = ZeroTrustAccessMtlsHostnameSettingsScopeZoneId;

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

/// The [ZeroTrustAccessMtlsHostnameSettingsScope.accountId] choice: sets `account_id`.
final class ZeroTrustAccessMtlsHostnameSettingsScopeAccountId
    extends ZeroTrustAccessMtlsHostnameSettingsScope {
  const ZeroTrustAccessMtlsHostnameSettingsScopeAccountId(this.accountId);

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

/// The [ZeroTrustAccessMtlsHostnameSettingsScope.zoneId] choice: sets `zone_id`.
final class ZeroTrustAccessMtlsHostnameSettingsScopeZoneId
    extends ZeroTrustAccessMtlsHostnameSettingsScope {
  const ZeroTrustAccessMtlsHostnameSettingsScopeZoneId(this.zoneId);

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

/// Typed helper for the `settings` block of
/// `cloudflare_zero_trust_access_mtls_hostname_settings` (derived from provider schema).
@immutable
final class ZeroTrustAccessMtlsHostnameSettings {
  const ZeroTrustAccessMtlsHostnameSettings({
    required this.chinaNetwork,
    required this.clientCertificateForwarding,
    required this.hostname,
  });

  final TfArg<bool> chinaNetwork;

  final TfArg<bool> clientCertificateForwarding;

  final TfArg<String> hostname;

  @internal
  Map<String, Object?> encode() => {
    'china_network': chinaNetwork.toTfJson(),
    'client_certificate_forwarding': clientCertificateForwarding.toTfJson(),
    'hostname': hostname.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_access_mtls_hostname_settings`.
///
/// Accepted Permissions
///
/// - `Access: Mutual TLS Certificates Read` - `Access: Mutual TLS Certificates
/// Write` - `Zero Trust Read` - `Zero Trust Write`
final class CloudflareZeroTrustAccessMtlsHostnameSettings extends Resource {
  CloudflareZeroTrustAccessMtlsHostnameSettings(
    super.localName, {
    required ZeroTrustAccessMtlsHostnameSettingsScope scope,
    required List<ZeroTrustAccessMtlsHostnameSettings> settings,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'settings': TfArg.literal([for (final e in settings) e.encode()]),
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_access_mtls_hostname_settings';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessMtlsHostnameSettingsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustAccessMtlsHostnameSettings>`.
  RefTo<CloudflareZeroTrustAccessMtlsHostnameSettings> get ref =>
      RefTo.of(this);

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
