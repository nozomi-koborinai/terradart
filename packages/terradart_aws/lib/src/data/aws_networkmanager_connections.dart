// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_device.dart'
    show AwsNetworkmanagerDevice;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;

/// Sensitive field paths for `aws_networkmanager_connections`.
const Set<String> _awsNetworkmanagerConnectionsSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_connections`.
final class DataAwsNetworkmanagerConnections extends Data {
  DataAwsNetworkmanagerConnections(
    super.localName, {
    RefTo<AwsNetworkmanagerDevice>? deviceId,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'device_id': ?deviceId?.encodeAs('id'),
           'global_network_id': globalNetworkId.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_networkmanager_connections';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerConnectionsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `device_id` attribute.
  TfRef<String> get deviceId => TfRef.attribute<String>(this, 'device_id');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
