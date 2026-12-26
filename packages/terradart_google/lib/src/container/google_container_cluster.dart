// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_dataset.dart' show GoogleBigqueryDataset;
import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_node_group.dart' show GoogleComputeNodeGroup;
import '../compute/google_compute_resource_policy.dart'
    show GoogleComputeResourcePolicy;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;
import '../privateca/google_privateca_ca_pool.dart' show GooglePrivatecaCaPool;
import '../pubsub/google_pubsub_topic.dart' show GooglePubsubTopic;
import '../secret_manager/google_secret_manager_secret_version.dart'
    show GoogleSecretManagerSecretVersion;

/// Sensitive field paths for `google_container_cluster`.
const Set<String> _googleContainerClusterSensitive = <String>{
  'master_auth.client_key',
};

/// Container Cluster Datapath enum for `datapath_provider`.
extension type const ContainerClusterDatapathProvider._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterDatapathProvider.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterDatapathProvider.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterDatapathProvider.arg(TfArg<String> arg) : this._(arg);

  static const legacyDatapath = ContainerClusterDatapathProvider._(
    TfArgLiteral('LEGACY_DATAPATH'),
  );
  static const advancedDatapath = ContainerClusterDatapathProvider._(
    TfArgLiteral('ADVANCED_DATAPATH'),
  );
  static const migrateToAdvancedDatapath = ContainerClusterDatapathProvider._(
    TfArgLiteral('MIGRATE_TO_ADVANCED_DATAPATH'),
  );
  static const migrateToLegacyDatapath = ContainerClusterDatapathProvider._(
    TfArgLiteral('MIGRATE_TO_LEGACY_DATAPATH'),
  );

  static const List<ContainerClusterDatapathProvider> values = [
    legacyDatapath,
    advancedDatapath,
    migrateToAdvancedDatapath,
    migrateToLegacyDatapath,
  ];
}

/// Container Cluster In Transit Encryption enum for `in_transit_encryption_config`.
extension type const ContainerClusterInTransitEncryptionConfig._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterInTransitEncryptionConfig.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterInTransitEncryptionConfig.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterInTransitEncryptionConfig.arg(TfArg<String> arg)
    : this._(arg);

  static const inTransitEncryptionDisabled =
      ContainerClusterInTransitEncryptionConfig._(
        TfArgLiteral('IN_TRANSIT_ENCRYPTION_DISABLED'),
      );
  static const inTransitEncryptionInterNodeTransparent =
      ContainerClusterInTransitEncryptionConfig._(
        TfArgLiteral('IN_TRANSIT_ENCRYPTION_INTER_NODE_TRANSPARENT'),
      );

  static const List<ContainerClusterInTransitEncryptionConfig> values = [
    inTransitEncryptionDisabled,
    inTransitEncryptionInterNodeTransparent,
  ];
}

/// Container Cluster Private Ipv6 Google enum for `private_ipv6_google_access`.
extension type const ContainerClusterPrivateIpv6GoogleAccess._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterPrivateIpv6GoogleAccess.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterPrivateIpv6GoogleAccess.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterPrivateIpv6GoogleAccess.arg(TfArg<String> arg)
    : this._(arg);

  static const privateIpv6GoogleAccessDisabled =
      ContainerClusterPrivateIpv6GoogleAccess._(
        TfArgLiteral('PRIVATE_IPV6_GOOGLE_ACCESS_DISABLED'),
      );
  static const privateIpv6GoogleAccessToGoogle =
      ContainerClusterPrivateIpv6GoogleAccess._(
        TfArgLiteral('PRIVATE_IPV6_GOOGLE_ACCESS_TO_GOOGLE'),
      );
  static const privateIpv6GoogleAccessBidirectional =
      ContainerClusterPrivateIpv6GoogleAccess._(
        TfArgLiteral('PRIVATE_IPV6_GOOGLE_ACCESS_BIDIRECTIONAL'),
      );

  static const List<ContainerClusterPrivateIpv6GoogleAccess> values = [
    privateIpv6GoogleAccessDisabled,
    privateIpv6GoogleAccessToGoogle,
    privateIpv6GoogleAccessBidirectional,
  ];
}

/// Typed helper for the `addons_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAddonsConfig {
  const ContainerClusterAddonsConfig({
    this.agentSandboxConfig,
    this.cloudrunConfig,
    this.configConnectorConfig,
    this.dnsCacheConfig,
    this.gcePersistentDiskCsiDriverConfig,
    this.gcpFilestoreCsiDriverConfig,
    this.gcsFuseCsiDriverConfig,
    this.gkeBackupAgentConfig,
    this.highScaleCheckpointingConfig,
    this.horizontalPodAutoscaling,
    this.httpLoadBalancing,
    this.lustreCsiDriverConfig,
    this.networkPolicyConfig,
    this.nodeReadinessConfig,
    this.parallelstoreCsiDriverConfig,
    this.podSnapshotConfig,
    this.rayOperatorConfig,
    this.sliceControllerConfig,
    this.slurmOperatorConfig,
    this.statefulHaConfig,
  });

  final ContainerClusterAgentSandboxConfig? agentSandboxConfig;

  final ContainerClusterCloudrunConfig? cloudrunConfig;

  final ContainerClusterConfigConnectorConfig? configConnectorConfig;

  final ContainerClusterDnsCacheConfig? dnsCacheConfig;

  final ContainerClusterGcePersistentDiskCsiDriverConfig?
  gcePersistentDiskCsiDriverConfig;

  final ContainerClusterGcpFilestoreCsiDriverConfig?
  gcpFilestoreCsiDriverConfig;

  final ContainerClusterGcsFuseCsiDriverConfig? gcsFuseCsiDriverConfig;

  final ContainerClusterGkeBackupAgentConfig? gkeBackupAgentConfig;

  final ContainerClusterHighScaleCheckpointingConfig?
  highScaleCheckpointingConfig;

  final ContainerClusterHorizontalPodAutoscaling? horizontalPodAutoscaling;

  final ContainerClusterHttpLoadBalancing? httpLoadBalancing;

  final ContainerClusterLustreCsiDriverConfig? lustreCsiDriverConfig;

  final ContainerClusterNetworkPolicyConfig? networkPolicyConfig;

  final ContainerClusterNodeReadinessConfig? nodeReadinessConfig;

  final ContainerClusterParallelstoreCsiDriverConfig?
  parallelstoreCsiDriverConfig;

  final ContainerClusterPodSnapshotConfig? podSnapshotConfig;

  final List<ContainerClusterRayOperatorConfig>? rayOperatorConfig;

  final ContainerClusterSliceControllerConfig? sliceControllerConfig;

  final ContainerClusterSlurmOperatorConfig? slurmOperatorConfig;

  final ContainerClusterStatefulHaConfig? statefulHaConfig;

  @internal
  Map<String, Object?> encode() => {
    'agent_sandbox_config': ?agentSandboxConfig?.encode(),
    'cloudrun_config': ?cloudrunConfig?.encode(),
    'config_connector_config': ?configConnectorConfig?.encode(),
    'dns_cache_config': ?dnsCacheConfig?.encode(),
    'gce_persistent_disk_csi_driver_config': ?gcePersistentDiskCsiDriverConfig
        ?.encode(),
    'gcp_filestore_csi_driver_config': ?gcpFilestoreCsiDriverConfig?.encode(),
    'gcs_fuse_csi_driver_config': ?gcsFuseCsiDriverConfig?.encode(),
    'gke_backup_agent_config': ?gkeBackupAgentConfig?.encode(),
    'high_scale_checkpointing_config': ?highScaleCheckpointingConfig?.encode(),
    'horizontal_pod_autoscaling': ?horizontalPodAutoscaling?.encode(),
    'http_load_balancing': ?httpLoadBalancing?.encode(),
    'lustre_csi_driver_config': ?lustreCsiDriverConfig?.encode(),
    'network_policy_config': ?networkPolicyConfig?.encode(),
    'node_readiness_config': ?nodeReadinessConfig?.encode(),
    'parallelstore_csi_driver_config': ?parallelstoreCsiDriverConfig?.encode(),
    'pod_snapshot_config': ?podSnapshotConfig?.encode(),
    if (rayOperatorConfig != null)
      'ray_operator_config': [for (final e in rayOperatorConfig!) e.encode()],
    'slice_controller_config': ?sliceControllerConfig?.encode(),
    'slurm_operator_config': ?slurmOperatorConfig?.encode(),
    'stateful_ha_config': ?statefulHaConfig?.encode(),
  };
}

/// Typed helper for the `addons_config.agent_sandbox_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAgentSandboxConfig {
  const ContainerClusterAgentSandboxConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.cloudrun_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterCloudrunConfig {
  const ContainerClusterCloudrunConfig({
    required this.disabled,
    this.loadBalancerType,
  });

  final TfArg<bool> disabled;

  final ContainerClusterLoadBalancerType? loadBalancerType;

  @internal
  Map<String, Object?> encode() => {
    'disabled': disabled.toTfJson(),
    'load_balancer_type': ?loadBalancerType?.toTfJson(),
  };
}

/// `load_balancer_type` — derived from the provider schema description.
extension type const ContainerClusterLoadBalancerType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterLoadBalancerType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterLoadBalancerType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterLoadBalancerType.arg(TfArg<String> arg) : this._(arg);

  static const loadBalancerTypeExternal = ContainerClusterLoadBalancerType._(
    TfArgLiteral('LOAD_BALANCER_TYPE_EXTERNAL'),
  );
  static const loadBalancerTypeInternal = ContainerClusterLoadBalancerType._(
    TfArgLiteral('LOAD_BALANCER_TYPE_INTERNAL'),
  );

  static const List<ContainerClusterLoadBalancerType> values = [
    loadBalancerTypeExternal,
    loadBalancerTypeInternal,
  ];
}

/// Typed helper for the `addons_config.config_connector_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterConfigConnectorConfig {
  const ContainerClusterConfigConnectorConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.dns_cache_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDnsCacheConfig {
  const ContainerClusterDnsCacheConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.gce_persistent_disk_csi_driver_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterGcePersistentDiskCsiDriverConfig {
  const ContainerClusterGcePersistentDiskCsiDriverConfig({
    required this.enabled,
  });

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.gcp_filestore_csi_driver_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterGcpFilestoreCsiDriverConfig {
  const ContainerClusterGcpFilestoreCsiDriverConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.gcs_fuse_csi_driver_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterGcsFuseCsiDriverConfig {
  const ContainerClusterGcsFuseCsiDriverConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.gke_backup_agent_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterGkeBackupAgentConfig {
  const ContainerClusterGkeBackupAgentConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.high_scale_checkpointing_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterHighScaleCheckpointingConfig {
  const ContainerClusterHighScaleCheckpointingConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.horizontal_pod_autoscaling` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterHorizontalPodAutoscaling {
  const ContainerClusterHorizontalPodAutoscaling({required this.disabled});

  final TfArg<bool> disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': disabled.toTfJson()};
}

/// Typed helper for the `addons_config.http_load_balancing` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterHttpLoadBalancing {
  const ContainerClusterHttpLoadBalancing({required this.disabled});

  final TfArg<bool> disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': disabled.toTfJson()};
}

/// Typed helper for the `addons_config.lustre_csi_driver_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterLustreCsiDriverConfig {
  const ContainerClusterLustreCsiDriverConfig({
    this.disableMultiNic,
    this.enableLegacyLustrePort,
    required this.enabled,
  });

  final TfArg<bool>? disableMultiNic;

  final TfArg<bool>? enableLegacyLustrePort;

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {
    'disable_multi_nic': ?disableMultiNic?.toTfJson(),
    'enable_legacy_lustre_port': ?enableLegacyLustrePort?.toTfJson(),
    'enabled': enabled.toTfJson(),
  };
}

/// Typed helper for the `addons_config.network_policy_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNetworkPolicyConfig {
  const ContainerClusterNetworkPolicyConfig({required this.disabled});

  final TfArg<bool> disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': disabled.toTfJson()};
}

/// Typed helper for the `addons_config.node_readiness_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodeReadinessConfig {
  const ContainerClusterNodeReadinessConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.parallelstore_csi_driver_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterParallelstoreCsiDriverConfig {
  const ContainerClusterParallelstoreCsiDriverConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.pod_snapshot_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterPodSnapshotConfig {
  const ContainerClusterPodSnapshotConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.ray_operator_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRayOperatorConfig {
  const ContainerClusterRayOperatorConfig({
    required this.enabled,
    this.rayClusterLoggingConfig,
    this.rayClusterMonitoringConfig,
  });

  final TfArg<bool> enabled;

  final ContainerClusterRayClusterLoggingConfig? rayClusterLoggingConfig;

  final ContainerClusterRayClusterMonitoringConfig? rayClusterMonitoringConfig;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'ray_cluster_logging_config': ?rayClusterLoggingConfig?.encode(),
    'ray_cluster_monitoring_config': ?rayClusterMonitoringConfig?.encode(),
  };
}

/// Typed helper for the `addons_config.ray_operator_config.ray_cluster_logging_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRayClusterLoggingConfig {
  const ContainerClusterRayClusterLoggingConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.ray_operator_config.ray_cluster_monitoring_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRayClusterMonitoringConfig {
  const ContainerClusterRayClusterMonitoringConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.slice_controller_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterSliceControllerConfig {
  const ContainerClusterSliceControllerConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.slurm_operator_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterSlurmOperatorConfig {
  const ContainerClusterSlurmOperatorConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `addons_config.stateful_ha_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterStatefulHaConfig {
  const ContainerClusterStatefulHaConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `anonymous_authentication_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAnonymousAuthenticationConfig {
  const ContainerClusterAnonymousAuthenticationConfig({required this.mode});

  final ContainerClusterAnonymousAuthenticationConfigMode mode;

  @internal
  Map<String, Object?> encode() => {'mode': mode.toTfJson()};
}

/// `mode` — derived from the provider schema description.
extension type const ContainerClusterAnonymousAuthenticationConfigMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterAnonymousAuthenticationConfigMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterAnonymousAuthenticationConfigMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterAnonymousAuthenticationConfigMode.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = ContainerClusterAnonymousAuthenticationConfigMode._(
    TfArgLiteral('ENABLED'),
  );
  static const limited = ContainerClusterAnonymousAuthenticationConfigMode._(
    TfArgLiteral('LIMITED'),
  );

  static const List<ContainerClusterAnonymousAuthenticationConfigMode> values =
      [enabled, limited];
}

/// Typed helper for the `authenticator_groups_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAuthenticatorGroupsConfig {
  const ContainerClusterAuthenticatorGroupsConfig({
    required this.securityGroup,
  });

  final TfArg<String> securityGroup;

  @internal
  Map<String, Object?> encode() => {'security_group': securityGroup.toTfJson()};
}

/// Typed helper for the `autopilot_cluster_policy_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAutopilotClusterPolicyConfig {
  const ContainerClusterAutopilotClusterPolicyConfig({
    this.noStandardNodePools,
    this.noSystemImpersonation,
    this.noSystemMutation,
    this.noUnsafeWebhooks,
  });

  final TfArg<bool>? noStandardNodePools;

  final TfArg<bool>? noSystemImpersonation;

  final TfArg<bool>? noSystemMutation;

  final TfArg<bool>? noUnsafeWebhooks;

  @internal
  Map<String, Object?> encode() => {
    'no_standard_node_pools': ?noStandardNodePools?.toTfJson(),
    'no_system_impersonation': ?noSystemImpersonation?.toTfJson(),
    'no_system_mutation': ?noSystemMutation?.toTfJson(),
    'no_unsafe_webhooks': ?noUnsafeWebhooks?.toTfJson(),
  };
}

/// Typed helper for the `binary_authorization` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterBinaryAuthorization {
  const ContainerClusterBinaryAuthorization({
    this.enabled,
    this.evaluationMode,
  });

  final TfArg<bool>? enabled;

  final ContainerClusterEvaluationMode? evaluationMode;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'evaluation_mode': ?evaluationMode?.toTfJson(),
  };
}

/// `evaluation_mode` — derived from the provider schema description.
extension type const ContainerClusterEvaluationMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterEvaluationMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterEvaluationMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterEvaluationMode.arg(TfArg<String> arg) : this._(arg);

  static const disabled = ContainerClusterEvaluationMode._(
    TfArgLiteral('DISABLED'),
  );
  static const projectSingletonPolicyEnforce = ContainerClusterEvaluationMode._(
    TfArgLiteral('PROJECT_SINGLETON_POLICY_ENFORCE'),
  );

  static const List<ContainerClusterEvaluationMode> values = [
    disabled,
    projectSingletonPolicyEnforce,
  ];
}

/// Typed helper for the `cluster_autoscaling` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAutoscaling {
  const ContainerClusterAutoscaling({
    this.autoProvisioningLocations,
    this.autoscalingProfile,
    this.defaultComputeClassEnabled,
    this.enabled,
    this.autoProvisioningDefaults,
    this.resourceLimits,
  });

  final TfArg<List<String>>? autoProvisioningLocations;

  final ContainerClusterAutoscalingProfile? autoscalingProfile;

  final TfArg<bool>? defaultComputeClassEnabled;

  final TfArg<bool>? enabled;

  final ContainerClusterAutoProvisioningDefaults? autoProvisioningDefaults;

  final List<ContainerClusterResourceLimits>? resourceLimits;

  @internal
  Map<String, Object?> encode() => {
    'auto_provisioning_locations': ?autoProvisioningLocations?.toTfJson(),
    'autoscaling_profile': ?autoscalingProfile?.toTfJson(),
    'default_compute_class_enabled': ?defaultComputeClassEnabled?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'auto_provisioning_defaults': ?autoProvisioningDefaults?.encode(),
    if (resourceLimits != null)
      'resource_limits': [for (final e in resourceLimits!) e.encode()],
  };
}

/// `autoscaling_profile` — derived from the provider schema description.
extension type const ContainerClusterAutoscalingProfile._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterAutoscalingProfile.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterAutoscalingProfile.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterAutoscalingProfile.arg(TfArg<String> arg) : this._(arg);

  static const optimizeUtilization = ContainerClusterAutoscalingProfile._(
    TfArgLiteral('OPTIMIZE_UTILIZATION'),
  );
  static const balanced = ContainerClusterAutoscalingProfile._(
    TfArgLiteral('BALANCED'),
  );

  static const List<ContainerClusterAutoscalingProfile> values = [
    optimizeUtilization,
    balanced,
  ];
}

/// Typed helper for the `cluster_autoscaling.auto_provisioning_defaults` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAutoProvisioningDefaults {
  const ContainerClusterAutoProvisioningDefaults({
    this.bootDiskKmsKey,
    this.diskSize,
    this.diskType,
    this.imageType,
    this.minCpuPlatform,
    this.oauthScopes,
    this.serviceAccount,
    this.management,
    this.shieldedInstanceConfig,
    this.upgradeSettings,
  });

  final TfArg<String>? bootDiskKmsKey;

  final TfArg<num>? diskSize;

  final TfArg<String>? diskType;

  final TfArg<String>? imageType;

  final TfArg<String>? minCpuPlatform;

  final TfArg<List<String>>? oauthScopes;

  final RefTo<GoogleServiceAccount>? serviceAccount;

  final ContainerClusterManagement? management;

  final ContainerClusterShieldedInstanceConfig? shieldedInstanceConfig;

  final ContainerClusterAutoProvisioningDefaultsUpgradeSettings?
  upgradeSettings;

  @internal
  Map<String, Object?> encode() => {
    'boot_disk_kms_key': ?bootDiskKmsKey?.toTfJson(),
    'disk_size': ?diskSize?.toTfJson(),
    'disk_type': ?diskType?.toTfJson(),
    'image_type': ?imageType?.toTfJson(),
    'min_cpu_platform': ?minCpuPlatform?.toTfJson(),
    'oauth_scopes': ?oauthScopes?.toTfJson(),
    'service_account': ?serviceAccount?.encodeAs('email').toTfJson(),
    'management': ?management?.encode(),
    'shielded_instance_config': ?shieldedInstanceConfig?.encode(),
    'upgrade_settings': ?upgradeSettings?.encode(),
  };
}

