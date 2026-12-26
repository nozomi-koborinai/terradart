// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared.dart'
    show CloudflareZeroTrustTunnelCloudflared;

/// Sensitive field paths for `cloudflare_zero_trust_tunnel_cloudflared_token`.
const Set<String> _cloudflareZeroTrustTunnelCloudflaredTokenSensitive =
    <String>{'token'};

/// Factory wrapper for `cloudflare_zero_trust_tunnel_cloudflared_token`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Connector: cloudflared Write` - `Cloudflare One Connectors
/// Write` - `Cloudflare Tunnel Write`
final class DataCloudflareZeroTrustTunnelCloudflaredToken extends Data {
  DataCloudflareZeroTrustTunnelCloudflaredToken(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustTunnelCloudflared> tunnelId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'tunnel_id': tunnelId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_zero_trust_tunnel_cloudflared_token';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustTunnelCloudflaredTokenSensitive;

  /// Reference to `token` attribute.
  TfRef<String> get token => TfRef.attribute<String>(this, 'token');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `tunnel_id` attribute.
  TfRef<String> get tunnelId => TfRef.attribute<String>(this, 'tunnel_id');
}
