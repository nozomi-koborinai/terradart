// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;

/// Sensitive field paths for `google_compute_network_endpoint_group`.
const Set<String> _googleComputeNetworkEndpointGroupSensitive = <String>{};

/// `network_endpoint_type` for `google_compute_network_endpoint_group`.
///
/// Default in the GCP API is [gceVmIpPort], which is the dominant value
/// for L7 LB with VM-backed endpoints (each endpoint is a `(VM IP, port)`
/// pair). [gceVmIp] is used for L4 internal LB with VMs as endpoints
/// (port is implicit). [nonGcpPrivateIpPort] is reserved for **hybrid
/// connectivity** NEGs that point at on-prem / multi-cloud private IPs
/// reachable via Cloud VPN or Interconnect.
///
/// [internetIpPort], [internetFqdnPort], [serverless], and
/// [privateServiceConnect] are accepted by the schema on this zonal
/// resource for completeness, but practical use is rarer than on the
/// global / regional siblings: internet-fronted endpoints are typically
/// modeled with `GoogleComputeGlobalNetworkEndpointGroup`, while
/// Serverless and PSC endpoints are typically modeled with
/// `GoogleComputeRegionNetworkEndpointGroup`. Prefer those resources
/// for the dominant patterns; reach for the zonal variants only when
/// you have a specific zonal-scoped use case.
extension type const NetworkEndpointGroupType._(TfArg<String> _)
    implements TfArg<String> {
  NetworkEndpointGroupType.variable(String name) : this._(TfArg.variable(name));
  NetworkEndpointGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkEndpointGroupType.arg(TfArg<String> arg) : this._(arg);

  static const gceVmIpPort = NetworkEndpointGroupType._(
    TfArgLiteral('GCE_VM_IP_PORT'),
  );
  static const gceVmIp = NetworkEndpointGroupType._(TfArgLiteral('GCE_VM_IP'));
  static const nonGcpPrivateIpPort = NetworkEndpointGroupType._(
    TfArgLiteral('NON_GCP_PRIVATE_IP_PORT'),
  );
  static const internetIpPort = NetworkEndpointGroupType._(
    TfArgLiteral('INTERNET_IP_PORT'),
  );
  static const internetFqdnPort = NetworkEndpointGroupType._(
    TfArgLiteral('INTERNET_FQDN_PORT'),
  );
  static const serverless = NetworkEndpointGroupType._(
    TfArgLiteral('SERVERLESS'),
  );
  static const privateServiceConnect = NetworkEndpointGroupType._(
    TfArgLiteral('PRIVATE_SERVICE_CONNECT'),
  );
  static const gceVmIpDedicatedBackend = NetworkEndpointGroupType._(
    TfArgLiteral('GCE_VM_IP_DEDICATED_BACKEND'),
  );

  static const List<NetworkEndpointGroupType> values = [
    gceVmIpPort,
    gceVmIp,
    nonGcpPrivateIpPort,
    internetIpPort,
    internetFqdnPort,
    serverless,
    privateServiceConnect,
    gceVmIpDedicatedBackend,
  ];
}

/// Factory wrapper for `google_compute_network_endpoint_group`.
///
/// Network endpoint groups (NEGs) are zonal resources that represent
/// collections of IP address and port combinations for GCP resources within a
/// single subnet. Each IP address and port combination is called a network
/// endpoint.
///
/// Network endpoint groups can be used as backends in backend services for
/// HTTP(S), TCP proxy, and SSL proxy load balancers. You cannot use NEGs as a
/// backend with internal load balancers. Because NEG backends allow you to
/// specify IP addresses and ports, you can distribute traffic in a granular
/// fashion among applications or containers running within VM instances.
///
/// Recreating a network endpoint group that's in use by another resource will
/// give a `resourceInUseByAnotherResource` error. Use
/// `lifecycle.create_before_destroy` to avoid this type of error.
///
/// Dominant L7 LB pattern: zonal VM-IP+port endpoints in a single subnet,
/// attached to a backend service. For internet-fronted (hybrid) endpoints
/// with no GCP backing VM, see `GoogleComputeGlobalNetworkEndpointGroup`.
/// For regional Serverless / PSC NEGs, see
/// `GoogleComputeRegionNetworkEndpointGroup`.
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - `name`: GCP-internal NEG resource name. Must comply with RFC1035.
/// - `zone`: the zone the NEG (and its member endpoints) lives in.
/// - `network`: the VPC the endpoints belong to. Pass `vpc.ref`.
///
/// When renaming or recreating an in-use NEG, detaching it from the backend
/// service first avoids the `create_before_destroy` cascade to dependents.
///
/// Example (zonal VM-IP+port NEG fronting a regional internal L7 LB):
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final subnet = add(GoogleComputeSubnetwork(
///   'subnet',
///   name: .literal('subnet'),
///   network: vpc.ref,
/// ));
/// final neg = GoogleComputeNetworkEndpointGroup(
///   'app_neg',
///   name: TfArg.literal('app-neg-usc1a'),
///   zone: TfArg.literal('us-central1-a'),
///   network: vpc.ref,
///   subnetwork: subnet.ref,
///   networkEndpointType:
///       NetworkEndpointGroupType.gceVmIpPort,
///   defaultPort: TfArg.literal(8080),
/// );
/// ```
final class GoogleComputeNetworkEndpointGroup extends Resource {
  GoogleComputeNetworkEndpointGroup(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? zone,
    required RefTo<GoogleComputeNetwork> network,
    RefTo<GoogleComputeSubnetwork>? subnetwork,
    NetworkEndpointGroupType? networkEndpointType,
    TfArg<num>? defaultPort,
    TfArg<String>? description,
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
           'zone': ?zone,
           'network': network.encodeAs('id'),
           'subnetwork': ?subnetwork?.encodeAs('id'),
           'network_endpoint_type': ?networkEndpointType,
           'default_port': ?defaultPort,
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_network_endpoint_group';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeNetworkEndpointGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeNetworkEndpointGroup>`.
  RefTo<GoogleComputeNetworkEndpointGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `generated_id` attribute.
  TfRef<num> get generatedId => TfRef.attribute<num>(this, 'generated_id');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `size` attribute.
  TfRef<num> get size => TfRef.attribute<num>(this, 'size');

  /// Reference to `default_port` attribute.
  TfRef<num> get defaultPort => TfRef.attribute<num>(this, 'default_port');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `network_endpoint_type` attribute.
  TfRef<String> get networkEndpointType =>
      TfRef.attribute<String>(this, 'network_endpoint_type');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `subnetwork` attribute.
  TfRef<String> get subnetwork => TfRef.attribute<String>(this, 'subnetwork');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');
}
