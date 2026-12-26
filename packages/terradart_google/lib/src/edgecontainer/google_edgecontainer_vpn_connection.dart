// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../edgecontainer/google_edgecontainer_cluster.dart'
    show GoogleEdgecontainerCluster;

/// Sensitive field paths for `google_edgecontainer_vpn_connection`.
const Set<String> _googleEdgecontainerVpnConnectionSensitive = <String>{};

/// Typed helper for the `vpc_project` block of
/// `google_edgecontainer_vpn_connection` (derived from provider schema).
@immutable
final class EdgecontainerVpnConnectionVpcProject {
  const EdgecontainerVpnConnectionVpcProject({this.projectId});

  final TfArg<String>? projectId;

  @internal
  Map<String, Object?> encode() => {'project_id': ?projectId?.toTfJson()};
}

/// Factory wrapper for `google_edgecontainer_vpn_connection`.
///
/// A VPN connection
///
/// Google Distributed Cloud Edge **VPN connection** — links a
/// [GoogleEdgecontainerCluster] to a Cloud VPC via Cloud Router.
///
/// **Cost / apply:** Same GDCE hardware commitment surface as the parent
/// cluster (`8A2D-5CB1-345B`, e.g. Connected Server Gen1 SKU
/// `007E-2D86-E472` **$3600/mo**), plus Cloud VPN / Router when wired.
/// Requires a real edge cluster absent on `terradart-validate` — ships
/// without a quickstart (`tool/example_debt.yaml`). **Never** wire into
/// apply-smoke.
///
/// Enable `edgecontainer.googleapis.com` via [GoogleProjectService] before
/// apply. [cluster] is the parent cluster resource name; [vpc] / [router]
/// identify the Cloud side.
final class GoogleEdgecontainerVpnConnection extends Resource {
  GoogleEdgecontainerVpnConnection(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleEdgecontainerCluster> cluster,
    required TfArg<String> location,
    RefTo<GoogleComputeNetwork>? vpc,
    TfArg<String>? router,
    EdgecontainerVpnConnectionVpcProject? vpcProject,
    TfArg<bool>? enableHighAvailability,
    TfArg<String>? natGatewayIp,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'cluster': cluster.encodeAs('id'),
           'location': location,
           'vpc': ?vpc?.encodeAs('name'),
           'router': ?router,
           if (vpcProject != null)
             'vpc_project': TfArg.literal(vpcProject.encode()),
           'enable_high_availability': ?enableHighAvailability,
           'nat_gateway_ip': ?natGatewayIp,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_edgecontainer_vpn_connection';

  @override
  Set<String> get sensitiveFields => _googleEdgecontainerVpnConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleEdgecontainerVpnConnection>`.
  RefTo<GoogleEdgecontainerVpnConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `details` attribute.
  TfRef<List<Map<String, Object?>>> get details =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'details');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `cluster` attribute.
  TfRef<String> get cluster => TfRef.attribute<String>(this, 'cluster');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `enable_high_availability` attribute.
  TfRef<bool> get enableHighAvailability =>
      TfRef.attribute<bool>(this, 'enable_high_availability');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `nat_gateway_ip` attribute.
  TfRef<String> get natGatewayIp =>
      TfRef.attribute<String>(this, 'nat_gateway_ip');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `router` attribute.
  TfRef<String> get router => TfRef.attribute<String>(this, 'router');

  /// Reference to `vpc` attribute.
  TfRef<String> get vpc => TfRef.attribute<String>(this, 'vpc');
}
