// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../certificate_manager/google_certificate_manager_trust_config.dart'
    show GoogleCertificateManagerTrustConfig;
import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_network_attachment.dart'
    show GoogleComputeNetworkAttachment;

/// Sensitive field paths for `google_network_services_agent_connectivity_template`.
const Set<String> _googleNetworkServicesAgentConnectivityTemplateSensitive =
    <String>{};

/// Network Services Agent Connectivity Template Access enum for `access_path`.
extension type const NetworkServicesAgentConnectivityTemplateAccessPath._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentConnectivityTemplateAccessPath.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentConnectivityTemplateAccessPath.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesAgentConnectivityTemplateAccessPath.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const clientToAgent =
      NetworkServicesAgentConnectivityTemplateAccessPath._(
        TfArgLiteral('CLIENT_TO_AGENT'),
      );
  static const agentToAnywhere =
      NetworkServicesAgentConnectivityTemplateAccessPath._(
        TfArgLiteral('AGENT_TO_ANYWHERE'),
      );

  static const List<NetworkServicesAgentConnectivityTemplateAccessPath> values =
      [clientToAgent, agentToAnywhere];
}

/// Network Services Agent Connectivity Template Access enum for `access_types`.
extension type const NetworkServicesAgentConnectivityTemplateAccessTypes._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentConnectivityTemplateAccessTypes.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentConnectivityTemplateAccessTypes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkServicesAgentConnectivityTemplateAccessTypes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  NetworkServicesAgentConnectivityTemplateAccessTypes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const public = NetworkServicesAgentConnectivityTemplateAccessTypes._(
    TfArgLiteral('PUBLIC'),
  );
  static const private = NetworkServicesAgentConnectivityTemplateAccessTypes._(
    TfArgLiteral('PRIVATE'),
  );

  static const List<NetworkServicesAgentConnectivityTemplateAccessTypes>
  values = [public, private];
}

/// Network Services Agent Connectivity Template Agent enum for `agent_compute`.
extension type const NetworkServicesAgentConnectivityTemplateAgentCompute._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentConnectivityTemplateAgentCompute.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentConnectivityTemplateAgentCompute.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkServicesAgentConnectivityTemplateAgentCompute.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const gke = NetworkServicesAgentConnectivityTemplateAgentCompute._(
    TfArgLiteral('GKE'),
  );
  static const cloudRun =
      NetworkServicesAgentConnectivityTemplateAgentCompute._(
        TfArgLiteral('CLOUD_RUN'),
      );
  static const borg = NetworkServicesAgentConnectivityTemplateAgentCompute._(
    TfArgLiteral('BORG'),
  );
  static const gceVm = NetworkServicesAgentConnectivityTemplateAgentCompute._(
    TfArgLiteral('GCE_VM'),
  );

  static const List<NetworkServicesAgentConnectivityTemplateAgentCompute>
  values = [gke, cloudRun, borg, gceVm];
}

/// Network Services Agent Connectivity Template Deployment enum for `deployment_model`.
extension type const NetworkServicesAgentConnectivityTemplateDeploymentModel._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentConnectivityTemplateDeploymentModel.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentConnectivityTemplateDeploymentModel.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkServicesAgentConnectivityTemplateDeploymentModel.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const centralized =
      NetworkServicesAgentConnectivityTemplateDeploymentModel._(
        TfArgLiteral('CENTRALIZED'),
      );
  static const ambient =
      NetworkServicesAgentConnectivityTemplateDeploymentModel._(
        TfArgLiteral('AMBIENT'),
      );

  static const List<NetworkServicesAgentConnectivityTemplateDeploymentModel>
  values = [centralized, ambient];
}

/// Typed helper for the `egress_network_config` block of
/// `google_network_services_agent_connectivity_template` (derived from provider schema).
@immutable
final class NetworkServicesAgentConnectivityTemplateEgressNetworkConfig {
  const NetworkServicesAgentConnectivityTemplateEgressNetworkConfig({
    this.networkAttachment,
    this.vpcEgress,
    this.dnsPeeringConfig,
    this.tlsConfig,
  });

  final RefTo<GoogleComputeNetworkAttachment>? networkAttachment;

  final NetworkServicesAgentConnectivityTemplateVpcEgress? vpcEgress;

  final NetworkServicesAgentConnectivityTemplateDnsPeeringConfig?
  dnsPeeringConfig;

  final NetworkServicesAgentConnectivityTemplateTlsConfig? tlsConfig;

  @internal
  Map<String, Object?> encode() => {
    'network_attachment': ?networkAttachment?.encodeAs('id').toTfJson(),
    'vpc_egress': ?vpcEgress?.toTfJson(),
    'dns_peering_config': ?dnsPeeringConfig?.encode(),
    'tls_config': ?tlsConfig?.encode(),
  };
}

