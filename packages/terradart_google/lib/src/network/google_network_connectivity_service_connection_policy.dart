// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;

/// Sensitive field paths for `google_network_connectivity_service_connection_policy`.
const Set<String> _googleNetworkConnectivityServiceConnectionPolicySensitive =
    <String>{};

/// Typed helper for the `psc_config` block of
/// `google_network_connectivity_service_connection_policy` (derived from provider schema).
@immutable
final class NetworkConnectivityServiceConnectionPolicyPscConfig {
  const NetworkConnectivityServiceConnectionPolicyPscConfig({
    this.allowedGoogleProducersResourceHierarchyLevel,
    this.limit,
    this.producerInstanceLocation,
    required this.subnetworks,
  });

  final TfArg<List<String>>? allowedGoogleProducersResourceHierarchyLevel;

  final TfArg<String>? limit;

  final NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation?
  producerInstanceLocation;

  final TfArg<List<RefTo<GoogleComputeSubnetwork>>> subnetworks;

  @internal
  Map<String, Object?> encode() => {
    'allowed_google_producers_resource_hierarchy_level':
        ?allowedGoogleProducersResourceHierarchyLevel?.toTfJson(),
    'limit': ?limit?.toTfJson(),
    'producer_instance_location': ?producerInstanceLocation?.toTfJson(),
    'subnetworks': subnetworks.encodeAs('id').toTfJson(),
  };
}

/// `producer_instance_location` — derived from the provider schema description.
extension type const NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation.variable(
    String name,
  ) : this._(TfArg.variable(name));
  NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const producerInstanceLocationUnspecified =
      NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation._(
        TfArgLiteral('PRODUCER_INSTANCE_LOCATION_UNSPECIFIED'),
      );
  static const customResourceHierarchyLevels =
      NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation._(
        TfArgLiteral('CUSTOM_RESOURCE_HIERARCHY_LEVELS'),
      );

  static const List<
    NetworkConnectivityServiceConnectionPolicyProducerInstanceLocation
  >
  values = [producerInstanceLocationUnspecified, customResourceHierarchyLevels];
}

/// Factory wrapper for `google_network_connectivity_service_connection_policy`.
///
/// Manage Service Connection Policies.
///
/// Network Connectivity **service connection policy** — consumer-side PSC
/// policy that authorizes Private Service Connect connections for a
/// producer [serviceClass] into a VPC / subnet set.
///
/// [serviceClass] is a producer-published identifier (not inventable
/// in-stack on a standalone project without an external producer).
///
/// **Cost / apply:** gcp-cost: no Cloud Billing Catalog SKU for the policy
/// (NCC `7BEB-7A51-4223` `list_skus` keyword=connection/service → 0;
/// catalog only lists Partner CCI Managed Transport hourly SKUs).
/// billing-behavior: policy metadata — no existence/hourly charge; PSC
/// data-plane usage bills under ordinary networking. Not
/// standalone-project applyable without a real producer `service_class`.
/// Ships via `tool/example_debt.yaml`.
final class GoogleNetworkConnectivityServiceConnectionPolicy extends Resource {
  GoogleNetworkConnectivityServiceConnectionPolicy(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required RefTo<GoogleComputeNetwork> network,
    required TfArg<String> serviceClass,
    NetworkConnectivityServiceConnectionPolicyPscConfig? pscConfig,
    TfArg<String>? description,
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
           'location': location,
           'network': network.encodeAs('id'),
           'service_class': serviceClass,
           if (pscConfig != null)
             'psc_config': TfArg.literal(pscConfig.encode()),
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_network_connectivity_service_connection_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkConnectivityServiceConnectionPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkConnectivityServiceConnectionPolicy>`.
  RefTo<GoogleNetworkConnectivityServiceConnectionPolicy> get ref =>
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

  /// Reference to `infrastructure` attribute.
  TfRef<String> get infrastructure =>
      TfRef.attribute<String>(this, 'infrastructure');

  /// Reference to `psc_connections` attribute.
  TfRef<List<Map<String, Object?>>> get pscConnections =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'psc_connections');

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

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_class` attribute.
  TfRef<String> get serviceClass =>
      TfRef.attribute<String>(this, 'service_class');
}
