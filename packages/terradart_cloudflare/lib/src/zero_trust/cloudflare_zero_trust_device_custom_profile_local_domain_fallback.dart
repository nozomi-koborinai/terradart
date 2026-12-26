// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_device_custom_profile.dart'
    show CloudflareZeroTrustDeviceCustomProfile;

/// Sensitive field paths for `cloudflare_zero_trust_device_custom_profile_local_domain_fallback`.
const Set<String>
_cloudflareZeroTrustDeviceCustomProfileLocalDomainFallbackSensitive =
    <String>{};

/// Typed helper for the `domains` block of
/// `cloudflare_zero_trust_device_custom_profile_local_domain_fallback` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileLocalDomainFallbackDomains {
  const ZeroTrustDeviceCustomProfileLocalDomainFallbackDomains({
    this.description,
    this.dnsServer,
    required this.suffix,
  });

  final TfArg<String>? description;

  final TfArg<List<String>>? dnsServer;

  final TfArg<String> suffix;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'dns_server': ?dnsServer?.toTfJson(),
    'suffix': suffix.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_device_custom_profile_local_domain_fallback`.
///
/// Accepted Permissions
///
/// - `Zero Trust Write`
final class CloudflareZeroTrustDeviceCustomProfileLocalDomainFallback
    extends Resource {
  CloudflareZeroTrustDeviceCustomProfileLocalDomainFallback(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustDeviceCustomProfile> policyId,
    required List<ZeroTrustDeviceCustomProfileLocalDomainFallbackDomains>
    domains,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'policy_id': policyId.encodeAs('id'),
           'domains': TfArg.literal([for (final e in domains) e.encode()]),
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_device_custom_profile_local_domain_fallback';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDeviceCustomProfileLocalDomainFallbackSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustDeviceCustomProfileLocalDomainFallback>`.
  RefTo<CloudflareZeroTrustDeviceCustomProfileLocalDomainFallback> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');
}
