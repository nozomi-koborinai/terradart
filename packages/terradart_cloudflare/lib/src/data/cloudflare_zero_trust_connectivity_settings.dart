// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_connectivity_settings.dart';

/// Sensitive field paths for `cloudflare_zero_trust_connectivity_settings`.
const Set<String> _cloudflareZeroTrustConnectivitySettingsSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_connectivity_settings`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Report` - `Zero Trust Write`
final class DataCloudflareZeroTrustConnectivitySettings extends Data {
  DataCloudflareZeroTrustConnectivitySettings(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_zero_trust_connectivity_settings';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustConnectivitySettingsSensitive;

  /// A reference to the `cloudflare_zero_trust_connectivity_settings` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustConnectivitySettings>`.
  RefTo<CloudflareZeroTrustConnectivitySettings> get ref =>
      refAs<CloudflareZeroTrustConnectivitySettings>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `icmp_proxy_enabled` attribute.
  TfRef<bool> get icmpProxyEnabled =>
      TfRef.attribute<bool>(this, 'icmp_proxy_enabled');

  /// Reference to `offramp_warp_enabled` attribute.
  TfRef<bool> get offrampWarpEnabled =>
      TfRef.attribute<bool>(this, 'offramp_warp_enabled');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
