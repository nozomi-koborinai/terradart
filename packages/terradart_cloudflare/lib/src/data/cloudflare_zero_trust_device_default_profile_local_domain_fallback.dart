// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_device_default_profile_local_domain_fallback.dart';

/// Sensitive field paths for `cloudflare_zero_trust_device_default_profile_local_domain_fallback`.
const Set<String>
_cloudflareZeroTrustDeviceDefaultProfileLocalDomainFallbackSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_device_default_profile_local_domain_fallback`.
final class DataCloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback
    extends Data {
  DataCloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id')},
       );

  static const String tfType =
      'cloudflare_zero_trust_device_default_profile_local_domain_fallback';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDeviceDefaultProfileLocalDomainFallbackSensitive;

  /// A reference to the `cloudflare_zero_trust_device_default_profile_local_domain_fallback` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback>`.
  RefTo<CloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback> get ref =>
      refAs<CloudflareZeroTrustDeviceDefaultProfileLocalDomainFallback>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `dns_server` attribute.
  TfRef<List<String>> get dnsServer =>
      TfRef.attribute<List<String>>(this, 'dns_server');

  /// Reference to `suffix` attribute.
  TfRef<String> get suffix => TfRef.attribute<String>(this, 'suffix');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
