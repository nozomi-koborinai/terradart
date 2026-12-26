// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_vpc_attachment.dart'
    show AwsNetworkmanagerVpcAttachment;

/// Sensitive field paths for `aws_networkmanager_attachment_routing_policy_label`.
const Set<String> _awsNetworkmanagerAttachmentRoutingPolicyLabelSensitive =
    <String>{};

/// Factory wrapper for `aws_networkmanager_attachment_routing_policy_label`.
final class AwsNetworkmanagerAttachmentRoutingPolicyLabel extends Resource {
  AwsNetworkmanagerAttachmentRoutingPolicyLabel(
    super.localName, {
    required RefTo<AwsNetworkmanagerVpcAttachment> attachmentId,
    required TfArg<String> coreNetworkId,
    required TfArg<String> routingPolicyLabel,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'attachment_id': attachmentId.encodeAs('id'),
           'core_network_id': coreNetworkId,
           'routing_policy_label': routingPolicyLabel,
         },
       );

  static const String tfType =
      'aws_networkmanager_attachment_routing_policy_label';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerAttachmentRoutingPolicyLabelSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerAttachmentRoutingPolicyLabel>`.
  RefTo<AwsNetworkmanagerAttachmentRoutingPolicyLabel> get ref =>
      RefTo.of(this);

  /// Reference to `attachment_id` attribute.
  TfRef<String> get attachmentId =>
      TfRef.attribute<String>(this, 'attachment_id');

  /// Reference to `core_network_id` attribute.
  TfRef<String> get coreNetworkId =>
      TfRef.attribute<String>(this, 'core_network_id');

  /// Reference to `routing_policy_label` attribute.
  TfRef<String> get routingPolicyLabel =>
      TfRef.attribute<String>(this, 'routing_policy_label');
}
