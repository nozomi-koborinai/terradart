// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../load_balancer/cloudflare_load_balancer_monitor.dart'
    show CloudflareLoadBalancerMonitor;

/// Sensitive field paths for `cloudflare_load_balancer_pools`.
const Set<String> _cloudflareLoadBalancerPoolsSensitive = <String>{};

/// Factory wrapper for `cloudflare_load_balancer_pools`.
///
/// Accepted Permissions
///
/// - `Load Balancing: Monitors and Pools Read` - `Load Balancing: Monitors and
/// Pools Write`
final class DataCloudflareLoadBalancerPools extends Data {
  DataCloudflareLoadBalancerPools(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    RefTo<CloudflareLoadBalancerMonitor>? monitor,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
           'monitor': ?monitor?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_load_balancer_pools';

  @override
  Set<String> get sensitiveFields => _cloudflareLoadBalancerPoolsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `monitor` attribute.
  TfRef<String> get monitor => TfRef.attribute<String>(this, 'monitor');
}
