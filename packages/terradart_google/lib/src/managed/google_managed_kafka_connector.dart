// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../managed/google_managed_kafka_connect_cluster.dart'
    show GoogleManagedKafkaConnectCluster;

/// Sensitive field paths for `google_managed_kafka_connector`.
const Set<String> _googleManagedKafkaConnectorSensitive = <String>{};

/// Typed helper for the `task_restart_policy` block of
/// `google_managed_kafka_connector` (derived from provider schema).
@immutable
final class ManagedKafkaConnectorTaskRestartPolicy {
  const ManagedKafkaConnectorTaskRestartPolicy({
    this.maximumBackoff,
    this.minimumBackoff,
  });

  final TfArg<String>? maximumBackoff;

  final TfArg<String>? minimumBackoff;

  @internal
  Map<String, Object?> encode() => {
    'maximum_backoff': ?maximumBackoff?.toTfJson(),
    'minimum_backoff': ?minimumBackoff?.toTfJson(),
  };
}

/// Factory wrapper for `google_managed_kafka_connector`.
///
/// A Managed Service for Kafka Connect Connectors.
///
/// Kafka Connect **connector** on a [GoogleManagedKafkaConnectCluster].
///
/// **Cost:** no separate Cloud Billing Catalog SKU — connector config on
/// the parent Connect cluster (Connect DCU bills). Covered by
/// `managed_kafka_quickstart`.
///
/// Example:
/// ```dart
/// final connect = add(GoogleManagedKafkaConnectCluster(
///   'connect',
///   connectClusterId: .literal('connect'),
///   kafkaCluster: .literal('kafka'),
///   location: .literal('us-central1'),
///   capacityConfig: ManagedKafkaConnectClusterCapacityConfig(
///     memoryBytes: .literal('3221225472'),
///     vcpuCount: .literal('3'),
///   ),
///   gcpConfig: ManagedKafkaConnectClusterGcpConfig(
///     accessConfig: .new(
///       networkConfigs: [
///         .new(primarySubnet: .literal('subnet')),
///       ],
///     ),
///   ),
/// ));
/// GoogleManagedKafkaConnector(
///   'sink',
///   connectorId: TfArg.literal('gcs-sink'),
///   connectCluster: connect.ref,
///   location: TfArg.literal('us-central1'),
///   configs: TfArg.literal({
///     'connector.class': 'com.example.SinkConnector',
///     'tasks.max': '1',
///   }),
/// );
/// ```
final class GoogleManagedKafkaConnector extends Resource {
  GoogleManagedKafkaConnector(
    super.localName, {
    required TfArg<String> connectorId,
    required RefTo<GoogleManagedKafkaConnectCluster> connectCluster,
    required TfArg<String> location,
    TfArg<Map<String, String>>? configs,
    ManagedKafkaConnectorTaskRestartPolicy? taskRestartPolicy,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connector_id': connectorId,
           'connect_cluster': connectCluster.encodeAs('connect_cluster_id'),
           'location': location,
           'configs': ?configs,
           if (taskRestartPolicy != null)
             'task_restart_policy': TfArg.literal(taskRestartPolicy.encode()),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_managed_kafka_connector';

  @override
  Set<String> get sensitiveFields => _googleManagedKafkaConnectorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleManagedKafkaConnector>`.
  RefTo<GoogleManagedKafkaConnector> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `configs` attribute.
  TfRef<Map<String, String>> get configs =>
      TfRef.attribute<Map<String, String>>(this, 'configs');

  /// Reference to `connect_cluster` attribute.
  TfRef<String> get connectCluster =>
      TfRef.attribute<String>(this, 'connect_cluster');

  /// Reference to `connector_id` attribute.
  TfRef<String> get connectorId =>
      TfRef.attribute<String>(this, 'connector_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