/// Typed helper for the `node_pool.management` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterManagement {
  const ContainerClusterManagement({this.autoRepair, this.autoUpgrade});

  final TfArg<bool>? autoRepair;

  final TfArg<bool>? autoUpgrade;

  @internal
  Map<String, Object?> encode() => {
    'auto_repair': ?autoRepair?.toTfJson(),
    'auto_upgrade': ?autoUpgrade?.toTfJson(),
  };
}

/// Typed helper for the `node_config.shielded_instance_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterShieldedInstanceConfig {
  const ContainerClusterShieldedInstanceConfig({
    this.enableIntegrityMonitoring,
    this.enableSecureBoot,
  });

  final TfArg<bool>? enableIntegrityMonitoring;

  final TfArg<bool>? enableSecureBoot;

  @internal
  Map<String, Object?> encode() => {
    'enable_integrity_monitoring': ?enableIntegrityMonitoring?.toTfJson(),
    'enable_secure_boot': ?enableSecureBoot?.toTfJson(),
  };
}

/// Typed helper for the `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAutoProvisioningDefaultsUpgradeSettings {
  const ContainerClusterAutoProvisioningDefaultsUpgradeSettings({
    this.maxSurge,
    this.maxUnavailable,
    this.strategy,
    this.blueGreenSettings,
  });

  final TfArg<num>? maxSurge;

  final TfArg<num>? maxUnavailable;

  final ContainerClusterStrategy? strategy;

  final ContainerClusterUpgradeSettingsBlueGreenSettings? blueGreenSettings;

  @internal
  Map<String, Object?> encode() => {
    'max_surge': ?maxSurge?.toTfJson(),
    'max_unavailable': ?maxUnavailable?.toTfJson(),
    'strategy': ?strategy?.toTfJson(),
    'blue_green_settings': ?blueGreenSettings?.encode(),
  };
}

/// `strategy` — derived from the provider schema description.
extension type const ContainerClusterStrategy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterStrategy.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterStrategy.arg(TfArg<String> arg) : this._(arg);

  static const blueGreen = ContainerClusterStrategy._(
    TfArgLiteral('BLUE_GREEN'),
  );
  static const surge = ContainerClusterStrategy._(TfArgLiteral('SURGE'));
  static const shortLived = ContainerClusterStrategy._(
    TfArgLiteral('SHORT_LIVED'),
  );

  static const List<ContainerClusterStrategy> values = [
    blueGreen,
    surge,
    shortLived,
  ];
}

/// Typed helper for the `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterUpgradeSettingsBlueGreenSettings {
  const ContainerClusterUpgradeSettingsBlueGreenSettings({
    this.nodePoolSoakDuration,
    this.standardRolloutPolicy,
  });

  final TfArg<String>? nodePoolSoakDuration;

  final ContainerClusterStandardRolloutPolicy? standardRolloutPolicy;

  @internal
  Map<String, Object?> encode() => {
    'node_pool_soak_duration': ?nodePoolSoakDuration?.toTfJson(),
    'standard_rollout_policy': ?standardRolloutPolicy?.encode(),
  };
}

/// Typed helper for the `node_pool.upgrade_settings.blue_green_settings.standard_rollout_policy` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterStandardRolloutPolicy {
  const ContainerClusterStandardRolloutPolicy({
    this.batchNodeCount,
    this.batchPercentage,
    this.batchSoakDuration,
  });

  final TfArg<num>? batchNodeCount;

  final TfArg<num>? batchPercentage;

  final TfArg<String>? batchSoakDuration;

  @internal
  Map<String, Object?> encode() => {
    'batch_node_count': ?batchNodeCount?.toTfJson(),
    'batch_percentage': ?batchPercentage?.toTfJson(),
    'batch_soak_duration': ?batchSoakDuration?.toTfJson(),
  };
}

/// Typed helper for the `cluster_autoscaling.resource_limits` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterResourceLimits {
  const ContainerClusterResourceLimits({
    required this.maximum,
    this.minimum,
    required this.resourceType,
  });

  final TfArg<num> maximum;

  final TfArg<num>? minimum;

  final TfArg<String> resourceType;

  @internal
  Map<String, Object?> encode() => {
    'maximum': maximum.toTfJson(),
    'minimum': ?minimum?.toTfJson(),
    'resource_type': resourceType.toTfJson(),
  };
}

/// Typed helper for the `confidential_nodes` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterConfidentialNodes {
  const ContainerClusterConfidentialNodes({
    this.confidentialInstanceType,
    required this.enabled,
  });

  final ContainerClusterConfidentialInstanceType? confidentialInstanceType;

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {
    'confidential_instance_type': ?confidentialInstanceType?.toTfJson(),
    'enabled': enabled.toTfJson(),
  };
}

/// `confidential_instance_type` — derived from the provider schema description.
extension type const ContainerClusterConfidentialInstanceType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterConfidentialInstanceType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterConfidentialInstanceType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterConfidentialInstanceType.arg(TfArg<String> arg)
    : this._(arg);

  static const sev = ContainerClusterConfidentialInstanceType._(
    TfArgLiteral('SEV'),
  );
  static const sevSnp = ContainerClusterConfidentialInstanceType._(
    TfArgLiteral('SEV_SNP'),
  );
  static const tdx = ContainerClusterConfidentialInstanceType._(
    TfArgLiteral('TDX'),
  );

  static const List<ContainerClusterConfidentialInstanceType> values = [
    sev,
    sevSnp,
    tdx,
  ];
}

/// Typed helper for the `control_plane_endpoints_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterControlPlaneEndpointsConfig {
  const ContainerClusterControlPlaneEndpointsConfig({
    this.dnsEndpointConfig,
    this.ipEndpointsConfig,
  });

  final ContainerClusterDnsEndpointConfig? dnsEndpointConfig;

  final ContainerClusterIpEndpointsConfig? ipEndpointsConfig;

  @internal
  Map<String, Object?> encode() => {
    'dns_endpoint_config': ?dnsEndpointConfig?.encode(),
    'ip_endpoints_config': ?ipEndpointsConfig?.encode(),
  };
}

/// Typed helper for the `control_plane_endpoints_config.dns_endpoint_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDnsEndpointConfig {
  const ContainerClusterDnsEndpointConfig({
    this.allowExternalTraffic,
    this.enableK8sCertsViaDns,
    this.enableK8sTokensViaDns,
    this.endpoint,
  });

  final TfArg<bool>? allowExternalTraffic;

  final TfArg<bool>? enableK8sCertsViaDns;

  final TfArg<bool>? enableK8sTokensViaDns;

  final TfArg<String>? endpoint;

  @internal
  Map<String, Object?> encode() => {
    'allow_external_traffic': ?allowExternalTraffic?.toTfJson(),
    'enable_k8s_certs_via_dns': ?enableK8sCertsViaDns?.toTfJson(),
    'enable_k8s_tokens_via_dns': ?enableK8sTokensViaDns?.toTfJson(),
    'endpoint': ?endpoint?.toTfJson(),
  };
}

/// Typed helper for the `control_plane_endpoints_config.ip_endpoints_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterIpEndpointsConfig {
  const ContainerClusterIpEndpointsConfig({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Typed helper for the `cost_management_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterCostManagementConfig {
  const ContainerClusterCostManagementConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `database_encryption` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDatabaseEncryption {
  const ContainerClusterDatabaseEncryption({this.keyName, required this.state});

  final RefTo<GoogleKmsCryptoKey>? keyName;

  final ContainerClusterState state;

  @internal
  Map<String, Object?> encode() => {
    'key_name': ?keyName?.encodeAs('id').toTfJson(),
    'state': state.toTfJson(),
  };
}

/// `state` — derived from the provider schema description.
extension type const ContainerClusterState._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterState.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterState.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterState.arg(TfArg<String> arg) : this._(arg);

  static const unknown = ContainerClusterState._(TfArgLiteral('UNKNOWN'));
  static const encrypted = ContainerClusterState._(TfArgLiteral('ENCRYPTED'));
  static const decrypted = ContainerClusterState._(TfArgLiteral('DECRYPTED'));
  static const allObjectsEncryptionEnabled = ContainerClusterState._(
    TfArgLiteral('ALL_OBJECTS_ENCRYPTION_ENABLED'),
  );

  static const List<ContainerClusterState> values = [
    unknown,
    encrypted,
    decrypted,
    allObjectsEncryptionEnabled,
  ];
}

/// Typed helper for the `default_snat_status` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDefaultSnatStatus {
  const ContainerClusterDefaultSnatStatus({required this.disabled});

  final TfArg<bool> disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': disabled.toTfJson()};
}

/// Typed helper for the `dns_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDnsConfig {
  const ContainerClusterDnsConfig({
    this.additiveVpcScopeDnsDomain,
    this.clusterDns,
    this.clusterDnsDomain,
    this.clusterDnsScope,
  });

  final TfArg<String>? additiveVpcScopeDnsDomain;

  final ContainerClusterDns? clusterDns;

  final TfArg<String>? clusterDnsDomain;

  final ContainerClusterDnsScope? clusterDnsScope;

  @internal
  Map<String, Object?> encode() => {
    'additive_vpc_scope_dns_domain': ?additiveVpcScopeDnsDomain?.toTfJson(),
    'cluster_dns': ?clusterDns?.toTfJson(),
    'cluster_dns_domain': ?clusterDnsDomain?.toTfJson(),
    'cluster_dns_scope': ?clusterDnsScope?.toTfJson(),
  };
}

/// `cluster_dns` — derived from the provider schema description.
extension type const ContainerClusterDns._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterDns.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterDns.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterDns.arg(TfArg<String> arg) : this._(arg);

  static const platformDefault = ContainerClusterDns._(
    TfArgLiteral('PLATFORM_DEFAULT'),
  );
  static const cloudDns = ContainerClusterDns._(TfArgLiteral('CLOUD_DNS'));
  static const kubeDns = ContainerClusterDns._(TfArgLiteral('KUBE_DNS'));

  static const List<ContainerClusterDns> values = [
    platformDefault,
    cloudDns,
    kubeDns,
  ];
}

/// `cluster_dns_scope` — derived from the provider schema description.
extension type const ContainerClusterDnsScope._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterDnsScope.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterDnsScope.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterDnsScope.arg(TfArg<String> arg) : this._(arg);

  static const clusterScope = ContainerClusterDnsScope._(
    TfArgLiteral('CLUSTER_SCOPE'),
  );
  static const vpcScope = ContainerClusterDnsScope._(TfArgLiteral('VPC_SCOPE'));

  static const List<ContainerClusterDnsScope> values = [clusterScope, vpcScope];
}

/// Typed helper for the `enable_k8s_beta_apis` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterEnableK8sBetaApis {
  const ContainerClusterEnableK8sBetaApis({required this.enabledApis});

  final TfArg<List<String>> enabledApis;

  @internal
  Map<String, Object?> encode() => {'enabled_apis': enabledApis.toTfJson()};
}

/// Typed helper for the `enterprise_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterEnterpriseConfig {
  const ContainerClusterEnterpriseConfig({this.desiredTier});

  final ContainerClusterDesiredTier? desiredTier;

  @internal
  Map<String, Object?> encode() => {'desired_tier': ?desiredTier?.toTfJson()};
}

/// `desired_tier` — derived from the provider schema description.
extension type const ContainerClusterDesiredTier._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterDesiredTier.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterDesiredTier.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterDesiredTier.arg(TfArg<String> arg) : this._(arg);

  static const standard = ContainerClusterDesiredTier._(
    TfArgLiteral('STANDARD'),
  );
  static const enterprise = ContainerClusterDesiredTier._(
    TfArgLiteral('ENTERPRISE'),
  );

  static const List<ContainerClusterDesiredTier> values = [
    standard,
    enterprise,
  ];
}

/// Typed helper for the `fleet` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterFleet {
  const ContainerClusterFleet({this.membershipType, this.project});

  final ContainerClusterMembershipType? membershipType;

  final TfArg<String>? project;

  @internal
  Map<String, Object?> encode() => {
    'membership_type': ?membershipType?.toTfJson(),
    'project': ?project?.toTfJson(),
  };
}

/// `membership_type` — derived from the provider schema description.
extension type const ContainerClusterMembershipType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterMembershipType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterMembershipType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterMembershipType.arg(TfArg<String> arg) : this._(arg);

  static const lightweight = ContainerClusterMembershipType._(
    TfArgLiteral('LIGHTWEIGHT'),
  );

  static const List<ContainerClusterMembershipType> values = [lightweight];
}

/// Typed helper for the `gateway_api_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterGatewayApiConfig {
  const ContainerClusterGatewayApiConfig({required this.channel});

  final ContainerClusterGatewayApiConfigChannel channel;

  @internal
  Map<String, Object?> encode() => {'channel': channel.toTfJson()};
}

/// `channel` — derived from the provider schema description.
extension type const ContainerClusterGatewayApiConfigChannel._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterGatewayApiConfigChannel.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterGatewayApiConfigChannel.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterGatewayApiConfigChannel.arg(TfArg<String> arg)
    : this._(arg);

  static const channelDisabled = ContainerClusterGatewayApiConfigChannel._(
    TfArgLiteral('CHANNEL_DISABLED'),
  );
  static const channelExperimental = ContainerClusterGatewayApiConfigChannel._(
    TfArgLiteral('CHANNEL_EXPERIMENTAL'),
  );
  static const channelStandard = ContainerClusterGatewayApiConfigChannel._(
    TfArgLiteral('CHANNEL_STANDARD'),
  );

  static const List<ContainerClusterGatewayApiConfigChannel> values = [
    channelDisabled,
    channelExperimental,
    channelStandard,
  ];
}

/// Typed helper for the `gke_auto_upgrade_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterGkeAutoUpgradeConfig {
  const ContainerClusterGkeAutoUpgradeConfig({required this.patchMode});

  final ContainerClusterPatchMode patchMode;

  @internal
  Map<String, Object?> encode() => {'patch_mode': patchMode.toTfJson()};
}

/// `patch_mode` — derived from the provider schema description.
extension type const ContainerClusterPatchMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterPatchMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterPatchMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterPatchMode.arg(TfArg<String> arg) : this._(arg);

  static const accelerated = ContainerClusterPatchMode._(
    TfArgLiteral('ACCELERATED'),
  );

  static const List<ContainerClusterPatchMode> values = [accelerated];
}

/// Typed helper for the `identity_service_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterIdentityServiceConfig {
  const ContainerClusterIdentityServiceConfig({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Typed helper for the `ip_allocation_policy` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterIpAllocationPolicy {
  const ContainerClusterIpAllocationPolicy({
    this.clusterIpv4CidrBlock,
    this.clusterSecondaryRangeName,
    this.servicesIpv4CidrBlock,
    this.servicesSecondaryRangeName,
    this.stackType,
    this.additionalIpRangesConfig,
    this.additionalPodRangesConfig,
    this.autoIpamConfig,
    this.networkTierConfig,
    this.podCidrOverprovisionConfig,
  });

  final TfArg<String>? clusterIpv4CidrBlock;

  final TfArg<String>? clusterSecondaryRangeName;

  final TfArg<String>? servicesIpv4CidrBlock;

  final TfArg<String>? servicesSecondaryRangeName;

  final ContainerClusterStackType? stackType;

  final List<ContainerClusterAdditionalIpRangesConfig>?
  additionalIpRangesConfig;

  final ContainerClusterAdditionalPodRangesConfig? additionalPodRangesConfig;

  final ContainerClusterAutoIpamConfig? autoIpamConfig;

  final ContainerClusterNetworkTierConfig? networkTierConfig;

  final ContainerClusterPodCidrOverprovisionConfig? podCidrOverprovisionConfig;

  @internal
  Map<String, Object?> encode() => {
    'cluster_ipv4_cidr_block': ?clusterIpv4CidrBlock?.toTfJson(),
    'cluster_secondary_range_name': ?clusterSecondaryRangeName?.toTfJson(),
    'services_ipv4_cidr_block': ?servicesIpv4CidrBlock?.toTfJson(),
    'services_secondary_range_name': ?servicesSecondaryRangeName?.toTfJson(),
    'stack_type': ?stackType?.toTfJson(),
    if (additionalIpRangesConfig != null)
      'additional_ip_ranges_config': [
        for (final e in additionalIpRangesConfig!) e.encode(),
      ],
    'additional_pod_ranges_config': ?additionalPodRangesConfig?.encode(),
    'auto_ipam_config': ?autoIpamConfig?.encode(),
    'network_tier_config': ?networkTierConfig?.encode(),
    'pod_cidr_overprovision_config': ?podCidrOverprovisionConfig?.encode(),
  };
}

/// `stack_type` — derived from the provider schema description.
extension type const ContainerClusterStackType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterStackType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterStackType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterStackType.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = ContainerClusterStackType._(TfArgLiteral('IPV4'));
  static const ipv4Ipv6 = ContainerClusterStackType._(
    TfArgLiteral('IPV4_IPV6'),
  );

  static const List<ContainerClusterStackType> values = [ipv4, ipv4Ipv6];
}

/// Typed helper for the `ip_allocation_policy.additional_ip_ranges_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAdditionalIpRangesConfig {
  const ContainerClusterAdditionalIpRangesConfig({
    this.podIpv4RangeNames,
    this.status,
    required this.subnetwork,
  });

  final TfArg<List<String>>? podIpv4RangeNames;

  final ContainerClusterStatus? status;

  final RefTo<GoogleComputeSubnetwork> subnetwork;

  @internal
  Map<String, Object?> encode() => {
    'pod_ipv4_range_names': ?podIpv4RangeNames?.toTfJson(),
    'status': ?status?.toTfJson(),
    'subnetwork': subnetwork.encodeAs('id').toTfJson(),
  };
}

/// `status` — derived from the provider schema description.
extension type const ContainerClusterStatus._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterStatus.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterStatus.arg(TfArg<String> arg) : this._(arg);

  static const active = ContainerClusterStatus._(TfArgLiteral('ACTIVE'));
  static const draining = ContainerClusterStatus._(TfArgLiteral('DRAINING'));

  static const List<ContainerClusterStatus> values = [active, draining];
}

/// Typed helper for the `ip_allocation_policy.additional_pod_ranges_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAdditionalPodRangesConfig {
  const ContainerClusterAdditionalPodRangesConfig({
    required this.podRangeNames,
  });

  final TfArg<List<String>> podRangeNames;

  @internal
  Map<String, Object?> encode() => {
    'pod_range_names': podRangeNames.toTfJson(),
  };
}

/// Typed helper for the `ip_allocation_policy.auto_ipam_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAutoIpamConfig {
  const ContainerClusterAutoIpamConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `ip_allocation_policy.network_tier_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNetworkTierConfig {
  const ContainerClusterNetworkTierConfig({required this.networkTier});

  final ContainerClusterNetworkTier networkTier;

  @internal
  Map<String, Object?> encode() => {'network_tier': networkTier.toTfJson()};
}

/// `network_tier` — derived from the provider schema description.
extension type const ContainerClusterNetworkTier._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterNetworkTier.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterNetworkTier.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterNetworkTier.arg(TfArg<String> arg) : this._(arg);

  static const networkTierDefault = ContainerClusterNetworkTier._(
    TfArgLiteral('NETWORK_TIER_DEFAULT'),
  );
  static const networkTierPremium = ContainerClusterNetworkTier._(
    TfArgLiteral('NETWORK_TIER_PREMIUM'),
  );
  static const networkTierStandard = ContainerClusterNetworkTier._(
    TfArgLiteral('NETWORK_TIER_STANDARD'),
  );

  static const List<ContainerClusterNetworkTier> values = [
    networkTierDefault,
    networkTierPremium,
    networkTierStandard,
  ];
}

/// Typed helper for the `ip_allocation_policy.pod_cidr_overprovision_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterPodCidrOverprovisionConfig {
  const ContainerClusterPodCidrOverprovisionConfig({required this.disabled});

  final TfArg<bool> disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': disabled.toTfJson()};
}

