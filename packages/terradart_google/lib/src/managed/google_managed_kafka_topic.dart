// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../managed/google_managed_kafka_cluster.dart'
    show GoogleManagedKafkaCluster;

/// Sensitive field paths for `google_managed_kafka_topic`.
const Set<String> _googleManagedKafkaTopicSensitive = <String>{};

/// Factory wrapper for `google_managed_kafka_topic`.
///
/// A Managed Service for Apache Kafka topic. Apache Kafka is a trademark owned
/// by the Apache Software Foundation.
///
/// Kafka **topic** on a [GoogleManagedKafkaCluster].
///
/// **Cost:** no separate Cloud Billing Catalog SKU under Managed Service
/// for Apache Kafka (`9544-7B1C-811D`) — topics are metadata on the parent
/// cluster (cluster compute/storage bills). Covered by
/// `managed_kafka_quickstart`.
///
/// Example:
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final subnet = add(GoogleComputeSubnetwork(
///   'subnet',
///   name: .literal('subnet'),
///   network: vpc.ref,
/// ));
/// final cluster = add(GoogleManagedKafkaCluster(
///   'cluster',
///   clusterId: .literal('cluster'),
///   location: .literal('us-central1'),
///   capacityConfig: ManagedKafkaClusterCapacityConfig(
///     memoryBytes: .literal('3221225472'),
///     vcpuCount: .literal('3'),
///   ),
///   gcpConfig: ManagedKafkaClusterGcpConfig(
///     accessConfig: ManagedKafkaClusterAccessConfig(
///       networkConfigs: [
///         ManagedKafkaClusterNetworkConfigs(subnet: subnet.ref),
///       ],
///     ),
///   ),
/// ));
/// GoogleManagedKafkaTopic(
///   'events',
///   topicId: TfArg.literal('events'),
///   cluster: cluster.ref,
///   location: TfArg.literal('us-central1'),
///   replicationFactor: TfArg.literal(3),
///   partitionCount: TfArg.literal(3),
/// );
/// ```
final class GoogleManagedKafkaTopic extends Resource {
  GoogleManagedKafkaTopic(
    super.localName, {
    required TfArg<String> topicId,
    required RefTo<GoogleManagedKafkaCluster> cluster,
    required TfArg<String> location,
    required TfArg<num> replicationFactor,
    TfArg<num>? partitionCount,
    TfArg<Map<String, String>>? configs,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'topic_id': topicId,
           'cluster': cluster.encodeAs('cluster_id'),
           'location': location,
           'replication_factor': replicationFactor,
           'partition_count': ?partitionCount,
           'configs': ?configs,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_managed_kafka_topic';

  @override
  Set<String> get sensitiveFields => _googleManagedKafkaTopicSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleManagedKafkaTopic>`.
  RefTo<GoogleManagedKafkaTopic> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster` attribute.
  TfRef<String> get cluster => TfRef.attribute<String>(this, 'cluster');

  /// Reference to `configs` attribute.
  TfRef<Map<String, String>> get configs =>
      TfRef.attribute<Map<String, String>>(this, 'configs');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `partition_count` attribute.
  TfRef<num> get partitionCount =>
      TfRef.attribute<num>(this, 'partition_count');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `replication_factor` attribute.
  TfRef<num> get replicationFactor =>
      TfRef.attribute<num>(this, 'replication_factor');

  /// Reference to `topic_id` attribute.
  TfRef<String> get topicId => TfRef.attribute<String>(this, 'topic_id');
}
