// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_security_mirroring_deployment_group.dart'
    show GoogleNetworkSecurityMirroringDeploymentGroup;

/// Sensitive field paths for `google_network_security_mirroring_endpoint_group`.
const Set<String> _googleNetworkSecurityMirroringEndpointGroupSensitive =
    <String>{};

/// Network Security Mirroring Endpoint Group enum for `type`.
extension type const NetworkSecurityMirroringEndpointGroupType._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkSecurityMirroringEndpointGroupType.variable(String name)
    : this._(TfArg.variable(name));
  NetworkSecurityMirroringEndpointGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkSecurityMirroringEndpointGroupType.arg(TfArg<String> arg)
    : this._(arg);

  static const direct = NetworkSecurityMirroringEndpointGroupType._(
    TfArgLiteral('DIRECT'),
  );
  static const broker = NetworkSecurityMirroringEndpointGroupType._(
    TfArgLiteral('BROKER'),
  );

  static const List<NetworkSecurityMirroringEndpointGroupType> values = [
    direct,
    broker,
  ];
}

/// Exactly-one link from a mirroring endpoint group to its deployment
/// group(s). DIRECT uses a single group; BROKER uses a list.
sealed class NetworkSecurityMirroringEndpointGroupDeploymentLink {
  const NetworkSecurityMirroringEndpointGroupDeploymentLink();

  /// Match a single deployment group (DIRECT endpoint groups).
  const factory NetworkSecurityMirroringEndpointGroupDeploymentLink.direct(
    RefTo<GoogleNetworkSecurityMirroringDeploymentGroup>
    mirroringDeploymentGroup,
  ) = NetworkSecurityMirroringEndpointGroupDirectDeploymentLink;

  /// Match one or more deployment groups (BROKER endpoint groups).
  const factory NetworkSecurityMirroringEndpointGroupDeploymentLink.broker(
    TfArg<List<RefTo<GoogleNetworkSecurityMirroringDeploymentGroup>>>
    mirroringDeploymentGroups,
  ) = NetworkSecurityMirroringEndpointGroupBrokerDeploymentLink;

  /// argMap key (`mirroring_deployment_group` or
  /// `mirroring_deployment_groups`).
  @internal
  String get blockKey;

  /// Flat one-entry `blockKey` map payload (Gate 6 encode round-trip shape).
  @internal
  Map<String, Object?> encode();
}

/// `mirroring_deployment_group` variant (DIRECT).
@immutable
final class NetworkSecurityMirroringEndpointGroupDirectDeploymentLink
    extends NetworkSecurityMirroringEndpointGroupDeploymentLink {
  const NetworkSecurityMirroringEndpointGroupDirectDeploymentLink(
    this.mirroringDeploymentGroup,
  );

  final RefTo<GoogleNetworkSecurityMirroringDeploymentGroup>
  mirroringDeploymentGroup;

  @override
  @internal
  String get blockKey => 'mirroring_deployment_group';

  @override
  @internal
  Map<String, Object?> encode() => {
    blockKey: mirroringDeploymentGroup.encodeAs('id').toTfJson(),
  };
}

/// `mirroring_deployment_groups` variant (BROKER).
@immutable
final class NetworkSecurityMirroringEndpointGroupBrokerDeploymentLink
    extends NetworkSecurityMirroringEndpointGroupDeploymentLink {
  const NetworkSecurityMirroringEndpointGroupBrokerDeploymentLink(
    this.mirroringDeploymentGroups,
  );

  final TfArg<List<RefTo<GoogleNetworkSecurityMirroringDeploymentGroup>>>
  mirroringDeploymentGroups;

  @override
  @internal
  String get blockKey => 'mirroring_deployment_groups';

  @override
  @internal
  Map<String, Object?> encode() => {
    blockKey: mirroringDeploymentGroups.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_network_security_mirroring_endpoint_group`.
///
/// An endpoint group is a consumer frontend for a deployment group (backend).
/// In order to configure mirroring for a network, consumers must create: - An
/// association between their network and the endpoint group. - A security
/// profile that points to the endpoint group. - A mirroring rule that
/// references the security profile (group).
///
/// Network Security **mirroring endpoint group** — global Out-of-band (OOB)
/// mirroring endpoint group bound to one (DIRECT) or many (BROKER)
/// deployment groups.
///
/// The provider requires **exactly one** of `mirroring_deployment_group` /
/// `mirroring_deployment_groups`, modeled as the sealed
/// [NetworkSecurityMirroringEndpointGroupDeploymentLink].
///
/// **Cost / apply:** gcp-cost: Network Security `E749-01A2-AE1F` Out-of-band
/// Integration Deployment Uptime SKU `E55D-280B-82DD` **$0.025/h** (Data
/// Processing `88A5-6AEF-68F2` **$0.008/GiBy**). billing-behavior: OOB
/// mirroring endpoint groups sit on the never_apply OOB deployment path.
/// **Never** wire into apply-smoke.
final class GoogleNetworkSecurityMirroringEndpointGroup extends Resource {
  GoogleNetworkSecurityMirroringEndpointGroup(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> mirroringEndpointGroupId,
    required NetworkSecurityMirroringEndpointGroupDeploymentLink deploymentLink,
    NetworkSecurityMirroringEndpointGroupType? type,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? project,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'mirroring_endpoint_group_id': mirroringEndpointGroupId,
           'type': ?type,
           'description': ?description,
           'labels': ?labels,
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
           deploymentLink.blockKey: TfArg.literal(
             deploymentLink.encode()[deploymentLink.blockKey],
           ),
         },
       );

  static const String tfType =
      'google_network_security_mirroring_endpoint_group';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityMirroringEndpointGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityMirroringEndpointGroup>`.
  RefTo<GoogleNetworkSecurityMirroringEndpointGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `associations` attribute.
  TfRef<List<Map<String, Object?>>> get associations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'associations');

  /// Reference to `connected_deployment_groups` attribute.
  TfRef<List<Map<String, Object?>>> get connectedDeploymentGroups =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'connected_deployment_groups',
      );

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `mirroring_deployment_group` attribute.
  TfRef<String> get mirroringDeploymentGroup =>
      TfRef.attribute<String>(this, 'mirroring_deployment_group');

  /// Reference to `mirroring_deployment_groups` attribute.
  TfRef<List<String>> get mirroringDeploymentGroups =>
      TfRef.attribute<List<String>>(this, 'mirroring_deployment_groups');

  /// Reference to `mirroring_endpoint_group_id` attribute.
  TfRef<String> get mirroringEndpointGroupId =>
      TfRef.attribute<String>(this, 'mirroring_endpoint_group_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