/// Typed helper for the `logging_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterLoggingConfig {
  const ContainerClusterLoggingConfig({required this.enableComponents});

  final List<ContainerClusterLoggingConfigEnableComponents> enableComponents;

  @internal
  Map<String, Object?> encode() => {
    'enable_components': enableComponents.toTfJson(),
  };
}

/// `enable_components` — derived from the provider schema description.
extension type const ContainerClusterLoggingConfigEnableComponents._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterLoggingConfigEnableComponents.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterLoggingConfigEnableComponents.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterLoggingConfigEnableComponents.arg(TfArg<String> arg)
    : this._(arg);
  ContainerClusterLoggingConfigEnableComponents.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const systemComponents =
      ContainerClusterLoggingConfigEnableComponents._(
        TfArgLiteral('SYSTEM_COMPONENTS'),
      );
  static const workloads = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('WORKLOADS'),
  );
  static const apiserver = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('APISERVER'),
  );
  static const scheduler = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('SCHEDULER'),
  );
  static const controllerManager =
      ContainerClusterLoggingConfigEnableComponents._(
        TfArgLiteral('CONTROLLER_MANAGER'),
      );
  static const kcpSshd = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('KCP_SSHD'),
  );
  static const kcpConnection = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('KCP_CONNECTION'),
  );
  static const kcpHpa = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('KCP_HPA'),
  );
  static const kcpVpa = ContainerClusterLoggingConfigEnableComponents._(
    TfArgLiteral('KCP_VPA'),
  );

  static const List<ContainerClusterLoggingConfigEnableComponents> values = [
    systemComponents,
    workloads,
    apiserver,
    scheduler,
    controllerManager,
    kcpSshd,
    kcpConnection,
    kcpHpa,
    kcpVpa,
  ];
}

/// Typed helper for the `maintenance_policy` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMaintenancePolicy {
  const ContainerClusterMaintenancePolicy({
    this.dailyMaintenanceWindow,
    this.disruptionBudget,
    this.maintenanceExclusion,
    this.recurringMaintenanceWindow,
    this.recurringWindow,
  });

  final ContainerClusterDailyMaintenanceWindow? dailyMaintenanceWindow;

  final ContainerClusterDisruptionBudget? disruptionBudget;

  final List<ContainerClusterMaintenanceExclusion>? maintenanceExclusion;

  final ContainerClusterRecurringMaintenanceWindow? recurringMaintenanceWindow;

  final ContainerClusterRecurringWindow? recurringWindow;

  @internal
  Map<String, Object?> encode() => {
    'daily_maintenance_window': ?dailyMaintenanceWindow?.encode(),
    'disruption_budget': ?disruptionBudget?.encode(),
    if (maintenanceExclusion != null)
      'maintenance_exclusion': [
        for (final e in maintenanceExclusion!) e.encode(),
      ],
    'recurring_maintenance_window': ?recurringMaintenanceWindow?.encode(),
    'recurring_window': ?recurringWindow?.encode(),
  };
}

/// Typed helper for the `maintenance_policy.daily_maintenance_window` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDailyMaintenanceWindow {
  const ContainerClusterDailyMaintenanceWindow({required this.startTime});

  final TfArg<String> startTime;

  @internal
  Map<String, Object?> encode() => {'start_time': startTime.toTfJson()};
}

/// Typed helper for the `maintenance_policy.disruption_budget` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDisruptionBudget {
  const ContainerClusterDisruptionBudget({
    this.minorVersionDisruptionInterval,
    this.patchVersionDisruptionInterval,
  });

  final TfArg<String>? minorVersionDisruptionInterval;

  final TfArg<String>? patchVersionDisruptionInterval;

  @internal
  Map<String, Object?> encode() => {
    'minor_version_disruption_interval': ?minorVersionDisruptionInterval
        ?.toTfJson(),
    'patch_version_disruption_interval': ?patchVersionDisruptionInterval
        ?.toTfJson(),
  };
}

/// Typed helper for the `maintenance_policy.maintenance_exclusion` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMaintenanceExclusion {
  const ContainerClusterMaintenanceExclusion({
    this.endTime,
    required this.exclusionName,
    required this.startTime,
    this.exclusionOptions,
  });

  final TfArg<String>? endTime;

  final TfArg<String> exclusionName;

  final TfArg<String> startTime;

  final ContainerClusterExclusionOptions? exclusionOptions;

  @internal
  Map<String, Object?> encode() => {
    'end_time': ?endTime?.toTfJson(),
    'exclusion_name': exclusionName.toTfJson(),
    'start_time': startTime.toTfJson(),
    'exclusion_options': ?exclusionOptions?.encode(),
  };
}

/// Typed helper for the `maintenance_policy.maintenance_exclusion.exclusion_options` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterExclusionOptions {
  const ContainerClusterExclusionOptions({
    this.endTimeBehavior,
    required this.scope,
  });

  final ContainerClusterEndTimeBehavior? endTimeBehavior;

  final ContainerClusterExclusionOptionsScope scope;

  @internal
  Map<String, Object?> encode() => {
    'end_time_behavior': ?endTimeBehavior?.toTfJson(),
    'scope': scope.toTfJson(),
  };
}

/// `end_time_behavior` — derived from the provider schema description.
extension type const ContainerClusterEndTimeBehavior._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterEndTimeBehavior.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterEndTimeBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterEndTimeBehavior.arg(TfArg<String> arg) : this._(arg);

  static const untilEndOfSupport = ContainerClusterEndTimeBehavior._(
    TfArgLiteral('UNTIL_END_OF_SUPPORT'),
  );

  static const List<ContainerClusterEndTimeBehavior> values = [
    untilEndOfSupport,
  ];
}

/// `scope` — derived from the provider schema description.
extension type const ContainerClusterExclusionOptionsScope._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterExclusionOptionsScope.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterExclusionOptionsScope.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterExclusionOptionsScope.arg(TfArg<String> arg)
    : this._(arg);

  static const noUpgrades = ContainerClusterExclusionOptionsScope._(
    TfArgLiteral('NO_UPGRADES'),
  );
  static const noMinorUpgrades = ContainerClusterExclusionOptionsScope._(
    TfArgLiteral('NO_MINOR_UPGRADES'),
  );
  static const noMinorOrNodeUpgrades = ContainerClusterExclusionOptionsScope._(
    TfArgLiteral('NO_MINOR_OR_NODE_UPGRADES'),
  );

  static const List<ContainerClusterExclusionOptionsScope> values = [
    noUpgrades,
    noMinorUpgrades,
    noMinorOrNodeUpgrades,
  ];
}

/// Typed helper for the `maintenance_policy.recurring_maintenance_window` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRecurringMaintenanceWindow {
  const ContainerClusterRecurringMaintenanceWindow({
    required this.recurrence,
    required this.windowDuration,
    this.delayUntil,
    required this.windowStartTime,
  });

  final TfArg<String> recurrence;

  final TfArg<String> windowDuration;

  final ContainerClusterDelayUntil? delayUntil;

  final ContainerClusterWindowStartTime windowStartTime;

  @internal
  Map<String, Object?> encode() => {
    'recurrence': recurrence.toTfJson(),
    'window_duration': windowDuration.toTfJson(),
    'delay_until': ?delayUntil?.encode(),
    'window_start_time': windowStartTime.encode(),
  };
}

/// Typed helper for the `maintenance_policy.recurring_maintenance_window.delay_until` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterDelayUntil {
  const ContainerClusterDelayUntil({
    required this.day,
    required this.month,
    required this.year,
  });

  final TfArg<num> day;

  final TfArg<num> month;

  final TfArg<num> year;

  @internal
  Map<String, Object?> encode() => {
    'day': day.toTfJson(),
    'month': month.toTfJson(),
    'year': year.toTfJson(),
  };
}

/// Typed helper for the `maintenance_policy.recurring_maintenance_window.window_start_time` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterWindowStartTime {
  const ContainerClusterWindowStartTime({
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  final TfArg<num> hours;

  final TfArg<num> minutes;

  final TfArg<num> seconds;

  @internal
  Map<String, Object?> encode() => {
    'hours': hours.toTfJson(),
    'minutes': minutes.toTfJson(),
    'seconds': seconds.toTfJson(),
  };
}

/// Typed helper for the `maintenance_policy.recurring_window` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRecurringWindow {
  const ContainerClusterRecurringWindow({
    required this.endTime,
    required this.recurrence,
    required this.startTime,
  });

  final TfArg<String> endTime;

  final TfArg<String> recurrence;

  final TfArg<String> startTime;

  @internal
  Map<String, Object?> encode() => {
    'end_time': endTime.toTfJson(),
    'recurrence': recurrence.toTfJson(),
    'start_time': startTime.toTfJson(),
  };
}

/// Typed helper for the `managed_opentelemetry_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterManagedOpentelemetryConfig {
  const ContainerClusterManagedOpentelemetryConfig({this.scope});

  final ContainerClusterScope? scope;

  @internal
  Map<String, Object?> encode() => {'scope': ?scope?.toTfJson()};
}

/// `scope` — derived from the provider schema description.
extension type const ContainerClusterScope._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterScope.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterScope.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterScope.arg(TfArg<String> arg) : this._(arg);

  static const none = ContainerClusterScope._(TfArgLiteral('NONE'));
  static const collectionAndInstrumentationComponents = ContainerClusterScope._(
    TfArgLiteral('COLLECTION_AND_INSTRUMENTATION_COMPONENTS'),
  );

  static const List<ContainerClusterScope> values = [
    none,
    collectionAndInstrumentationComponents,
  ];
}

/// Typed helper for the `master_auth` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMasterAuth {
  const ContainerClusterMasterAuth({required this.clientCertificateConfig});

  final ContainerClusterClientCertificateConfig clientCertificateConfig;

  @internal
  Map<String, Object?> encode() => {
    'client_certificate_config': clientCertificateConfig.encode(),
  };
}

/// Typed helper for the `master_auth.client_certificate_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterClientCertificateConfig {
  const ContainerClusterClientCertificateConfig({
    required this.issueClientCertificate,
  });

  final TfArg<bool> issueClientCertificate;

  @internal
  Map<String, Object?> encode() => {
    'issue_client_certificate': issueClientCertificate.toTfJson(),
  };
}

/// Typed helper for the `master_authorized_networks_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMasterAuthorizedNetworksConfig {
  const ContainerClusterMasterAuthorizedNetworksConfig({
    this.gcpPublicCidrsAccessEnabled,
    this.privateEndpointEnforcementEnabled,
    this.cidrBlocks,
  });

  final TfArg<bool>? gcpPublicCidrsAccessEnabled;

  final TfArg<bool>? privateEndpointEnforcementEnabled;

  final List<ContainerClusterCidrBlocks>? cidrBlocks;

  @internal
  Map<String, Object?> encode() => {
    'gcp_public_cidrs_access_enabled': ?gcpPublicCidrsAccessEnabled?.toTfJson(),
    'private_endpoint_enforcement_enabled': ?privateEndpointEnforcementEnabled
        ?.toTfJson(),
    if (cidrBlocks != null)
      'cidr_blocks': [for (final e in cidrBlocks!) e.encode()],
  };
}

/// Typed helper for the `master_authorized_networks_config.cidr_blocks` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterCidrBlocks {
  const ContainerClusterCidrBlocks({required this.cidrBlock, this.displayName});

  final TfArg<String> cidrBlock;

  final TfArg<String>? displayName;

  @internal
  Map<String, Object?> encode() => {
    'cidr_block': cidrBlock.toTfJson(),
    'display_name': ?displayName?.toTfJson(),
  };
}

/// Typed helper for the `mesh_certificates` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMeshCertificates {
  const ContainerClusterMeshCertificates({required this.enableCertificates});

  final TfArg<bool> enableCertificates;

  @internal
  Map<String, Object?> encode() => {
    'enable_certificates': enableCertificates.toTfJson(),
  };
}

/// Typed helper for the `monitoring_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMonitoringConfig {
  const ContainerClusterMonitoringConfig({
    this.enableComponents,
    this.advancedDatapathObservabilityConfig,
    this.managedPrometheus,
  });

  final List<ContainerClusterMonitoringConfigEnableComponents>?
  enableComponents;

  final ContainerClusterAdvancedDatapathObservabilityConfig?
  advancedDatapathObservabilityConfig;

  final ContainerClusterManagedPrometheus? managedPrometheus;

  @internal
  Map<String, Object?> encode() => {
    'enable_components': ?enableComponents?.toTfJson(),
    'advanced_datapath_observability_config':
        ?advancedDatapathObservabilityConfig?.encode(),
    'managed_prometheus': ?managedPrometheus?.encode(),
  };
}

/// `enable_components` — derived from the provider schema description.
extension type const ContainerClusterMonitoringConfigEnableComponents._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterMonitoringConfigEnableComponents.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterMonitoringConfigEnableComponents.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterMonitoringConfigEnableComponents.arg(TfArg<String> arg)
    : this._(arg);
  ContainerClusterMonitoringConfigEnableComponents.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const systemComponents =
      ContainerClusterMonitoringConfigEnableComponents._(
        TfArgLiteral('SYSTEM_COMPONENTS'),
      );
  static const apiserver = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('APISERVER'),
  );
  static const scheduler = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('SCHEDULER'),
  );
  static const controllerManager =
      ContainerClusterMonitoringConfigEnableComponents._(
        TfArgLiteral('CONTROLLER_MANAGER'),
      );
  static const storage = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('STORAGE'),
  );
  static const hpa = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('HPA'),
  );
  static const pod = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('POD'),
  );
  static const daemonset = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('DAEMONSET'),
  );
  static const deployment = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('DEPLOYMENT'),
  );
  static const statefulset = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('STATEFULSET'),
  );
  static const cadvisor = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('CADVISOR'),
  );
  static const kubelet = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('KUBELET'),
  );
  static const dcgm = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('DCGM'),
  );
  static const jobset = ContainerClusterMonitoringConfigEnableComponents._(
    TfArgLiteral('JOBSET'),
  );

  static const List<ContainerClusterMonitoringConfigEnableComponents> values = [
    systemComponents,
    apiserver,
    scheduler,
    controllerManager,
    storage,
    hpa,
    pod,
    daemonset,
    deployment,
    statefulset,
    cadvisor,
    kubelet,
    dcgm,
    jobset,
  ];
}

/// Typed helper for the `monitoring_config.advanced_datapath_observability_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAdvancedDatapathObservabilityConfig {
  const ContainerClusterAdvancedDatapathObservabilityConfig({
    required this.enableMetrics,
    required this.enableRelay,
  });

  final TfArg<bool> enableMetrics;

  final TfArg<bool> enableRelay;

  @internal
  Map<String, Object?> encode() => {
    'enable_metrics': enableMetrics.toTfJson(),
    'enable_relay': enableRelay.toTfJson(),
  };
}

/// Typed helper for the `monitoring_config.managed_prometheus` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterManagedPrometheus {
  const ContainerClusterManagedPrometheus({
    required this.enabled,
    this.autoMonitoringConfig,
  });

  final TfArg<bool> enabled;

  final ContainerClusterAutoMonitoringConfig? autoMonitoringConfig;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'auto_monitoring_config': ?autoMonitoringConfig?.encode(),
  };
}

/// Typed helper for the `monitoring_config.managed_prometheus.auto_monitoring_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAutoMonitoringConfig {
  const ContainerClusterAutoMonitoringConfig({required this.scope});

  final ContainerClusterAutoMonitoringConfigScope scope;

  @internal
  Map<String, Object?> encode() => {'scope': scope.toTfJson()};
}

/// `scope` — derived from the provider schema description.
extension type const ContainerClusterAutoMonitoringConfigScope._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterAutoMonitoringConfigScope.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterAutoMonitoringConfigScope.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterAutoMonitoringConfigScope.arg(TfArg<String> arg)
    : this._(arg);

  static const all = ContainerClusterAutoMonitoringConfigScope._(
    TfArgLiteral('ALL'),
  );
  static const none = ContainerClusterAutoMonitoringConfigScope._(
    TfArgLiteral('NONE'),
  );

  static const List<ContainerClusterAutoMonitoringConfigScope> values = [
    all,
    none,
  ];
}

/// Typed helper for the `network_performance_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterNetworkPerformanceConfig {
  const ContainerClusterNetworkPerformanceConfig({
    required this.totalEgressBandwidthTier,
  });

  final ContainerClusterTotalEgressBandwidthTier totalEgressBandwidthTier;

  @internal
  Map<String, Object?> encode() => {
    'total_egress_bandwidth_tier': totalEgressBandwidthTier.toTfJson(),
  };
}

/// `total_egress_bandwidth_tier` — derived from the provider schema description.
extension type const ContainerClusterTotalEgressBandwidthTier._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterTotalEgressBandwidthTier.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterTotalEgressBandwidthTier.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterTotalEgressBandwidthTier.arg(TfArg<String> arg)
    : this._(arg);

  static const tier1 = ContainerClusterTotalEgressBandwidthTier._(
    TfArgLiteral('TIER_1'),
  );

  static const List<ContainerClusterTotalEgressBandwidthTier> values = [tier1];
}

/// Typed helper for the `network_policy` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNetworkPolicy {
  const ContainerClusterNetworkPolicy({required this.enabled, this.provider});

  final TfArg<bool> enabled;

  final ContainerClusterProvider? provider;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'provider': ?provider?.toTfJson(),
  };
}

/// `provider` — derived from the provider schema description.
extension type const ContainerClusterProvider._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterProvider.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterProvider.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterProvider.arg(TfArg<String> arg) : this._(arg);

  static const calico = ContainerClusterProvider._(TfArgLiteral('CALICO'));

  static const List<ContainerClusterProvider> values = [calico];
}

