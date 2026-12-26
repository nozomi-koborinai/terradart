// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../managed/google_managed_kafka_cluster.dart'
    show GoogleManagedKafkaCluster;

/// Sensitive field paths for `google_managed_kafka_connect_cluster`.
const Set<String> _googleManagedKafkaConnectClusterSensitive = <String>{};

/// Typed helper for the `capacity_config` block of
/// `google_managed_kafka_connect_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaConnectClusterCapacityConfig {
  const ManagedKafkaConnectClusterCapacityConfig({
    required this.memoryBytes,
    required this.vcpuCount,
  });

  final TfArg<String> memoryBytes;

  final TfArg<String> vcpuCount;

  @internal
  Map<String, Object?> encode() => {
    'memory_bytes': memoryBytes.toTfJson(),
    'vcpu_count': vcpuCount.toTfJson(),
  };
}

/// Typed helper for the `gcp_config` block of
/// `google_managed_kafka_connect_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaConnectClusterGcpConfig {
  const ManagedKafkaConnectClusterGcpConfig({required this.accessConfig});

  final ManagedKafkaConnectClusterAccessConfig accessConfig;

  @internal
  Map<String, Object?> encode() => {'access_config': accessConfig.encode()};
}

/// Typed helper for the `gcp_config.access_config` block of
/// `google_managed_kafka_connect_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaConnectClusterAccessConfig {
  const ManagedKafkaConnectClusterAccessConfig({required this.networkConfigs});

  final List<ManagedKafkaConnectClusterNetworkConfigs> networkConfigs;

  @internal
  Map<String, Object?> encode() => {
    'network_configs': [for (final e in networkConfigs) e.encode()],
  };
}

/// Typed helper for the `gcp_config.access_config.network_configs` block of
/// `google_managed_kafka_connect_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaConnectClusterNetworkConfigs {
  const ManagedKafkaConnectClusterNetworkConfigs({
    this.additionalSubnets,
    this.dnsDomainNames,
    required this.primarySubnet,
  });

  final TfArg<List<String>>? additionalSubnets;

  final TfArg<List<String>>? dnsDomainNames;

  final RefTo<GoogleComputeSubnetwork> primarySubnet;

  @internal
  Map<String, Object?> encode() => {
    'additional_subnets': ?additionalSubnets?.toTfJson(),
    'dns_domain_names': ?dnsDomainNames?.toTfJson(),
    'primary_subnet': primarySubnet.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_managed_kafka_connect_cluster`.
///
/// A Managed Service for Kafka Connect cluster.
///
/// Managed **Kafka Connect** cluster attached to a Kafka cluster.
///
/// **Cost:** Cloud Billing Catalog bills **Managed Kafka Connect Data
/// Compute Units** (us-central1 SKU `12FB-6837-84CF` **$0.12/h**) while
/// the Connect cluster exists. Destroy stops compute charges. Covered
/// by `managed_kafka_quickstart`.
///
/// Requires [capacityConfig] and [gcpConfig] (primary subnet). Enable
/// `managedkafka.googleapis.com` via [GoogleProjectService] before apply.
///
/// Example:
/// ```dart
/// final subnet = add(GoogleComputeSubnetwork(
///   'subnet',
///   name: .literal('subnet'),
///   network: add(GoogleComputeNetwork('vpc', name: .literal('vpc'))).ref,
/// ));
/// final cluster = add(GoogleManagedKafkaCluster(
///   'cluster',
///   clusterId: .literal('cluster'),
///   location: .literal('us-central1'),
///   capacityConfig: ManagedKafkaClusterCapacityConfig(
///     vcpuCount: .literal('3'),
///     memoryBytes: .literal('3221225472'),
///   ),
///   gcpConfig: ManagedKafkaClusterGcpConfig(
///     accessConfig: ManagedKafkaClusterAccessConfig(
///       networkConfigs: [
///         ManagedKafkaClusterNetworkConfigs(subnet: subnet.ref),
///       ],
///     ),
///   ),
/// ));
/// GoogleManagedKafkaConnectCluster(
///   'connect',
///   connectClusterId: TfArg.literal('terradart-connect'),
///   kafkaCluster: cluster.ref,
///   location: TfArg.literal('us-central1'),
///   capacityConfig: ManagedKafkaConnectClusterCapacityConfig(
///     vcpuCount: TfArg.literal('3'),
///     memoryBytes: TfArg.literal('3221225472'),
///   ),
///   gcpConfig: ManagedKafkaConnectClusterGcpConfig(
///     accessConfig: .new(
///       networkConfigs: [
///         .new(
///           primarySubnet: subnet.ref,
///         ),
///       ],
///     ),
///   ),
/// );
/// ```
final class GoogleManagedKafkaConnectCluster extends Resource {
  GoogleManagedKafkaConnectCluster(
    super.localName, {
    required TfArg<String> connectClusterId,
    required RefTo<GoogleManagedKafkaCluster> kafkaCluster,
    required TfArg<String> location,
    required ManagedKafkaConnectClusterCapacityConfig capacityConfig,
    required ManagedKafkaConnectClusterGcpConfig gcpConfig,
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
           'connect_cluster_id': connectClusterId,
           'kafka_cluster': kafkaCluster.encodeAs('id'),
           'location': location,
           'capacity_config': TfArg.literal(capacityConfig.encode()),
           'gcp_config': TfArg.literal(gcpConfig.encode()),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_managed_kafka_connect_cluster';

  @override
  Set<String> get sensitiveFields => _googleManagedKafkaConnectClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleManagedKafkaConnectCluster>`.
  RefTo<GoogleManagedKafkaConnectCluster> get ref => RefTo.of(this);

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
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `connect_cluster_id` attribute.
  TfRef<String> get connectClusterId =>
      TfRef.attribute<String>(this, 'connect_cluster_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `kafka_cluster` attribute.
  TfRef<String> get kafkaCluster =>
      TfRef.attribute<String>(this, 'kafka_cluster');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
