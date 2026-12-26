// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../load_balancer/cloudflare_load_balancer_monitor.dart'
    show CloudflareLoadBalancerMonitor;

/// Sensitive field paths for `cloudflare_load_balancer_monitor_group`.
const Set<String> _cloudflareLoadBalancerMonitorGroupSensitive = <String>{};

/// Typed helper for the `members` block of
/// `cloudflare_load_balancer_monitor_group` (derived from provider schema).
@immutable
final class LoadBalancerMonitorGroupMembers {
  const LoadBalancerMonitorGroupMembers({
    required this.enabled,
    required this.monitorId,
    required this.monitoringOnly,
    required this.mustBeHealthy,
  });

  final TfArg<bool> enabled;

  final RefTo<CloudflareLoadBalancerMonitor> monitorId;

  final TfArg<bool> monitoringOnly;

  final TfArg<bool> mustBeHealthy;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'monitor_id': monitorId.encodeAs('id').toTfJson(),
    'monitoring_only': monitoringOnly.toTfJson(),
    'must_be_healthy': mustBeHealthy.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_load_balancer_monitor_group`.
///
/// Accepted Permissions
///
/// - `Load Balancing: Monitors and Pools Read` - `Load Balancing: Monitors and
/// Pools Write`
final class CloudflareLoadBalancerMonitorGroup extends Resource {
  CloudflareLoadBalancerMonitorGroup(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> description,
    required List<LoadBalancerMonitorGroupMembers> members,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'description': description,
           'members': TfArg.literal([for (final e in members) e.encode()]),
         },
       );

  static const String tfType = 'cloudflare_load_balancer_monitor_group';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareLoadBalancerMonitorGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareLoadBalancerMonitorGroup>`.
  RefTo<CloudflareLoadBalancerMonitorGroup> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');
}
