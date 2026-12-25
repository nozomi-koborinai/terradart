// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../network/google_network_security_intercept_endpoint_group.dart'
    show GoogleNetworkSecurityInterceptEndpointGroup;

/// Sensitive field paths for `google_network_security_intercept_endpoint_group_association`.
const Set<String>
_googleNetworkSecurityInterceptEndpointGroupAssociationSensitive = <String>{};

/// Factory wrapper for `google_network_security_intercept_endpoint_group_association`.
///
/// An endpoint group association represents a link between a network and an
/// endpoint group in the organization.
///
/// Creating an association creates the networking infrastructure linking the
/// network to the endpoint group, but does not enable intercept by itself. To
/// enable intercept, the user must also create a network firewall policy
/// containing intercept rules and associate it with the network.
///
/// Network Security **intercept endpoint group association** — associates
/// an OOB intercept endpoint group with a consumer VPC network.
///
/// **Cost / apply:** gcp-cost: Network Security `E749-01A2-AE1F` Out-of-band
/// Integration Deployment Uptime SKU `E55D-280B-82DD` **$0.025/h** (Data
/// Processing `88A5-6AEF-68F2` **$0.008/GiBy**). billing-behavior: OOB
/// intercept / mirroring deployment uptime bills while the deployment
/// exists; destroy stops deployment-hour charges. **Never** wire into
/// apply-smoke.
final class GoogleNetworkSecurityInterceptEndpointGroupAssociation
    extends Resource {
  GoogleNetworkSecurityInterceptEndpointGroupAssociation(
    super.localName, {
    required TfArg<String> location,
    required RefTo<GoogleNetworkSecurityInterceptEndpointGroup>
    interceptEndpointGroup,
    required RefTo<GoogleComputeNetwork> network,
    TfArg<String>? interceptEndpointGroupAssociationId,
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
           'intercept_endpoint_group': interceptEndpointGroup.encodeAs('id'),
           'network': network.encodeAs('id'),
           'intercept_endpoint_group_association_id':
               ?interceptEndpointGroupAssociationId,
           'labels': ?labels,
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType =
      'google_network_security_intercept_endpoint_group_association';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityInterceptEndpointGroupAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityInterceptEndpointGroupAssociation>`.
  RefTo<GoogleNetworkSecurityInterceptEndpointGroupAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `locations` attribute.
  TfRef<List<Map<String, Object?>>> get locations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'locations');

  /// Reference to `locations_details` attribute.
  TfRef<List<Map<String, Object?>>> get locationsDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'locations_details');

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

  /// Reference to `intercept_endpoint_group` attribute.
  TfRef<String> get interceptEndpointGroup =>
      TfRef.attribute<String>(this, 'intercept_endpoint_group');

  /// Reference to `intercept_endpoint_group_association_id` attribute.
  TfRef<String> get interceptEndpointGroupAssociationId =>
      TfRef.attribute<String>(this, 'intercept_endpoint_group_association_id');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
