// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_network_attachment.dart'
    show GoogleComputeNetworkAttachment;
import '../network/google_network_services_agent_connectivity_template.dart'
    show GoogleNetworkServicesAgentConnectivityTemplate;

/// Sensitive field paths for `google_network_services_agent_gateway`.
const Set<String> _googleNetworkServicesAgentGatewaySensitive = <String>{};

/// Network Services Agent Gateway enum for `protocols`.
extension type const NetworkServicesAgentGatewayProtocols._(TfArg<String> _)
    implements TfArg<String> {
  NetworkServicesAgentGatewayProtocols.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentGatewayProtocols.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesAgentGatewayProtocols.arg(TfArg<String> arg)
    : this._(arg);
  NetworkServicesAgentGatewayProtocols.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const mcp = NetworkServicesAgentGatewayProtocols._(
    TfArgLiteral('MCP'),
  );

  static const List<NetworkServicesAgentGatewayProtocols> values = [mcp];
}

/// `governed_access_path` under `google_managed`.
extension type const NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath.variable(
    String name,
  ) : this._(TfArg.variable(name));
  NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const agentToAnywhere =
      NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath._(
        TfArgLiteral('AGENT_TO_ANYWHERE'),
      );
  static const clientToAgent =
      NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath._(
        TfArgLiteral('CLIENT_TO_AGENT'),
      );

  static const List<NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath>
  values = [agentToAnywhere, clientToAgent];
}

/// Exactly one of google_managed / self_managed (MM `exactly_one_of`).
sealed class NetworkServicesAgentGatewayDeployment {
  const NetworkServicesAgentGatewayDeployment();

  /// `google_managed` — proxy orchestrated in a Google tenant project.
  const factory NetworkServicesAgentGatewayDeployment.googleManaged(
    NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath
    governedAccessPath,
  ) = NetworkServicesAgentGatewayGoogleManaged;

  /// `self_managed` — attach an existing networking proxy in-project.
  const factory NetworkServicesAgentGatewayDeployment.selfManaged(
    TfArg<String> resourceUri,
  ) = NetworkServicesAgentGatewaySelfManaged;

  @internal
  String get blockKey;
  @internal
  Map<String, Object?> encode();
}

/// `google_managed` — proxy orchestrated in a Google tenant project.
@immutable
final class NetworkServicesAgentGatewayGoogleManaged
    extends NetworkServicesAgentGatewayDeployment {
  const NetworkServicesAgentGatewayGoogleManaged(this.governedAccessPath);

  final NetworkServicesAgentGatewayGoogleManagedGovernedAccessPath
  governedAccessPath;

  @override
  @internal
  String get blockKey => 'google_managed';

  @override
  @internal
  Map<String, Object?> encode() => {
    'governed_access_path': governedAccessPath.toTfJson(),
  };
}

/// `self_managed` — attach an existing networking proxy in-project.
@immutable
final class NetworkServicesAgentGatewaySelfManaged
    extends NetworkServicesAgentGatewayDeployment {
  const NetworkServicesAgentGatewaySelfManaged(this.resourceUri);

  final TfArg<String> resourceUri;

  @override
  @internal
  String get blockKey => 'self_managed';

  @override
  @internal
  Map<String, Object?> encode() => {'resource_uri': resourceUri.toTfJson()};
}

/// Typed helper for the `network_config` block of
/// `google_network_services_agent_gateway` (derived from provider schema).
@immutable
final class NetworkServicesAgentGatewayNetworkConfig {
  const NetworkServicesAgentGatewayNetworkConfig({
    this.dnsPeeringConfig,
    required this.egress,
  });

  final NetworkServicesAgentGatewayDnsPeeringConfig? dnsPeeringConfig;

  final NetworkServicesAgentGatewayEgress egress;

  @internal
  Map<String, Object?> encode() => {
    'dns_peering_config': ?dnsPeeringConfig?.encode(),
    'egress': egress.encode(),
  };
}

