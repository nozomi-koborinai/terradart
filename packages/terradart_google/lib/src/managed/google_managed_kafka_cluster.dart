// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;
import '../privateca/google_privateca_ca_pool.dart' show GooglePrivatecaCaPool;

/// Sensitive field paths for `google_managed_kafka_cluster`.
const Set<String> _googleManagedKafkaClusterSensitive = <String>{};

/// Typed helper for the `broker_capacity_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterBrokerCapacityConfig {
  const ManagedKafkaClusterBrokerCapacityConfig({this.diskSizeGib});

  final TfArg<String>? diskSizeGib;

  @internal
  Map<String, Object?> encode() => {'disk_size_gib': ?diskSizeGib?.toTfJson()};
}

/// Typed helper for the `capacity_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterCapacityConfig {
  const ManagedKafkaClusterCapacityConfig({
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
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterGcpConfig {
  const ManagedKafkaClusterGcpConfig({this.kmsKey, required this.accessConfig});

  final RefTo<GoogleKmsCryptoKey>? kmsKey;

  final ManagedKafkaClusterAccessConfig accessConfig;

  @internal
  Map<String, Object?> encode() => {
    'kms_key': ?kmsKey?.encodeAs('id').toTfJson(),
    'access_config': accessConfig.encode(),
  };
}

/// Typed helper for the `gcp_config.access_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterAccessConfig {
  const ManagedKafkaClusterAccessConfig({
    required this.networkConfigs,
    this.publicClusterConfig,
  });

  final List<ManagedKafkaClusterNetworkConfigs> networkConfigs;

  final ManagedKafkaClusterPublicClusterConfig? publicClusterConfig;

  @internal
  Map<String, Object?> encode() => {
    'network_configs': [for (final e in networkConfigs) e.encode()],
    'public_cluster_config': ?publicClusterConfig?.encode(),
  };
}

/// Typed helper for the `gcp_config.access_config.network_configs` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterNetworkConfigs {
  const ManagedKafkaClusterNetworkConfigs({required this.subnet});

  final RefTo<GoogleComputeSubnetwork> subnet;

  @internal
  Map<String, Object?> encode() => {'subnet': subnet.encodeAs('id').toTfJson()};
}

/// Typed helper for the `gcp_config.access_config.public_cluster_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterPublicClusterConfig {
  const ManagedKafkaClusterPublicClusterConfig({
    required this.allowedSourceIpRanges,
  });

  final TfArg<List<String>> allowedSourceIpRanges;

  @internal
  Map<String, Object?> encode() => {
    'allowed_source_ip_ranges': allowedSourceIpRanges.toTfJson(),
  };
}

/// Typed helper for the `rebalance_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterRebalanceConfig {
  const ManagedKafkaClusterRebalanceConfig({this.mode});

  final ManagedKafkaClusterMode? mode;

  @internal
  Map<String, Object?> encode() => {'mode': ?mode?.toTfJson()};
}

/// `mode` — derived from the provider schema description.
extension type const ManagedKafkaClusterMode._(TfArg<String> _)
    implements TfArg<String> {
  ManagedKafkaClusterMode.variable(String name) : this._(TfArg.variable(name));
  ManagedKafkaClusterMode.expression(String template)
    : this._(TfArg.expression(template));
  const ManagedKafkaClusterMode.arg(TfArg<String> arg) : this._(arg);

  static const noRebalance = ManagedKafkaClusterMode._(
    TfArgLiteral('NO_REBALANCE'),
  );
  static const autoRebalanceOnScaleUp = ManagedKafkaClusterMode._(
    TfArgLiteral('AUTO_REBALANCE_ON_SCALE_UP'),
  );

  static const List<ManagedKafkaClusterMode> values = [
    noRebalance,
    autoRebalanceOnScaleUp,
  ];
}

/// Typed helper for the `tls_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterTlsConfig {
  const ManagedKafkaClusterTlsConfig({
    this.sslPrincipalMappingRules,
    this.trustConfig,
  });

  final TfArg<String>? sslPrincipalMappingRules;

  final ManagedKafkaClusterTrustConfig? trustConfig;

  @internal
  Map<String, Object?> encode() => {
    'ssl_principal_mapping_rules': ?sslPrincipalMappingRules?.toTfJson(),
    'trust_config': ?trustConfig?.encode(),
  };
}

