// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../network/google_network_connectivity_hub.dart'
    show GoogleNetworkConnectivityHub;
import '../network/google_network_services_multicast_domain_group.dart'
    show GoogleNetworkServicesMulticastDomainGroup;

/// Sensitive field paths for `google_network_services_multicast_domain`.
const Set<String> _googleNetworkServicesMulticastDomainSensitive = <String>{};

/// Typed helper for the `connection_config` block of
/// `google_network_services_multicast_domain` (derived from provider schema).
@immutable
final class NetworkServicesMulticastDomainConnectionConfig {
  const NetworkServicesMulticastDomainConnectionConfig({
    required this.connectionType,
    this.nccHub,
  });

  final NetworkServicesMulticastDomainConnectionType connectionType;

  final RefTo<GoogleNetworkConnectivityHub>? nccHub;

  @internal
  Map<String, Object?> encode() => {
    'connection_type': connectionType.toTfJson(),
    'ncc_hub': ?nccHub?.encodeAs('id').toTfJson(),
  };
}

/// `connection_type` — derived from the provider schema description.
extension type const NetworkServicesMulticastDomainConnectionType._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesMulticastDomainConnectionType.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesMulticastDomainConnectionType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesMulticastDomainConnectionType.arg(TfArg<String> arg)
    : this._(arg);

  static const ncc = NetworkServicesMulticastDomainConnectionType._(
    TfArgLiteral('NCC'),
  );
  static const sameVpc = NetworkServicesMulticastDomainConnectionType._(
    TfArgLiteral('SAME_VPC'),
  );

  static const List<NetworkServicesMulticastDomainConnectionType> values = [
    ncc,
    sameVpc,
  ];
}

/// Typed helper for the `ull_multicast_domain` block of
/// `google_network_services_multicast_domain` (derived from provider schema).
@immutable
final class NetworkServicesMulticastDomainUllMulticastDomain {
  const NetworkServicesMulticastDomainUllMulticastDomain({
    this.preconfiguredUllDomain,
  });

  final TfArg<String>? preconfiguredUllDomain;

  @internal
  Map<String, Object?> encode() => {
    'preconfigured_ull_domain': ?preconfiguredUllDomain?.toTfJson(),
  };
}

/// Factory wrapper for `google_network_services_multicast_domain`.
///
/// Create a multicast domain in the current project.
///
/// Network Services **multicast domain** — Cloud Multicast reliability domain.
///
/// **Cost / apply:** gcp-cost: no Cloud Billing Catalog SKU (Networking
/// `E505-1604-58F8` list_skus keyword multicast / "Cloud Multicast" → 0; no
/// dedicated Multicast service). Docs
/// (https://cloud.google.com/vpc/docs/multicast): multicast infrastructure
/// is billed to admin projects with **domain activations** — billing starts
/// when a domain activation is created; plus multicast data processing on
/// consumer projects (and NCC Advanced Data Networking for producer→infra
/// traffic). Allowlisted GA product. billing-behavior: existence / usage
/// billed from activation. **Never** wire into apply-smoke.
final class GoogleNetworkServicesMulticastDomain extends Resource {
  GoogleNetworkServicesMulticastDomain(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> multicastDomainId,
    required RefTo<GoogleComputeNetwork> adminNetwork,
    required NetworkServicesMulticastDomainConnectionConfig connectionConfig,
    RefTo<GoogleNetworkServicesMulticastDomainGroup>? multicastDomainGroup,
    NetworkServicesMulticastDomainUllMulticastDomain? ullMulticastDomain,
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
           'multicast_domain_id': multicastDomainId,
           'admin_network': adminNetwork.encodeAs('id'),
           'connection_config': TfArg.literal(connectionConfig.encode()),
           'multicast_domain_group': ?multicastDomainGroup?.encodeAs('id'),
           if (ullMulticastDomain != null)
             'ull_multicast_domain': TfArg.literal(ullMulticastDomain.encode()),
           'description': ?description,
           'labels': ?labels,
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_network_services_multicast_domain';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesMulticastDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesMulticastDomain>`.
  RefTo<GoogleNetworkServicesMulticastDomain> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `state` attribute.
  TfRef<List<Map<String, Object?>>> get state =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `unique_id` attribute.
  TfRef<String> get uniqueId => TfRef.attribute<String>(this, 'unique_id');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `admin_network` attribute.
  TfRef<String> get adminNetwork =>
      TfRef.attribute<String>(this, 'admin_network');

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

  /// Reference to `multicast_domain_group` attribute.
  TfRef<String> get multicastDomainGroup =>
      TfRef.attribute<String>(this, 'multicast_domain_group');

  /// Reference to `multicast_domain_id` attribute.
  TfRef<String> get multicastDomainId =>
      TfRef.attribute<String>(this, 'multicast_domain_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
