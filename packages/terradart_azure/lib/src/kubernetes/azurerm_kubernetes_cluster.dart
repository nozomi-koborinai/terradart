// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/azurerm_capacity_reservation_group.dart'
    show AzurermCapacityReservationGroup;
import '../compute/azurerm_dedicated_host_group.dart'
    show AzurermDedicatedHostGroup;
import '../compute/azurerm_disk_encryption_set.dart'
    show AzurermDiskEncryptionSet;
import '../compute/azurerm_proximity_placement_group.dart'
    show AzurermProximityPlacementGroup;
import '../container_registry/azurerm_container_registry.dart'
    show AzurermContainerRegistry;
import '../dns/azurerm_dns_zone.dart' show AzurermDnsZone;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault.dart' show AzurermKeyVault;
import '../key_vault/azurerm_key_vault_certificate.dart'
    show AzurermKeyVaultCertificate;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;
import '../network/azurerm_application_gateway.dart'
    show AzurermApplicationGateway;
import '../network/azurerm_application_security_group.dart'
    show AzurermApplicationSecurityGroup;
import '../network/azurerm_public_ip.dart' show AzurermPublicIp;
import '../network/azurerm_public_ip_prefix.dart' show AzurermPublicIpPrefix;
import '../private_dns/azurerm_private_dns_zone.dart'
    show AzurermPrivateDnsZone;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_kubernetes_cluster`.
const Set<String> _azurermKubernetesClusterSensitive = <String>{
  'http_proxy_config.trusted_ca',
  'kube_admin_config',
  'kube_admin_config_raw',
  'kube_config',
  'kube_config_raw',
  'service_principal.client_secret',
  'windows_profile.admin_password',
};

/// Kubernetes Cluster Automatic Upgrade enum for `automatic_upgrade_channel`.
extension type const KubernetesClusterAutomaticUpgradeChannel._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterAutomaticUpgradeChannel.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterAutomaticUpgradeChannel.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterAutomaticUpgradeChannel.arg(TfArg<String> arg)
    : this._(arg);

  static const patch = KubernetesClusterAutomaticUpgradeChannel._(
    TfArgLiteral('patch'),
  );
  static const rapid = KubernetesClusterAutomaticUpgradeChannel._(
    TfArgLiteral('rapid'),
  );
  static const stable = KubernetesClusterAutomaticUpgradeChannel._(
    TfArgLiteral('stable'),
  );
  static const nodeImage = KubernetesClusterAutomaticUpgradeChannel._(
    TfArgLiteral('node-image'),
  );

  static const List<KubernetesClusterAutomaticUpgradeChannel> values = [
    patch,
    rapid,
    stable,
    nodeImage,
  ];
}

/// Kubernetes Cluster Node Os Upgrade enum for `node_os_upgrade_channel`.
extension type const KubernetesClusterNodeOsUpgradeChannel._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodeOsUpgradeChannel.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodeOsUpgradeChannel.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodeOsUpgradeChannel.arg(TfArg<String> arg)
    : this._(arg);

  static const nodeImage = KubernetesClusterNodeOsUpgradeChannel._(
    TfArgLiteral('NodeImage'),
  );
  static const none = KubernetesClusterNodeOsUpgradeChannel._(
    TfArgLiteral('None'),
  );
  static const securityPatch = KubernetesClusterNodeOsUpgradeChannel._(
    TfArgLiteral('SecurityPatch'),
  );
  static const unmanaged = KubernetesClusterNodeOsUpgradeChannel._(
    TfArgLiteral('Unmanaged'),
  );

  static const List<KubernetesClusterNodeOsUpgradeChannel> values = [
    nodeImage,
    none,
    securityPatch,
    unmanaged,
  ];
}

/// Kubernetes Cluster Sku enum for `sku_tier`.
extension type const KubernetesClusterSkuTier._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterSkuTier.variable(String name) : this._(TfArg.variable(name));
  KubernetesClusterSkuTier.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterSkuTier.arg(TfArg<String> arg) : this._(arg);

  static const free = KubernetesClusterSkuTier._(TfArgLiteral('Free'));
  static const premium = KubernetesClusterSkuTier._(TfArgLiteral('Premium'));
  static const standard = KubernetesClusterSkuTier._(TfArgLiteral('Standard'));

  static const List<KubernetesClusterSkuTier> values = [
    free,
    premium,
    standard,
  ];
}

/// Kubernetes Cluster Support enum for `support_plan`.
extension type const KubernetesClusterSupportPlan._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterSupportPlan.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterSupportPlan.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterSupportPlan.arg(TfArg<String> arg) : this._(arg);

  static const akslongTermSupport = KubernetesClusterSupportPlan._(
    TfArgLiteral('AKSLongTermSupport'),
  );
  static const kubernetesOfficial = KubernetesClusterSupportPlan._(
    TfArgLiteral('KubernetesOfficial'),
  );

  static const List<KubernetesClusterSupportPlan> values = [
    akslongTermSupport,
    kubernetesOfficial,
  ];
}

/// Exactly one of `dns_prefix`, `dns_prefix_private_cluster` on `azurerm_kubernetes_cluster`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.dnsPrefix(...)`.
sealed class KubernetesClusterDnsPrefix {
  const KubernetesClusterDnsPrefix();

  /// Sets `dns_prefix`.
  const factory KubernetesClusterDnsPrefix.dnsPrefix(TfArg<String> dnsPrefix) =
      KubernetesClusterDnsPrefixChoice;

  /// Sets `dns_prefix_private_cluster`.
  const factory KubernetesClusterDnsPrefix.dnsPrefixPrivateCluster(
    TfArg<String> dnsPrefixPrivateCluster,
  ) = KubernetesClusterDnsPrefixPrivateCluster;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [KubernetesClusterDnsPrefix.dnsPrefix] choice: sets `dns_prefix`.
final class KubernetesClusterDnsPrefixChoice
    extends KubernetesClusterDnsPrefix {
  const KubernetesClusterDnsPrefixChoice(this.dnsPrefix);

  final TfArg<String> dnsPrefix;

  @internal
  @override
  String get blockKey => 'dns_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'dns_prefix': dnsPrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'dns_prefix': dnsPrefix};
}

/// The [KubernetesClusterDnsPrefix.dnsPrefixPrivateCluster] choice: sets `dns_prefix_private_cluster`.
final class KubernetesClusterDnsPrefixPrivateCluster
    extends KubernetesClusterDnsPrefix {
  const KubernetesClusterDnsPrefixPrivateCluster(this.dnsPrefixPrivateCluster);

  final TfArg<String> dnsPrefixPrivateCluster;

  @internal
  @override
  String get blockKey => 'dns_prefix_private_cluster';

  @internal
  @override
  Map<String, Object?> encode() => {
    'dns_prefix_private_cluster': dnsPrefixPrivateCluster.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'dns_prefix_private_cluster': dnsPrefixPrivateCluster,
  };
}

/// Exactly one of `identity`, `service_principal` on `azurerm_kubernetes_cluster`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.identity(...)`.
sealed class KubernetesClusterPrincipal {
  const KubernetesClusterPrincipal();

  /// Sets `identity`.
  const factory KubernetesClusterPrincipal.identity(
    KubernetesClusterIdentity identity,
  ) = KubernetesClusterPrincipalIdentity;

  /// Sets `service_principal`.
  const factory KubernetesClusterPrincipal.servicePrincipal(
    KubernetesClusterServicePrincipal servicePrincipal,
  ) = KubernetesClusterServicePrincipalChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [KubernetesClusterPrincipal.identity] choice: sets `identity`.
final class KubernetesClusterPrincipalIdentity
    extends KubernetesClusterPrincipal {
  const KubernetesClusterPrincipalIdentity(this.identity);

  final KubernetesClusterIdentity identity;

  @internal
  @override
  String get blockKey => 'identity';

  @internal
  @override
  Map<String, Object?> encode() => {'identity': identity.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'identity': TfArg.literal(identity.encode()),
  };
}

/// The [KubernetesClusterPrincipal.servicePrincipal] choice: sets `service_principal`.
final class KubernetesClusterServicePrincipalChoice
    extends KubernetesClusterPrincipal {
  const KubernetesClusterServicePrincipalChoice(this.servicePrincipal);

  final KubernetesClusterServicePrincipal servicePrincipal;

  @internal
  @override
  String get blockKey => 'service_principal';

  @internal
  @override
  Map<String, Object?> encode() => {
    'service_principal': servicePrincipal.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'service_principal': TfArg.literal(servicePrincipal.encode()),
  };
}

/// Typed helper for the `aci_connector_linux` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterAciConnectorLinux {
  const KubernetesClusterAciConnectorLinux({required this.subnetName});

  final RefTo<AzurermSubnet> subnetName;