/// Typed helper for the `node_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterNodeConfig {
  const ContainerClusterNodeConfig({
    this.bootDiskKmsKey,
    this.diskSizeGb,
    this.diskType,
    this.enableConfidentialStorage,
    this.flexStart,
    this.gpudirectStrategy,
    this.imageType,
    this.labels,
    this.localSsdCount,
    this.localSsdEncryptionMode,
    this.loggingVariant,
    this.machineType,
    this.maxRunDuration,
    this.metadata,
    this.minCpuPlatform,
    this.nodeGroup,
    this.oauthScopes,
    this.preemptible,
    this.resourceLabels,
    this.resourceManagerTags,
    this.serviceAccount,
    this.spot,
    this.storagePools,
    this.tags,
    this.advancedMachineFeatures,
    this.bootDisk,
    this.confidentialNodes,
    this.containerdConfig,
    this.ephemeralStorageLocalSsdConfig,
    this.fastSocket,
    this.gcfsConfig,
    this.guestAccelerator,
    this.gvnic,
    this.kubeletConfig,
    this.linuxNodeConfig,
    this.localNvmeSsdBlockConfig,
    this.nodeImageConfig,
    this.reservationAffinity,
    this.sandboxConfig,
    this.secondaryBootDisks,
    this.shieldedInstanceConfig,
    this.soleTenantConfig,
    this.taint,
    this.taintConfig,
    this.windowsNodeConfig,
    this.workloadMetadataConfig,
  });

  final TfArg<String>? bootDiskKmsKey;

  final TfArg<num>? diskSizeGb;

  final TfArg<String>? diskType;

  final TfArg<bool>? enableConfidentialStorage;

  final TfArg<bool>? flexStart;

  final ContainerClusterGpudirectStrategy? gpudirectStrategy;

  final TfArg<String>? imageType;

  final TfArg<Map<String, String>>? labels;

  final TfArg<num>? localSsdCount;

  final ContainerClusterLocalSsdEncryptionMode? localSsdEncryptionMode;

  final ContainerClusterLoggingVariant? loggingVariant;

  final TfArg<String>? machineType;

  final TfArg<String>? maxRunDuration;

  final TfArg<Map<String, String>>? metadata;

  final TfArg<String>? minCpuPlatform;

  final RefTo<GoogleComputeNodeGroup>? nodeGroup;

  final TfArg<List<String>>? oauthScopes;

  final TfArg<bool>? preemptible;

  final TfArg<Map<String, String>>? resourceLabels;

  final TfArg<Map<String, String>>? resourceManagerTags;

  final RefTo<GoogleServiceAccount>? serviceAccount;

  final TfArg<bool>? spot;

  final TfArg<List<String>>? storagePools;

  final TfArg<List<String>>? tags;

  final ContainerClusterAdvancedMachineFeatures? advancedMachineFeatures;

  final ContainerClusterBootDisk? bootDisk;

  final ContainerClusterConfidentialNodes? confidentialNodes;

  final ContainerClusterContainerdConfig? containerdConfig;

  final ContainerClusterEphemeralStorageLocalSsdConfig?
  ephemeralStorageLocalSsdConfig;

  final ContainerClusterFastSocket? fastSocket;

  final ContainerClusterGcfsConfig? gcfsConfig;

  final List<ContainerClusterGuestAccelerator>? guestAccelerator;

  final ContainerClusterGvnic? gvnic;

  final ContainerClusterKubeletConfig? kubeletConfig;

  final ContainerClusterNodeConfigLinuxNodeConfig? linuxNodeConfig;

  final ContainerClusterLocalNvmeSsdBlockConfig? localNvmeSsdBlockConfig;

  final List<ContainerClusterNodeImageConfig>? nodeImageConfig;

  final ContainerClusterReservationAffinity? reservationAffinity;

  final ContainerClusterSandboxConfig? sandboxConfig;

  final List<ContainerClusterSecondaryBootDisks>? secondaryBootDisks;

  final ContainerClusterShieldedInstanceConfig? shieldedInstanceConfig;

  final ContainerClusterSoleTenantConfig? soleTenantConfig;

  final List<ContainerClusterTaint>? taint;

  final ContainerClusterTaintConfig? taintConfig;

  final ContainerClusterWindowsNodeConfig? windowsNodeConfig;

  final ContainerClusterWorkloadMetadataConfig? workloadMetadataConfig;

  @internal
  Map<String, Object?> encode() => {
    'boot_disk_kms_key': ?bootDiskKmsKey?.toTfJson(),
    'disk_size_gb': ?diskSizeGb?.toTfJson(),
    'disk_type': ?diskType?.toTfJson(),
    'enable_confidential_storage': ?enableConfidentialStorage?.toTfJson(),
    'flex_start': ?flexStart?.toTfJson(),
    'gpudirect_strategy': ?gpudirectStrategy?.toTfJson(),
    'image_type': ?imageType?.toTfJson(),
    'labels': ?labels?.toTfJson(),
    'local_ssd_count': ?localSsdCount?.toTfJson(),
    'local_ssd_encryption_mode': ?localSsdEncryptionMode?.toTfJson(),
    'logging_variant': ?loggingVariant?.toTfJson(),
    'machine_type': ?machineType?.toTfJson(),
    'max_run_duration': ?maxRunDuration?.toTfJson(),
    'metadata': ?metadata?.toTfJson(),
    'min_cpu_platform': ?minCpuPlatform?.toTfJson(),
    'node_group': ?nodeGroup?.encodeAs('name').toTfJson(),
    'oauth_scopes': ?oauthScopes?.toTfJson(),
    'preemptible': ?preemptible?.toTfJson(),
    'resource_labels': ?resourceLabels?.toTfJson(),
    'resource_manager_tags': ?resourceManagerTags?.toTfJson(),
    'service_account': ?serviceAccount?.encodeAs('email').toTfJson(),
    'spot': ?spot?.toTfJson(),
    'storage_pools': ?storagePools?.toTfJson(),
    'tags': ?tags?.toTfJson(),
    'advanced_machine_features': ?advancedMachineFeatures?.encode(),
    'boot_disk': ?bootDisk?.encode(),
    'confidential_nodes': ?confidentialNodes?.encode(),
    'containerd_config': ?containerdConfig?.encode(),
    'ephemeral_storage_local_ssd_config': ?ephemeralStorageLocalSsdConfig
        ?.encode(),
    'fast_socket': ?fastSocket?.encode(),
    'gcfs_config': ?gcfsConfig?.encode(),
    if (guestAccelerator != null)
      'guest_accelerator': [for (final e in guestAccelerator!) e.encode()],
    'gvnic': ?gvnic?.encode(),
    'kubelet_config': ?kubeletConfig?.encode(),
    'linux_node_config': ?linuxNodeConfig?.encode(),
    'local_nvme_ssd_block_config': ?localNvmeSsdBlockConfig?.encode(),
    if (nodeImageConfig != null)
      'node_image_config': [for (final e in nodeImageConfig!) e.encode()],
    'reservation_affinity': ?reservationAffinity?.encode(),
    'sandbox_config': ?sandboxConfig?.encode(),
    if (secondaryBootDisks != null)
      'secondary_boot_disks': [for (final e in secondaryBootDisks!) e.encode()],
    'shielded_instance_config': ?shieldedInstanceConfig?.encode(),
    'sole_tenant_config': ?soleTenantConfig?.encode(),
    if (taint != null) 'taint': [for (final e in taint!) e.encode()],
    'taint_config': ?taintConfig?.encode(),
    'windows_node_config': ?windowsNodeConfig?.encode(),
    'workload_metadata_config': ?workloadMetadataConfig?.encode(),
  };
}

/// `gpudirect_strategy` — derived from the provider schema description.
extension type const ContainerClusterGpudirectStrategy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterGpudirectStrategy.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterGpudirectStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterGpudirectStrategy.arg(TfArg<String> arg) : this._(arg);

  static const rdma = ContainerClusterGpudirectStrategy._(TfArgLiteral('RDMA'));

  static const List<ContainerClusterGpudirectStrategy> values = [rdma];
}

/// `local_ssd_encryption_mode` — derived from the provider schema description.
extension type const ContainerClusterLocalSsdEncryptionMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterLocalSsdEncryptionMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterLocalSsdEncryptionMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterLocalSsdEncryptionMode.arg(TfArg<String> arg)
    : this._(arg);

  static const standardEncryption = ContainerClusterLocalSsdEncryptionMode._(
    TfArgLiteral('STANDARD_ENCRYPTION'),
  );
  static const ephemeralKeyEncryption =
      ContainerClusterLocalSsdEncryptionMode._(
        TfArgLiteral('EPHEMERAL_KEY_ENCRYPTION'),
      );

  static const List<ContainerClusterLocalSsdEncryptionMode> values = [
    standardEncryption,
    ephemeralKeyEncryption,
  ];
}

/// `logging_variant` — derived from the provider schema description.
extension type const ContainerClusterLoggingVariant._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterLoggingVariant.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterLoggingVariant.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterLoggingVariant.arg(TfArg<String> arg) : this._(arg);

  static const defaultCase = ContainerClusterLoggingVariant._(
    TfArgLiteral('DEFAULT'),
  );
  static const maxThroughput = ContainerClusterLoggingVariant._(
    TfArgLiteral('MAX_THROUGHPUT'),
  );

  static const List<ContainerClusterLoggingVariant> values = [
    defaultCase,
    maxThroughput,
  ];
}

/// Typed helper for the `node_config.advanced_machine_features` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterAdvancedMachineFeatures {
  const ContainerClusterAdvancedMachineFeatures({
    this.enableNestedVirtualization,
    this.performanceMonitoringUnit,
    required this.threadsPerCore,
  });

  final TfArg<bool>? enableNestedVirtualization;

  final ContainerClusterPerformanceMonitoringUnit? performanceMonitoringUnit;

  final TfArg<num> threadsPerCore;

  @internal
  Map<String, Object?> encode() => {
    'enable_nested_virtualization': ?enableNestedVirtualization?.toTfJson(),
    'performance_monitoring_unit': ?performanceMonitoringUnit?.toTfJson(),
    'threads_per_core': threadsPerCore.toTfJson(),
  };
}

/// `performance_monitoring_unit` — derived from the provider schema description.
extension type const ContainerClusterPerformanceMonitoringUnit._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterPerformanceMonitoringUnit.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterPerformanceMonitoringUnit.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterPerformanceMonitoringUnit.arg(TfArg<String> arg)
    : this._(arg);

  static const architectural = ContainerClusterPerformanceMonitoringUnit._(
    TfArgLiteral('ARCHITECTURAL'),
  );
  static const standard = ContainerClusterPerformanceMonitoringUnit._(
    TfArgLiteral('STANDARD'),
  );
  static const enhanced = ContainerClusterPerformanceMonitoringUnit._(
    TfArgLiteral('ENHANCED'),
  );

  static const List<ContainerClusterPerformanceMonitoringUnit> values = [
    architectural,
    standard,
    enhanced,
  ];
}

/// Typed helper for the `node_config.boot_disk` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterBootDisk {
  const ContainerClusterBootDisk({
    this.diskType,
    this.provisionedIops,
    this.provisionedThroughput,
    this.sizeGb,
  });

  final TfArg<String>? diskType;

  final TfArg<num>? provisionedIops;

  final TfArg<num>? provisionedThroughput;

  final TfArg<num>? sizeGb;

  @internal
  Map<String, Object?> encode() => {
    'disk_type': ?diskType?.toTfJson(),
    'provisioned_iops': ?provisionedIops?.toTfJson(),
    'provisioned_throughput': ?provisionedThroughput?.toTfJson(),
    'size_gb': ?sizeGb?.toTfJson(),
  };
}

/// Typed helper for the `node_config.containerd_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterContainerdConfig {
  const ContainerClusterContainerdConfig({
    this.privateRegistryAccessConfig,
    this.registryHosts,
    this.writableCgroups,
  });

  final ContainerClusterPrivateRegistryAccessConfig?
  privateRegistryAccessConfig;

  final List<ContainerClusterRegistryHosts>? registryHosts;

  final ContainerClusterWritableCgroups? writableCgroups;

  @internal
  Map<String, Object?> encode() => {
    'private_registry_access_config': ?privateRegistryAccessConfig?.encode(),
    if (registryHosts != null)
      'registry_hosts': [for (final e in registryHosts!) e.encode()],
    'writable_cgroups': ?writableCgroups?.encode(),
  };
}

/// Typed helper for the `node_config.containerd_config.private_registry_access_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterPrivateRegistryAccessConfig {
  const ContainerClusterPrivateRegistryAccessConfig({
    required this.enabled,
    this.certificateAuthorityDomainConfig,
  });

  final TfArg<bool> enabled;

  final List<ContainerClusterCertificateAuthorityDomainConfig>?
  certificateAuthorityDomainConfig;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    if (certificateAuthorityDomainConfig != null)
      'certificate_authority_domain_config': [
        for (final e in certificateAuthorityDomainConfig!) e.encode(),
      ],
  };
}

/// Typed helper for the `node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterCertificateAuthorityDomainConfig {
  const ContainerClusterCertificateAuthorityDomainConfig({
    required this.fqdns,
    required this.gcpSecretManagerCertificateConfig,
  });

  final TfArg<List<String>> fqdns;

  final ContainerClusterGcpSecretManagerCertificateConfig
  gcpSecretManagerCertificateConfig;

  @internal
  Map<String, Object?> encode() => {
    'fqdns': fqdns.toTfJson(),
    'gcp_secret_manager_certificate_config': gcpSecretManagerCertificateConfig
        .encode(),
  };
}

/// Typed helper for the `node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterGcpSecretManagerCertificateConfig {
  const ContainerClusterGcpSecretManagerCertificateConfig({
    required this.secretUri,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretUri;

  @internal
  Map<String, Object?> encode() => {
    'secret_uri': secretUri.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `node_config.containerd_config.registry_hosts` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterRegistryHosts {
  const ContainerClusterRegistryHosts({required this.server, this.hosts});

  final TfArg<String> server;

  final List<ContainerClusterHosts>? hosts;

  @internal
  Map<String, Object?> encode() => {
    'server': server.toTfJson(),
    if (hosts != null) 'hosts': [for (final e in hosts!) e.encode()],
  };
}

/// Typed helper for the `node_config.containerd_config.registry_hosts.hosts` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterHosts {
  const ContainerClusterHosts({
    this.capabilities,
    this.dialTimeout,
    required this.host,
    this.overridePath,
    this.ca,
    this.client,
    this.header,
  });

  final List<ContainerClusterCapabilities>? capabilities;

  final TfArg<String>? dialTimeout;

  final TfArg<String> host;

  final TfArg<bool>? overridePath;

  final List<ContainerClusterCa>? ca;

  final List<ContainerClusterClient>? client;

  final List<ContainerClusterHeader>? header;

  @internal
  Map<String, Object?> encode() => {
    'capabilities': ?capabilities?.toTfJson(),
    'dial_timeout': ?dialTimeout?.toTfJson(),
    'host': host.toTfJson(),
    'override_path': ?overridePath?.toTfJson(),
    if (ca != null) 'ca': [for (final e in ca!) e.encode()],
    if (client != null) 'client': [for (final e in client!) e.encode()],
    if (header != null) 'header': [for (final e in header!) e.encode()],
  };
}

/// `capabilities` — derived from the provider schema description.
extension type const ContainerClusterCapabilities._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterCapabilities.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterCapabilities.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterCapabilities.arg(TfArg<String> arg) : this._(arg);
  ContainerClusterCapabilities.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const hostCapabilityPull = ContainerClusterCapabilities._(
    TfArgLiteral('HOST_CAPABILITY_PULL'),
  );
  static const hostCapabilityResolve = ContainerClusterCapabilities._(
    TfArgLiteral('HOST_CAPABILITY_RESOLVE'),
  );
  static const hostCapabilityPush = ContainerClusterCapabilities._(
    TfArgLiteral('HOST_CAPABILITY_PUSH'),
  );

  static const List<ContainerClusterCapabilities> values = [
    hostCapabilityPull,
    hostCapabilityResolve,
    hostCapabilityPush,
  ];
}

/// Typed helper for the `node_config.containerd_config.registry_hosts.hosts.ca` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterCa {
  const ContainerClusterCa({this.gcpSecretManagerSecretUri});

  final RefTo<GoogleSecretManagerSecretVersion>? gcpSecretManagerSecretUri;

  @internal
  Map<String, Object?> encode() => {
    'gcp_secret_manager_secret_uri': ?gcpSecretManagerSecretUri
        ?.encodeAs('name')
        .toTfJson(),
  };
}

/// Typed helper for the `node_config.containerd_config.registry_hosts.hosts.client` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterClient {
  const ContainerClusterClient({required this.cert, this.key});

  final ContainerClusterCert cert;

  final ContainerClusterKey? key;

  @internal
  Map<String, Object?> encode() => {
    'cert': cert.encode(),
    'key': ?key?.encode(),
  };
}

/// Typed helper for the `node_config.containerd_config.registry_hosts.hosts.client.cert` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterCert {
  const ContainerClusterCert({this.gcpSecretManagerSecretUri});

  final RefTo<GoogleSecretManagerSecretVersion>? gcpSecretManagerSecretUri;

  @internal
  Map<String, Object?> encode() => {
    'gcp_secret_manager_secret_uri': ?gcpSecretManagerSecretUri
        ?.encodeAs('name')
        .toTfJson(),
  };
}

/// Typed helper for the `node_config.containerd_config.registry_hosts.hosts.client.key` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterKey {
  const ContainerClusterKey({this.gcpSecretManagerSecretUri});

  final RefTo<GoogleSecretManagerSecretVersion>? gcpSecretManagerSecretUri;

  @internal
  Map<String, Object?> encode() => {
    'gcp_secret_manager_secret_uri': ?gcpSecretManagerSecretUri
        ?.encodeAs('name')
        .toTfJson(),
  };
}

/// Typed helper for the `node_config.containerd_config.registry_hosts.hosts.header` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterHeader {
  const ContainerClusterHeader({required this.key, required this.value});

  final TfArg<String> key;

  final TfArg<List<String>> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `node_config.containerd_config.writable_cgroups` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterWritableCgroups {
  const ContainerClusterWritableCgroups({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `node_config.ephemeral_storage_local_ssd_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterEphemeralStorageLocalSsdConfig {
  const ContainerClusterEphemeralStorageLocalSsdConfig({
    this.dataCacheCount,
    required this.localSsdCount,
  });

  final TfArg<num>? dataCacheCount;

  final TfArg<num> localSsdCount;

  @internal
  Map<String, Object?> encode() => {
    'data_cache_count': ?dataCacheCount?.toTfJson(),
    'local_ssd_count': localSsdCount.toTfJson(),
  };
}

/// Typed helper for the `node_config.fast_socket` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterFastSocket {
  const ContainerClusterFastSocket({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `node_config.gcfs_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterGcfsConfig {
  const ContainerClusterGcfsConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `node_config.guest_accelerator` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterGuestAccelerator {
  const ContainerClusterGuestAccelerator({
    required this.count,
    this.gpuPartitionSize,
    required this.type,
    this.gpuDriverInstallationConfig,
    this.gpuSharingConfig,
  });

  final TfArg<num> count;

  final TfArg<String>? gpuPartitionSize;

  final TfArg<String> type;

  final ContainerClusterGpuDriverInstallationConfig?
  gpuDriverInstallationConfig;

  final ContainerClusterGpuSharingConfig? gpuSharingConfig;

  @internal
  Map<String, Object?> encode() => {
    'count': count.toTfJson(),
    'gpu_partition_size': ?gpuPartitionSize?.toTfJson(),
    'type': type.toTfJson(),
    'gpu_driver_installation_config': ?gpuDriverInstallationConfig?.encode(),
    'gpu_sharing_config': ?gpuSharingConfig?.encode(),
  };
}

/// Typed helper for the `node_config.guest_accelerator.gpu_driver_installation_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterGpuDriverInstallationConfig {
  const ContainerClusterGpuDriverInstallationConfig({
    required this.gpuDriverVersion,
  });

  final ContainerClusterGpuDriverVersion gpuDriverVersion;

  @internal
  Map<String, Object?> encode() => {
    'gpu_driver_version': gpuDriverVersion.toTfJson(),
  };
}

/// `gpu_driver_version` — derived from the provider schema description.
extension type const ContainerClusterGpuDriverVersion._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterGpuDriverVersion.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterGpuDriverVersion.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterGpuDriverVersion.arg(TfArg<String> arg) : this._(arg);

  static const installationDisabled = ContainerClusterGpuDriverVersion._(
    TfArgLiteral('INSTALLATION_DISABLED'),
  );
  static const defaultCase = ContainerClusterGpuDriverVersion._(
    TfArgLiteral('DEFAULT'),
  );
  static const latest = ContainerClusterGpuDriverVersion._(
    TfArgLiteral('LATEST'),
  );
  static const specific = ContainerClusterGpuDriverVersion._(
    TfArgLiteral('SPECIFIC'),
  );

  static const List<ContainerClusterGpuDriverVersion> values = [
    installationDisabled,
    defaultCase,
    latest,
    specific,
  ];
}

/// Typed helper for the `node_config.guest_accelerator.gpu_sharing_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterGpuSharingConfig {
  const ContainerClusterGpuSharingConfig({
    required this.gpuSharingStrategy,
    required this.maxSharedClientsPerGpu,
  });

  final ContainerClusterGpuSharingStrategy gpuSharingStrategy;

  final TfArg<num> maxSharedClientsPerGpu;

  @internal
  Map<String, Object?> encode() => {
    'gpu_sharing_strategy': gpuSharingStrategy.toTfJson(),
    'max_shared_clients_per_gpu': maxSharedClientsPerGpu.toTfJson(),
  };
}

/// `gpu_sharing_strategy` — derived from the provider schema description.
extension type const ContainerClusterGpuSharingStrategy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterGpuSharingStrategy.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterGpuSharingStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterGpuSharingStrategy.arg(TfArg<String> arg) : this._(arg);

  static const timeSharing = ContainerClusterGpuSharingStrategy._(
    TfArgLiteral('TIME_SHARING'),
  );
  static const mps = ContainerClusterGpuSharingStrategy._(TfArgLiteral('MPS'));

  static const List<ContainerClusterGpuSharingStrategy> values = [
    timeSharing,
    mps,
  ];
}

