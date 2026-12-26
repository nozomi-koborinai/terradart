// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_connection.dart';
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;

/// Sensitive field paths for `aws_networkmanager_connection`.
const Set<String> _awsNetworkmanagerConnectionSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_connection`.
final class DataAwsNetworkmanagerConnection extends Data {
  DataAwsNetworkmanagerConnection(
    super.localName, {
    required TfArg<String> connectionId,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_id': connectionId,
           'global_network_id': globalNetworkId.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_networkmanager_connection';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerConnectionSensitive;

  /// A reference to the `aws_networkmanager_connection` this data source reads, for
  /// arguments typed `RefTo<AwsNetworkmanagerConnection>`.
  RefTo<AwsNetworkmanagerConnection> get ref =>
      refAs<AwsNetworkmanagerConnection>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `connected_device_id` attribute.
  TfRef<String> get connectedDeviceId =>
      TfRef.attribute<String>(this, 'connected_device_id');

  /// Reference to `connected_link_id` attribute.
  TfRef<String> get connectedLinkId =>
      TfRef.attribute<String>(this, 'connected_link_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `device_id` attribute.
  TfRef<String> get deviceId => TfRef.attribute<String>(this, 'device_id');

  /// Reference to `link_id` attribute.
  TfRef<String> get linkId => TfRef.attribute<String>(this, 'link_id');

  /// Reference to `connection_id` attribute.
  TfRef<String> get connectionId =>
      TfRef.attribute<String>(this, 'connection_id');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