/// Typed helper for the `tls_config.trust_config` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterTrustConfig {
  const ManagedKafkaClusterTrustConfig({this.casConfigs});

  final List<ManagedKafkaClusterCasConfigs>? casConfigs;

  @internal
  Map<String, Object?> encode() => {
    if (casConfigs != null)
      'cas_configs': [for (final e in casConfigs!) e.encode()],
  };
}

/// Typed helper for the `tls_config.trust_config.cas_configs` block of
/// `google_managed_kafka_cluster` (derived from provider schema).
@immutable
final class ManagedKafkaClusterCasConfigs {
  const ManagedKafkaClusterCasConfigs({required this.caPool});

  final RefTo<GooglePrivatecaCaPool> caPool;

  @internal
  Map<String, Object?> encode() => {
    'ca_pool': caPool.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_managed_kafka_cluster`.
///
/// A Managed Service for Apache Kafka cluster. Apache Kafka is a trademark
/// owned by the Apache Software Foundation.
///
/// Managed Service for Apache Kafka **cluster** — regional Kafka with
/// provisioned vCPU / memory (Data Compute Units).
///
/// **Cost:** Cloud Billing Catalog service `9544-7B1C-811D` bills **Data
/// Compute Units** (us-central1 SKU `2837-8C0C-F431` **$0.09/h**) plus
/// local storage (SKU `1533-0F96-68AD` **$0.17/GiBy·mo**) while the
/// cluster exists. Destroy stops compute charges. Covered by
/// `managed_kafka_quickstart`.
///
/// Requires [capacityConfig] (vCPU + memory) and [gcpConfig] (VPC subnet
/// under `access_config.network_configs`). Enable
/// `managedkafka.googleapis.com` via [GoogleProjectService] before apply.
///
/// Example:
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final subnet = add(GoogleComputeSubnetwork(
///   'subnet',
///   name: .literal('subnet'),
///   network: vpc.ref,
/// ));
/// GoogleManagedKafkaCluster(
///   'mk',
///   clusterId: TfArg.literal('terradart-mk'),
///   location: TfArg.literal('us-central1'),
///   capacityConfig: ManagedKafkaClusterCapacityConfig(
///     vcpuCount: TfArg.literal('3'),
///     memoryBytes: TfArg.literal('3221225472'), // 3 GiB
///   ),
///   gcpConfig: ManagedKafkaClusterGcpConfig(
///     accessConfig: .new(
///       networkConfigs: [
///         .new(
///           subnet: subnet.ref,
///         ),
///       ],
///     ),
///   ),
/// );
/// ```
final class GoogleManagedKafkaCluster extends Resource {
  GoogleManagedKafkaCluster(
    super.localName, {
    required TfArg<String> clusterId,
    required TfArg<String> location,
    required ManagedKafkaClusterCapacityConfig capacityConfig,
    required ManagedKafkaClusterGcpConfig gcpConfig,
    TfArg<Map<String, String>>? labels,
    ManagedKafkaClusterBrokerCapacityConfig? brokerCapacityConfig,
    ManagedKafkaClusterRebalanceConfig? rebalanceConfig,
    ManagedKafkaClusterTlsConfig? tlsConfig,
    TfArg<String>? kafkaVersion,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_id': clusterId,
           'location': location,
           'capacity_config': TfArg.literal(capacityConfig.encode()),
           'gcp_config': TfArg.literal(gcpConfig.encode()),
           'labels': ?labels,
           if (brokerCapacityConfig != null)
             'broker_capacity_config': TfArg.literal(
               brokerCapacityConfig.encode(),
             ),
           if (rebalanceConfig != null)
             'rebalance_config': TfArg.literal(rebalanceConfig.encode()),
           if (tlsConfig != null)
             'tls_config': TfArg.literal(tlsConfig.encode()),
           'kafka_version': ?kafkaVersion,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_managed_kafka_cluster';

  @override
  Set<String> get sensitiveFields => _googleManagedKafkaClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleManagedKafkaCluster>`.
  RefTo<GoogleManagedKafkaCluster> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bootstrap_address` attribute.
  TfRef<String> get bootstrapAddress =>
      TfRef.attribute<String>(this, 'bootstrap_address');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `public_cluster_details` attribute.
  TfRef<List<Map<String, Object?>>> get publicClusterDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'public_cluster_details',
      );

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `cluster_id` attribute.
  TfRef<String> get clusterId => TfRef.attribute<String>(this, 'cluster_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `kafka_version` attribute.
  TfRef<String> get kafkaVersion =>
      TfRef.attribute<String>(this, 'kafka_version');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
