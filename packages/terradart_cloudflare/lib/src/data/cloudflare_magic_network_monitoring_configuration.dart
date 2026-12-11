// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_network_monitoring_configuration.dart';

/// Sensitive field paths for `cloudflare_magic_network_monitoring_configuration`.
const Set<String> _cloudflareMagicNetworkMonitoringConfigurationSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_magic_network_monitoring_configuration`.
///
/// Accepted Permissions
///
/// - `Magic Network Monitoring Admin` - `Magic Network Monitoring Config Read`
/// - `Magic Network Monitoring Config Write`
final class DataCloudflareMagicNetworkMonitoringConfiguration extends Data {
  DataCloudflareMagicNetworkMonitoringConfiguration(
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
      'cloudflare_magic_network_monitoring_configuration';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareMagicNetworkMonitoringConfigurationSensitive;

  /// A reference to the `cloudflare_magic_network_monitoring_configuration` this data source reads, for
  /// arguments typed `RefTo<CloudflareMagicNetworkMonitoringConfiguration>`.
  RefTo<CloudflareMagicNetworkMonitoringConfiguration> get ref =>
      refAs<CloudflareMagicNetworkMonitoringConfiguration>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `default_sampling` attribute.
  TfRef<num> get defaultSampling =>
      TfRef.attribute<num>(this, 'default_sampling');

  /// Reference to `router_ips` attribute.
  TfRef<List<String>> get routerIps =>
      TfRef.attribute<List<String>>(this, 'router_ips');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