  @internal
  Map<String, Object?> encode() => {
    'subnet_name': subnetName.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `api_server_access_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterApiServerAccessProfile {
  const KubernetesClusterApiServerAccessProfile({
    this.authorizedIpRanges,
    this.subnetId,
    this.virtualNetworkIntegrationEnabled,
  });

  final TfArg<List<String>>? authorizedIpRanges;

  final RefTo<AzurermSubnet>? subnetId;

  final TfArg<bool>? virtualNetworkIntegrationEnabled;

  @internal
  Map<String, Object?> encode() => {
    'authorized_ip_ranges': ?authorizedIpRanges?.toTfJson(),
    'subnet_id': ?subnetId?.encodeAs('id').toTfJson(),
    'virtual_network_integration_enabled': ?virtualNetworkIntegrationEnabled
        ?.toTfJson(),
  };
}

/// Typed helper for the `auto_scaler_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterAutoScalerProfile {
  const KubernetesClusterAutoScalerProfile({
    this.balanceSimilarNodeGroups,
    this.daemonsetEvictionForEmptyNodesEnabled,
    this.daemonsetEvictionForOccupiedNodesEnabled,
    this.emptyBulkDeleteMax,
    this.expander,
    this.ignoreDaemonsetsUtilizationEnabled,
    this.maxGracefulTerminationSec,
    this.maxNodeProvisioningTime,
    this.maxUnreadyNodes,
    this.maxUnreadyPercentage,
    this.newPodScaleUpDelay,
    this.scaleDownDelayAfterAdd,
    this.scaleDownDelayAfterDelete,
    this.scaleDownDelayAfterFailure,
    this.scaleDownUnneeded,
    this.scaleDownUnready,
    this.scaleDownUtilizationThreshold,
    this.scanInterval,
    this.skipNodesWithLocalStorage,
    this.skipNodesWithSystemPods,
  });

  final TfArg<bool>? balanceSimilarNodeGroups;

  final TfArg<bool>? daemonsetEvictionForEmptyNodesEnabled;

  final TfArg<bool>? daemonsetEvictionForOccupiedNodesEnabled;

  final TfArg<String>? emptyBulkDeleteMax;

  final KubernetesClusterExpander? expander;

  final TfArg<bool>? ignoreDaemonsetsUtilizationEnabled;

  final TfArg<String>? maxGracefulTerminationSec;

  final TfArg<String>? maxNodeProvisioningTime;

  final TfArg<num>? maxUnreadyNodes;

  final TfArg<num>? maxUnreadyPercentage;

  final TfArg<String>? newPodScaleUpDelay;

  final TfArg<String>? scaleDownDelayAfterAdd;

  final TfArg<String>? scaleDownDelayAfterDelete;

  final TfArg<String>? scaleDownDelayAfterFailure;

  final TfArg<String>? scaleDownUnneeded;

  final TfArg<String>? scaleDownUnready;

  final TfArg<String>? scaleDownUtilizationThreshold;

  final TfArg<String>? scanInterval;

  final TfArg<bool>? skipNodesWithLocalStorage;

  final TfArg<bool>? skipNodesWithSystemPods;

  @internal
  Map<String, Object?> encode() => {
    'balance_similar_node_groups': ?balanceSimilarNodeGroups?.toTfJson(),
    'daemonset_eviction_for_empty_nodes_enabled':
        ?daemonsetEvictionForEmptyNodesEnabled?.toTfJson(),
    'daemonset_eviction_for_occupied_nodes_enabled':
        ?daemonsetEvictionForOccupiedNodesEnabled?.toTfJson(),
    'empty_bulk_delete_max': ?emptyBulkDeleteMax?.toTfJson(),
    'expander': ?expander?.toTfJson(),
    'ignore_daemonsets_utilization_enabled': ?ignoreDaemonsetsUtilizationEnabled
        ?.toTfJson(),
    'max_graceful_termination_sec': ?maxGracefulTerminationSec?.toTfJson(),
    'max_node_provisioning_time': ?maxNodeProvisioningTime?.toTfJson(),
    'max_unready_nodes': ?maxUnreadyNodes?.toTfJson(),
    'max_unready_percentage': ?maxUnreadyPercentage?.toTfJson(),
    'new_pod_scale_up_delay': ?newPodScaleUpDelay?.toTfJson(),
    'scale_down_delay_after_add': ?scaleDownDelayAfterAdd?.toTfJson(),
    'scale_down_delay_after_delete': ?scaleDownDelayAfterDelete?.toTfJson(),
    'scale_down_delay_after_failure': ?scaleDownDelayAfterFailure?.toTfJson(),
    'scale_down_unneeded': ?scaleDownUnneeded?.toTfJson(),
    'scale_down_unready': ?scaleDownUnready?.toTfJson(),
    'scale_down_utilization_threshold': ?scaleDownUtilizationThreshold
        ?.toTfJson(),
    'scan_interval': ?scanInterval?.toTfJson(),
    'skip_nodes_with_local_storage': ?skipNodesWithLocalStorage?.toTfJson(),
    'skip_nodes_with_system_pods': ?skipNodesWithSystemPods?.toTfJson(),
  };
}

/// `expander` — derived from the provider schema description.
extension type const KubernetesClusterExpander._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterExpander.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterExpander.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterExpander.arg(TfArg<String> arg) : this._(arg);

  static const leastWaste = KubernetesClusterExpander._(
    TfArgLiteral('least-waste'),
  );
  static const mostPods = KubernetesClusterExpander._(
    TfArgLiteral('most-pods'),
  );
  static const priority = KubernetesClusterExpander._(TfArgLiteral('priority'));
  static const random = KubernetesClusterExpander._(TfArgLiteral('random'));

  static const List<KubernetesClusterExpander> values = [
    leastWaste,
    mostPods,
    priority,
    random,
  ];
}

/// Typed helper for the `azure_active_directory_role_based_access_control` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterAzureActiveDirectoryRoleBasedAccessControl {
  const KubernetesClusterAzureActiveDirectoryRoleBasedAccessControl({
    this.adminGroupObjectIds,
    this.azureRbacEnabled,
    this.tenantId,
  });

  final TfArg<List<String>>? adminGroupObjectIds;

  final TfArg<bool>? azureRbacEnabled;

  final TfArg<String>? tenantId;

  @internal
  Map<String, Object?> encode() => {
    'admin_group_object_ids': ?adminGroupObjectIds?.toTfJson(),
    'azure_rbac_enabled': ?azureRbacEnabled?.toTfJson(),
    'tenant_id': ?tenantId?.toTfJson(),
  };
}

/// Typed helper for the `bootstrap_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterBootstrapProfile {
  const KubernetesClusterBootstrapProfile({
    this.artifactSource,
    this.containerRegistryId,
  });

  final KubernetesClusterArtifactSource? artifactSource;

  final RefTo<AzurermContainerRegistry>? containerRegistryId;

  @internal
  Map<String, Object?> encode() => {
    'artifact_source': ?artifactSource?.toTfJson(),
    'container_registry_id': ?containerRegistryId?.encodeAs('id').toTfJson(),
  };
}

/// `artifact_source` — derived from the provider schema description.
extension type const KubernetesClusterArtifactSource._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterArtifactSource.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterArtifactSource.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterArtifactSource.arg(TfArg<String> arg) : this._(arg);

  static const cache = KubernetesClusterArtifactSource._(TfArgLiteral('Cache'));
  static const direct = KubernetesClusterArtifactSource._(
    TfArgLiteral('Direct'),
  );

  static const List<KubernetesClusterArtifactSource> values = [cache, direct];
}

/// Typed helper for the `confidential_computing` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterConfidentialComputing {
  const KubernetesClusterConfidentialComputing({
    required this.sgxQuoteHelperEnabled,
  });

  final TfArg<bool> sgxQuoteHelperEnabled;

  @internal
  Map<String, Object?> encode() => {
    'sgx_quote_helper_enabled': sgxQuoteHelperEnabled.toTfJson(),
  };
}

/// Typed helper for the `default_node_pool` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterDefaultNodePool {
  const KubernetesClusterDefaultNodePool({
    this.autoScalingEnabled,
    this.capacityReservationGroupId,
    this.fipsEnabled,
    this.gpuDriver,
    this.gpuInstance,
    this.hostEncryptionEnabled,
    this.hostGroupId,
    this.kubeletDiskType,
    this.maxCount,
    this.maxPods,
    this.minCount,
    required this.name,
    this.nodeCount,
    this.nodeLabels,
    this.nodePublicIpEnabled,
    this.nodePublicIpPrefixId,
    this.onlyCriticalAddonsEnabled,
    this.orchestratorVersion,
    this.osDiskSizeGb,
    this.osDiskType,
    this.osSku,
    this.podSubnetId,
    this.proximityPlacementGroupId,
    this.scaleDownMode,
    this.snapshotId,
    this.tags,
    this.temporaryNameForRotation,
    this.type,
    this.ultraSsdEnabled,
    this.vmSize,
    this.vnetSubnetId,
    this.workloadRuntime,
    this.zones,
    this.kubeletConfig,
    this.linuxOsConfig,
    this.nodeNetworkProfile,
    this.security,
    this.upgradeSettings,
  });

  final TfArg<bool>? autoScalingEnabled;

  final RefTo<AzurermCapacityReservationGroup>? capacityReservationGroupId;

  final TfArg<bool>? fipsEnabled;

  final TfArg<String>? gpuDriver;

  final TfArg<String>? gpuInstance;

  final TfArg<bool>? hostEncryptionEnabled;

  final RefTo<AzurermDedicatedHostGroup>? hostGroupId;

  final TfArg<String>? kubeletDiskType;

  final TfArg<num>? maxCount;

  final TfArg<num>? maxPods;

  final TfArg<num>? minCount;

  final TfArg<String> name;

  final TfArg<num>? nodeCount;

  final TfArg<Map<String, String>>? nodeLabels;

  final TfArg<bool>? nodePublicIpEnabled;

  final RefTo<AzurermPublicIpPrefix>? nodePublicIpPrefixId;

  final TfArg<bool>? onlyCriticalAddonsEnabled;

  final TfArg<String>? orchestratorVersion;

  final TfArg<num>? osDiskSizeGb;

  final TfArg<String>? osDiskType;

  final TfArg<String>? osSku;

  final RefTo<AzurermSubnet>? podSubnetId;

  final RefTo<AzurermProximityPlacementGroup>? proximityPlacementGroupId;

  final TfArg<String>? scaleDownMode;

  final TfArg<String>? snapshotId;

  final TfArg<Map<String, String>>? tags;

  final TfArg<String>? temporaryNameForRotation;

  final TfArg<String>? type;

  final TfArg<bool>? ultraSsdEnabled;

  final TfArg<String>? vmSize;

  final RefTo<AzurermSubnet>? vnetSubnetId;

  final TfArg<String>? workloadRuntime;

  final TfArg<List<String>>? zones;

  final KubernetesClusterKubeletConfig? kubeletConfig;

  final KubernetesClusterLinuxOsConfig? linuxOsConfig;

  final KubernetesClusterNodeNetworkProfile? nodeNetworkProfile;

  final KubernetesClusterSecurity? security;

  final KubernetesClusterUpgradeSettings? upgradeSettings;

  @internal
  Map<String, Object?> encode() => {
    'auto_scaling_enabled': ?autoScalingEnabled?.toTfJson(),
    'capacity_reservation_group_id': ?capacityReservationGroupId
        ?.encodeAs('id')
        .toTfJson(),
    'fips_enabled': ?fipsEnabled?.toTfJson(),
    'gpu_driver': ?gpuDriver?.toTfJson(),
    'gpu_instance': ?gpuInstance?.toTfJson(),
    'host_encryption_enabled': ?hostEncryptionEnabled?.toTfJson(),
    'host_group_id': ?hostGroupId?.encodeAs('id').toTfJson(),
    'kubelet_disk_type': ?kubeletDiskType?.toTfJson(),
    'max_count': ?maxCount?.toTfJson(),
    'max_pods': ?maxPods?.toTfJson(),
    'min_count': ?minCount?.toTfJson(),
    'name': name.toTfJson(),
    'node_count': ?nodeCount?.toTfJson(),
    'node_labels': ?nodeLabels?.toTfJson(),
    'node_public_ip_enabled': ?nodePublicIpEnabled?.toTfJson(),
    'node_public_ip_prefix_id': ?nodePublicIpPrefixId
        ?.encodeAs('id')
        .toTfJson(),
    'only_critical_addons_enabled': ?onlyCriticalAddonsEnabled?.toTfJson(),
    'orchestrator_version': ?orchestratorVersion?.toTfJson(),
    'os_disk_size_gb': ?osDiskSizeGb?.toTfJson(),
    'os_disk_type': ?osDiskType?.toTfJson(),
    'os_sku': ?osSku?.toTfJson(),
    'pod_subnet_id': ?podSubnetId?.encodeAs('id').toTfJson(),
    'proximity_placement_group_id': ?proximityPlacementGroupId
        ?.encodeAs('id')
        .toTfJson(),
    'scale_down_mode': ?scaleDownMode?.toTfJson(),
    'snapshot_id': ?snapshotId?.toTfJson(),
    'tags': ?tags?.toTfJson(),
    'temporary_name_for_rotation': ?temporaryNameForRotation?.toTfJson(),
    'type': ?type?.toTfJson(),
    'ultra_ssd_enabled': ?ultraSsdEnabled?.toTfJson(),
    'vm_size': ?vmSize?.toTfJson(),
    'vnet_subnet_id': ?vnetSubnetId?.encodeAs('id').toTfJson(),
    'workload_runtime': ?workloadRuntime?.toTfJson(),
    'zones': ?zones?.toTfJson(),
    'kubelet_config': ?kubeletConfig?.encode(),
    'linux_os_config': ?linuxOsConfig?.encode(),
    'node_network_profile': ?nodeNetworkProfile?.encode(),
    'security': ?security?.encode(),
    'upgrade_settings': ?upgradeSettings?.encode(),
  };
}

