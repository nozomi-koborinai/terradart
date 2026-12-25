// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance.dart' show GoogleComputeInstance;
import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../redis/google_redis_cluster.dart' show GoogleRedisCluster;
import '../redis/google_redis_instance.dart' show GoogleRedisInstance;

/// Sensitive field paths for `google_network_management_connectivity_test`.
const Set<String> _googleNetworkManagementConnectivityTestSensitive =
    <String>{};

/// Typed helper for the `destination` block of
/// `google_network_management_connectivity_test` (derived from provider schema).
@immutable
final class NetworkManagementConnectivityTestDestination {
  const NetworkManagementConnectivityTestDestination({
    this.cloudSqlInstance,
    this.forwardingRule,
    this.fqdn,
    this.gkeMasterCluster,
    this.gkePod,
    this.instance,
    this.ipAddress,
    this.network,
    this.networkType,
    this.port,
    this.projectId,
    this.redisCluster,
    this.redisInstance,
  });

  final TfArg<String>? cloudSqlInstance;

  final TfArg<String>? forwardingRule;

  final TfArg<String>? fqdn;

  final TfArg<String>? gkeMasterCluster;

  final TfArg<String>? gkePod;

  final RefTo<GoogleComputeInstance>? instance;

  final TfArg<String>? ipAddress;

  final RefTo<GoogleComputeNetwork>? network;

  final NetworkManagementConnectivityTestDestinationNetworkType? networkType;

  final TfArg<num>? port;

  final TfArg<String>? projectId;

  final RefTo<GoogleRedisCluster>? redisCluster;

  final RefTo<GoogleRedisInstance>? redisInstance;

  @internal
  Map<String, Object?> encode() => {
    'cloud_sql_instance': ?cloudSqlInstance?.toTfJson(),
    'forwarding_rule': ?forwardingRule?.toTfJson(),
    'fqdn': ?fqdn?.toTfJson(),
    'gke_master_cluster': ?gkeMasterCluster?.toTfJson(),
    'gke_pod': ?gkePod?.toTfJson(),
    'instance': ?instance?.encodeAs('id').toTfJson(),
    'ip_address': ?ipAddress?.toTfJson(),
    'network': ?network?.encodeAs('id').toTfJson(),
    'network_type': ?networkType?.toTfJson(),
    'port': ?port?.toTfJson(),
    'project_id': ?projectId?.toTfJson(),
    'redis_cluster': ?redisCluster?.encodeAs('id').toTfJson(),
    'redis_instance': ?redisInstance?.encodeAs('id').toTfJson(),
  };
}

/// `network_type` — derived from the provider schema description.
extension type const NetworkManagementConnectivityTestDestinationNetworkType._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkManagementConnectivityTestDestinationNetworkType.variable(String name)
    : this._(TfArg.variable(name));
  NetworkManagementConnectivityTestDestinationNetworkType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkManagementConnectivityTestDestinationNetworkType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const gcpNetwork =
      NetworkManagementConnectivityTestDestinationNetworkType._(
        TfArgLiteral('GCP_NETWORK'),
      );
  static const nonGcpNetwork =
      NetworkManagementConnectivityTestDestinationNetworkType._(
        TfArgLiteral('NON_GCP_NETWORK'),
      );
  static const internet =
      NetworkManagementConnectivityTestDestinationNetworkType._(
        TfArgLiteral('INTERNET'),
      );

  static const List<NetworkManagementConnectivityTestDestinationNetworkType>
  values = [gcpNetwork, nonGcpNetwork, internet];
}

/// Typed helper for the `source` block of
/// `google_network_management_connectivity_test` (derived from provider schema).
@immutable
final class NetworkManagementConnectivityTestSource {
  const NetworkManagementConnectivityTestSource({
    this.cloudSqlInstance,
    this.gkeMasterCluster,
    this.instance,
    this.ipAddress,
    this.network,
    this.networkType,
    this.port,
    this.projectId,
    this.appEngineVersion,
    this.cloudFunction,
    this.cloudRunRevision,
  });

  final TfArg<String>? cloudSqlInstance;

  final TfArg<String>? gkeMasterCluster;

  final RefTo<GoogleComputeInstance>? instance;

  final TfArg<String>? ipAddress;

  final RefTo<GoogleComputeNetwork>? network;

  final NetworkManagementConnectivityTestSourceNetworkType? networkType;

  final TfArg<num>? port;

  final TfArg<String>? projectId;

  final NetworkManagementConnectivityTestAppEngineVersion? appEngineVersion;

  final NetworkManagementConnectivityTestCloudFunction? cloudFunction;

  final NetworkManagementConnectivityTestCloudRunRevision? cloudRunRevision;

