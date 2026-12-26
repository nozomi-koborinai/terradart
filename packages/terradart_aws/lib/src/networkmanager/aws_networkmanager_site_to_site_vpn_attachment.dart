// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_core_network_policy_attachment.dart'
    show AwsNetworkmanagerCoreNetworkPolicyAttachment;

/// Sensitive field paths for `aws_networkmanager_site_to_site_vpn_attachment`.
const Set<String> _awsNetworkmanagerSiteToSiteVpnAttachmentSensitive =
    <String>{};

/// Factory wrapper for `aws_networkmanager_site_to_site_vpn_attachment`.
final class AwsNetworkmanagerSiteToSiteVpnAttachment extends Resource {
  AwsNetworkmanagerSiteToSiteVpnAttachment(
    super.localName, {
    required RefTo<AwsNetworkmanagerCoreNetworkPolicyAttachment> coreNetworkId,
    TfArg<String>? routingPolicyLabel,
    TfArg<Map<String, String>>? tags,
    required TfArg<String> vpnConnectionArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'core_network_id': coreNetworkId.encodeAs('core_network_id'),
           'routing_policy_label': ?routingPolicyLabel,
           'tags': ?tags,
           'vpn_connection_arn': vpnConnectionArn,
         },
       );

  static const String tfType = 'aws_networkmanager_site_to_site_vpn_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsNetworkmanagerSiteToSiteVpnAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworkmanagerSiteToSiteVpnAttachment>`.
  RefTo<AwsNetworkmanagerSiteToSiteVpnAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `attachment_policy_rule_number` attribute.
  TfRef<num> get attachmentPolicyRuleNumber =>
      TfRef.attribute<num>(this, 'attachment_policy_rule_number');

  /// Reference to `attachment_type` attribute.
  TfRef<String> get attachmentType =>
      TfRef.attribute<String>(this, 'attachment_type');

  /// Reference to `core_network_arn` attribute.
  TfRef<String> get coreNetworkArn =>
      TfRef.attribute<String>(this, 'core_network_arn');

  /// Reference to `edge_location` attribute.
  TfRef<String> get edgeLocation =>
      TfRef.attribute<String>(this, 'edge_location');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `segment_name` attribute.
  TfRef<String> get segmentName =>
      TfRef.attribute<String>(this, 'segment_name');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `core_network_id` attribute.
  TfRef<String> get coreNetworkId =>
      TfRef.attribute<String>(this, 'core_network_id');

  /// Reference to `routing_policy_label` attribute.
  TfRef<String> get routingPolicyLabel =>
      TfRef.attribute<String>(this, 'routing_policy_label');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vpn_connection_arn` attribute.
  TfRef<String> get vpnConnectionArn =>
      TfRef.attribute<String>(this, 'vpn_connection_arn');
}