/// Typed helper for the `default_node_pool.kubelet_config` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterKubeletConfig {
  const KubernetesClusterKubeletConfig({
    this.allowedUnsafeSysctls,
    this.containerLogMaxFiles,
    this.containerLogMaxSizeMb,
    this.cpuCfsQuotaEnabled,
    this.cpuCfsQuotaPeriod,
    this.cpuManagerPolicy,
    this.imageGcHighThreshold,
    this.imageGcLowThreshold,
    this.podMaxPid,
    this.topologyManagerPolicy,
  });

  final TfArg<List<String>>? allowedUnsafeSysctls;

  final TfArg<num>? containerLogMaxFiles;

  final TfArg<num>? containerLogMaxSizeMb;

  final TfArg<bool>? cpuCfsQuotaEnabled;

  final TfArg<String>? cpuCfsQuotaPeriod;

  final TfArg<String>? cpuManagerPolicy;

  final TfArg<num>? imageGcHighThreshold;

  final TfArg<num>? imageGcLowThreshold;

  final TfArg<num>? podMaxPid;

  final TfArg<String>? topologyManagerPolicy;

  @internal
  Map<String, Object?> encode() => {
    'allowed_unsafe_sysctls': ?allowedUnsafeSysctls?.toTfJson(),
    'container_log_max_files': ?containerLogMaxFiles?.toTfJson(),
    'container_log_max_size_mb': ?containerLogMaxSizeMb?.toTfJson(),
    'cpu_cfs_quota_enabled': ?cpuCfsQuotaEnabled?.toTfJson(),
    'cpu_cfs_quota_period': ?cpuCfsQuotaPeriod?.toTfJson(),
    'cpu_manager_policy': ?cpuManagerPolicy?.toTfJson(),
    'image_gc_high_threshold': ?imageGcHighThreshold?.toTfJson(),
    'image_gc_low_threshold': ?imageGcLowThreshold?.toTfJson(),
    'pod_max_pid': ?podMaxPid?.toTfJson(),
    'topology_manager_policy': ?topologyManagerPolicy?.toTfJson(),
  };
}

/// Typed helper for the `default_node_pool.linux_os_config` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterLinuxOsConfig {
  const KubernetesClusterLinuxOsConfig({
    this.swapFileSizeMb,
    this.transparentHugePage,
    this.transparentHugePageDefrag,
    this.sysctlConfig,
  });

  final TfArg<num>? swapFileSizeMb;

  final TfArg<String>? transparentHugePage;

  final TfArg<String>? transparentHugePageDefrag;

  final KubernetesClusterSysctlConfig? sysctlConfig;

  @internal
  Map<String, Object?> encode() => {
    'swap_file_size_mb': ?swapFileSizeMb?.toTfJson(),
    'transparent_huge_page': ?transparentHugePage?.toTfJson(),
    'transparent_huge_page_defrag': ?transparentHugePageDefrag?.toTfJson(),
    'sysctl_config': ?sysctlConfig?.encode(),
  };
}

/// Typed helper for the `default_node_pool.linux_os_config.sysctl_config` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterSysctlConfig {
  const KubernetesClusterSysctlConfig({
    this.fsAioMaxNr,
    this.fsFileMax,
    this.fsInotifyMaxUserWatches,
    this.fsNrOpen,
    this.kernelThreadsMax,
    this.netCoreNetdevMaxBacklog,
    this.netCoreOptmemMax,
    this.netCoreRmemDefault,
    this.netCoreRmemMax,
    this.netCoreSomaxconn,
    this.netCoreWmemDefault,
    this.netCoreWmemMax,
    this.netIpv4IpLocalPortRangeMax,
    this.netIpv4IpLocalPortRangeMin,
    this.netIpv4NeighDefaultGcThresh1,
    this.netIpv4NeighDefaultGcThresh2,
    this.netIpv4NeighDefaultGcThresh3,
    this.netIpv4TcpFinTimeout,
    this.netIpv4TcpKeepaliveIntvl,
    this.netIpv4TcpKeepaliveProbes,
    this.netIpv4TcpKeepaliveTime,
    this.netIpv4TcpMaxSynBacklog,
    this.netIpv4TcpMaxTwBuckets,
    this.netIpv4TcpTwReuse,
    this.netNetfilterNfConntrackBuckets,
    this.netNetfilterNfConntrackMax,
    this.vmMaxMapCount,
    this.vmSwappiness,
    this.vmVfsCachePressure,
  });

  final TfArg<num>? fsAioMaxNr;

  final TfArg<num>? fsFileMax;

  final TfArg<num>? fsInotifyMaxUserWatches;

  final TfArg<num>? fsNrOpen;

  final TfArg<num>? kernelThreadsMax;

  final TfArg<num>? netCoreNetdevMaxBacklog;

  final TfArg<num>? netCoreOptmemMax;

  final TfArg<num>? netCoreRmemDefault;

  final TfArg<num>? netCoreRmemMax;

  final TfArg<num>? netCoreSomaxconn;

  final TfArg<num>? netCoreWmemDefault;

  final TfArg<num>? netCoreWmemMax;

  final TfArg<num>? netIpv4IpLocalPortRangeMax;

  final TfArg<num>? netIpv4IpLocalPortRangeMin;

  final TfArg<num>? netIpv4NeighDefaultGcThresh1;

  final TfArg<num>? netIpv4NeighDefaultGcThresh2;

  final TfArg<num>? netIpv4NeighDefaultGcThresh3;

  final TfArg<num>? netIpv4TcpFinTimeout;

  final TfArg<num>? netIpv4TcpKeepaliveIntvl;

  final TfArg<num>? netIpv4TcpKeepaliveProbes;

  final TfArg<num>? netIpv4TcpKeepaliveTime;

  final TfArg<num>? netIpv4TcpMaxSynBacklog;

  final TfArg<num>? netIpv4TcpMaxTwBuckets;

  final TfArg<bool>? netIpv4TcpTwReuse;

  final TfArg<num>? netNetfilterNfConntrackBuckets;

  final TfArg<num>? netNetfilterNfConntrackMax;

  final TfArg<num>? vmMaxMapCount;

  final TfArg<num>? vmSwappiness;

  final TfArg<num>? vmVfsCachePressure;

  @internal
  Map<String, Object?> encode() => {
    'fs_aio_max_nr': ?fsAioMaxNr?.toTfJson(),
    'fs_file_max': ?fsFileMax?.toTfJson(),
    'fs_inotify_max_user_watches': ?fsInotifyMaxUserWatches?.toTfJson(),
    'fs_nr_open': ?fsNrOpen?.toTfJson(),
    'kernel_threads_max': ?kernelThreadsMax?.toTfJson(),
    'net_core_netdev_max_backlog': ?netCoreNetdevMaxBacklog?.toTfJson(),
    'net_core_optmem_max': ?netCoreOptmemMax?.toTfJson(),
    'net_core_rmem_default': ?netCoreRmemDefault?.toTfJson(),
    'net_core_rmem_max': ?netCoreRmemMax?.toTfJson(),
    'net_core_somaxconn': ?netCoreSomaxconn?.toTfJson(),
    'net_core_wmem_default': ?netCoreWmemDefault?.toTfJson(),
    'net_core_wmem_max': ?netCoreWmemMax?.toTfJson(),
    'net_ipv4_ip_local_port_range_max': ?netIpv4IpLocalPortRangeMax?.toTfJson(),
    'net_ipv4_ip_local_port_range_min': ?netIpv4IpLocalPortRangeMin?.toTfJson(),
    'net_ipv4_neigh_default_gc_thresh1': ?netIpv4NeighDefaultGcThresh1
        ?.toTfJson(),
    'net_ipv4_neigh_default_gc_thresh2': ?netIpv4NeighDefaultGcThresh2
        ?.toTfJson(),
    'net_ipv4_neigh_default_gc_thresh3': ?netIpv4NeighDefaultGcThresh3
        ?.toTfJson(),
    'net_ipv4_tcp_fin_timeout': ?netIpv4TcpFinTimeout?.toTfJson(),
    'net_ipv4_tcp_keepalive_intvl': ?netIpv4TcpKeepaliveIntvl?.toTfJson(),
    'net_ipv4_tcp_keepalive_probes': ?netIpv4TcpKeepaliveProbes?.toTfJson(),
    'net_ipv4_tcp_keepalive_time': ?netIpv4TcpKeepaliveTime?.toTfJson(),
    'net_ipv4_tcp_max_syn_backlog': ?netIpv4TcpMaxSynBacklog?.toTfJson(),
    'net_ipv4_tcp_max_tw_buckets': ?netIpv4TcpMaxTwBuckets?.toTfJson(),
    'net_ipv4_tcp_tw_reuse': ?netIpv4TcpTwReuse?.toTfJson(),
    'net_netfilter_nf_conntrack_buckets': ?netNetfilterNfConntrackBuckets
        ?.toTfJson(),
    'net_netfilter_nf_conntrack_max': ?netNetfilterNfConntrackMax?.toTfJson(),
    'vm_max_map_count': ?vmMaxMapCount?.toTfJson(),
    'vm_swappiness': ?vmSwappiness?.toTfJson(),
    'vm_vfs_cache_pressure': ?vmVfsCachePressure?.toTfJson(),
  };
}

/// Typed helper for the `default_node_pool.node_network_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterNodeNetworkProfile {
  const KubernetesClusterNodeNetworkProfile({
    this.applicationSecurityGroupIds,
    this.nodePublicIpTags,
    this.allowedHostPorts,
  });

  final List<RefTo<AzurermApplicationSecurityGroup>>?
  applicationSecurityGroupIds;

  final TfArg<Map<String, String>>? nodePublicIpTags;

  final List<KubernetesClusterAllowedHostPorts>? allowedHostPorts;

  @internal
  Map<String, Object?> encode() => {
    'application_security_group_ids': ?applicationSecurityGroupIds
        ?.encodeAs('id')
        .toTfJson(),
    'node_public_ip_tags': ?nodePublicIpTags?.toTfJson(),
    if (allowedHostPorts != null)
      'allowed_host_ports': [for (final e in allowedHostPorts!) e.encode()],
  };
}