/// `vpc_egress` — derived from the provider schema description.
extension type const NetworkServicesAgentConnectivityTemplateVpcEgress._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentConnectivityTemplateVpcEgress.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentConnectivityTemplateVpcEgress.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesAgentConnectivityTemplateVpcEgress.arg(TfArg<String> arg)
    : this._(arg);

  static const allTraffic = NetworkServicesAgentConnectivityTemplateVpcEgress._(
    TfArgLiteral('ALL_TRAFFIC'),
  );
  static const privateRangesOnly =
      NetworkServicesAgentConnectivityTemplateVpcEgress._(
        TfArgLiteral('PRIVATE_RANGES_ONLY'),
      );

  static const List<NetworkServicesAgentConnectivityTemplateVpcEgress> values =
      [allTraffic, privateRangesOnly];
}

/// Typed helper for the `egress_network_config.dns_peering_config` block of
/// `google_network_services_agent_connectivity_template` (derived from provider schema).
@immutable
final class NetworkServicesAgentConnectivityTemplateDnsPeeringConfig {
  const NetworkServicesAgentConnectivityTemplateDnsPeeringConfig({
    this.domain,
    this.domains,
    required this.targetNetwork,
  });

  final TfArg<String>? domain;

  final TfArg<List<String>>? domains;

  final RefTo<GoogleComputeNetwork> targetNetwork;

  @internal
  Map<String, Object?> encode() => {
    'domain': ?domain?.toTfJson(),
    'domains': ?domains?.toTfJson(),
    'target_network': targetNetwork.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `egress_network_config.tls_config` block of
/// `google_network_services_agent_connectivity_template` (derived from provider schema).
@immutable
final class NetworkServicesAgentConnectivityTemplateTlsConfig {
  const NetworkServicesAgentConnectivityTemplateTlsConfig({
    required this.additionalRoots,
    this.trustConfig,
  });

  final NetworkServicesAgentConnectivityTemplateAdditionalRoots additionalRoots;

  final RefTo<GoogleCertificateManagerTrustConfig>? trustConfig;

  @internal
  Map<String, Object?> encode() => {
    'additional_roots': additionalRoots.toTfJson(),
    'trust_config': ?trustConfig?.encodeAs('id').toTfJson(),
  };
}

/// `additional_roots` — derived from the provider schema description.
extension type const NetworkServicesAgentConnectivityTemplateAdditionalRoots._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesAgentConnectivityTemplateAdditionalRoots.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesAgentConnectivityTemplateAdditionalRoots.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkServicesAgentConnectivityTemplateAdditionalRoots.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const noAdditionalRoots =
      NetworkServicesAgentConnectivityTemplateAdditionalRoots._(
        TfArgLiteral('NO_ADDITIONAL_ROOTS'),
      );
  static const publiclyTrustedRoots =
      NetworkServicesAgentConnectivityTemplateAdditionalRoots._(
        TfArgLiteral('PUBLICLY_TRUSTED_ROOTS'),
      );

  static const List<NetworkServicesAgentConnectivityTemplateAdditionalRoots>
  values = [noAdditionalRoots, publiclyTrustedRoots];
}

/// Factory wrapper for `google_network_services_agent_connectivity_template`.
///
/// AgentConnectivityTemplate represents a reusable network configuration.
final class GoogleNetworkServicesAgentConnectivityTemplate extends Resource {
  GoogleNetworkServicesAgentConnectivityTemplate(
    super.localName, {
    required TfArg<String> agentConnectivityTemplateId,
    required TfArg<String> location,
    required NetworkServicesAgentConnectivityTemplateAccessPath accessPath,
    List<NetworkServicesAgentConnectivityTemplateAccessTypes>? accessTypes,
    NetworkServicesAgentConnectivityTemplateEgressNetworkConfig?
    egressNetworkConfig,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    NetworkServicesAgentConnectivityTemplateAgentCompute? agentCompute,
    NetworkServicesAgentConnectivityTemplateDeploymentModel? deploymentModel,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'agent_connectivity_template_id': agentConnectivityTemplateId,
           'location': location,
           'access_path': accessPath,
           'access_types': ?accessTypes?.encode(),
           if (egressNetworkConfig != null)
             'egress_network_config': TfArg.literal(
               egressNetworkConfig.encode(),
             ),
           'description': ?description,
           'labels': ?labels,
           'agent_compute': ?agentCompute,
           'deployment_model': ?deploymentModel,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_network_services_agent_connectivity_template';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesAgentConnectivityTemplateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesAgentConnectivityTemplate>`.
  RefTo<GoogleNetworkServicesAgentConnectivityTemplate> get ref =>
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

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `access_path` attribute.
  TfRef<String> get accessPath => TfRef.attribute<String>(this, 'access_path');

  /// Reference to `access_types` attribute.
  TfRef<List<String>> get accessTypes =>
      TfRef.attribute<List<String>>(this, 'access_types');

  /// Reference to `agent_compute` attribute.
  TfRef<String> get agentCompute =>
      TfRef.attribute<String>(this, 'agent_compute');

  /// Reference to `agent_connectivity_template_id` attribute.
  TfRef<String> get agentConnectivityTemplateId =>
      TfRef.attribute<String>(this, 'agent_connectivity_template_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `deployment_model` attribute.
  TfRef<String> get deploymentModel =>
      TfRef.attribute<String>(this, 'deployment_model');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