/// Typed helper for the `network_config.dns_peering_config` block of
/// `google_network_services_agent_gateway` (derived from provider schema).
@immutable
final class NetworkServicesAgentGatewayDnsPeeringConfig {
  const NetworkServicesAgentGatewayDnsPeeringConfig({
    required this.domains,
    required this.targetNetwork,
    required this.targetProject,
  });

  final TfArg<List<String>> domains;

  final RefTo<GoogleComputeNetwork> targetNetwork;

  final TfArg<String> targetProject;

  @internal
  Map<String, Object?> encode() => {
    'domains': domains.toTfJson(),
    'target_network': targetNetwork.encodeAs('id').toTfJson(),
    'target_project': targetProject.toTfJson(),
  };
}

/// Typed helper for the `network_config.egress` block of
/// `google_network_services_agent_gateway` (derived from provider schema).
@immutable
final class NetworkServicesAgentGatewayEgress {
  const NetworkServicesAgentGatewayEgress({required this.networkAttachment});

  final RefTo<GoogleComputeNetworkAttachment> networkAttachment;

  @internal
  Map<String, Object?> encode() => {
    'network_attachment': networkAttachment.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_network_services_agent_gateway`.
///
/// AgentGateway represents the agent gateway resource.
///
/// Network Services **Agent Gateway** — ingress for Agent Identity /
/// Agent Registry traffic. Pass exactly one
/// [NetworkServicesAgentGatewayDeployment]:
/// - [NetworkServicesAgentGatewayGoogleManaged] — Google-orchestrated
///   proxy (`governedAccessPath`: `AGENT_TO_ANYWHERE` /
///   `CLIENT_TO_AGENT`).
/// - [NetworkServicesAgentGatewaySelfManaged] — attach an existing
///   Application LB / Secure Web Proxy via `resourceUri`.
///
/// **Cost / apply:** gcp-cost: Networking `E505-1604-58F8` and Vertex AI
/// `C7E2-9256-1C43` list_skus keyword=Agent/Agent Gateway → 0 dedicated
/// SKUs. billing-behavior: google_managed provisions a tenant-project
/// proxy; self_managed attaches to existing SWG/LB (SWG sibling
/// `google_network_services_gateway` is never_apply at **$1.25/h**).
/// Needs network attachment + Agent Registry URI scaffolding — not
/// standalone-project applyable on terradart-validate. Ships
/// `never_apply` / `tool/example_debt.yaml`.
///
/// Enable `networkservices.googleapis.com` (and Agent Registry) before
/// apply.
final class GoogleNetworkServicesAgentGateway extends Resource {
  GoogleNetworkServicesAgentGateway(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required NetworkServicesAgentGatewayDeployment deployment,
    TfArg<String>? description,
    List<NetworkServicesAgentGatewayProtocols>? protocols,
    TfArg<List<String>>? registries,
    NetworkServicesAgentGatewayNetworkConfig? networkConfig,
    TfArg<Map<String, String>>? labels,
    RefTo<GoogleNetworkServicesAgentConnectivityTemplate>?
    agentConnectivityTemplate,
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
           'location': location,
           'description': ?description,
           'protocols': ?protocols?.encode(),
           'registries': ?registries,
           if (networkConfig != null)
             'network_config': TfArg.literal(networkConfig.encode()),
           'labels': ?labels,
           'agent_connectivity_template': ?agentConnectivityTemplate?.encodeAs(
             'id',
           ),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           deployment.blockKey: TfArg.literal([deployment.encode()]),
         },
       );

  static const String tfType = 'google_network_services_agent_gateway';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesAgentGatewaySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesAgentGateway>`.
  RefTo<GoogleNetworkServicesAgentGateway> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `agent_gateway_card` attribute.
  TfRef<List<Map<String, Object?>>> get agentGatewayCard =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'agent_gateway_card');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `agent_connectivity_template` attribute.
  TfRef<String> get agentConnectivityTemplate =>
      TfRef.attribute<String>(this, 'agent_connectivity_template');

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

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `protocols` attribute.
  TfRef<List<String>> get protocols =>
      TfRef.attribute<List<String>>(this, 'protocols');

  /// Reference to `registries` attribute.
  TfRef<List<String>> get registries =>
      TfRef.attribute<List<String>>(this, 'registries');
}