/// Typed helper for the `node_config.gvnic` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterGvnic {
  const ContainerClusterGvnic({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `node_config.kubelet_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterKubeletConfig {
  const ContainerClusterKubeletConfig({
    this.allowedUnsafeSysctls,
    this.containerLogMaxFiles,
    this.containerLogMaxSize,
    this.cpuCfsQuota,
    this.cpuCfsQuotaPeriod,
    this.cpuManagerPolicy,
    this.evictionMaxPodGracePeriodSeconds,
    this.imageGcHighThresholdPercent,
    this.imageGcLowThresholdPercent,
    this.imageMaximumGcAge,
    this.imageMinimumGcAge,
    this.insecureKubeletReadonlyPortEnabled,
    this.maxParallelImagePulls,
    this.podPidsLimit,
    this.shutdownGracePeriodCriticalPodsSeconds,
    this.shutdownGracePeriodSeconds,
    this.singleProcessOomKill,
    this.crashLoopBackOff,
    this.evictionMinimumReclaim,
    this.evictionSoft,
    this.evictionSoftGracePeriod,
    this.memoryManager,
    this.topologyManager,
  });

  final TfArg<List<String>>? allowedUnsafeSysctls;

  final TfArg<num>? containerLogMaxFiles;

  final TfArg<String>? containerLogMaxSize;

  final TfArg<bool>? cpuCfsQuota;

  final TfArg<String>? cpuCfsQuotaPeriod;

  final TfArg<String>? cpuManagerPolicy;

  final TfArg<num>? evictionMaxPodGracePeriodSeconds;

  final TfArg<num>? imageGcHighThresholdPercent;

  final TfArg<num>? imageGcLowThresholdPercent;

  final TfArg<String>? imageMaximumGcAge;

  final TfArg<String>? imageMinimumGcAge;

  final ContainerClusterInsecureKubeletReadonlyPortEnabled?
  insecureKubeletReadonlyPortEnabled;

  final TfArg<num>? maxParallelImagePulls;

  final TfArg<num>? podPidsLimit;

  final TfArg<num>? shutdownGracePeriodCriticalPodsSeconds;

  final TfArg<num>? shutdownGracePeriodSeconds;

  final TfArg<bool>? singleProcessOomKill;

  final ContainerClusterCrashLoopBackOff? crashLoopBackOff;

  final ContainerClusterEvictionMinimumReclaim? evictionMinimumReclaim;

  final ContainerClusterEvictionSoft? evictionSoft;

  final ContainerClusterEvictionSoftGracePeriod? evictionSoftGracePeriod;

  final ContainerClusterMemoryManager? memoryManager;

  final ContainerClusterTopologyManager? topologyManager;

  @internal
  Map<String, Object?> encode() => {
    'allowed_unsafe_sysctls': ?allowedUnsafeSysctls?.toTfJson(),
    'container_log_max_files': ?containerLogMaxFiles?.toTfJson(),
    'container_log_max_size': ?containerLogMaxSize?.toTfJson(),
    'cpu_cfs_quota': ?cpuCfsQuota?.toTfJson(),
    'cpu_cfs_quota_period': ?cpuCfsQuotaPeriod?.toTfJson(),
    'cpu_manager_policy': ?cpuManagerPolicy?.toTfJson(),
    'eviction_max_pod_grace_period_seconds': ?evictionMaxPodGracePeriodSeconds
        ?.toTfJson(),
    'image_gc_high_threshold_percent': ?imageGcHighThresholdPercent?.toTfJson(),
    'image_gc_low_threshold_percent': ?imageGcLowThresholdPercent?.toTfJson(),
    'image_maximum_gc_age': ?imageMaximumGcAge?.toTfJson(),
    'image_minimum_gc_age': ?imageMinimumGcAge?.toTfJson(),
    'insecure_kubelet_readonly_port_enabled':
        ?insecureKubeletReadonlyPortEnabled?.toTfJson(),
    'max_parallel_image_pulls': ?maxParallelImagePulls?.toTfJson(),
    'pod_pids_limit': ?podPidsLimit?.toTfJson(),
    'shutdown_grace_period_critical_pods_seconds':
        ?shutdownGracePeriodCriticalPodsSeconds?.toTfJson(),
    'shutdown_grace_period_seconds': ?shutdownGracePeriodSeconds?.toTfJson(),
    'single_process_oom_kill': ?singleProcessOomKill?.toTfJson(),
    'crash_loop_back_off': ?crashLoopBackOff?.encode(),
    'eviction_minimum_reclaim': ?evictionMinimumReclaim?.encode(),
    'eviction_soft': ?evictionSoft?.encode(),
    'eviction_soft_grace_period': ?evictionSoftGracePeriod?.encode(),
    'memory_manager': ?memoryManager?.encode(),
    'topology_manager': ?topologyManager?.encode(),
  };
}

/// `insecure_kubelet_readonly_port_enabled` — derived from the provider schema description.
extension type const ContainerClusterInsecureKubeletReadonlyPortEnabled._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterInsecureKubeletReadonlyPortEnabled.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterInsecureKubeletReadonlyPortEnabled.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterInsecureKubeletReadonlyPortEnabled.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const trueCase = ContainerClusterInsecureKubeletReadonlyPortEnabled._(
    TfArgLiteral('TRUE'),
  );
  static const falseCase = ContainerClusterInsecureKubeletReadonlyPortEnabled._(
    TfArgLiteral('FALSE'),
  );

  static const List<ContainerClusterInsecureKubeletReadonlyPortEnabled> values =
      [trueCase, falseCase];
}

/// Typed helper for the `node_config.kubelet_config.crash_loop_back_off` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterCrashLoopBackOff {
  const ContainerClusterCrashLoopBackOff({this.maxContainerRestartPeriod});

  final TfArg<String>? maxContainerRestartPeriod;

  @internal
  Map<String, Object?> encode() => {
    'max_container_restart_period': ?maxContainerRestartPeriod?.toTfJson(),
  };
}

/// Typed helper for the `node_config.kubelet_config.eviction_minimum_reclaim` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterEvictionMinimumReclaim {
  const ContainerClusterEvictionMinimumReclaim({
    this.imagefsAvailable,
    this.imagefsInodesFree,
    this.memoryAvailable,
    this.nodefsAvailable,
    this.nodefsInodesFree,
    this.pidAvailable,
  });

  final TfArg<String>? imagefsAvailable;

  final TfArg<String>? imagefsInodesFree;

  final TfArg<String>? memoryAvailable;

  final TfArg<String>? nodefsAvailable;

  final TfArg<String>? nodefsInodesFree;

  final TfArg<String>? pidAvailable;

  @internal
  Map<String, Object?> encode() => {
    'imagefs_available': ?imagefsAvailable?.toTfJson(),
    'imagefs_inodes_free': ?imagefsInodesFree?.toTfJson(),
    'memory_available': ?memoryAvailable?.toTfJson(),
    'nodefs_available': ?nodefsAvailable?.toTfJson(),
    'nodefs_inodes_free': ?nodefsInodesFree?.toTfJson(),
    'pid_available': ?pidAvailable?.toTfJson(),
  };
}

/// Typed helper for the `node_config.kubelet_config.eviction_soft` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterEvictionSoft {
  const ContainerClusterEvictionSoft({
    this.imagefsAvailable,
    this.imagefsInodesFree,
    this.memoryAvailable,
    this.nodefsAvailable,
    this.nodefsInodesFree,
    this.pidAvailable,
  });

  final TfArg<String>? imagefsAvailable;

  final TfArg<String>? imagefsInodesFree;

  final TfArg<String>? memoryAvailable;

  final TfArg<String>? nodefsAvailable;

  final TfArg<String>? nodefsInodesFree;

  final TfArg<String>? pidAvailable;

  @internal
  Map<String, Object?> encode() => {
    'imagefs_available': ?imagefsAvailable?.toTfJson(),
    'imagefs_inodes_free': ?imagefsInodesFree?.toTfJson(),
    'memory_available': ?memoryAvailable?.toTfJson(),
    'nodefs_available': ?nodefsAvailable?.toTfJson(),
    'nodefs_inodes_free': ?nodefsInodesFree?.toTfJson(),
    'pid_available': ?pidAvailable?.toTfJson(),
  };
}

/// Typed helper for the `node_config.kubelet_config.eviction_soft_grace_period` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterEvictionSoftGracePeriod {
  const ContainerClusterEvictionSoftGracePeriod({
    this.imagefsAvailable,
    this.imagefsInodesFree,
    this.memoryAvailable,
    this.nodefsAvailable,
    this.nodefsInodesFree,
    this.pidAvailable,
  });

  final TfArg<String>? imagefsAvailable;

  final TfArg<String>? imagefsInodesFree;

  final TfArg<String>? memoryAvailable;

  final TfArg<String>? nodefsAvailable;

  final TfArg<String>? nodefsInodesFree;

  final TfArg<String>? pidAvailable;

  @internal
  Map<String, Object?> encode() => {
    'imagefs_available': ?imagefsAvailable?.toTfJson(),
    'imagefs_inodes_free': ?imagefsInodesFree?.toTfJson(),
    'memory_available': ?memoryAvailable?.toTfJson(),
    'nodefs_available': ?nodefsAvailable?.toTfJson(),
    'nodefs_inodes_free': ?nodefsInodesFree?.toTfJson(),
    'pid_available': ?pidAvailable?.toTfJson(),
  };
}

/// Typed helper for the `node_config.kubelet_config.memory_manager` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterMemoryManager {
  const ContainerClusterMemoryManager({this.policy});

  final TfArg<String>? policy;

  @internal
  Map<String, Object?> encode() => {'policy': ?policy?.toTfJson()};
}

/// Typed helper for the `node_config.kubelet_config.topology_manager` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterTopologyManager {
  const ContainerClusterTopologyManager({this.policy, this.scope});

  final TfArg<String>? policy;

  final ContainerClusterTopologyManagerScope? scope;

  @internal
  Map<String, Object?> encode() => {
    'policy': ?policy?.toTfJson(),
    'scope': ?scope?.toTfJson(),
  };
}

/// `scope` — derived from the provider schema description.
extension type const ContainerClusterTopologyManagerScope._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterTopologyManagerScope.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterTopologyManagerScope.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterTopologyManagerScope.arg(TfArg<String> arg)
    : this._(arg);

  static const container = ContainerClusterTopologyManagerScope._(
    TfArgLiteral('container'),
  );
  static const pod = ContainerClusterTopologyManagerScope._(
    TfArgLiteral('pod'),
  );

  static const List<ContainerClusterTopologyManagerScope> values = [
    container,
    pod,
  ];
}

/// Typed helper for the `node_config.linux_node_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterNodeConfigLinuxNodeConfig {
  const ContainerClusterNodeConfigLinuxNodeConfig({
    this.cgroupMode,
    this.sysctls,
    this.transparentHugepageDefrag,
    this.transparentHugepageEnabled,
    this.accurateTimeConfig,
    this.customNodeInit,
    this.hugepagesConfig,
    this.nodeKernelModuleLoading,
    this.swapConfig,
  });

  final ContainerClusterCgroupMode? cgroupMode;

  final TfArg<Map<String, String>>? sysctls;

  final ContainerClusterTransparentHugepageDefrag? transparentHugepageDefrag;

  final ContainerClusterTransparentHugepageEnabled? transparentHugepageEnabled;

  final ContainerClusterAccurateTimeConfig? accurateTimeConfig;

  final ContainerClusterCustomNodeInit? customNodeInit;

  final ContainerClusterHugepagesConfig? hugepagesConfig;

  final ContainerClusterNodeKernelModuleLoading? nodeKernelModuleLoading;

  final ContainerClusterSwapConfig? swapConfig;

  @internal
  Map<String, Object?> encode() => {
    'cgroup_mode': ?cgroupMode?.toTfJson(),
    'sysctls': ?sysctls?.toTfJson(),
    'transparent_hugepage_defrag': ?transparentHugepageDefrag?.toTfJson(),
    'transparent_hugepage_enabled': ?transparentHugepageEnabled?.toTfJson(),
    'accurate_time_config': ?accurateTimeConfig?.encode(),
    'custom_node_init': ?customNodeInit?.encode(),
    'hugepages_config': ?hugepagesConfig?.encode(),
    'node_kernel_module_loading': ?nodeKernelModuleLoading?.encode(),
    'swap_config': ?swapConfig?.encode(),
  };
}

/// `cgroup_mode` — derived from the provider schema description.
extension type const ContainerClusterCgroupMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterCgroupMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterCgroupMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterCgroupMode.arg(TfArg<String> arg) : this._(arg);

  static const cgroupModeV1 = ContainerClusterCgroupMode._(
    TfArgLiteral('CGROUP_MODE_V1'),
  );
  static const cgroupModeV2 = ContainerClusterCgroupMode._(
    TfArgLiteral('CGROUP_MODE_V2'),
  );

  static const List<ContainerClusterCgroupMode> values = [
    cgroupModeV1,
    cgroupModeV2,
  ];
}

/// `transparent_hugepage_defrag` — derived from the provider schema description.
extension type const ContainerClusterTransparentHugepageDefrag._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterTransparentHugepageDefrag.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterTransparentHugepageDefrag.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterTransparentHugepageDefrag.arg(TfArg<String> arg)
    : this._(arg);

  static const transparentHugepageDefragAlways =
      ContainerClusterTransparentHugepageDefrag._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_DEFRAG_ALWAYS'),
      );
  static const transparentHugepageDefragDefer =
      ContainerClusterTransparentHugepageDefrag._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_DEFRAG_DEFER'),
      );
  static const transparentHugepageDefragDeferWithMadvise =
      ContainerClusterTransparentHugepageDefrag._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_DEFRAG_DEFER_WITH_MADVISE'),
      );
  static const transparentHugepageDefragMadvise =
      ContainerClusterTransparentHugepageDefrag._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_DEFRAG_MADVISE'),
      );
  static const transparentHugepageDefragNever =
      ContainerClusterTransparentHugepageDefrag._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_DEFRAG_NEVER'),
      );

  static const List<ContainerClusterTransparentHugepageDefrag> values = [
    transparentHugepageDefragAlways,
    transparentHugepageDefragDefer,
    transparentHugepageDefragDeferWithMadvise,
    transparentHugepageDefragMadvise,
    transparentHugepageDefragNever,
  ];
}

/// `transparent_hugepage_enabled` — derived from the provider schema description.
extension type const ContainerClusterTransparentHugepageEnabled._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterTransparentHugepageEnabled.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterTransparentHugepageEnabled.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterTransparentHugepageEnabled.arg(TfArg<String> arg)
    : this._(arg);

  static const transparentHugepageEnabledAlways =
      ContainerClusterTransparentHugepageEnabled._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_ENABLED_ALWAYS'),
      );
  static const transparentHugepageEnabledMadvise =
      ContainerClusterTransparentHugepageEnabled._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_ENABLED_MADVISE'),
      );
  static const transparentHugepageEnabledNever =
      ContainerClusterTransparentHugepageEnabled._(
        TfArgLiteral('TRANSPARENT_HUGEPAGE_ENABLED_NEVER'),
      );

  static const List<ContainerClusterTransparentHugepageEnabled> values = [
    transparentHugepageEnabledAlways,
    transparentHugepageEnabledMadvise,
    transparentHugepageEnabledNever,
  ];
}

/// Typed helper for the `node_config.linux_node_config.accurate_time_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterAccurateTimeConfig {
  const ContainerClusterAccurateTimeConfig({this.enablePtpKvmTimeSync});

  final TfArg<bool>? enablePtpKvmTimeSync;

  @internal
  Map<String, Object?> encode() => {
    'enable_ptp_kvm_time_sync': ?enablePtpKvmTimeSync?.toTfJson(),
  };
}

/// Typed helper for the `node_config.linux_node_config.custom_node_init` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterCustomNodeInit {
  const ContainerClusterCustomNodeInit({this.initScript});

  final ContainerClusterInitScript? initScript;

  @internal
  Map<String, Object?> encode() => {'init_script': ?initScript?.encode()};
}

/// Typed helper for the `node_config.linux_node_config.custom_node_init.init_script` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterInitScript {
  const ContainerClusterInitScript({
    this.gcpSecretManagerSecretUri,
    this.gcsGeneration,
    this.gcsUri,
  });

  final RefTo<GoogleSecretManagerSecretVersion>? gcpSecretManagerSecretUri;

  final TfArg<num>? gcsGeneration;

  final TfArg<String>? gcsUri;

  @internal
  Map<String, Object?> encode() => {
    'gcp_secret_manager_secret_uri': ?gcpSecretManagerSecretUri
        ?.encodeAs('name')
        .toTfJson(),
    'gcs_generation': ?gcsGeneration?.toTfJson(),
    'gcs_uri': ?gcsUri?.toTfJson(),
  };
}

/// Typed helper for the `node_config.linux_node_config.hugepages_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterHugepagesConfig {
  const ContainerClusterHugepagesConfig({
    this.hugepageSize1g,
    this.hugepageSize2m,
  });

  final TfArg<num>? hugepageSize1g;

  final TfArg<num>? hugepageSize2m;

  @internal
  Map<String, Object?> encode() => {
    'hugepage_size_1g': ?hugepageSize1g?.toTfJson(),
    'hugepage_size_2m': ?hugepageSize2m?.toTfJson(),
  };
}

/// Typed helper for the `node_config.linux_node_config.node_kernel_module_loading` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterNodeKernelModuleLoading {
  const ContainerClusterNodeKernelModuleLoading({this.policy});

  final ContainerClusterPolicy? policy;

  @internal
  Map<String, Object?> encode() => {'policy': ?policy?.toTfJson()};
}

/// `policy` — derived from the provider schema description.
extension type const ContainerClusterPolicy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterPolicy.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterPolicy.arg(TfArg<String> arg) : this._(arg);

  static const enforceSignedModules = ContainerClusterPolicy._(
    TfArgLiteral('ENFORCE_SIGNED_MODULES'),
  );
  static const doNotEnforceSignedModules = ContainerClusterPolicy._(
    TfArgLiteral('DO_NOT_ENFORCE_SIGNED_MODULES'),
  );

  static const List<ContainerClusterPolicy> values = [
    enforceSignedModules,
    doNotEnforceSignedModules,
  ];
}

/// Typed helper for the `node_config.linux_node_config.swap_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterSwapConfig {
  const ContainerClusterSwapConfig({
    this.enabled,
    this.bootDiskProfile,
    this.dedicatedLocalSsdProfile,
    this.encryptionConfig,
    this.ephemeralLocalSsdProfile,
  });

  final TfArg<bool>? enabled;

  final ContainerClusterBootDiskProfile? bootDiskProfile;

  final ContainerClusterDedicatedLocalSsdProfile? dedicatedLocalSsdProfile;

  final ContainerClusterEncryptionConfig? encryptionConfig;

  final ContainerClusterEphemeralLocalSsdProfile? ephemeralLocalSsdProfile;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'boot_disk_profile': ?bootDiskProfile?.encode(),
    'dedicated_local_ssd_profile': ?dedicatedLocalSsdProfile?.encode(),
    'encryption_config': ?encryptionConfig?.encode(),
    'ephemeral_local_ssd_profile': ?ephemeralLocalSsdProfile?.encode(),
  };
}

/// Typed helper for the `node_config.linux_node_config.swap_config.boot_disk_profile` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterBootDiskProfile {
  const ContainerClusterBootDiskProfile({
    this.swapSizeGib,
    this.swapSizePercent,
  });

  final TfArg<num>? swapSizeGib;

  final TfArg<num>? swapSizePercent;

  @internal
  Map<String, Object?> encode() => {
    'swap_size_gib': ?swapSizeGib?.toTfJson(),
    'swap_size_percent': ?swapSizePercent?.toTfJson(),
  };
}

/// Typed helper for the `node_config.linux_node_config.swap_config.dedicated_local_ssd_profile` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterDedicatedLocalSsdProfile {
  const ContainerClusterDedicatedLocalSsdProfile({this.diskCount});

  final TfArg<num>? diskCount;

  @internal
  Map<String, Object?> encode() => {'disk_count': ?diskCount?.toTfJson()};
}

/// Typed helper for the `node_config.linux_node_config.swap_config.encryption_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterEncryptionConfig {
  const ContainerClusterEncryptionConfig({this.disabled});

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': ?disabled?.toTfJson()};
}

