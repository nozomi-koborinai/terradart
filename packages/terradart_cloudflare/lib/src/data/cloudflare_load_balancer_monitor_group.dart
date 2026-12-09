// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../load_balancer/cloudflare_load_balancer_monitor_group.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_load_balancer_monitor_group`.
const Set<String> _cloudflareLoadBalancerMonitorGroupSensitive = <String>{};

/// Factory wrapper for `cloudflare_load_balancer_monitor_group`.
///
/// Accepted Permissions
///
/// - `Load Balancing: Monitors and Pools Read` - `Load Balancing: Monitors and
/// Pools Write`
final class DataCloudflareLoadBalancerMonitorGroup extends Data {
  static const String tfType = 'cloudflare_load_balancer_monitor_group';

  DataCloudflareLoadBalancerMonitorGroup(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> monitorGroupId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'monitor_group_id': monitorGroupId,
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _cloudflareLoadBalancerMonitorGroupSensitive;

  /// A reference to the `cloudflare_load_balancer_monitor_group` this data source reads, for
  /// arguments typed `RefTo<CloudflareLoadBalancerMonitorGroup>`.
  RefTo<CloudflareLoadBalancerMonitorGroup> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `monitor_group_id` attribute.
  TfRef<String> get monitorGroupId =>
      TfRef.attribute<String>(this, 'monitor_group_id');
}
