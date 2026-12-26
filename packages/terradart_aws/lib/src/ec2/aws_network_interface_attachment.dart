// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_instance.dart' show AwsInstance;
import '../ec2/aws_network_interface.dart' show AwsNetworkInterface;

/// Sensitive field paths for `aws_network_interface_attachment`.
const Set<String> _awsNetworkInterfaceAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_network_interface_attachment`.
final class AwsNetworkInterfaceAttachment extends Resource {
  AwsNetworkInterfaceAttachment(
    super.localName, {
    required TfArg<num> deviceIndex,
    required RefTo<AwsInstance> instanceId,
    TfArg<num>? networkCardIndex,
    required RefTo<AwsNetworkInterface> networkInterfaceId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'device_index': deviceIndex,
           'instance_id': instanceId.encodeAs('id'),
           'network_card_index': ?networkCardIndex,
           'network_interface_id': networkInterfaceId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_network_interface_attachment';

  @override
  Set<String> get sensitiveFields => _awsNetworkInterfaceAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkInterfaceAttachment>`.
  RefTo<AwsNetworkInterfaceAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `attachment_id` attribute.
  TfRef<String> get attachmentId =>
      TfRef.attribute<String>(this, 'attachment_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `device_index` attribute.
  TfRef<num> get deviceIndex => TfRef.attribute<num>(this, 'device_index');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `network_card_index` attribute.
  TfRef<num> get networkCardIndex =>
      TfRef.attribute<num>(this, 'network_card_index');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