/// Typed helper for the `node_config.linux_node_config.swap_config.ephemeral_local_ssd_profile` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterEphemeralLocalSsdProfile {
  const ContainerClusterEphemeralLocalSsdProfile({
    this.swapSizeGib,
    this.swapSizePercent,
  });

  final TfArg<num>? swapSizeGib;

  final TfArg<num>? swapSizePercent;

  @internal
  Map<String, Object?> encode() => {
    'swap_size_gib': ?swapSizeGib?.toTfJson(),
    'swap_size_percent': ?swapSizePercent?.toTfJson(),
  };
}

/// Typed helper for the `node_config.local_nvme_ssd_block_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterLocalNvmeSsdBlockConfig {
  const ContainerClusterLocalNvmeSsdBlockConfig({required this.localSsdCount});

  final TfArg<num> localSsdCount;

  @internal
  Map<String, Object?> encode() => {
    'local_ssd_count': localSsdCount.toTfJson(),
  };
}

/// Typed helper for the `node_config.node_image_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterNodeImageConfig {
  const ContainerClusterNodeImageConfig({this.image, this.imageProject});

  final TfArg<String>? image;

  final TfArg<String>? imageProject;

  @internal
  Map<String, Object?> encode() => {
    'image': ?image?.toTfJson(),
    'image_project': ?imageProject?.toTfJson(),
  };
}

/// Typed helper for the `node_config.reservation_affinity` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterReservationAffinity {
  const ContainerClusterReservationAffinity({
    required this.consumeReservationType,
    this.key,
    this.values,
  });

  final ContainerClusterConsumeReservationType consumeReservationType;

  final TfArg<String>? key;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'consume_reservation_type': consumeReservationType.toTfJson(),
    'key': ?key?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// `consume_reservation_type` — derived from the provider schema description.
extension type const ContainerClusterConsumeReservationType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterConsumeReservationType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterConsumeReservationType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterConsumeReservationType.arg(TfArg<String> arg)
    : this._(arg);

  static const noReservation = ContainerClusterConsumeReservationType._(
    TfArgLiteral('NO_RESERVATION'),
  );
  static const anyReservation = ContainerClusterConsumeReservationType._(
    TfArgLiteral('ANY_RESERVATION'),
  );
  static const specificReservation = ContainerClusterConsumeReservationType._(
    TfArgLiteral('SPECIFIC_RESERVATION'),
  );
  static const anyReservationThenFail =
      ContainerClusterConsumeReservationType._(
        TfArgLiteral('ANY_RESERVATION_THEN_FAIL'),
      );

  static const List<ContainerClusterConsumeReservationType> values = [
    noReservation,
    anyReservation,
    specificReservation,
    anyReservationThenFail,
  ];
}

/// Typed helper for the `node_config.sandbox_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterSandboxConfig {
  const ContainerClusterSandboxConfig({required this.type});

  final ContainerClusterSandboxConfigType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const ContainerClusterSandboxConfigType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterSandboxConfigType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterSandboxConfigType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterSandboxConfigType.arg(TfArg<String> arg) : this._(arg);

  static const gvisor = ContainerClusterSandboxConfigType._(
    TfArgLiteral('GVISOR'),
  );
  static const microvm = ContainerClusterSandboxConfigType._(
    TfArgLiteral('MICROVM'),
  );

  static const List<ContainerClusterSandboxConfigType> values = [
    gvisor,
    microvm,
  ];
}

/// Typed helper for the `node_config.secondary_boot_disks` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterSecondaryBootDisks {
  const ContainerClusterSecondaryBootDisks({
    required this.diskImage,
    this.mode,
  });

  final TfArg<String> diskImage;

  final ContainerClusterSecondaryBootDisksMode? mode;

  @internal
  Map<String, Object?> encode() => {
    'disk_image': diskImage.toTfJson(),
    'mode': ?mode?.toTfJson(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const ContainerClusterSecondaryBootDisksMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterSecondaryBootDisksMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterSecondaryBootDisksMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterSecondaryBootDisksMode.arg(TfArg<String> arg)
    : this._(arg);

  static const containerImageCache = ContainerClusterSecondaryBootDisksMode._(
    TfArgLiteral('CONTAINER_IMAGE_CACHE'),
  );

  static const List<ContainerClusterSecondaryBootDisksMode> values = [
    containerImageCache,
  ];
}

/// Typed helper for the `node_config.sole_tenant_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterSoleTenantConfig {
  const ContainerClusterSoleTenantConfig({
    this.minNodeCpus,
    required this.nodeAffinity,
  });

  final TfArg<num>? minNodeCpus;

  final List<ContainerClusterNodeAffinity> nodeAffinity;

  @internal
  Map<String, Object?> encode() => {
    'min_node_cpus': ?minNodeCpus?.toTfJson(),
    'node_affinity': [for (final e in nodeAffinity) e.encode()],
  };
}

/// Typed helper for the `node_config.sole_tenant_config.node_affinity` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterNodeAffinity {
  const ContainerClusterNodeAffinity({
    required this.key,
    required this.operator,
    required this.values,
  });

  final TfArg<String> key;

  final ContainerClusterOperator operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'operator': operator.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const ContainerClusterOperator._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterOperator.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterOperator.arg(TfArg<String> arg) : this._(arg);

  static const inCase = ContainerClusterOperator._(TfArgLiteral('IN'));
  static const notIn = ContainerClusterOperator._(TfArgLiteral('NOT_IN'));

  static const List<ContainerClusterOperator> values = [inCase, notIn];
}

/// Typed helper for the `node_config.taint` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterTaint {
  const ContainerClusterTaint({
    required this.effect,
    required this.key,
    required this.value,
  });

  final ContainerClusterEffect effect;

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'effect': effect.toTfJson(),
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// `effect` — derived from the provider schema description.
extension type const ContainerClusterEffect._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterEffect.variable(String name) : this._(TfArg.variable(name));
  ContainerClusterEffect.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterEffect.arg(TfArg<String> arg) : this._(arg);

  static const noSchedule = ContainerClusterEffect._(
    TfArgLiteral('NO_SCHEDULE'),
  );
  static const preferNoSchedule = ContainerClusterEffect._(
    TfArgLiteral('PREFER_NO_SCHEDULE'),
  );
  static const noExecute = ContainerClusterEffect._(TfArgLiteral('NO_EXECUTE'));

  static const List<ContainerClusterEffect> values = [
    noSchedule,
    preferNoSchedule,
    noExecute,
  ];
}

/// Typed helper for the `node_config.taint_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterTaintConfig {
  const ContainerClusterTaintConfig({required this.architectureTaintBehavior});

  final ContainerClusterArchitectureTaintBehavior architectureTaintBehavior;

  @internal
  Map<String, Object?> encode() => {
    'architecture_taint_behavior': architectureTaintBehavior.toTfJson(),
  };
}

/// `architecture_taint_behavior` — derived from the provider schema description.
extension type const ContainerClusterArchitectureTaintBehavior._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterArchitectureTaintBehavior.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterArchitectureTaintBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterArchitectureTaintBehavior.arg(TfArg<String> arg)
    : this._(arg);

  static const none = ContainerClusterArchitectureTaintBehavior._(
    TfArgLiteral('NONE'),
  );
  static const arm = ContainerClusterArchitectureTaintBehavior._(
    TfArgLiteral('ARM'),
  );

  static const List<ContainerClusterArchitectureTaintBehavior> values = [
    none,
    arm,
  ];
}

/// Typed helper for the `node_config.windows_node_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterWindowsNodeConfig {
  const ContainerClusterWindowsNodeConfig({this.osversion});

  final ContainerClusterOsversion? osversion;

  @internal
  Map<String, Object?> encode() => {'osversion': ?osversion?.toTfJson()};
}

/// `osversion` — derived from the provider schema description.
extension type const ContainerClusterOsversion._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterOsversion.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterOsversion.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterOsversion.arg(TfArg<String> arg) : this._(arg);

  static const osVersionLtsc2019 = ContainerClusterOsversion._(
    TfArgLiteral('OS_VERSION_LTSC2019'),
  );
  static const osVersionLtsc2022 = ContainerClusterOsversion._(
    TfArgLiteral('OS_VERSION_LTSC2022'),
  );

  static const List<ContainerClusterOsversion> values = [
    osVersionLtsc2019,
    osVersionLtsc2022,
  ];
}

/// Typed helper for the `node_config.workload_metadata_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterWorkloadMetadataConfig {
  const ContainerClusterWorkloadMetadataConfig({required this.mode});

  final ContainerClusterWorkloadMetadataConfigMode mode;

  @internal
  Map<String, Object?> encode() => {'mode': mode.toTfJson()};
}

/// `mode` — derived from the provider schema description.
extension type const ContainerClusterWorkloadMetadataConfigMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterWorkloadMetadataConfigMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterWorkloadMetadataConfigMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterWorkloadMetadataConfigMode.arg(TfArg<String> arg)
    : this._(arg);

  static const gceMetadata = ContainerClusterWorkloadMetadataConfigMode._(
    TfArgLiteral('GCE_METADATA'),
  );
  static const gkeMetadata = ContainerClusterWorkloadMetadataConfigMode._(
    TfArgLiteral('GKE_METADATA'),
  );

  static const List<ContainerClusterWorkloadMetadataConfigMode> values = [
    gceMetadata,
    gkeMetadata,
  ];
}

/// Typed helper for the `node_creation_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodeCreationConfig {
  const ContainerClusterNodeCreationConfig({required this.nodeCreationMode});

  final ContainerClusterNodeCreationMode nodeCreationMode;

  @internal
  Map<String, Object?> encode() => {
    'node_creation_mode': nodeCreationMode.toTfJson(),
  };
}

/// `node_creation_mode` — derived from the provider schema description.
extension type const ContainerClusterNodeCreationMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterNodeCreationMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterNodeCreationMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterNodeCreationMode.arg(TfArg<String> arg) : this._(arg);

  static const viaKubelet = ContainerClusterNodeCreationMode._(
    TfArgLiteral('VIA_KUBELET'),
  );
  static const viaControlPlane = ContainerClusterNodeCreationMode._(
    TfArgLiteral('VIA_CONTROL_PLANE'),
  );

  static const List<ContainerClusterNodeCreationMode> values = [
    viaKubelet,
    viaControlPlane,
  ];
}

/// Typed helper for the `node_pool` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodePool {
  const ContainerClusterNodePool({
    this.ignoreNodeCountChanges,
    this.initialNodeCount,
    this.maxPodsPerNode,
    this.name,
    this.namePrefix,
    this.nodeCount,
    this.nodeLocations,
    this.version,
    this.autoscaling,
    this.bestEffortProvisioning,
    this.maintenancePolicy,
    this.management,
    this.networkConfig,
    this.nodeConfig,
    this.nodeDrainConfig,
    this.placementPolicy,
    this.queuedProvisioning,
    this.upgradeSettings,
  });

  final TfArg<bool>? ignoreNodeCountChanges;

  final TfArg<num>? initialNodeCount;

  final TfArg<num>? maxPodsPerNode;

  final TfArg<String>? name;

  final TfArg<String>? namePrefix;

  final TfArg<num>? nodeCount;

  final TfArg<List<String>>? nodeLocations;

  final TfArg<String>? version;

  final ContainerClusterNodePoolAutoscaling? autoscaling;

  final ContainerClusterBestEffortProvisioning? bestEffortProvisioning;

  final List<ContainerClusterNodePoolMaintenancePolicy>? maintenancePolicy;

  final ContainerClusterManagement? management;

  final ContainerClusterNetworkConfig? networkConfig;

  final ContainerClusterNodeConfig? nodeConfig;

  final List<ContainerClusterNodeDrainConfig>? nodeDrainConfig;

  final ContainerClusterPlacementPolicy? placementPolicy;

  final ContainerClusterQueuedProvisioning? queuedProvisioning;

  final ContainerClusterUpgradeSettings? upgradeSettings;

  @internal
  Map<String, Object?> encode() => {
    'ignore_node_count_changes': ?ignoreNodeCountChanges?.toTfJson(),
    'initial_node_count': ?initialNodeCount?.toTfJson(),
    'max_pods_per_node': ?maxPodsPerNode?.toTfJson(),
    'name': ?name?.toTfJson(),
    'name_prefix': ?namePrefix?.toTfJson(),
    'node_count': ?nodeCount?.toTfJson(),
    'node_locations': ?nodeLocations?.toTfJson(),
    'version': ?version?.toTfJson(),
    'autoscaling': ?autoscaling?.encode(),
    'best_effort_provisioning': ?bestEffortProvisioning?.encode(),
    if (maintenancePolicy != null)
      'maintenance_policy': [for (final e in maintenancePolicy!) e.encode()],
    'management': ?management?.encode(),
    'network_config': ?networkConfig?.encode(),
    'node_config': ?nodeConfig?.encode(),
    if (nodeDrainConfig != null)
      'node_drain_config': [for (final e in nodeDrainConfig!) e.encode()],
    'placement_policy': ?placementPolicy?.encode(),
    'queued_provisioning': ?queuedProvisioning?.encode(),
    'upgrade_settings': ?upgradeSettings?.encode(),
  };
}

/// Typed helper for the `node_pool.autoscaling` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodePoolAutoscaling {
  const ContainerClusterNodePoolAutoscaling({
    this.locationPolicy,
    this.maxNodeCount,
    this.minNodeCount,
    this.totalMaxNodeCount,
    this.totalMinNodeCount,
  });

  final ContainerClusterLocationPolicy? locationPolicy;

  final TfArg<num>? maxNodeCount;

  final TfArg<num>? minNodeCount;

  final TfArg<num>? totalMaxNodeCount;

  final TfArg<num>? totalMinNodeCount;

  @internal
  Map<String, Object?> encode() => {
    'location_policy': ?locationPolicy?.toTfJson(),
    'max_node_count': ?maxNodeCount?.toTfJson(),
    'min_node_count': ?minNodeCount?.toTfJson(),
    'total_max_node_count': ?totalMaxNodeCount?.toTfJson(),
    'total_min_node_count': ?totalMinNodeCount?.toTfJson(),
  };
}

/// `location_policy` — derived from the provider schema description.
extension type const ContainerClusterLocationPolicy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterLocationPolicy.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterLocationPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterLocationPolicy.arg(TfArg<String> arg) : this._(arg);

  static const balanced = ContainerClusterLocationPolicy._(
    TfArgLiteral('BALANCED'),
  );
  static const any = ContainerClusterLocationPolicy._(TfArgLiteral('ANY'));

  static const List<ContainerClusterLocationPolicy> values = [balanced, any];
}

/// Typed helper for the `node_pool.best_effort_provisioning` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterBestEffortProvisioning {
  const ContainerClusterBestEffortProvisioning({
    required this.enabled,
    this.minProvisionNodes,
  });

  final TfArg<bool> enabled;

  final TfArg<num>? minProvisionNodes;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'min_provision_nodes': ?minProvisionNodes?.toTfJson(),
  };
}

/// Typed helper for the `node_pool.maintenance_policy` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodePoolMaintenancePolicy {
  const ContainerClusterNodePoolMaintenancePolicy({
    this.exclusionUntilEndOfSupport,
  });

  final List<ContainerClusterExclusionUntilEndOfSupport>?
  exclusionUntilEndOfSupport;

  @internal
  Map<String, Object?> encode() => {
    if (exclusionUntilEndOfSupport != null)
      'exclusion_until_end_of_support': [
        for (final e in exclusionUntilEndOfSupport!) e.encode(),
      ],
  };
}

/// Typed helper for the `node_pool.maintenance_policy.exclusion_until_end_of_support` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterExclusionUntilEndOfSupport {
  const ContainerClusterExclusionUntilEndOfSupport({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Typed helper for the `node_pool.network_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNetworkConfig {
  const ContainerClusterNetworkConfig({
    this.acceleratorNetworkProfile,
    this.createPodRange,
    this.enablePrivateNodes,
    this.podIpv4CidrBlock,
    this.podRange,
    this.subnetwork,
    this.additionalNodeNetworkConfigs,
    this.additionalPodNetworkConfigs,
    this.networkPerformanceConfig,
    this.podCidrOverprovisionConfig,
  });

  final TfArg<String>? acceleratorNetworkProfile;

  final TfArg<bool>? createPodRange;

  final TfArg<bool>? enablePrivateNodes;

  final TfArg<String>? podIpv4CidrBlock;

  final TfArg<String>? podRange;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  final List<ContainerClusterAdditionalNodeNetworkConfigs>?
  additionalNodeNetworkConfigs;

  final List<ContainerClusterAdditionalPodNetworkConfigs>?
  additionalPodNetworkConfigs;

  final ContainerClusterNetworkPerformanceConfig? networkPerformanceConfig;

  final ContainerClusterPodCidrOverprovisionConfig? podCidrOverprovisionConfig;

  @internal
  Map<String, Object?> encode() => {
    'accelerator_network_profile': ?acceleratorNetworkProfile?.toTfJson(),
    'create_pod_range': ?createPodRange?.toTfJson(),
    'enable_private_nodes': ?enablePrivateNodes?.toTfJson(),
    'pod_ipv4_cidr_block': ?podIpv4CidrBlock?.toTfJson(),
    'pod_range': ?podRange?.toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('id').toTfJson(),
    if (additionalNodeNetworkConfigs != null)
      'additional_node_network_configs': [
        for (final e in additionalNodeNetworkConfigs!) e.encode(),
      ],
    if (additionalPodNetworkConfigs != null)
      'additional_pod_network_configs': [
        for (final e in additionalPodNetworkConfigs!) e.encode(),
      ],
    'network_performance_config': ?networkPerformanceConfig?.encode(),
    'pod_cidr_overprovision_config': ?podCidrOverprovisionConfig?.encode(),
  };
}

/// Typed helper for the `node_pool.network_config.additional_node_network_configs` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAdditionalNodeNetworkConfigs {
  const ContainerClusterAdditionalNodeNetworkConfigs({
    this.network,
    this.subnetwork,
  });

  final RefTo<GoogleComputeNetwork>? network;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  @internal
  Map<String, Object?> encode() => {
    'network': ?network?.encodeAs('name').toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `node_pool.network_config.additional_pod_network_configs` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterAdditionalPodNetworkConfigs {
  const ContainerClusterAdditionalPodNetworkConfigs({
    this.maxPodsPerNode,
    this.secondaryPodRange,
    this.subnetwork,
  });

  final TfArg<num>? maxPodsPerNode;

  final TfArg<String>? secondaryPodRange;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  @internal
  Map<String, Object?> encode() => {
    'max_pods_per_node': ?maxPodsPerNode?.toTfJson(),
    'secondary_pod_range': ?secondaryPodRange?.toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `node_pool.node_drain_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodeDrainConfig {
  const ContainerClusterNodeDrainConfig({
    this.graceTerminationDuration,
    this.pdbTimeoutDuration,
    this.respectPdbDuringNodePoolDeletion,
  });

  final TfArg<String>? graceTerminationDuration;

  final TfArg<String>? pdbTimeoutDuration;

  final TfArg<bool>? respectPdbDuringNodePoolDeletion;

  @internal
  Map<String, Object?> encode() => {
    'grace_termination_duration': ?graceTerminationDuration?.toTfJson(),
    'pdb_timeout_duration': ?pdbTimeoutDuration?.toTfJson(),
    'respect_pdb_during_node_pool_deletion': ?respectPdbDuringNodePoolDeletion
        ?.toTfJson(),
  };
}

/// Typed helper for the `node_pool.placement_policy` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterPlacementPolicy {
  const ContainerClusterPlacementPolicy({
    this.policyName,
    this.tpuTopology,
    required this.type,
  });

  final RefTo<GoogleComputeResourcePolicy>? policyName;

  final TfArg<String>? tpuTopology;

  final ContainerClusterPlacementPolicyType type;

  @internal
  Map<String, Object?> encode() => {
    'policy_name': ?policyName?.encodeAs('name').toTfJson(),
    'tpu_topology': ?tpuTopology?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ContainerClusterPlacementPolicyType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterPlacementPolicyType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterPlacementPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterPlacementPolicyType.arg(TfArg<String> arg)
    : this._(arg);

  static const compact = ContainerClusterPlacementPolicyType._(
    TfArgLiteral('COMPACT'),
  );

  static const List<ContainerClusterPlacementPolicyType> values = [compact];
}

/// Typed helper for the `node_pool.queued_provisioning` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterQueuedProvisioning {
  const ContainerClusterQueuedProvisioning({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `node_pool.upgrade_settings` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterUpgradeSettings {
  const ContainerClusterUpgradeSettings({
    this.maxSurge,
    this.maxUnavailable,
    this.strategy,
    this.blueGreenSettings,
  });

  final TfArg<num>? maxSurge;

  final TfArg<num>? maxUnavailable;

  final ContainerClusterStrategy? strategy;

  final ContainerClusterBlueGreenSettings? blueGreenSettings;

  @internal
  Map<String, Object?> encode() => {
    'max_surge': ?maxSurge?.toTfJson(),
    'max_unavailable': ?maxUnavailable?.toTfJson(),
    'strategy': ?strategy?.toTfJson(),
    'blue_green_settings': ?blueGreenSettings?.encode(),
  };
}

/// Typed helper for the `node_pool.upgrade_settings.blue_green_settings` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterBlueGreenSettings {
  const ContainerClusterBlueGreenSettings({
    this.nodePoolSoakDuration,
    required this.standardRolloutPolicy,
  });

  final TfArg<String>? nodePoolSoakDuration;

  final ContainerClusterStandardRolloutPolicy standardRolloutPolicy;

  @internal
  Map<String, Object?> encode() => {
    'node_pool_soak_duration': ?nodePoolSoakDuration?.toTfJson(),
    'standard_rollout_policy': standardRolloutPolicy.encode(),
  };
}

/// Typed helper for the `node_pool_auto_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodePoolAutoConfig {
  const ContainerClusterNodePoolAutoConfig({
    this.resourceManagerTags,
    this.linuxNodeConfig,
    this.networkTags,
    this.nodeKubeletConfig,
  });

  final TfArg<Map<String, String>>? resourceManagerTags;

  final ContainerClusterNodePoolAutoConfigLinuxNodeConfig? linuxNodeConfig;

  final ContainerClusterNetworkTags? networkTags;

  final ContainerClusterNodeKubeletConfig? nodeKubeletConfig;

  @internal
  Map<String, Object?> encode() => {
    'resource_manager_tags': ?resourceManagerTags?.toTfJson(),
    'linux_node_config': ?linuxNodeConfig?.encode(),
    'network_tags': ?networkTags?.encode(),
    'node_kubelet_config': ?nodeKubeletConfig?.encode(),
  };
}

/// Typed helper for the `node_pool_auto_config.linux_node_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodePoolAutoConfigLinuxNodeConfig {
  const ContainerClusterNodePoolAutoConfigLinuxNodeConfig({
    this.cgroupMode,
    this.nodeKernelModuleLoading,
  });

  final ContainerClusterCgroupMode? cgroupMode;

  final ContainerClusterNodeKernelModuleLoading? nodeKernelModuleLoading;

  @internal
  Map<String, Object?> encode() => {
    'cgroup_mode': ?cgroupMode?.toTfJson(),
    'node_kernel_module_loading': ?nodeKernelModuleLoading?.encode(),
  };
}

/// Typed helper for the `node_pool_auto_config.network_tags` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNetworkTags {
  const ContainerClusterNetworkTags({this.tags});

  final TfArg<List<String>>? tags;

  @internal
  Map<String, Object?> encode() => {'tags': ?tags?.toTfJson()};
}

