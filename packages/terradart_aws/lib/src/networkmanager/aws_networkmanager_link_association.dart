// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_device.dart'
    show AwsNetworkmanagerDevice;
import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_link.dart'
    show AwsNetworkmanagerLink;

/// Sensitive field paths for `aws_networkmanager_link_association`.
const Set<String> _awsNetworkmanagerLinkAssociationSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_link_association`.
final class AwsNetworkmanagerLinkAssociation extends Resource {
  AwsNetworkmanagerLinkAssociation(
    super.localName, {
    required RefTo<AwsNetworkmanagerDevice> deviceId,
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    required RefTo<AwsNetworkmanagerLink> linkId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'device_id': deviceId.encodeAs('id'),
           'global_network_id': globalNetworkId.encodeAs('id'),
           'link_id': linkId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_networkmanager_link_association';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerLinkAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerLinkAssociation>`.
  RefTo<AwsNetworkmanagerLinkAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `device_id` attribute.
  TfRef<String> get deviceId => TfRef.attribute<String>(this, 'device_id');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `link_id` attribute.
  TfRef<String> get linkId => TfRef.attribute<String>(this, 'link_id');
}