/// Typed helper for the `default_node_pool.node_network_profile.allowed_host_ports` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterAllowedHostPorts {
  const KubernetesClusterAllowedHostPorts({
    this.portEnd,
    this.portStart,
    this.protocol,
  });

  final TfArg<num>? portEnd;

  final TfArg<num>? portStart;

  final TfArg<String>? protocol;

  @internal
  Map<String, Object?> encode() => {
    'port_end': ?portEnd?.toTfJson(),
    'port_start': ?portStart?.toTfJson(),
    'protocol': ?protocol?.toTfJson(),
  };
}

/// Typed helper for the `default_node_pool.security` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterSecurity {
  const KubernetesClusterSecurity({this.secureBootEnabled, this.vtpmEnabled});

  final TfArg<bool>? secureBootEnabled;

  final TfArg<bool>? vtpmEnabled;

  @internal
  Map<String, Object?> encode() => {
    'secure_boot_enabled': ?secureBootEnabled?.toTfJson(),
    'vtpm_enabled': ?vtpmEnabled?.toTfJson(),
  };
}

/// Typed helper for the `default_node_pool.upgrade_settings` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterUpgradeSettings {
  const KubernetesClusterUpgradeSettings({
    this.drainTimeoutInMinutes,
    required this.maxSurge,
    this.nodeSoakDurationInMinutes,
    this.undrainableNodeBehavior,
  });

  final TfArg<num>? drainTimeoutInMinutes;

  final TfArg<String> maxSurge;

  final TfArg<num>? nodeSoakDurationInMinutes;

  final TfArg<String>? undrainableNodeBehavior;

  @internal
  Map<String, Object?> encode() => {
    'drain_timeout_in_minutes': ?drainTimeoutInMinutes?.toTfJson(),
    'max_surge': maxSurge.toTfJson(),
    'node_soak_duration_in_minutes': ?nodeSoakDurationInMinutes?.toTfJson(),
    'undrainable_node_behavior': ?undrainableNodeBehavior?.toTfJson(),
  };
}

/// Typed helper for the `http_proxy_config` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterHttpProxyConfig {
  const KubernetesClusterHttpProxyConfig({
    this.httpProxy,
    this.httpsProxy,
    this.noProxy,
    this.trustedCa,
  });

  final TfArg<String>? httpProxy;

  final TfArg<String>? httpsProxy;

  final TfArg<List<String>>? noProxy;

  final Sensitive<String>? trustedCa;

  @internal
  Map<String, Object?> encode() => {
    'http_proxy': ?httpProxy?.toTfJson(),
    'https_proxy': ?httpsProxy?.toTfJson(),
    'no_proxy': ?noProxy?.toTfJson(),
    'trusted_ca': ?trustedCa?.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterIdentity {
  const KubernetesClusterIdentity({this.identityIds, required this.type});

  final List<RefTo<AzurermUserAssignedIdentity>>? identityIds;

  final KubernetesClusterType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const KubernetesClusterType._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterType.variable(String name) : this._(TfArg.variable(name));
  KubernetesClusterType.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = KubernetesClusterType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = KubernetesClusterType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<KubernetesClusterType> values = [
    userAssigned,
    systemAssigned,
  ];
}

/// Typed helper for the `ingress_application_gateway` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterIngressApplicationGateway {
  const KubernetesClusterIngressApplicationGateway({
    this.gatewayId,
    this.gatewayName,
    this.subnetCidr,
    this.subnetId,
  });

  final RefTo<AzurermApplicationGateway>? gatewayId;

  final TfArg<String>? gatewayName;

  final TfArg<String>? subnetCidr;

  final RefTo<AzurermSubnet>? subnetId;

  @internal
  Map<String, Object?> encode() => {
    'gateway_id': ?gatewayId?.encodeAs('id').toTfJson(),
    'gateway_name': ?gatewayName?.toTfJson(),
    'subnet_cidr': ?subnetCidr?.toTfJson(),
    'subnet_id': ?subnetId?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `key_management_service` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterKeyManagementService {
  const KubernetesClusterKeyManagementService({
    this.keyVaultId,
    required this.keyVaultKeyId,
    this.keyVaultNetworkAccess,
  });

  final RefTo<AzurermKeyVault>? keyVaultId;

  final TfArg<String> keyVaultKeyId;

  final KubernetesClusterKeyVaultNetworkAccess? keyVaultNetworkAccess;

  @internal
  Map<String, Object?> encode() => {
    'key_vault_id': ?keyVaultId?.encodeAs('id').toTfJson(),
    'key_vault_key_id': keyVaultKeyId.toTfJson(),
    'key_vault_network_access': ?keyVaultNetworkAccess?.toTfJson(),
  };
}

/// `key_vault_network_access` — derived from the provider schema description.
extension type const KubernetesClusterKeyVaultNetworkAccess._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterKeyVaultNetworkAccess.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterKeyVaultNetworkAccess.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterKeyVaultNetworkAccess.arg(TfArg<String> arg)
    : this._(arg);

  static const private = KubernetesClusterKeyVaultNetworkAccess._(
    TfArgLiteral('Private'),
  );
  static const public = KubernetesClusterKeyVaultNetworkAccess._(
    TfArgLiteral('Public'),
  );

  static const List<KubernetesClusterKeyVaultNetworkAccess> values = [
    private,
    public,
  ];
}

/// Typed helper for the `key_vault_secrets_provider` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterKeyVaultSecretsProvider {
  const KubernetesClusterKeyVaultSecretsProvider({
    this.secretRotationEnabled,
    this.secretRotationInterval,
  });

  final TfArg<bool>? secretRotationEnabled;

  final TfArg<String>? secretRotationInterval;

  @internal
  Map<String, Object?> encode() => {
    'secret_rotation_enabled': ?secretRotationEnabled?.toTfJson(),
    'secret_rotation_interval': ?secretRotationInterval?.toTfJson(),
  };
}

/// Typed helper for the `kubelet_identity` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterKubeletIdentity {
  const KubernetesClusterKubeletIdentity({
    this.clientId,
    this.objectId,
    this.userAssignedIdentityId,
  });

  final RefTo<AzurermUserAssignedIdentity>? clientId;

  final RefTo<AzurermUserAssignedIdentity>? objectId;

  final RefTo<AzurermUserAssignedIdentity>? userAssignedIdentityId;

  @internal
  Map<String, Object?> encode() => {
    'client_id': ?clientId?.encodeAs('client_id').toTfJson(),
    'object_id': ?objectId?.encodeAs('principal_id').toTfJson(),
    'user_assigned_identity_id': ?userAssignedIdentityId
        ?.encodeAs('id')
        .toTfJson(),
  };
}

/// Typed helper for the `linux_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterLinuxProfile {
  const KubernetesClusterLinuxProfile({
    required this.adminUsername,
    required this.sshKey,
  });

  final TfArg<String> adminUsername;

  final KubernetesClusterSshKey sshKey;

  @internal
  Map<String, Object?> encode() => {
    'admin_username': adminUsername.toTfJson(),
    'ssh_key': sshKey.encode(),
  };
}

/// Typed helper for the `linux_profile.ssh_key` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterSshKey {
  const KubernetesClusterSshKey({required this.keyData});

  final TfArg<String> keyData;

  @internal
  Map<String, Object?> encode() => {'key_data': keyData.toTfJson()};
}

/// Typed helper for the `maintenance_window` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterMaintenanceWindow {
  const KubernetesClusterMaintenanceWindow({this.allowed, this.notAllowed});

  final List<KubernetesClusterAllowed>? allowed;

  final List<KubernetesClusterNotAllowed>? notAllowed;

  @internal
  Map<String, Object?> encode() => {
    if (allowed != null) 'allowed': [for (final e in allowed!) e.encode()],
    if (notAllowed != null)
      'not_allowed': [for (final e in notAllowed!) e.encode()],
  };
}

/// Typed helper for the `maintenance_window.allowed` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterAllowed {
  const KubernetesClusterAllowed({required this.day, required this.hours});

  final KubernetesClusterDay day;

  final TfArg<List<num>> hours;

  @internal
  Map<String, Object?> encode() => {
    'day': day.toTfJson(),
    'hours': hours.toTfJson(),
  };
}

/// `day` — derived from the provider schema description.
extension type const KubernetesClusterDay._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterDay.variable(String name) : this._(TfArg.variable(name));
  KubernetesClusterDay.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterDay.arg(TfArg<String> arg) : this._(arg);

  static const friday = KubernetesClusterDay._(TfArgLiteral('Friday'));
  static const monday = KubernetesClusterDay._(TfArgLiteral('Monday'));
  static const saturday = KubernetesClusterDay._(TfArgLiteral('Saturday'));
  static const sunday = KubernetesClusterDay._(TfArgLiteral('Sunday'));
  static const thursday = KubernetesClusterDay._(TfArgLiteral('Thursday'));
  static const tuesday = KubernetesClusterDay._(TfArgLiteral('Tuesday'));
  static const wednesday = KubernetesClusterDay._(TfArgLiteral('Wednesday'));

  static const List<KubernetesClusterDay> values = [
    friday,
    monday,
    saturday,
    sunday,
    thursday,
    tuesday,
    wednesday,
  ];
}

/// Typed helper for the `maintenance_window.not_allowed` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class KubernetesClusterNotAllowed {
  const KubernetesClusterNotAllowed({required this.end, required this.start});

  final TfArg<String> end;

  final TfArg<String> start;

  @internal
  Map<String, Object?> encode() => {
    'end': end.toTfJson(),
    'start': start.toTfJson(),
  };
}

/// Typed helper for the `maintenance_window_auto_upgrade` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterMaintenanceWindowAutoUpgrade {
  const KubernetesClusterMaintenanceWindowAutoUpgrade({
    this.dayOfMonth,
    this.dayOfWeek,
    required this.duration,
    required this.frequency,
    required this.interval,
    this.startDate,
    this.startTime,
    this.utcOffset,
    this.weekIndex,
    this.notAllowed,
  });

  final TfArg<num>? dayOfMonth;

  final KubernetesClusterDayOfWeek? dayOfWeek;

  final TfArg<num> duration;

  final KubernetesClusterMaintenanceWindowAutoUpgradeFrequency frequency;

  final TfArg<num> interval;

  final TfArg<String>? startDate;

  final TfArg<String>? startTime;

  final TfArg<String>? utcOffset;

  final KubernetesClusterWeekIndex? weekIndex;

  final List<KubernetesClusterNotAllowed>? notAllowed;

  @internal
  Map<String, Object?> encode() => {
    'day_of_month': ?dayOfMonth?.toTfJson(),
    'day_of_week': ?dayOfWeek?.toTfJson(),
    'duration': duration.toTfJson(),
    'frequency': frequency.toTfJson(),
    'interval': interval.toTfJson(),
    'start_date': ?startDate?.toTfJson(),
    'start_time': ?startTime?.toTfJson(),
    'utc_offset': ?utcOffset?.toTfJson(),
    'week_index': ?weekIndex?.toTfJson(),
    if (notAllowed != null)
      'not_allowed': [for (final e in notAllowed!) e.encode()],
  };
}