/// Typed helper for the `node_pool_auto_config.node_kubelet_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodeKubeletConfig {
  const ContainerClusterNodeKubeletConfig({
    this.insecureKubeletReadonlyPortEnabled,
  });

  final ContainerClusterInsecureKubeletReadonlyPortEnabled?
  insecureKubeletReadonlyPortEnabled;

  @internal
  Map<String, Object?> encode() => {
    'insecure_kubelet_readonly_port_enabled':
        ?insecureKubeletReadonlyPortEnabled?.toTfJson(),
  };
}

/// Typed helper for the `node_pool_defaults` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodePoolDefaults {
  const ContainerClusterNodePoolDefaults({this.nodeConfigDefaults});

  final ContainerClusterNodeConfigDefaults? nodeConfigDefaults;

  @internal
  Map<String, Object?> encode() => {
    'node_config_defaults': ?nodeConfigDefaults?.encode(),
  };
}

/// Typed helper for the `node_pool_defaults.node_config_defaults` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNodeConfigDefaults {
  const ContainerClusterNodeConfigDefaults({
    this.insecureKubeletReadonlyPortEnabled,
    this.loggingVariant,
    this.containerdConfig,
    this.gcfsConfig,
  });

  final ContainerClusterInsecureKubeletReadonlyPortEnabled?
  insecureKubeletReadonlyPortEnabled;

  final ContainerClusterLoggingVariant? loggingVariant;

  final ContainerClusterContainerdConfig? containerdConfig;

  final ContainerClusterGcfsConfig? gcfsConfig;

  @internal
  Map<String, Object?> encode() => {
    'insecure_kubelet_readonly_port_enabled':
        ?insecureKubeletReadonlyPortEnabled?.toTfJson(),
    'logging_variant': ?loggingVariant?.toTfJson(),
    'containerd_config': ?containerdConfig?.encode(),
    'gcfs_config': ?gcfsConfig?.encode(),
  };
}

/// Typed helper for the `notification_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterNotificationConfig {
  const ContainerClusterNotificationConfig({required this.pubsub});

  final ContainerClusterPubsub pubsub;

  @internal
  Map<String, Object?> encode() => {'pubsub': pubsub.encode()};
}

/// Typed helper for the `notification_config.pubsub` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterPubsub {
  const ContainerClusterPubsub({
    required this.enabled,
    this.topic,
    this.filter,
  });

  final TfArg<bool> enabled;

  final RefTo<GooglePubsubTopic>? topic;

  final ContainerClusterFilter? filter;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'topic': ?topic?.encodeAs('id').toTfJson(),
    'filter': ?filter?.encode(),
  };
}

/// Typed helper for the `notification_config.pubsub.filter` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterFilter {
  const ContainerClusterFilter({required this.eventType});

  final List<ContainerClusterEventType> eventType;

  @internal
  Map<String, Object?> encode() => {'event_type': eventType.toTfJson()};
}

/// `event_type` — derived from the provider schema description.
extension type const ContainerClusterEventType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterEventType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterEventType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterEventType.arg(TfArg<String> arg) : this._(arg);
  ContainerClusterEventType.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const upgradeAvailableEvent = ContainerClusterEventType._(
    TfArgLiteral('UPGRADE_AVAILABLE_EVENT'),
  );
  static const upgradeEvent = ContainerClusterEventType._(
    TfArgLiteral('UPGRADE_EVENT'),
  );
  static const securityBulletinEvent = ContainerClusterEventType._(
    TfArgLiteral('SECURITY_BULLETIN_EVENT'),
  );
  static const upgradeInfoEvent = ContainerClusterEventType._(
    TfArgLiteral('UPGRADE_INFO_EVENT'),
  );

  static const List<ContainerClusterEventType> values = [
    upgradeAvailableEvent,
    upgradeEvent,
    securityBulletinEvent,
    upgradeInfoEvent,
  ];
}

/// Typed helper for the `pod_autoscaling` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterPodAutoscaling {
  const ContainerClusterPodAutoscaling({required this.hpaProfile});

  final ContainerClusterHpaProfile hpaProfile;

  @internal
  Map<String, Object?> encode() => {'hpa_profile': hpaProfile.toTfJson()};
}

/// `hpa_profile` — derived from the provider schema description.
extension type const ContainerClusterHpaProfile._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterHpaProfile.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterHpaProfile.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterHpaProfile.arg(TfArg<String> arg) : this._(arg);

  static const none = ContainerClusterHpaProfile._(TfArgLiteral('NONE'));
  static const performance = ContainerClusterHpaProfile._(
    TfArgLiteral('PERFORMANCE'),
  );

  static const List<ContainerClusterHpaProfile> values = [none, performance];
}

/// Typed helper for the `private_cluster_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterPrivateClusterConfig {
  const ContainerClusterPrivateClusterConfig({
    this.enablePrivateEndpoint,
    this.enablePrivateNodes,
    this.masterIpv4CidrBlock,
    this.privateEndpointSubnetwork,
    this.masterGlobalAccessConfig,
  });

  final TfArg<bool>? enablePrivateEndpoint;

  final TfArg<bool>? enablePrivateNodes;

  final TfArg<String>? masterIpv4CidrBlock;

  final RefTo<GoogleComputeSubnetwork>? privateEndpointSubnetwork;

  final ContainerClusterMasterGlobalAccessConfig? masterGlobalAccessConfig;

  @internal
  Map<String, Object?> encode() => {
    'enable_private_endpoint': ?enablePrivateEndpoint?.toTfJson(),
    'enable_private_nodes': ?enablePrivateNodes?.toTfJson(),
    'master_ipv4_cidr_block': ?masterIpv4CidrBlock?.toTfJson(),
    'private_endpoint_subnetwork': ?privateEndpointSubnetwork
        ?.encodeAs('id')
        .toTfJson(),
    'master_global_access_config': ?masterGlobalAccessConfig?.encode(),
  };
}

/// Typed helper for the `private_cluster_config.master_global_access_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterMasterGlobalAccessConfig {
  const ContainerClusterMasterGlobalAccessConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `rbac_binding_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRbacBindingConfig {
  const ContainerClusterRbacBindingConfig({
    this.enableInsecureBindingSystemAuthenticated,
    this.enableInsecureBindingSystemUnauthenticated,
  });

  final TfArg<bool>? enableInsecureBindingSystemAuthenticated;

  final TfArg<bool>? enableInsecureBindingSystemUnauthenticated;

  @internal
  Map<String, Object?> encode() => {
    'enable_insecure_binding_system_authenticated':
        ?enableInsecureBindingSystemAuthenticated?.toTfJson(),
    'enable_insecure_binding_system_unauthenticated':
        ?enableInsecureBindingSystemUnauthenticated?.toTfJson(),
  };
}

/// Typed helper for the `release_channel` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterReleaseChannel {
  const ContainerClusterReleaseChannel({required this.channel});

  final ContainerClusterReleaseChannelChannel channel;

  @internal
  Map<String, Object?> encode() => {'channel': channel.toTfJson()};
}

/// `channel` — derived from the provider schema description.
extension type const ContainerClusterReleaseChannelChannel._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterReleaseChannelChannel.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterReleaseChannelChannel.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterReleaseChannelChannel.arg(TfArg<String> arg)
    : this._(arg);

  static const unspecified = ContainerClusterReleaseChannelChannel._(
    TfArgLiteral('UNSPECIFIED'),
  );
  static const rapid = ContainerClusterReleaseChannelChannel._(
    TfArgLiteral('RAPID'),
  );
  static const regular = ContainerClusterReleaseChannelChannel._(
    TfArgLiteral('REGULAR'),
  );
  static const stable = ContainerClusterReleaseChannelChannel._(
    TfArgLiteral('STABLE'),
  );
  static const extended = ContainerClusterReleaseChannelChannel._(
    TfArgLiteral('EXTENDED'),
  );

  static const List<ContainerClusterReleaseChannelChannel> values = [
    unspecified,
    rapid,
    regular,
    stable,
    extended,
  ];
}

/// Typed helper for the `resource_usage_export_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterResourceUsageExportConfig {
  const ContainerClusterResourceUsageExportConfig({
    this.enableNetworkEgressMetering,
    this.enableResourceConsumptionMetering,
    required this.bigqueryDestination,
  });

  final TfArg<bool>? enableNetworkEgressMetering;

  final TfArg<bool>? enableResourceConsumptionMetering;

  final ContainerClusterBigqueryDestination bigqueryDestination;

  @internal
  Map<String, Object?> encode() => {
    'enable_network_egress_metering': ?enableNetworkEgressMetering?.toTfJson(),
    'enable_resource_consumption_metering': ?enableResourceConsumptionMetering
        ?.toTfJson(),
    'bigquery_destination': bigqueryDestination.encode(),
  };
}

/// Typed helper for the `resource_usage_export_config.bigquery_destination` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterBigqueryDestination {
  const ContainerClusterBigqueryDestination({required this.datasetId});

  final RefTo<GoogleBigqueryDataset> datasetId;

  @internal
  Map<String, Object?> encode() => {
    'dataset_id': datasetId.encodeAs('dataset_id').toTfJson(),
  };
}

/// Typed helper for the `rollback_safe_upgrade` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterRollbackSafeUpgrade {
  const ContainerClusterRollbackSafeUpgrade({this.controlPlaneSoakDuration});

  final TfArg<String>? controlPlaneSoakDuration;

  @internal
  Map<String, Object?> encode() => {
    'control_plane_soak_duration': ?controlPlaneSoakDuration?.toTfJson(),
  };
}

/// Typed helper for the `schedule_upgrade_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterScheduleUpgradeConfig {
  const ContainerClusterScheduleUpgradeConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `secret_manager_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterSecretManagerConfig {
  const ContainerClusterSecretManagerConfig({
    required this.enabled,
    this.rotationConfig,
  });

  final TfArg<bool> enabled;

  final ContainerClusterRotationConfig? rotationConfig;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'rotation_config': ?rotationConfig?.encode(),
  };
}

/// Typed helper for the `secret_manager_config.rotation_config` block of
/// `google_container_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerClusterRotationConfig {
  const ContainerClusterRotationConfig({
    required this.enabled,
    this.rotationInterval,
  });

  final TfArg<bool> enabled;

  final TfArg<String>? rotationInterval;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'rotation_interval': ?rotationInterval?.toTfJson(),
  };
}

/// Typed helper for the `secret_sync_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterSecretSyncConfig {
  const ContainerClusterSecretSyncConfig({
    required this.enabled,
    this.rotationConfig,
  });

  final TfArg<bool> enabled;

  final ContainerClusterRotationConfig? rotationConfig;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'rotation_config': ?rotationConfig?.encode(),
  };
}

/// Typed helper for the `security_posture_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterSecurityPostureConfig {
  const ContainerClusterSecurityPostureConfig({
    this.mode,
    this.vulnerabilityMode,
  });

  final ContainerClusterSecurityPostureConfigMode? mode;

  final ContainerClusterVulnerabilityMode? vulnerabilityMode;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'vulnerability_mode': ?vulnerabilityMode?.toTfJson(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const ContainerClusterSecurityPostureConfigMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContainerClusterSecurityPostureConfigMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterSecurityPostureConfigMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterSecurityPostureConfigMode.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = ContainerClusterSecurityPostureConfigMode._(
    TfArgLiteral('DISABLED'),
  );
  static const basic = ContainerClusterSecurityPostureConfigMode._(
    TfArgLiteral('BASIC'),
  );
  static const enterprise = ContainerClusterSecurityPostureConfigMode._(
    TfArgLiteral('ENTERPRISE'),
  );

  static const List<ContainerClusterSecurityPostureConfigMode> values = [
    disabled,
    basic,
    enterprise,
  ];
}

/// `vulnerability_mode` — derived from the provider schema description.
extension type const ContainerClusterVulnerabilityMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerClusterVulnerabilityMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerClusterVulnerabilityMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerClusterVulnerabilityMode.arg(TfArg<String> arg) : this._(arg);

  static const vulnerabilityDisabled = ContainerClusterVulnerabilityMode._(
    TfArgLiteral('VULNERABILITY_DISABLED'),
  );
  static const vulnerabilityBasic = ContainerClusterVulnerabilityMode._(
    TfArgLiteral('VULNERABILITY_BASIC'),
  );
  static const vulnerabilityEnterprise = ContainerClusterVulnerabilityMode._(
    TfArgLiteral('VULNERABILITY_ENTERPRISE'),
  );

  static const List<ContainerClusterVulnerabilityMode> values = [
    vulnerabilityDisabled,
    vulnerabilityBasic,
    vulnerabilityEnterprise,
  ];
}

