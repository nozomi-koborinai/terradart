// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_gateway_dns_destination_ips_list`.
const Set<String> _cloudflareZeroTrustGatewayDnsDestinationIpsListSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_gateway_dns_destination_ips_list`.
///
/// Accepted Permissions
///
/// - `Cloudflare Zero Trust Secure DNS Locations Write` - `Zero Trust Read` -
/// `Zero Trust Write`
final class DataCloudflareZeroTrustGatewayDnsDestinationIpsList extends Data {
  DataCloudflareZeroTrustGatewayDnsDestinationIpsList(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'max_items': ?maxItems,
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_gateway_dns_destination_ips_list';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustGatewayDnsDestinationIpsListSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