/// `day_of_week` — derived from the provider schema description.
extension type const KubernetesClusterDayOfWeek._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterDayOfWeek.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterDayOfWeek.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterDayOfWeek.arg(TfArg<String> arg) : this._(arg);

  static const friday = KubernetesClusterDayOfWeek._(TfArgLiteral('Friday'));
  static const monday = KubernetesClusterDayOfWeek._(TfArgLiteral('Monday'));
  static const saturday = KubernetesClusterDayOfWeek._(
    TfArgLiteral('Saturday'),
  );
  static const sunday = KubernetesClusterDayOfWeek._(TfArgLiteral('Sunday'));
  static const thursday = KubernetesClusterDayOfWeek._(
    TfArgLiteral('Thursday'),
  );
  static const tuesday = KubernetesClusterDayOfWeek._(TfArgLiteral('Tuesday'));
  static const wednesday = KubernetesClusterDayOfWeek._(
    TfArgLiteral('Wednesday'),
  );

  static const List<KubernetesClusterDayOfWeek> values = [
    friday,
    monday,
    saturday,
    sunday,
    thursday,
    tuesday,
    wednesday,
  ];
}

/// `frequency` — derived from the provider schema description.
extension type const KubernetesClusterMaintenanceWindowAutoUpgradeFrequency._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterMaintenanceWindowAutoUpgradeFrequency.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterMaintenanceWindowAutoUpgradeFrequency.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const KubernetesClusterMaintenanceWindowAutoUpgradeFrequency.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const daily = KubernetesClusterMaintenanceWindowAutoUpgradeFrequency._(
    TfArgLiteral('Daily'),
  );
  static const weekly =
      KubernetesClusterMaintenanceWindowAutoUpgradeFrequency._(
        TfArgLiteral('Weekly'),
      );
  static const relativeMonthly =
      KubernetesClusterMaintenanceWindowAutoUpgradeFrequency._(
        TfArgLiteral('RelativeMonthly'),
      );
  static const absoluteMonthly =
      KubernetesClusterMaintenanceWindowAutoUpgradeFrequency._(
        TfArgLiteral('AbsoluteMonthly'),
      );

  static const List<KubernetesClusterMaintenanceWindowAutoUpgradeFrequency>
  values = [daily, weekly, relativeMonthly, absoluteMonthly];
}

/// `week_index` — derived from the provider schema description.
extension type const KubernetesClusterWeekIndex._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterWeekIndex.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterWeekIndex.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterWeekIndex.arg(TfArg<String> arg) : this._(arg);

  static const first = KubernetesClusterWeekIndex._(TfArgLiteral('First'));
  static const fourth = KubernetesClusterWeekIndex._(TfArgLiteral('Fourth'));
  static const last = KubernetesClusterWeekIndex._(TfArgLiteral('Last'));
  static const second = KubernetesClusterWeekIndex._(TfArgLiteral('Second'));
  static const third = KubernetesClusterWeekIndex._(TfArgLiteral('Third'));

  static const List<KubernetesClusterWeekIndex> values = [
    first,
    fourth,
    last,
    second,
    third,
  ];
}

/// Typed helper for the `maintenance_window_node_os` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterMaintenanceWindowNodeOs {
  const KubernetesClusterMaintenanceWindowNodeOs({
    this.dayOfMonth,
    this.dayOfWeek,
    required this.duration,
    required this.frequency,
    required this.interval,
    this.startDate,
    this.startTime,
    this.utcOffset,
    this.weekIndex,
    this.notAllowed,
  });

  final TfArg<num>? dayOfMonth;

  final KubernetesClusterDayOfWeek? dayOfWeek;

  final TfArg<num> duration;

  final KubernetesClusterMaintenanceWindowNodeOsFrequency frequency;

  final TfArg<num> interval;

  final TfArg<String>? startDate;

  final TfArg<String>? startTime;

  final TfArg<String>? utcOffset;

  final KubernetesClusterWeekIndex? weekIndex;

  final List<KubernetesClusterNotAllowed>? notAllowed;

  @internal
  Map<String, Object?> encode() => {
    'day_of_month': ?dayOfMonth?.toTfJson(),
    'day_of_week': ?dayOfWeek?.toTfJson(),
    'duration': duration.toTfJson(),
    'frequency': frequency.toTfJson(),
    'interval': interval.toTfJson(),
    'start_date': ?startDate?.toTfJson(),
    'start_time': ?startTime?.toTfJson(),
    'utc_offset': ?utcOffset?.toTfJson(),
    'week_index': ?weekIndex?.toTfJson(),
    if (notAllowed != null)
      'not_allowed': [for (final e in notAllowed!) e.encode()],
  };
}

/// `frequency` — derived from the provider schema description.
extension type const KubernetesClusterMaintenanceWindowNodeOsFrequency._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterMaintenanceWindowNodeOsFrequency.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterMaintenanceWindowNodeOsFrequency.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterMaintenanceWindowNodeOsFrequency.arg(TfArg<String> arg)
    : this._(arg);

  static const weekly = KubernetesClusterMaintenanceWindowNodeOsFrequency._(
    TfArgLiteral('Weekly'),
  );
  static const relativeMonthly =
      KubernetesClusterMaintenanceWindowNodeOsFrequency._(
        TfArgLiteral('RelativeMonthly'),
      );
  static const absoluteMonthly =
      KubernetesClusterMaintenanceWindowNodeOsFrequency._(
        TfArgLiteral('AbsoluteMonthly'),
      );
  static const daily = KubernetesClusterMaintenanceWindowNodeOsFrequency._(
    TfArgLiteral('Daily'),
  );

  static const List<KubernetesClusterMaintenanceWindowNodeOsFrequency> values =
      [weekly, relativeMonthly, absoluteMonthly, daily];
}

/// Typed helper for the `microsoft_defender` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterMicrosoftDefender {
  const KubernetesClusterMicrosoftDefender({
    required this.logAnalyticsWorkspaceId,
  });

  final RefTo<AzurermLogAnalyticsWorkspace> logAnalyticsWorkspaceId;

  @internal
  Map<String, Object?> encode() => {
    'log_analytics_workspace_id': logAnalyticsWorkspaceId
        .encodeAs('id')
        .toTfJson(),
  };
}

/// Typed helper for the `monitor_metrics` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterMonitorMetrics {
  const KubernetesClusterMonitorMetrics({
    this.annotationsAllowed,
    this.labelsAllowed,
  });

  final TfArg<String>? annotationsAllowed;

  final TfArg<String>? labelsAllowed;

  @internal
  Map<String, Object?> encode() => {
    'annotations_allowed': ?annotationsAllowed?.toTfJson(),
    'labels_allowed': ?labelsAllowed?.toTfJson(),
  };
}

/// Typed helper for the `network_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterNetworkProfile {
  const KubernetesClusterNetworkProfile({
    this.dnsServiceIp,
    this.ipVersions,
    this.loadBalancerSku,
    this.networkDataPlane,
    this.networkMode,
    required this.networkPlugin,
    this.networkPluginMode,
    this.networkPolicy,
    this.outboundType,
    this.podCidr,
    this.podCidrs,
    this.serviceCidr,
    this.serviceCidrs,
    this.advancedNetworking,
    this.loadBalancerProfile,
    this.natGatewayProfile,
  });

  final TfArg<String>? dnsServiceIp;

  final List<KubernetesClusterIpVersions>? ipVersions;

  final KubernetesClusterLoadBalancerSku? loadBalancerSku;

  final KubernetesClusterNetworkDataPlane? networkDataPlane;

  final KubernetesClusterNetworkMode? networkMode;

  final KubernetesClusterNetworkPlugin networkPlugin;

  final KubernetesClusterNetworkPluginMode? networkPluginMode;

  final KubernetesClusterNetworkPolicy? networkPolicy;

  final KubernetesClusterOutboundType? outboundType;

  final TfArg<String>? podCidr;

  final TfArg<List<String>>? podCidrs;

  final TfArg<String>? serviceCidr;

  final TfArg<List<String>>? serviceCidrs;

  final KubernetesClusterAdvancedNetworking? advancedNetworking;

  final KubernetesClusterLoadBalancerProfile? loadBalancerProfile;

  final KubernetesClusterNatGatewayProfile? natGatewayProfile;

  @internal
  Map<String, Object?> encode() => {
    'dns_service_ip': ?dnsServiceIp?.toTfJson(),
    'ip_versions': ?ipVersions?.toTfJson(),
    'load_balancer_sku': ?loadBalancerSku?.toTfJson(),
    'network_data_plane': ?networkDataPlane?.toTfJson(),
    'network_mode': ?networkMode?.toTfJson(),
    'network_plugin': networkPlugin.toTfJson(),
    'network_plugin_mode': ?networkPluginMode?.toTfJson(),
    'network_policy': ?networkPolicy?.toTfJson(),
    'outbound_type': ?outboundType?.toTfJson(),
    'pod_cidr': ?podCidr?.toTfJson(),
    'pod_cidrs': ?podCidrs?.toTfJson(),
    'service_cidr': ?serviceCidr?.toTfJson(),
    'service_cidrs': ?serviceCidrs?.toTfJson(),
    'advanced_networking': ?advancedNetworking?.encode(),
    'load_balancer_profile': ?loadBalancerProfile?.encode(),
    'nat_gateway_profile': ?natGatewayProfile?.encode(),
  };
}

/// `ip_versions` — derived from the provider schema description.
extension type const KubernetesClusterIpVersions._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterIpVersions.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterIpVersions.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterIpVersions.arg(TfArg<String> arg) : this._(arg);
  KubernetesClusterIpVersions.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const ipv4 = KubernetesClusterIpVersions._(TfArgLiteral('IPv4'));
  static const ipv6 = KubernetesClusterIpVersions._(TfArgLiteral('IPv6'));

  static const List<KubernetesClusterIpVersions> values = [ipv4, ipv6];
}

/// `load_balancer_sku` — derived from the provider schema description.
extension type const KubernetesClusterLoadBalancerSku._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterLoadBalancerSku.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterLoadBalancerSku.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterLoadBalancerSku.arg(TfArg<String> arg) : this._(arg);

  static const basic = KubernetesClusterLoadBalancerSku._(
    TfArgLiteral('basic'),
  );
  static const standard = KubernetesClusterLoadBalancerSku._(
    TfArgLiteral('standard'),
  );

  static const List<KubernetesClusterLoadBalancerSku> values = [
    basic,
    standard,
  ];
}

/// `network_data_plane` — derived from the provider schema description.
extension type const KubernetesClusterNetworkDataPlane._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNetworkDataPlane.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNetworkDataPlane.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNetworkDataPlane.arg(TfArg<String> arg) : this._(arg);

  static const azure = KubernetesClusterNetworkDataPlane._(
    TfArgLiteral('azure'),
  );
  static const cilium = KubernetesClusterNetworkDataPlane._(
    TfArgLiteral('cilium'),
  );

  static const List<KubernetesClusterNetworkDataPlane> values = [azure, cilium];
}

