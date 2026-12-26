// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_device.dart'
    show AwsNetworkmanagerDevice;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_link.dart'
    show AwsNetworkmanagerLink;

/// Sensitive field paths for `aws_networkmanager_connection`.
const Set<String> _awsNetworkmanagerConnectionSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_connection`.
final class AwsNetworkmanagerConnection extends Resource {
  AwsNetworkmanagerConnection(
    super.localName, {
    required RefTo<AwsNetworkmanagerDevice> connectedDeviceId,
    RefTo<AwsNetworkmanagerLink>? connectedLinkId,
    TfArg<String>? description,
    required RefTo<AwsNetworkmanagerDevice> deviceId,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    RefTo<AwsNetworkmanagerLink>? linkId,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connected_device_id': connectedDeviceId.encodeAs('id'),
           'connected_link_id': ?connectedLinkId?.encodeAs('id'),
           'description': ?description,
           'device_id': deviceId.encodeAs('id'),
           'global_network_id': globalNetworkId.encodeAs('id'),
           'link_id': ?linkId?.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_networkmanager_connection';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerConnection>`.
  RefTo<AwsNetworkmanagerConnection> get ref => RefTo.of(this);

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

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `link_id` attribute.
  TfRef<String> get linkId => TfRef.attribute<String>(this, 'link_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
