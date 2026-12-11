// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_device_managed_networks.dart';

/// Sensitive field paths for `cloudflare_zero_trust_device_managed_networks`.
const Set<String> _cloudflareZeroTrustDeviceManagedNetworksSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_device_managed_networks`.
final class DataCloudflareZeroTrustDeviceManagedNetworks extends Data {
  DataCloudflareZeroTrustDeviceManagedNetworks(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required TfArg<String> networkId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'network_id': networkId,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_device_managed_networks';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDeviceManagedNetworksSensitive;

  /// A reference to the `cloudflare_zero_trust_device_managed_networks` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDeviceManagedNetworks>`.
  RefTo<CloudflareZeroTrustDeviceManagedNetworks> get ref =>
      refAs<CloudflareZeroTrustDeviceManagedNetworks>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `network_id` attribute.
  TfRef<String> get networkId => TfRef.attribute<String>(this, 'network_id');
}