/// `network_mode` — derived from the provider schema description.
extension type const KubernetesClusterNetworkMode._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNetworkMode.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNetworkMode.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNetworkMode.arg(TfArg<String> arg) : this._(arg);

  static const bridge = KubernetesClusterNetworkMode._(TfArgLiteral('bridge'));
  static const transparent = KubernetesClusterNetworkMode._(
    TfArgLiteral('transparent'),
  );

  static const List<KubernetesClusterNetworkMode> values = [
    bridge,
    transparent,
  ];
}

/// `network_plugin` — derived from the provider schema description.
extension type const KubernetesClusterNetworkPlugin._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNetworkPlugin.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNetworkPlugin.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNetworkPlugin.arg(TfArg<String> arg) : this._(arg);

  static const azure = KubernetesClusterNetworkPlugin._(TfArgLiteral('azure'));
  static const kubenet = KubernetesClusterNetworkPlugin._(
    TfArgLiteral('kubenet'),
  );
  static const none = KubernetesClusterNetworkPlugin._(TfArgLiteral('none'));

  static const List<KubernetesClusterNetworkPlugin> values = [
    azure,
    kubenet,
    none,
  ];
}

/// `network_plugin_mode` — derived from the provider schema description.
extension type const KubernetesClusterNetworkPluginMode._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNetworkPluginMode.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNetworkPluginMode.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNetworkPluginMode.arg(TfArg<String> arg) : this._(arg);

  static const overlay = KubernetesClusterNetworkPluginMode._(
    TfArgLiteral('overlay'),
  );

  static const List<KubernetesClusterNetworkPluginMode> values = [overlay];
}

/// `network_policy` — derived from the provider schema description.
extension type const KubernetesClusterNetworkPolicy._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNetworkPolicy.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNetworkPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNetworkPolicy.arg(TfArg<String> arg) : this._(arg);

  static const calico = KubernetesClusterNetworkPolicy._(
    TfArgLiteral('calico'),
  );
  static const azure = KubernetesClusterNetworkPolicy._(TfArgLiteral('azure'));
  static const cilium = KubernetesClusterNetworkPolicy._(
    TfArgLiteral('cilium'),
  );

  static const List<KubernetesClusterNetworkPolicy> values = [
    calico,
    azure,
    cilium,
  ];
}

/// `outbound_type` — derived from the provider schema description.
extension type const KubernetesClusterOutboundType._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterOutboundType.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterOutboundType.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterOutboundType.arg(TfArg<String> arg) : this._(arg);

  static const loadBalancer = KubernetesClusterOutboundType._(
    TfArgLiteral('loadBalancer'),
  );
  static const managedNatgateway = KubernetesClusterOutboundType._(
    TfArgLiteral('managedNATGateway'),
  );
  static const none = KubernetesClusterOutboundType._(TfArgLiteral('none'));
  static const userAssignedNatgateway = KubernetesClusterOutboundType._(
    TfArgLiteral('userAssignedNATGateway'),
  );
  static const userDefinedRouting = KubernetesClusterOutboundType._(
    TfArgLiteral('userDefinedRouting'),
  );

  static const List<KubernetesClusterOutboundType> values = [
    loadBalancer,
    managedNatgateway,
    none,
    userAssignedNatgateway,
    userDefinedRouting,
  ];
}

/// Typed helper for the `network_profile.advanced_networking` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterAdvancedNetworking {
  const KubernetesClusterAdvancedNetworking({
    this.observabilityEnabled,
    this.securityEnabled,
  });

  final TfArg<bool>? observabilityEnabled;

  final TfArg<bool>? securityEnabled;

  @internal
  Map<String, Object?> encode() => {
    'observability_enabled': ?observabilityEnabled?.toTfJson(),
    'security_enabled': ?securityEnabled?.toTfJson(),
  };
}

/// Typed helper for the `network_profile.load_balancer_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterLoadBalancerProfile {
  const KubernetesClusterLoadBalancerProfile({
    this.backendPoolType,
    this.idleTimeoutInMinutes,
    this.managedOutboundIpCount,
    this.managedOutboundIpv6Count,
    this.outboundIpAddressIds,
    this.outboundIpPrefixIds,
    this.outboundPortsAllocated,
  });

  final KubernetesClusterBackendPoolType? backendPoolType;

  final TfArg<num>? idleTimeoutInMinutes;

  final TfArg<num>? managedOutboundIpCount;

  final TfArg<num>? managedOutboundIpv6Count;

  final List<RefTo<AzurermPublicIp>>? outboundIpAddressIds;

  final List<RefTo<AzurermPublicIpPrefix>>? outboundIpPrefixIds;

  final TfArg<num>? outboundPortsAllocated;

  @internal
  Map<String, Object?> encode() => {
    'backend_pool_type': ?backendPoolType?.toTfJson(),
    'idle_timeout_in_minutes': ?idleTimeoutInMinutes?.toTfJson(),
    'managed_outbound_ip_count': ?managedOutboundIpCount?.toTfJson(),
    'managed_outbound_ipv6_count': ?managedOutboundIpv6Count?.toTfJson(),
    'outbound_ip_address_ids': ?outboundIpAddressIds?.encodeAs('id').toTfJson(),
    'outbound_ip_prefix_ids': ?outboundIpPrefixIds?.encodeAs('id').toTfJson(),
    'outbound_ports_allocated': ?outboundPortsAllocated?.toTfJson(),
  };
}

/// `backend_pool_type` — derived from the provider schema description.
extension type const KubernetesClusterBackendPoolType._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterBackendPoolType.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterBackendPoolType.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterBackendPoolType.arg(TfArg<String> arg) : this._(arg);

  static const nodeIp = KubernetesClusterBackendPoolType._(
    TfArgLiteral('NodeIP'),
  );
  static const nodeIpconfiguration = KubernetesClusterBackendPoolType._(
    TfArgLiteral('NodeIPConfiguration'),
  );

  static const List<KubernetesClusterBackendPoolType> values = [
    nodeIp,
    nodeIpconfiguration,
  ];
}

/// Typed helper for the `network_profile.nat_gateway_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterNatGatewayProfile {
  const KubernetesClusterNatGatewayProfile({
    this.idleTimeoutInMinutes,
    this.managedOutboundIpCount,
  });

  final TfArg<num>? idleTimeoutInMinutes;

  final TfArg<num>? managedOutboundIpCount;

  @internal
  Map<String, Object?> encode() => {
    'idle_timeout_in_minutes': ?idleTimeoutInMinutes?.toTfJson(),
    'managed_outbound_ip_count': ?managedOutboundIpCount?.toTfJson(),
  };
}

/// Typed helper for the `node_provisioning_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterNodeProvisioningProfile {
  const KubernetesClusterNodeProvisioningProfile({
    this.defaultNodePools,
    this.mode,
  });

  final KubernetesClusterDefaultNodePools? defaultNodePools;

  final KubernetesClusterNodeProvisioningProfileMode? mode;

  @internal
  Map<String, Object?> encode() => {
    'default_node_pools': ?defaultNodePools?.toTfJson(),
    'mode': ?mode?.toTfJson(),
  };
}

/// `default_node_pools` — derived from the provider schema description.
extension type const KubernetesClusterDefaultNodePools._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterDefaultNodePools.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterDefaultNodePools.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterDefaultNodePools.arg(TfArg<String> arg) : this._(arg);

  static const auto = KubernetesClusterDefaultNodePools._(TfArgLiteral('Auto'));
  static const none = KubernetesClusterDefaultNodePools._(TfArgLiteral('None'));

  static const List<KubernetesClusterDefaultNodePools> values = [auto, none];
}

/// `mode` — derived from the provider schema description.
extension type const KubernetesClusterNodeProvisioningProfileMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterNodeProvisioningProfileMode.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodeProvisioningProfileMode.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodeProvisioningProfileMode.arg(TfArg<String> arg)
    : this._(arg);

  static const auto = KubernetesClusterNodeProvisioningProfileMode._(
    TfArgLiteral('Auto'),
  );
  static const manual = KubernetesClusterNodeProvisioningProfileMode._(
    TfArgLiteral('Manual'),
  );

  static const List<KubernetesClusterNodeProvisioningProfileMode> values = [
    auto,
    manual,
  ];
}

/// Typed helper for the `oms_agent` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterOmsAgent {
  const KubernetesClusterOmsAgent({
    required this.logAnalyticsWorkspaceId,
    this.msiAuthForMonitoringEnabled,
    this.retinaFlowLogsEnabled,
  });

  final RefTo<AzurermLogAnalyticsWorkspace> logAnalyticsWorkspaceId;

  final TfArg<bool>? msiAuthForMonitoringEnabled;

  final TfArg<bool>? retinaFlowLogsEnabled;

  @internal
  Map<String, Object?> encode() => {
    'log_analytics_workspace_id': logAnalyticsWorkspaceId
        .encodeAs('id')
        .toTfJson(),
    'msi_auth_for_monitoring_enabled': ?msiAuthForMonitoringEnabled?.toTfJson(),
    'retina_flow_logs_enabled': ?retinaFlowLogsEnabled?.toTfJson(),
  };
}