/// Typed helper for the `service_external_ips_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterServiceExternalIpsConfig {
  const ContainerClusterServiceExternalIpsConfig({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `user_managed_keys_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterUserManagedKeysConfig {
  const ContainerClusterUserManagedKeysConfig({
    this.aggregationCa,
    this.clusterCa,
    this.controlPlaneDiskEncryptionKey,
    this.etcdApiCa,
    this.etcdPeerCa,
    this.gkeopsEtcdBackupEncryptionKey,
    this.serviceAccountSigningKeys,
    this.serviceAccountVerificationKeys,
  });

  final RefTo<GooglePrivatecaCaPool>? aggregationCa;

  final RefTo<GooglePrivatecaCaPool>? clusterCa;

  final TfArg<String>? controlPlaneDiskEncryptionKey;

  final RefTo<GooglePrivatecaCaPool>? etcdApiCa;

  final RefTo<GooglePrivatecaCaPool>? etcdPeerCa;

  final TfArg<String>? gkeopsEtcdBackupEncryptionKey;

  final TfArg<List<String>>? serviceAccountSigningKeys;

  final TfArg<List<String>>? serviceAccountVerificationKeys;

  @internal
  Map<String, Object?> encode() => {
    'aggregation_ca': ?aggregationCa?.encodeAs('id').toTfJson(),
    'cluster_ca': ?clusterCa?.encodeAs('id').toTfJson(),
    'control_plane_disk_encryption_key': ?controlPlaneDiskEncryptionKey
        ?.toTfJson(),
    'etcd_api_ca': ?etcdApiCa?.encodeAs('id').toTfJson(),
    'etcd_peer_ca': ?etcdPeerCa?.encodeAs('id').toTfJson(),
    'gkeops_etcd_backup_encryption_key': ?gkeopsEtcdBackupEncryptionKey
        ?.toTfJson(),
    'service_account_signing_keys': ?serviceAccountSigningKeys?.toTfJson(),
    'service_account_verification_keys': ?serviceAccountVerificationKeys
        ?.toTfJson(),
  };
}

/// Typed helper for the `vertical_pod_autoscaling` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterVerticalPodAutoscaling {
  const ContainerClusterVerticalPodAutoscaling({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `workload_identity_config` block of
/// `google_container_cluster` (derived from provider schema).
@immutable
final class ContainerClusterWorkloadIdentityConfig {
  const ContainerClusterWorkloadIdentityConfig({this.workloadPool});

  final TfArg<String>? workloadPool;

  @internal
  Map<String, Object?> encode() => {'workload_pool': ?workloadPool?.toTfJson()};
}

/// Factory wrapper for `google_container_cluster`.
///
/// Container Cluster
///
/// Example (GKE Standard on an existing VPC / subnetwork):
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final subnet = add(GoogleComputeSubnetwork('subnet', name: .literal('subnet'), network: vpc.ref));
/// final cluster = GoogleContainerCluster(
///   'main',
///   name: TfArg.literal('main-gke'),
///   location: TfArg.literal('asia-northeast1'),
///   initialNodeCount: TfArg.literal(1),
///   removeDefaultNodePool: TfArg.literal(true),
///   network: vpc.ref,
///   subnetwork: subnet.ref,
/// );
/// ```
///
/// Pair with [GoogleContainerNodePool] when `removeDefaultNodePool` is
/// true — the default pool is deleted after cluster creation.
final class GoogleContainerCluster extends Resource {
  GoogleContainerCluster(
    super.localName, {
    TfArg<bool>? allowNetAdmin,
    TfArg<List<String>>? autopilotPrivilegedAdmission,
    TfArg<String>? clusterIpv4Cidr,
    ContainerClusterDatapathProvider? datapathProvider,
    TfArg<String>? dataplaneOptimizationMode,
    TfArg<num>? defaultMaxPodsPerNode,
    TfArg<String>? deletionPolicy,
    TfArg<bool>? deletionProtection,
    TfArg<String>? description,
    TfArg<String>? desiredEmulatedVersion,
    TfArg<bool>? disableL4LbFirewallReconciliation,
    TfArg<bool>? enableAutopilot,
    TfArg<bool>? enableCiliumClusterwideNetworkPolicy,
    TfArg<bool>? enableFqdnNetworkPolicy,
    TfArg<bool>? enableIntranodeVisibility,
    TfArg<bool>? enableKubernetesAlpha,
    TfArg<bool>? enableL4IlbSubsetting,
    TfArg<bool>? enableLegacyAbac,
    TfArg<bool>? enableMultiNetworking,
    TfArg<bool>? enableShieldedNodes,
    TfArg<bool>? enableTpu,
    TfArg<bool>? ignoreNodeCountChanges,
    ContainerClusterInTransitEncryptionConfig? inTransitEncryptionConfig,
    TfArg<num>? initialNodeCount,
    TfArg<String>? location,
    TfArg<String>? loggingService,
    TfArg<String>? minMasterVersion,
    TfArg<String>? monitoringService,
    required TfArg<String> name,
    RefTo<GoogleComputeNetwork>? network,
    TfArg<String>? networkingMode,
    TfArg<List<String>>? nodeLocations,
    TfArg<String>? nodeVersion,
    ContainerClusterPrivateIpv6GoogleAccess? privateIpv6GoogleAccess,
    TfArg<String>? project,
    TfArg<bool>? removeDefaultNodePool,
    TfArg<Map<String, String>>? resourceLabels,
    TfArg<bool>? skipNodePoolRefresh,
    RefTo<GoogleComputeSubnetwork>? subnetwork,
    ContainerClusterAddonsConfig? addonsConfig,
    ContainerClusterAnonymousAuthenticationConfig?
    anonymousAuthenticationConfig,
    ContainerClusterAuthenticatorGroupsConfig? authenticatorGroupsConfig,
    ContainerClusterAutopilotClusterPolicyConfig? autopilotClusterPolicyConfig,
    ContainerClusterBinaryAuthorization? binaryAuthorization,
    ContainerClusterAutoscaling? clusterAutoscaling,
    ContainerClusterConfidentialNodes? confidentialNodes,
    ContainerClusterControlPlaneEndpointsConfig? controlPlaneEndpointsConfig,
    ContainerClusterCostManagementConfig? costManagementConfig,
    ContainerClusterDatabaseEncryption? databaseEncryption,
    ContainerClusterDefaultSnatStatus? defaultSnatStatus,
    ContainerClusterDnsConfig? dnsConfig,
    ContainerClusterEnableK8sBetaApis? enableK8sBetaApis,
    ContainerClusterEnterpriseConfig? enterpriseConfig,
    ContainerClusterFleet? fleet,
    ContainerClusterGatewayApiConfig? gatewayApiConfig,
    ContainerClusterGkeAutoUpgradeConfig? gkeAutoUpgradeConfig,
    ContainerClusterIdentityServiceConfig? identityServiceConfig,
    ContainerClusterIpAllocationPolicy? ipAllocationPolicy,
    ContainerClusterLoggingConfig? loggingConfig,
    ContainerClusterMaintenancePolicy? maintenancePolicy,
    ContainerClusterManagedOpentelemetryConfig? managedOpentelemetryConfig,
    ContainerClusterMasterAuth? masterAuth,
    ContainerClusterMasterAuthorizedNetworksConfig?
    masterAuthorizedNetworksConfig,
    ContainerClusterMeshCertificates? meshCertificates,
    ContainerClusterMonitoringConfig? monitoringConfig,
    ContainerClusterNetworkPerformanceConfig? networkPerformanceConfig,
    ContainerClusterNetworkPolicy? networkPolicy,
    ContainerClusterNodeConfig? nodeConfig,
    ContainerClusterNodeCreationConfig? nodeCreationConfig,
    List<ContainerClusterNodePool>? nodePool,
    ContainerClusterNodePoolAutoConfig? nodePoolAutoConfig,
    ContainerClusterNodePoolDefaults? nodePoolDefaults,
    ContainerClusterNotificationConfig? notificationConfig,
    ContainerClusterPodAutoscaling? podAutoscaling,
    ContainerClusterPrivateClusterConfig? privateClusterConfig,
    ContainerClusterRbacBindingConfig? rbacBindingConfig,
    ContainerClusterReleaseChannel? releaseChannel,
    ContainerClusterResourceUsageExportConfig? resourceUsageExportConfig,
    ContainerClusterRollbackSafeUpgrade? rollbackSafeUpgrade,
    ContainerClusterScheduleUpgradeConfig? scheduleUpgradeConfig,
    ContainerClusterSecretManagerConfig? secretManagerConfig,
    ContainerClusterSecretSyncConfig? secretSyncConfig,
    ContainerClusterSecurityPostureConfig? securityPostureConfig,
    ContainerClusterServiceExternalIpsConfig? serviceExternalIpsConfig,
    ContainerClusterUserManagedKeysConfig? userManagedKeysConfig,
    ContainerClusterVerticalPodAutoscaling? verticalPodAutoscaling,
    ContainerClusterWorkloadIdentityConfig? workloadIdentityConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allow_net_admin': ?allowNetAdmin,
           'autopilot_privileged_admission': ?autopilotPrivilegedAdmission,
           'cluster_ipv4_cidr': ?clusterIpv4Cidr,
           'datapath_provider': ?datapathProvider,
           'dataplane_optimization_mode': ?dataplaneOptimizationMode,
           'default_max_pods_per_node': ?defaultMaxPodsPerNode,
           'deletion_policy': ?deletionPolicy,
           'deletion_protection': ?deletionProtection,
           'description': ?description,
           'desired_emulated_version': ?desiredEmulatedVersion,
           'disable_l4_lb_firewall_reconciliation':
               ?disableL4LbFirewallReconciliation,
           'enable_autopilot': ?enableAutopilot,
           'enable_cilium_clusterwide_network_policy':
               ?enableCiliumClusterwideNetworkPolicy,
           'enable_fqdn_network_policy': ?enableFqdnNetworkPolicy,
           'enable_intranode_visibility': ?enableIntranodeVisibility,
           'enable_kubernetes_alpha': ?enableKubernetesAlpha,
           'enable_l4_ilb_subsetting': ?enableL4IlbSubsetting,
           'enable_legacy_abac': ?enableLegacyAbac,
           'enable_multi_networking': ?enableMultiNetworking,
           'enable_shielded_nodes': ?enableShieldedNodes,
           'enable_tpu': ?enableTpu,
           'ignore_node_count_changes': ?ignoreNodeCountChanges,
           'in_transit_encryption_config': ?inTransitEncryptionConfig,
           'initial_node_count': ?initialNodeCount,
           'location': ?location,
           'logging_service': ?loggingService,
           'min_master_version': ?minMasterVersion,
           'monitoring_service': ?monitoringService,
           'name': name,
           'network': ?network?.encodeAs('id'),
           'networking_mode': ?networkingMode,
           'node_locations': ?nodeLocations,
           'node_version': ?nodeVersion,
           'private_ipv6_google_access': ?privateIpv6GoogleAccess,
           'project': ?project,
           'remove_default_node_pool': ?removeDefaultNodePool,
           'resource_labels': ?resourceLabels,
           'skip_node_pool_refresh': ?skipNodePoolRefresh,
           'subnetwork': ?subnetwork?.encodeAs('id'),
           if (addonsConfig != null)
             'addons_config': TfArg.literal(addonsConfig.encode()),
           if (anonymousAuthenticationConfig != null)
             'anonymous_authentication_config': TfArg.literal(
               anonymousAuthenticationConfig.encode(),
             ),
           if (authenticatorGroupsConfig != null)
             'authenticator_groups_config': TfArg.literal(
               authenticatorGroupsConfig.encode(),
             ),
           if (autopilotClusterPolicyConfig != null)
             'autopilot_cluster_policy_config': TfArg.literal(
               autopilotClusterPolicyConfig.encode(),
             ),
           if (binaryAuthorization != null)
             'binary_authorization': TfArg.literal(
               binaryAuthorization.encode(),
             ),
           if (clusterAutoscaling != null)
             'cluster_autoscaling': TfArg.literal(clusterAutoscaling.encode()),
           if (confidentialNodes != null)
             'confidential_nodes': TfArg.literal(confidentialNodes.encode()),
           if (controlPlaneEndpointsConfig != null)
             'control_plane_endpoints_config': TfArg.literal(
               controlPlaneEndpointsConfig.encode(),
             ),
           if (costManagementConfig != null)
             'cost_management_config': TfArg.literal(
               costManagementConfig.encode(),
             ),
           if (databaseEncryption != null)
             'database_encryption': TfArg.literal(databaseEncryption.encode()),
           if (defaultSnatStatus != null)
             'default_snat_status': TfArg.literal(defaultSnatStatus.encode()),
           if (dnsConfig != null)
             'dns_config': TfArg.literal(dnsConfig.encode()),
           if (enableK8sBetaApis != null)
             'enable_k8s_beta_apis': TfArg.literal(enableK8sBetaApis.encode()),
           if (enterpriseConfig != null)
             'enterprise_config': TfArg.literal(enterpriseConfig.encode()),
           if (fleet != null) 'fleet': TfArg.literal(fleet.encode()),
           if (gatewayApiConfig != null)
             'gateway_api_config': TfArg.literal(gatewayApiConfig.encode()),
           if (gkeAutoUpgradeConfig != null)
             'gke_auto_upgrade_config': TfArg.literal(
               gkeAutoUpgradeConfig.encode(),
             ),
           if (identityServiceConfig != null)
             'identity_service_config': TfArg.literal(
               identityServiceConfig.encode(),
             ),
           if (ipAllocationPolicy != null)
             'ip_allocation_policy': TfArg.literal(ipAllocationPolicy.encode()),
           if (loggingConfig != null)
             'logging_config': TfArg.literal(loggingConfig.encode()),
           if (maintenancePolicy != null)
             'maintenance_policy': TfArg.literal(maintenancePolicy.encode()),
           if (managedOpentelemetryConfig != null)
             'managed_opentelemetry_config': TfArg.literal(
               managedOpentelemetryConfig.encode(),
             ),
           if (masterAuth != null)
             'master_auth': TfArg.literal(masterAuth.encode()),
           if (masterAuthorizedNetworksConfig != null)
             'master_authorized_networks_config': TfArg.literal(
               masterAuthorizedNetworksConfig.encode(),
             ),
           if (meshCertificates != null)
             'mesh_certificates': TfArg.literal(meshCertificates.encode()),
           if (monitoringConfig != null)
             'monitoring_config': TfArg.literal(monitoringConfig.encode()),
           if (networkPerformanceConfig != null)
             'network_performance_config': TfArg.literal(
               networkPerformanceConfig.encode(),
             ),
           if (networkPolicy != null)
             'network_policy': TfArg.literal(networkPolicy.encode()),
           if (nodeConfig != null)
             'node_config': TfArg.literal(nodeConfig.encode()),
           if (nodeCreationConfig != null)
             'node_creation_config': TfArg.literal(nodeCreationConfig.encode()),
           if (nodePool != null)
             'node_pool': TfArg.literal([for (final e in nodePool) e.encode()]),
           if (nodePoolAutoConfig != null)
             'node_pool_auto_config': TfArg.literal(
               nodePoolAutoConfig.encode(),
             ),
           if (nodePoolDefaults != null)
             'node_pool_defaults': TfArg.literal(nodePoolDefaults.encode()),
           if (notificationConfig != null)
             'notification_config': TfArg.literal(notificationConfig.encode()),
           if (podAutoscaling != null)
             'pod_autoscaling': TfArg.literal(podAutoscaling.encode()),
           if (privateClusterConfig != null)
             'private_cluster_config': TfArg.literal(
               privateClusterConfig.encode(),
             ),
           if (rbacBindingConfig != null)
             'rbac_binding_config': TfArg.literal(rbacBindingConfig.encode()),
           if (releaseChannel != null)
             'release_channel': TfArg.literal(releaseChannel.encode()),
           if (resourceUsageExportConfig != null)
             'resource_usage_export_config': TfArg.literal(
               resourceUsageExportConfig.encode(),
             ),
           if (rollbackSafeUpgrade != null)
             'rollback_safe_upgrade': TfArg.literal(
               rollbackSafeUpgrade.encode(),
             ),
           if (scheduleUpgradeConfig != null)
             'schedule_upgrade_config': TfArg.literal(
               scheduleUpgradeConfig.encode(),
             ),
           if (secretManagerConfig != null)
             'secret_manager_config': TfArg.literal(
               secretManagerConfig.encode(),
             ),
           if (secretSyncConfig != null)
             'secret_sync_config': TfArg.literal(secretSyncConfig.encode()),
           if (securityPostureConfig != null)
             'security_posture_config': TfArg.literal(
               securityPostureConfig.encode(),
             ),
           if (serviceExternalIpsConfig != null)
             'service_external_ips_config': TfArg.literal(
               serviceExternalIpsConfig.encode(),
             ),
           if (userManagedKeysConfig != null)
             'user_managed_keys_config': TfArg.literal(
               userManagedKeysConfig.encode(),
             ),
           if (verticalPodAutoscaling != null)
             'vertical_pod_autoscaling': TfArg.literal(
               verticalPodAutoscaling.encode(),
             ),
           if (workloadIdentityConfig != null)
             'workload_identity_config': TfArg.literal(
               workloadIdentityConfig.encode(),
             ),
         },
       );

  static const String tfType = 'google_container_cluster';

  @override
  Set<String> get sensitiveFields => _googleContainerClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleContainerCluster>`.
  RefTo<GoogleContainerCluster> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `emulated_version` attribute.
  TfRef<String> get emulatedVersion =>
      TfRef.attribute<String>(this, 'emulated_version');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `label_fingerprint` attribute.
  TfRef<String> get labelFingerprint =>
      TfRef.attribute<String>(this, 'label_fingerprint');

  /// Reference to `master_version` attribute.
  TfRef<String> get masterVersion =>
      TfRef.attribute<String>(this, 'master_version');

  /// Reference to `operation` attribute.
  TfRef<String> get operation => TfRef.attribute<String>(this, 'operation');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `services_ipv4_cidr` attribute.
  TfRef<String> get servicesIpv4Cidr =>
      TfRef.attribute<String>(this, 'services_ipv4_cidr');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `tpu_ipv4_cidr_block` attribute.
  TfRef<String> get tpuIpv4CidrBlock =>
      TfRef.attribute<String>(this, 'tpu_ipv4_cidr_block');

  /// Reference to `allow_net_admin` attribute.
  TfRef<bool> get allowNetAdmin =>
      TfRef.attribute<bool>(this, 'allow_net_admin');

  /// Reference to `autopilot_privileged_admission` attribute.
  TfRef<List<String>> get autopilotPrivilegedAdmission =>
      TfRef.attribute<List<String>>(this, 'autopilot_privileged_admission');

  /// Reference to `cluster_ipv4_cidr` attribute.
  TfRef<String> get clusterIpv4Cidr =>
      TfRef.attribute<String>(this, 'cluster_ipv4_cidr');

  /// Reference to `datapath_provider` attribute.
  TfRef<String> get datapathProvider =>
      TfRef.attribute<String>(this, 'datapath_provider');

  /// Reference to `dataplane_optimization_mode` attribute.
  TfRef<String> get dataplaneOptimizationMode =>
      TfRef.attribute<String>(this, 'dataplane_optimization_mode');

  /// Reference to `default_max_pods_per_node` attribute.
  TfRef<num> get defaultMaxPodsPerNode =>
      TfRef.attribute<num>(this, 'default_max_pods_per_node');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `deletion_protection` attribute.
  TfRef<bool> get deletionProtection =>
      TfRef.attribute<bool>(this, 'deletion_protection');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `desired_emulated_version` attribute.
  TfRef<String> get desiredEmulatedVersion =>
      TfRef.attribute<String>(this, 'desired_emulated_version');

  /// Reference to `disable_l4_lb_firewall_reconciliation` attribute.
  TfRef<bool> get disableL4LbFirewallReconciliation =>
      TfRef.attribute<bool>(this, 'disable_l4_lb_firewall_reconciliation');

  /// Reference to `enable_autopilot` attribute.
  TfRef<bool> get enableAutopilot =>
      TfRef.attribute<bool>(this, 'enable_autopilot');

  /// Reference to `enable_cilium_clusterwide_network_policy` attribute.
  TfRef<bool> get enableCiliumClusterwideNetworkPolicy =>
      TfRef.attribute<bool>(this, 'enable_cilium_clusterwide_network_policy');

  /// Reference to `enable_fqdn_network_policy` attribute.
  TfRef<bool> get enableFqdnNetworkPolicy =>
      TfRef.attribute<bool>(this, 'enable_fqdn_network_policy');

  /// Reference to `enable_intranode_visibility` attribute.
  TfRef<bool> get enableIntranodeVisibility =>
      TfRef.attribute<bool>(this, 'enable_intranode_visibility');

  /// Reference to `enable_kubernetes_alpha` attribute.
  TfRef<bool> get enableKubernetesAlpha =>
      TfRef.attribute<bool>(this, 'enable_kubernetes_alpha');

  /// Reference to `enable_l4_ilb_subsetting` attribute.
  TfRef<bool> get enableL4IlbSubsetting =>
      TfRef.attribute<bool>(this, 'enable_l4_ilb_subsetting');

  /// Reference to `enable_legacy_abac` attribute.
  TfRef<bool> get enableLegacyAbac =>
      TfRef.attribute<bool>(this, 'enable_legacy_abac');

  /// Reference to `enable_multi_networking` attribute.
  TfRef<bool> get enableMultiNetworking =>
      TfRef.attribute<bool>(this, 'enable_multi_networking');

  /// Reference to `enable_shielded_nodes` attribute.
  TfRef<bool> get enableShieldedNodes =>
      TfRef.attribute<bool>(this, 'enable_shielded_nodes');

  /// Reference to `enable_tpu` attribute.
  TfRef<bool> get enableTpu => TfRef.attribute<bool>(this, 'enable_tpu');

  /// Reference to `ignore_node_count_changes` attribute.
  TfRef<bool> get ignoreNodeCountChanges =>
      TfRef.attribute<bool>(this, 'ignore_node_count_changes');

  /// Reference to `in_transit_encryption_config` attribute.
  TfRef<String> get inTransitEncryptionConfig =>
      TfRef.attribute<String>(this, 'in_transit_encryption_config');

  /// Reference to `initial_node_count` attribute.
  TfRef<num> get initialNodeCount =>
      TfRef.attribute<num>(this, 'initial_node_count');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `logging_service` attribute.
  TfRef<String> get loggingService =>
      TfRef.attribute<String>(this, 'logging_service');

  /// Reference to `min_master_version` attribute.
  TfRef<String> get minMasterVersion =>
      TfRef.attribute<String>(this, 'min_master_version');

  /// Reference to `monitoring_service` attribute.
  TfRef<String> get monitoringService =>
      TfRef.attribute<String>(this, 'monitoring_service');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `networking_mode` attribute.
  TfRef<String> get networkingMode =>
      TfRef.attribute<String>(this, 'networking_mode');

  /// Reference to `node_locations` attribute.
  TfRef<List<String>> get nodeLocations =>
      TfRef.attribute<List<String>>(this, 'node_locations');

  /// Reference to `node_version` attribute.
  TfRef<String> get nodeVersion =>
      TfRef.attribute<String>(this, 'node_version');

  /// Reference to `private_ipv6_google_access` attribute.
  TfRef<String> get privateIpv6GoogleAccess =>
      TfRef.attribute<String>(this, 'private_ipv6_google_access');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `remove_default_node_pool` attribute.
  TfRef<bool> get removeDefaultNodePool =>
      TfRef.attribute<bool>(this, 'remove_default_node_pool');

  /// Reference to `resource_labels` attribute.
  TfRef<Map<String, String>> get resourceLabels =>
      TfRef.attribute<Map<String, String>>(this, 'resource_labels');

  /// Reference to `skip_node_pool_refresh` attribute.
  TfRef<bool> get skipNodePoolRefresh =>
      TfRef.attribute<bool>(this, 'skip_node_pool_refresh');

  /// Reference to `subnetwork` attribute.
  TfRef<String> get subnetwork => TfRef.attribute<String>(this, 'subnetwork');
}