  @internal
  Map<String, Object?> encode() => {
    'cloud_sql_instance': ?cloudSqlInstance?.toTfJson(),
    'gke_master_cluster': ?gkeMasterCluster?.toTfJson(),
    'instance': ?instance?.encodeAs('id').toTfJson(),
    'ip_address': ?ipAddress?.toTfJson(),
    'network': ?network?.encodeAs('id').toTfJson(),
    'network_type': ?networkType?.toTfJson(),
    'port': ?port?.toTfJson(),
    'project_id': ?projectId?.toTfJson(),
    'app_engine_version': ?appEngineVersion?.encode(),
    'cloud_function': ?cloudFunction?.encode(),
    'cloud_run_revision': ?cloudRunRevision?.encode(),
  };
}

/// `network_type` — derived from the provider schema description.
extension type const NetworkManagementConnectivityTestSourceNetworkType._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkManagementConnectivityTestSourceNetworkType.variable(String name)
    : this._(TfArg.variable(name));
  NetworkManagementConnectivityTestSourceNetworkType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkManagementConnectivityTestSourceNetworkType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const gcpNetwork =
      NetworkManagementConnectivityTestSourceNetworkType._(
        TfArgLiteral('GCP_NETWORK'),
      );
  static const nonGcpNetwork =
      NetworkManagementConnectivityTestSourceNetworkType._(
        TfArgLiteral('NON_GCP_NETWORK'),
      );

  static const List<NetworkManagementConnectivityTestSourceNetworkType> values =
      [gcpNetwork, nonGcpNetwork];
}

/// Typed helper for the `source.app_engine_version` block of
/// `google_network_management_connectivity_test` (derived from provider schema).
@immutable
final class NetworkManagementConnectivityTestAppEngineVersion {
  const NetworkManagementConnectivityTestAppEngineVersion({this.uri});

  final TfArg<String>? uri;

  @internal
  Map<String, Object?> encode() => {'uri': ?uri?.toTfJson()};
}

/// Typed helper for the `source.cloud_function` block of
/// `google_network_management_connectivity_test` (derived from provider schema).
@immutable
final class NetworkManagementConnectivityTestCloudFunction {
  const NetworkManagementConnectivityTestCloudFunction({this.uri});

  final TfArg<String>? uri;

  @internal
  Map<String, Object?> encode() => {'uri': ?uri?.toTfJson()};
}

/// Typed helper for the `source.cloud_run_revision` block of
/// `google_network_management_connectivity_test` (derived from provider schema).
@immutable
final class NetworkManagementConnectivityTestCloudRunRevision {
  const NetworkManagementConnectivityTestCloudRunRevision({this.uri});

  final TfArg<String>? uri;

  @internal
  Map<String, Object?> encode() => {'uri': ?uri?.toTfJson()};
}

/// Factory wrapper for `google_network_management_connectivity_test`.
///
/// A connectivity test are a static analysis of your resource configurations
/// that enables you to evaluate connectivity to and from Google Cloud resources
/// in your Virtual Private Cloud (VPC) network.
///
/// Network Management connectivity test — probes reachability between a
/// [source] and [destination] endpoint (IP, FQDN, GCE instance, etc.).
///
/// Enable `networkmanagement.googleapis.com` before apply.
///
/// Example:
/// ```dart
/// GoogleNetworkManagementConnectivityTest(
///   'dns_probe',
///   name: TfArg.literal('dns-probe'),
///   protocol: TfArg.literal('TCP'),
///   source: NetworkManagementConnectivityTestSource(
///     ipAddress: TfArg.literal('10.0.0.1'),
///     port: TfArg.literal(53),
///   ),
///   destination: NetworkManagementConnectivityTestDestination(
///     ipAddress: TfArg.literal('8.8.8.8'),
///     port: TfArg.literal(53),
///   ),
/// );
/// ```
final class GoogleNetworkManagementConnectivityTest extends Resource {
  GoogleNetworkManagementConnectivityTest(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? protocol,
    required NetworkManagementConnectivityTestSource source,
    required NetworkManagementConnectivityTestDestination destination,
    TfArg<String>? description,
    TfArg<String>? project,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<bool>? bypassFirewallChecks,
    TfArg<List<String>>? relatedProjects,
    TfArg<bool>? roundTrip,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'protocol': ?protocol,
           'source': TfArg.literal(source.encode()),
           'destination': TfArg.literal(destination.encode()),
           'description': ?description,
           'project': ?project,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'bypass_firewall_checks': ?bypassFirewallChecks,
           'related_projects': ?relatedProjects,
           'round_trip': ?roundTrip,
         },
       );

  static const String tfType = 'google_network_management_connectivity_test';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkManagementConnectivityTestSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkManagementConnectivityTest>`.
  RefTo<GoogleNetworkManagementConnectivityTest> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `bypass_firewall_checks` attribute.
  TfRef<bool> get bypassFirewallChecks =>
      TfRef.attribute<bool>(this, 'bypass_firewall_checks');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `protocol` attribute.
  TfRef<String> get protocol => TfRef.attribute<String>(this, 'protocol');

  /// Reference to `related_projects` attribute.
  TfRef<List<String>> get relatedProjects =>
      TfRef.attribute<List<String>>(this, 'related_projects');

  /// Reference to `round_trip` attribute.
  TfRef<bool> get roundTrip => TfRef.attribute<bool>(this, 'round_trip');

  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
