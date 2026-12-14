// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_network_hostname_routes`.
const Set<String> _cloudflareZeroTrustNetworkHostnameRoutesSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_network_hostname_routes`.
///
/// Accepted Permissions
///
/// - `Cloudflare One Networks Read` - `Cloudflare One Networks Write` -
/// `Cloudflare Tunnel Read` - `Cloudflare Tunnel Write`
final class DataCloudflareZeroTrustNetworkHostnameRoutes extends Data {
  DataCloudflareZeroTrustNetworkHostnameRoutes(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? comment,
    TfArg<String>? existedAt,
    TfArg<String>? hostname,
    TfArg<String>? id,
    TfArg<bool>? isDeleted,
    TfArg<num>? maxItems,
    TfArg<String>? tunnelId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'comment': ?comment,
           'existed_at': ?existedAt,
           'hostname': ?hostname,
           'id': ?id,
           'is_deleted': ?isDeleted,
           'max_items': ?maxItems,
           'tunnel_id': ?tunnelId,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_network_hostname_routes';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustNetworkHostnameRoutesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `existed_at` attribute.
  TfRef<String> get existedAt => TfRef.attribute<String>(this, 'existed_at');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `is_deleted` attribute.
  TfRef<bool> get isDeleted => TfRef.attribute<bool>(this, 'is_deleted');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `tunnel_id` attribute.
  TfRef<String> get tunnelId => TfRef.attribute<String>(this, 'tunnel_id');
}