/// Typed helper for the `service_mesh_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterServiceMeshProfile {
  const KubernetesClusterServiceMeshProfile({
    this.externalIngressGatewayEnabled,
    this.internalIngressGatewayEnabled,
    required this.mode,
    required this.revisions,
    this.certificateAuthority,
  });

  final TfArg<bool>? externalIngressGatewayEnabled;

  final TfArg<bool>? internalIngressGatewayEnabled;

  final KubernetesClusterServiceMeshProfileMode mode;

  final TfArg<List<String>> revisions;

  final KubernetesClusterCertificateAuthority? certificateAuthority;

  @internal
  Map<String, Object?> encode() => {
    'external_ingress_gateway_enabled': ?externalIngressGatewayEnabled
        ?.toTfJson(),
    'internal_ingress_gateway_enabled': ?internalIngressGatewayEnabled
        ?.toTfJson(),
    'mode': mode.toTfJson(),
    'revisions': revisions.toTfJson(),
    'certificate_authority': ?certificateAuthority?.encode(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const KubernetesClusterServiceMeshProfileMode._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterServiceMeshProfileMode.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterServiceMeshProfileMode.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterServiceMeshProfileMode.arg(TfArg<String> arg)
    : this._(arg);

  static const istio = KubernetesClusterServiceMeshProfileMode._(
    TfArgLiteral('Istio'),
  );

  static const List<KubernetesClusterServiceMeshProfileMode> values = [istio];
}

/// Typed helper for the `service_mesh_profile.certificate_authority` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterCertificateAuthority {
  const KubernetesClusterCertificateAuthority({
    required this.certChainObjectName,
    required this.certObjectName,
    required this.keyObjectName,
    required this.keyVaultId,
    required this.rootCertObjectName,
  });

  final RefTo<AzurermKeyVaultCertificate> certChainObjectName;

  final RefTo<AzurermKeyVaultCertificate> certObjectName;

  final RefTo<AzurermKeyVaultKey> keyObjectName;

  final RefTo<AzurermKeyVault> keyVaultId;

  final RefTo<AzurermKeyVaultCertificate> rootCertObjectName;

  @internal
  Map<String, Object?> encode() => {
    'cert_chain_object_name': certChainObjectName.encodeAs('name').toTfJson(),
    'cert_object_name': certObjectName.encodeAs('name').toTfJson(),
    'key_object_name': keyObjectName.encodeAs('name').toTfJson(),
    'key_vault_id': keyVaultId.encodeAs('id').toTfJson(),
    'root_cert_object_name': rootCertObjectName.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `service_principal` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterServicePrincipal {
  const KubernetesClusterServicePrincipal({
    required this.clientId,
    required this.clientSecret,
  });

  final TfArg<String> clientId;

  final Sensitive<String> clientSecret;

  @internal
  Map<String, Object?> encode() => {
    'client_id': clientId.toTfJson(),
    'client_secret': clientSecret.toTfJson(),
  };
}

/// Typed helper for the `storage_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterStorageProfile {
  const KubernetesClusterStorageProfile({
    this.blobDriverEnabled,
    this.diskDriverEnabled,
    this.fileDriverEnabled,
    this.snapshotControllerEnabled,
  });

  final TfArg<bool>? blobDriverEnabled;

  final TfArg<bool>? diskDriverEnabled;

  final TfArg<bool>? fileDriverEnabled;

  final TfArg<bool>? snapshotControllerEnabled;

  @internal
  Map<String, Object?> encode() => {
    'blob_driver_enabled': ?blobDriverEnabled?.toTfJson(),
    'disk_driver_enabled': ?diskDriverEnabled?.toTfJson(),
    'file_driver_enabled': ?fileDriverEnabled?.toTfJson(),
    'snapshot_controller_enabled': ?snapshotControllerEnabled?.toTfJson(),
  };
}

/// Typed helper for the `upgrade_override` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterUpgradeOverride {
  const KubernetesClusterUpgradeOverride({
    this.effectiveUntil,
    required this.forceUpgradeEnabled,
  });

  final TfArg<String>? effectiveUntil;

  final TfArg<bool> forceUpgradeEnabled;

  @internal
  Map<String, Object?> encode() => {
    'effective_until': ?effectiveUntil?.toTfJson(),
    'force_upgrade_enabled': forceUpgradeEnabled.toTfJson(),
  };
}

/// Typed helper for the `web_app_routing` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterWebAppRouting {
  const KubernetesClusterWebAppRouting({
    this.defaultNginxController,
    required this.dnsZoneIds,
  });

  final KubernetesClusterDefaultNginxController? defaultNginxController;

  final List<RefTo<AzurermDnsZone>> dnsZoneIds;

  @internal
  Map<String, Object?> encode() => {
    'default_nginx_controller': ?defaultNginxController?.toTfJson(),
    'dns_zone_ids': dnsZoneIds.encodeAs('id').toTfJson(),
  };
}

/// `default_nginx_controller` — derived from the provider schema description.
extension type const KubernetesClusterDefaultNginxController._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterDefaultNginxController.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterDefaultNginxController.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterDefaultNginxController.arg(TfArg<String> arg)
    : this._(arg);

  static const annotationControlled = KubernetesClusterDefaultNginxController._(
    TfArgLiteral('AnnotationControlled'),
  );
  static const external = KubernetesClusterDefaultNginxController._(
    TfArgLiteral('External'),
  );
  static const internal = KubernetesClusterDefaultNginxController._(
    TfArgLiteral('Internal'),
  );
  static const none = KubernetesClusterDefaultNginxController._(
    TfArgLiteral('None'),
  );

  static const List<KubernetesClusterDefaultNginxController> values = [
    annotationControlled,
    external,
    internal,
    none,
  ];
}

/// Typed helper for the `windows_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterWindowsProfile {
  const KubernetesClusterWindowsProfile({
    required this.adminPassword,
    required this.adminUsername,
    this.license,
    this.gmsa,
  });

  final Sensitive<String> adminPassword;

  final TfArg<String> adminUsername;

  final KubernetesClusterLicense? license;

  final KubernetesClusterGmsa? gmsa;

  @internal
  Map<String, Object?> encode() => {
    'admin_password': adminPassword.toTfJson(),
    'admin_username': adminUsername.toTfJson(),
    'license': ?license?.toTfJson(),
    'gmsa': ?gmsa?.encode(),
  };
}

/// `license` — derived from the provider schema description.
extension type const KubernetesClusterLicense._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterLicense.variable(String name) : this._(TfArg.variable(name));
  KubernetesClusterLicense.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterLicense.arg(TfArg<String> arg) : this._(arg);

  static const windowsServer = KubernetesClusterLicense._(
    TfArgLiteral('Windows_Server'),
  );

  static const List<KubernetesClusterLicense> values = [windowsServer];
}

/// Typed helper for the `windows_profile.gmsa` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterGmsa {
  const KubernetesClusterGmsa({
    required this.dnsServer,
    required this.rootDomain,
  });

  final TfArg<String> dnsServer;

  final TfArg<String> rootDomain;

  @internal
  Map<String, Object?> encode() => {
    'dns_server': dnsServer.toTfJson(),
    'root_domain': rootDomain.toTfJson(),
  };
}

/// Typed helper for the `workload_autoscaler_profile` block of
/// `azurerm_kubernetes_cluster` (derived from provider schema).
@immutable
final class KubernetesClusterWorkloadAutoscalerProfile {
  const KubernetesClusterWorkloadAutoscalerProfile({
    this.kedaEnabled,
    this.verticalPodAutoscalerEnabled,
  });

  final TfArg<bool>? kedaEnabled;

  final TfArg<bool>? verticalPodAutoscalerEnabled;

