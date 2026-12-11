// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_wan_gre_tunnel.dart';

/// Sensitive field paths for `cloudflare_magic_wan_gre_tunnel`.
const Set<String> _cloudflareMagicWanGreTunnelSensitive = <String>{};

/// Factory wrapper for `cloudflare_magic_wan_gre_tunnel`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class DataCloudflareMagicWanGreTunnel extends Data {
  DataCloudflareMagicWanGreTunnel(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required TfArg<String> greTunnelId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'gre_tunnel_id': greTunnelId,
         },
       );

  static const String tfType = 'cloudflare_magic_wan_gre_tunnel';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicWanGreTunnelSensitive;

  /// A reference to the `cloudflare_magic_wan_gre_tunnel` this data source reads, for
  /// arguments typed `RefTo<CloudflareMagicWanGreTunnel>`.
  RefTo<CloudflareMagicWanGreTunnel> get ref =>
      refAs<CloudflareMagicWanGreTunnel>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `gre_tunnel_id` attribute.
  TfRef<String> get greTunnelId =>
      TfRef.attribute<String>(this, 'gre_tunnel_id');
}
