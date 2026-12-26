// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_site.dart'
    show AwsNetworkmanagerSite;

/// Sensitive field paths for `aws_networkmanager_devices`.
const Set<String> _awsNetworkmanagerDevicesSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_devices`.
final class DataAwsNetworkmanagerDevices extends Data {
  DataAwsNetworkmanagerDevices(
    super.localName, {
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    RefTo<AwsNetworkmanagerSite>? siteId,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'global_network_id': globalNetworkId.encodeAs('id'),
           'site_id': ?siteId?.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_networkmanager_devices';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerDevicesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