  @internal
  Map<String, Object?> encode() => {
    'keda_enabled': ?kedaEnabled?.toTfJson(),
    'vertical_pod_autoscaler_enabled': ?verticalPodAutoscalerEnabled
        ?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_kubernetes_cluster`.
///
/// Manages a Managed Kubernetes Cluster (also known as AKS / Azure Kubernetes
/// Service).
final class AzurermKubernetesCluster extends Resource {
  AzurermKubernetesCluster(
    super.localName, {
    TfArg<bool>? aiToolchainOperatorEnabled,
    KubernetesClusterAutomaticUpgradeChannel? automaticUpgradeChannel,
    TfArg<bool>? azurePolicyEnabled,
    TfArg<bool>? costAnalysisEnabled,
    TfArg<List<String>>? customCaTrustCertificatesBase64,
    RefTo<AzurermDiskEncryptionSet>? diskEncryptionSetId,
    required KubernetesClusterDnsPrefix dnsPrefix,
    TfArg<String>? edgeZone,
    TfArg<bool>? httpApplicationRoutingEnabled,
    TfArg<bool>? imageCleanerEnabled,
    TfArg<num>? imageCleanerIntervalHours,
    TfArg<String>? kubernetesVersion,
    TfArg<bool>? localAccountDisabled,
    required TfArg<String> location,
    required TfArg<String> name,
    KubernetesClusterNodeOsUpgradeChannel? nodeOsUpgradeChannel,
    TfArg<String>? nodeResourceGroup,
    TfArg<bool>? oidcIssuerEnabled,
    TfArg<bool>? openServiceMeshEnabled,
    TfArg<bool>? privateClusterEnabled,
    TfArg<bool>? privateClusterPublicFqdnEnabled,
    RefTo<AzurermPrivateDnsZone>? privateDnsZoneId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<bool>? roleBasedAccessControlEnabled,
    TfArg<bool>? runCommandEnabled,
    KubernetesClusterSkuTier? skuTier,
    KubernetesClusterSupportPlan? supportPlan,
    TfArg<Map<String, String>>? tags,
    TfArg<bool>? workloadIdentityEnabled,
    KubernetesClusterAciConnectorLinux? aciConnectorLinux,
    KubernetesClusterApiServerAccessProfile? apiServerAccessProfile,
    KubernetesClusterAutoScalerProfile? autoScalerProfile,
    KubernetesClusterAzureActiveDirectoryRoleBasedAccessControl?
    azureActiveDirectoryRoleBasedAccessControl,
    KubernetesClusterBootstrapProfile? bootstrapProfile,
    KubernetesClusterConfidentialComputing? confidentialComputing,
    required KubernetesClusterDefaultNodePool defaultNodePool,
    KubernetesClusterHttpProxyConfig? httpProxyConfig,
    required KubernetesClusterPrincipal principal,
    KubernetesClusterIngressApplicationGateway? ingressApplicationGateway,
    KubernetesClusterKeyManagementService? keyManagementService,
    KubernetesClusterKeyVaultSecretsProvider? keyVaultSecretsProvider,
    KubernetesClusterKubeletIdentity? kubeletIdentity,
    KubernetesClusterLinuxProfile? linuxProfile,
    KubernetesClusterMaintenanceWindow? maintenanceWindow,
    KubernetesClusterMaintenanceWindowAutoUpgrade? maintenanceWindowAutoUpgrade,
    KubernetesClusterMaintenanceWindowNodeOs? maintenanceWindowNodeOs,
    KubernetesClusterMicrosoftDefender? microsoftDefender,
    KubernetesClusterMonitorMetrics? monitorMetrics,
    KubernetesClusterNetworkProfile? networkProfile,
    required KubernetesClusterNodeProvisioningProfile nodeProvisioningProfile,
    KubernetesClusterOmsAgent? omsAgent,
    KubernetesClusterServiceMeshProfile? serviceMeshProfile,
    KubernetesClusterStorageProfile? storageProfile,
    KubernetesClusterUpgradeOverride? upgradeOverride,
    KubernetesClusterWebAppRouting? webAppRouting,
    KubernetesClusterWindowsProfile? windowsProfile,
    KubernetesClusterWorkloadAutoscalerProfile? workloadAutoscalerProfile,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ai_toolchain_operator_enabled': ?aiToolchainOperatorEnabled,
           'automatic_upgrade_channel': ?automaticUpgradeChannel,
           'azure_policy_enabled': ?azurePolicyEnabled,
           'cost_analysis_enabled': ?costAnalysisEnabled,
           'custom_ca_trust_certificates_base64':
               ?customCaTrustCertificatesBase64,
           'disk_encryption_set_id': ?diskEncryptionSetId?.encodeAs('id'),
           ...dnsPrefix.argMap,
           'edge_zone': ?edgeZone,
           'http_application_routing_enabled': ?httpApplicationRoutingEnabled,
           'image_cleaner_enabled': ?imageCleanerEnabled,
           'image_cleaner_interval_hours': ?imageCleanerIntervalHours,
           'kubernetes_version': ?kubernetesVersion,
           'local_account_disabled': ?localAccountDisabled,
           'location': location,
           'name': name,
           'node_os_upgrade_channel': ?nodeOsUpgradeChannel,
           'node_resource_group': ?nodeResourceGroup,
           'oidc_issuer_enabled': ?oidcIssuerEnabled,
           'open_service_mesh_enabled': ?openServiceMeshEnabled,
           'private_cluster_enabled': ?privateClusterEnabled,
           'private_cluster_public_fqdn_enabled':
               ?privateClusterPublicFqdnEnabled,
           'private_dns_zone_id': ?privateDnsZoneId?.encodeAs('id'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'role_based_access_control_enabled': ?roleBasedAccessControlEnabled,
           'run_command_enabled': ?runCommandEnabled,
           'sku_tier': ?skuTier,
           'support_plan': ?supportPlan,
           'tags': ?tags,
           'workload_identity_enabled': ?workloadIdentityEnabled,
           if (aciConnectorLinux != null)
             'aci_connector_linux': TfArg.literal(aciConnectorLinux.encode()),
           if (apiServerAccessProfile != null)
             'api_server_access_profile': TfArg.literal(
               apiServerAccessProfile.encode(),
             ),
           if (autoScalerProfile != null)
             'auto_scaler_profile': TfArg.literal(autoScalerProfile.encode()),
           if (azureActiveDirectoryRoleBasedAccessControl != null)
             'azure_active_directory_role_based_access_control': TfArg.literal(
               azureActiveDirectoryRoleBasedAccessControl.encode(),
             ),
           if (bootstrapProfile != null)
             'bootstrap_profile': TfArg.literal(bootstrapProfile.encode()),
           if (confidentialComputing != null)
             'confidential_computing': TfArg.literal(
               confidentialComputing.encode(),
             ),
           'default_node_pool': TfArg.literal(defaultNodePool.encode()),
           if (httpProxyConfig != null)
             'http_proxy_config': TfArg.literal(httpProxyConfig.encode()),
           ...principal.argMap,
           if (ingressApplicationGateway != null)
             'ingress_application_gateway': TfArg.literal(
               ingressApplicationGateway.encode(),
             ),
           if (keyManagementService != null)
             'key_management_service': TfArg.literal(
               keyManagementService.encode(),
             ),
           if (keyVaultSecretsProvider != null)
             'key_vault_secrets_provider': TfArg.literal(
               keyVaultSecretsProvider.encode(),
             ),
           if (kubeletIdentity != null)
             'kubelet_identity': TfArg.literal(kubeletIdentity.encode()),
           if (linuxProfile != null)
             'linux_profile': TfArg.literal(linuxProfile.encode()),
           if (maintenanceWindow != null)
             'maintenance_window': TfArg.literal(maintenanceWindow.encode()),
           if (maintenanceWindowAutoUpgrade != null)
             'maintenance_window_auto_upgrade': TfArg.literal(
               maintenanceWindowAutoUpgrade.encode(),
             ),
           if (maintenanceWindowNodeOs != null)
             'maintenance_window_node_os': TfArg.literal(
               maintenanceWindowNodeOs.encode(),
             ),
           if (microsoftDefender != null)
             'microsoft_defender': TfArg.literal(microsoftDefender.encode()),
           if (monitorMetrics != null)
             'monitor_metrics': TfArg.literal(monitorMetrics.encode()),
           if (networkProfile != null)
             'network_profile': TfArg.literal(networkProfile.encode()),
           'node_provisioning_profile': TfArg.literal(
             nodeProvisioningProfile.encode(),
           ),
           if (omsAgent != null) 'oms_agent': TfArg.literal(omsAgent.encode()),
           if (serviceMeshProfile != null)
             'service_mesh_profile': TfArg.literal(serviceMeshProfile.encode()),
           if (storageProfile != null)
             'storage_profile': TfArg.literal(storageProfile.encode()),
           if (upgradeOverride != null)
             'upgrade_override': TfArg.literal(upgradeOverride.encode()),
           if (webAppRouting != null)
             'web_app_routing': TfArg.literal(webAppRouting.encode()),
           if (windowsProfile != null)
             'windows_profile': TfArg.literal(windowsProfile.encode()),
           if (workloadAutoscalerProfile != null)
             'workload_autoscaler_profile': TfArg.literal(
               workloadAutoscalerProfile.encode(),
             ),
         },
       );

  static const String tfType = 'azurerm_kubernetes_cluster';

  @override
  Set<String> get sensitiveFields => _azurermKubernetesClusterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermKubernetesCluster>`.
  RefTo<AzurermKubernetesCluster> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `current_kubernetes_version` attribute.
  TfRef<String> get currentKubernetesVersion =>
      TfRef.attribute<String>(this, 'current_kubernetes_version');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `http_application_routing_zone_name` attribute.
  TfRef<String> get httpApplicationRoutingZoneName =>
      TfRef.attribute<String>(this, 'http_application_routing_zone_name');

  /// Reference to `kube_admin_config` attribute.
  TfRef<List<Map<String, Object?>>> get kubeAdminConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'kube_admin_config');

  /// Reference to `kube_admin_config_raw` attribute.
  TfRef<String> get kubeAdminConfigRaw =>
      TfRef.attribute<String>(this, 'kube_admin_config_raw');

  /// Reference to `kube_config` attribute.
  TfRef<List<Map<String, Object?>>> get kubeConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'kube_config');

  /// Reference to `kube_config_raw` attribute.
  TfRef<String> get kubeConfigRaw =>
      TfRef.attribute<String>(this, 'kube_config_raw');

  /// Reference to `node_resource_group_id` attribute.
  TfRef<String> get nodeResourceGroupId =>
      TfRef.attribute<String>(this, 'node_resource_group_id');

  /// Reference to `oidc_issuer_url` attribute.
  TfRef<String> get oidcIssuerUrl =>
      TfRef.attribute<String>(this, 'oidc_issuer_url');

  /// Reference to `portal_fqdn` attribute.
  TfRef<String> get portalFqdn => TfRef.attribute<String>(this, 'portal_fqdn');

  /// Reference to `private_fqdn` attribute.
  TfRef<String> get privateFqdn =>
      TfRef.attribute<String>(this, 'private_fqdn');

  /// Reference to `ai_toolchain_operator_enabled` attribute.
  TfRef<bool> get aiToolchainOperatorEnabled =>
      TfRef.attribute<bool>(this, 'ai_toolchain_operator_enabled');

  /// Reference to `automatic_upgrade_channel` attribute.
  TfRef<String> get automaticUpgradeChannel =>
      TfRef.attribute<String>(this, 'automatic_upgrade_channel');

  /// Reference to `azure_policy_enabled` attribute.
  TfRef<bool> get azurePolicyEnabled =>
      TfRef.attribute<bool>(this, 'azure_policy_enabled');

  /// Reference to `cost_analysis_enabled` attribute.
  TfRef<bool> get costAnalysisEnabled =>
      TfRef.attribute<bool>(this, 'cost_analysis_enabled');

  /// Reference to `custom_ca_trust_certificates_base64` attribute.
  TfRef<List<String>> get customCaTrustCertificatesBase64 =>
      TfRef.attribute<List<String>>(
        this,
        'custom_ca_trust_certificates_base64',
      );

  /// Reference to `disk_encryption_set_id` attribute.
  TfRef<String> get diskEncryptionSetId =>
      TfRef.attribute<String>(this, 'disk_encryption_set_id');

  /// Reference to `dns_prefix` attribute.
  TfRef<String> get dnsPrefix => TfRef.attribute<String>(this, 'dns_prefix');

  /// Reference to `dns_prefix_private_cluster` attribute.
  TfRef<String> get dnsPrefixPrivateCluster =>
      TfRef.attribute<String>(this, 'dns_prefix_private_cluster');

  /// Reference to `edge_zone` attribute.
  TfRef<String> get edgeZone => TfRef.attribute<String>(this, 'edge_zone');

  /// Reference to `http_application_routing_enabled` attribute.
  TfRef<bool> get httpApplicationRoutingEnabled =>
      TfRef.attribute<bool>(this, 'http_application_routing_enabled');

  /// Reference to `image_cleaner_enabled` attribute.
  TfRef<bool> get imageCleanerEnabled =>
      TfRef.attribute<bool>(this, 'image_cleaner_enabled');

  /// Reference to `image_cleaner_interval_hours` attribute.
  TfRef<num> get imageCleanerIntervalHours =>
      TfRef.attribute<num>(this, 'image_cleaner_interval_hours');

  /// Reference to `kubernetes_version` attribute.
  TfRef<String> get kubernetesVersion =>
      TfRef.attribute<String>(this, 'kubernetes_version');

  /// Reference to `local_account_disabled` attribute.
  TfRef<bool> get localAccountDisabled =>
      TfRef.attribute<bool>(this, 'local_account_disabled');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `node_os_upgrade_channel` attribute.
  TfRef<String> get nodeOsUpgradeChannel =>
      TfRef.attribute<String>(this, 'node_os_upgrade_channel');

  /// Reference to `node_resource_group` attribute.
  TfRef<String> get nodeResourceGroup =>
      TfRef.attribute<String>(this, 'node_resource_group');

  /// Reference to `oidc_issuer_enabled` attribute.
  TfRef<bool> get oidcIssuerEnabled =>
      TfRef.attribute<bool>(this, 'oidc_issuer_enabled');

  /// Reference to `open_service_mesh_enabled` attribute.
  TfRef<bool> get openServiceMeshEnabled =>
      TfRef.attribute<bool>(this, 'open_service_mesh_enabled');

  /// Reference to `private_cluster_enabled` attribute.
  TfRef<bool> get privateClusterEnabled =>
      TfRef.attribute<bool>(this, 'private_cluster_enabled');

  /// Reference to `private_cluster_public_fqdn_enabled` attribute.
  TfRef<bool> get privateClusterPublicFqdnEnabled =>
      TfRef.attribute<bool>(this, 'private_cluster_public_fqdn_enabled');

  /// Reference to `private_dns_zone_id` attribute.
  TfRef<String> get privateDnsZoneId =>
      TfRef.attribute<String>(this, 'private_dns_zone_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `role_based_access_control_enabled` attribute.
  TfRef<bool> get roleBasedAccessControlEnabled =>
      TfRef.attribute<bool>(this, 'role_based_access_control_enabled');

  /// Reference to `run_command_enabled` attribute.
  TfRef<bool> get runCommandEnabled =>
      TfRef.attribute<bool>(this, 'run_command_enabled');

  /// Reference to `sku_tier` attribute.
  TfRef<String> get skuTier => TfRef.attribute<String>(this, 'sku_tier');

  /// Reference to `support_plan` attribute.
  TfRef<String> get supportPlan =>
      TfRef.attribute<String>(this, 'support_plan');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workload_identity_enabled` attribute.
  TfRef<bool> get workloadIdentityEnabled =>
      TfRef.attribute<bool>(this, 'workload_identity_enabled');
}
