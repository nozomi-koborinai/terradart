// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../load_balancer/cloudflare_load_balancer_monitor.dart'
    show CloudflareLoadBalancerMonitor;
import '../load_balancer/cloudflare_load_balancer_pool.dart';

/// Sensitive field paths for `cloudflare_load_balancer_pool`.
const Set<String> _cloudflareLoadBalancerPoolSensitive = <String>{};

/// Typed helper for the `filter` block of
/// `cloudflare_load_balancer_pool` (derived from provider schema).
@immutable
final class DataLoadBalancerPoolFilter {
  const DataLoadBalancerPoolFilter({this.monitor});

  final RefTo<CloudflareLoadBalancerMonitor>? monitor;

  @internal
  Map<String, Object?> encode() => {
    'monitor': ?monitor?.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_load_balancer_pool`.
///
/// Accepted Permissions
///
/// - `Load Balancing: Monitors and Pools Read` - `Load Balancing: Monitors and
/// Pools Write`
final class DataCloudflareLoadBalancerPool extends Data {
  DataCloudflareLoadBalancerPool(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? poolId,
    DataLoadBalancerPoolFilter? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'pool_id': ?poolId,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
         },
       );

  static const String tfType = 'cloudflare_load_balancer_pool';

  @override
  Set<String> get sensitiveFields => _cloudflareLoadBalancerPoolSensitive;

  /// A reference to the `cloudflare_load_balancer_pool` this data source reads, for
  /// arguments typed `RefTo<CloudflareLoadBalancerPool>`.
  RefTo<CloudflareLoadBalancerPool> get ref =>
      refAs<CloudflareLoadBalancerPool>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `check_regions` attribute.
  TfRef<List<String>> get checkRegions =>
      TfRef.attribute<List<String>>(this, 'check_regions');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `disabled_at` attribute.
  TfRef<String> get disabledAt => TfRef.attribute<String>(this, 'disabled_at');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `health_sources` attribute.
  TfRef<List<String>> get healthSources =>
      TfRef.attribute<List<String>>(this, 'health_sources');

  /// Reference to `latitude` attribute.
  TfRef<num> get latitude => TfRef.attribute<num>(this, 'latitude');

  /// Reference to `longitude` attribute.
  TfRef<num> get longitude => TfRef.attribute<num>(this, 'longitude');

  /// Reference to `minimum_origins` attribute.
  TfRef<num> get minimumOrigins =>
      TfRef.attribute<num>(this, 'minimum_origins');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `monitor` attribute.
  TfRef<String> get monitor => TfRef.attribute<String>(this, 'monitor');

  /// Reference to `monitor_group` attribute.
  TfRef<String> get monitorGroup =>
      TfRef.attribute<String>(this, 'monitor_group');

  /// Reference to `networks` attribute.
  TfRef<List<String>> get networks =>
      TfRef.attribute<List<String>>(this, 'networks');

  /// Reference to `notification_email` attribute.
  TfRef<String> get notificationEmail =>
      TfRef.attribute<String>(this, 'notification_email');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `pool_id` attribute.
  TfRef<String> get poolId => TfRef.attribute<String>(this, 'pool_id');
}
