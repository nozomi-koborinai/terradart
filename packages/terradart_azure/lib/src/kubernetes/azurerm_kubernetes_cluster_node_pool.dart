// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/azurerm_capacity_reservation_group.dart'
    show AzurermCapacityReservationGroup;
import '../compute/azurerm_dedicated_host_group.dart'
    show AzurermDedicatedHostGroup;
import '../compute/azurerm_proximity_placement_group.dart'
    show AzurermProximityPlacementGroup;
import '../kubernetes/azurerm_kubernetes_cluster.dart'
    show AzurermKubernetesCluster;
import '../network/azurerm_application_security_group.dart'
    show AzurermApplicationSecurityGroup;
import '../network/azurerm_public_ip_prefix.dart' show AzurermPublicIpPrefix;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_kubernetes_cluster_node_pool`.
const Set<String> _azurermKubernetesClusterNodePoolSensitive = <String>{};

/// Kubernetes Cluster Node Pool Eviction enum for `eviction_policy`.
extension type const KubernetesClusterNodePoolEvictionPolicy._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolEvictionPolicy.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolEvictionPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolEvictionPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const deallocate = KubernetesClusterNodePoolEvictionPolicy._(
    TfArgLiteral('Deallocate'),
  );
  static const delete = KubernetesClusterNodePoolEvictionPolicy._(
    TfArgLiteral('Delete'),
  );

  static const List<KubernetesClusterNodePoolEvictionPolicy> values = [
    deallocate,
    delete,
  ];
}

/// Kubernetes Cluster Node Pool Gpu enum for `gpu_driver`.
extension type const KubernetesClusterNodePoolGpuDriver._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolGpuDriver.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolGpuDriver.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolGpuDriver.arg(TfArg<String> arg) : this._(arg);

  static const install = KubernetesClusterNodePoolGpuDriver._(
    TfArgLiteral('Install'),
  );
  static const none = KubernetesClusterNodePoolGpuDriver._(
    TfArgLiteral('None'),
  );

  static const List<KubernetesClusterNodePoolGpuDriver> values = [
    install,
    none,
  ];
}

/// Kubernetes Cluster Node Pool Gpu enum for `gpu_instance`.
extension type const KubernetesClusterNodePoolGpuInstance._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolGpuInstance.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolGpuInstance.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolGpuInstance.arg(TfArg<String> arg)
    : this._(arg);

  static const mig1g = KubernetesClusterNodePoolGpuInstance._(
    TfArgLiteral('MIG1g'),
  );
  static const mig2g = KubernetesClusterNodePoolGpuInstance._(
    TfArgLiteral('MIG2g'),
  );
  static const mig3g = KubernetesClusterNodePoolGpuInstance._(
    TfArgLiteral('MIG3g'),
  );
  static const mig4g = KubernetesClusterNodePoolGpuInstance._(
    TfArgLiteral('MIG4g'),
  );
  static const mig7g = KubernetesClusterNodePoolGpuInstance._(
    TfArgLiteral('MIG7g'),
  );

  static const List<KubernetesClusterNodePoolGpuInstance> values = [
    mig1g,
    mig2g,
    mig3g,
    mig4g,
    mig7g,
  ];
}

/// Kubernetes Cluster Node Pool Kubelet Disk enum for `kubelet_disk_type`.
extension type const KubernetesClusterNodePoolKubeletDiskType._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolKubeletDiskType.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolKubeletDiskType.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolKubeletDiskType.arg(TfArg<String> arg)
    : this._(arg);

  static const os = KubernetesClusterNodePoolKubeletDiskType._(
    TfArgLiteral('OS'),
  );
  static const temporary = KubernetesClusterNodePoolKubeletDiskType._(
    TfArgLiteral('Temporary'),
  );

  static const List<KubernetesClusterNodePoolKubeletDiskType> values = [
    os,
    temporary,
  ];
}

/// Kubernetes Cluster Node Pool enum for `mode`.
extension type const KubernetesClusterNodePoolMode._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolMode.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolMode.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolMode.arg(TfArg<String> arg) : this._(arg);

  static const system = KubernetesClusterNodePoolMode._(TfArgLiteral('System'));
  static const user = KubernetesClusterNodePoolMode._(TfArgLiteral('User'));

  static const List<KubernetesClusterNodePoolMode> values = [system, user];
}

/// Kubernetes Cluster Node Pool Os Disk enum for `os_disk_type`.
extension type const KubernetesClusterNodePoolOsDiskType._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolOsDiskType.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolOsDiskType.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolOsDiskType.arg(TfArg<String> arg)
    : this._(arg);

  static const ephemeral = KubernetesClusterNodePoolOsDiskType._(
    TfArgLiteral('Ephemeral'),
  );
  static const managed = KubernetesClusterNodePoolOsDiskType._(
    TfArgLiteral('Managed'),
  );

  static const List<KubernetesClusterNodePoolOsDiskType> values = [
    ephemeral,
    managed,
  ];
}

/// Kubernetes Cluster Node Pool Os enum for `os_sku`.
extension type const KubernetesClusterNodePoolOsSku._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolOsSku.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolOsSku.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolOsSku.arg(TfArg<String> arg) : this._(arg);

  static const azurelinux = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('AzureLinux'),
  );
  static const azurelinux3 = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('AzureLinux3'),
  );
  static const ubuntu = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('Ubuntu'),
  );
  static const ubuntu2204 = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('Ubuntu2204'),
  );
  static const ubuntu2404 = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('Ubuntu2404'),
  );
  static const windows2019 = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('Windows2019'),
  );
  static const windows2022 = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('Windows2022'),
  );
  static const windows2025 = KubernetesClusterNodePoolOsSku._(
    TfArgLiteral('Windows2025'),
  );

  static const List<KubernetesClusterNodePoolOsSku> values = [
    azurelinux,
    azurelinux3,
    ubuntu,
    ubuntu2204,
    ubuntu2404,
    windows2019,
    windows2022,
    windows2025,
  ];
}

/// Kubernetes Cluster Node Pool Os enum for `os_type`.
extension type const KubernetesClusterNodePoolOsType._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolOsType.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolOsType.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolOsType.arg(TfArg<String> arg) : this._(arg);

  static const linux = KubernetesClusterNodePoolOsType._(TfArgLiteral('Linux'));
  static const windows = KubernetesClusterNodePoolOsType._(
    TfArgLiteral('Windows'),
  );

  static const List<KubernetesClusterNodePoolOsType> values = [linux, windows];
}

/// Kubernetes Cluster Node Pool enum for `priority`.
extension type const KubernetesClusterNodePoolPriority._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolPriority.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolPriority.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolPriority.arg(TfArg<String> arg) : this._(arg);

  static const regular = KubernetesClusterNodePoolPriority._(
    TfArgLiteral('Regular'),
  );
  static const spot = KubernetesClusterNodePoolPriority._(TfArgLiteral('Spot'));

  static const List<KubernetesClusterNodePoolPriority> values = [regular, spot];
}

/// Kubernetes Cluster Node Pool Scale Down enum for `scale_down_mode`.
extension type const KubernetesClusterNodePoolScaleDownMode._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolScaleDownMode.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolScaleDownMode.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolScaleDownMode.arg(TfArg<String> arg)
    : this._(arg);

  static const deallocate = KubernetesClusterNodePoolScaleDownMode._(
    TfArgLiteral('Deallocate'),
  );
  static const delete = KubernetesClusterNodePoolScaleDownMode._(
    TfArgLiteral('Delete'),
  );

  static const List<KubernetesClusterNodePoolScaleDownMode> values = [
    deallocate,
    delete,
  ];
}

/// Kubernetes Cluster Node Pool Workload enum for `workload_runtime`.
extension type const KubernetesClusterNodePoolWorkloadRuntime._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolWorkloadRuntime.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolWorkloadRuntime.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolWorkloadRuntime.arg(TfArg<String> arg)
    : this._(arg);

  static const katavmisolation = KubernetesClusterNodePoolWorkloadRuntime._(
    TfArgLiteral('KataVmIsolation'),
  );
  static const ocicontainer = KubernetesClusterNodePoolWorkloadRuntime._(
    TfArgLiteral('OCIContainer'),
  );
  static const wasmwasi = KubernetesClusterNodePoolWorkloadRuntime._(
    TfArgLiteral('WasmWasi'),
  );

  static const List<KubernetesClusterNodePoolWorkloadRuntime> values = [
    katavmisolation,
    ocicontainer,
    wasmwasi,
  ];
}

/// Typed helper for the `kubelet_config` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolKubeletConfig {
  const KubernetesClusterNodePoolKubeletConfig({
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

  final KubernetesClusterNodePoolCpuManagerPolicy? cpuManagerPolicy;

  final TfArg<num>? imageGcHighThreshold;

  final TfArg<num>? imageGcLowThreshold;

  final TfArg<num>? podMaxPid;

  final KubernetesClusterNodePoolTopologyManagerPolicy? topologyManagerPolicy;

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

/// `cpu_manager_policy` — derived from the provider schema description.
extension type const KubernetesClusterNodePoolCpuManagerPolicy._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterNodePoolCpuManagerPolicy.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolCpuManagerPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolCpuManagerPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const none = KubernetesClusterNodePoolCpuManagerPolicy._(
    TfArgLiteral('none'),
  );
  static const static = KubernetesClusterNodePoolCpuManagerPolicy._(
    TfArgLiteral('static'),
  );

  static const List<KubernetesClusterNodePoolCpuManagerPolicy> values = [
    none,
    static,
  ];
}

/// `topology_manager_policy` — derived from the provider schema description.
extension type const KubernetesClusterNodePoolTopologyManagerPolicy._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterNodePoolTopologyManagerPolicy.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolTopologyManagerPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolTopologyManagerPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const none = KubernetesClusterNodePoolTopologyManagerPolicy._(
    TfArgLiteral('none'),
  );
  static const bestEffort = KubernetesClusterNodePoolTopologyManagerPolicy._(
    TfArgLiteral('best-effort'),
  );
  static const restricted = KubernetesClusterNodePoolTopologyManagerPolicy._(
    TfArgLiteral('restricted'),
  );
  static const singleNumaNode =
      KubernetesClusterNodePoolTopologyManagerPolicy._(
        TfArgLiteral('single-numa-node'),
      );

  static const List<KubernetesClusterNodePoolTopologyManagerPolicy> values = [
    none,
    bestEffort,
    restricted,
    singleNumaNode,
  ];
}

/// Typed helper for the `linux_os_config` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolLinuxOsConfig {
  const KubernetesClusterNodePoolLinuxOsConfig({
    this.swapFileSizeMb,
    this.transparentHugePage,
    this.transparentHugePageDefrag,
    this.sysctlConfig,
  });

  final TfArg<num>? swapFileSizeMb;

  final KubernetesClusterNodePoolTransparentHugePage? transparentHugePage;

  final KubernetesClusterNodePoolTransparentHugePageDefrag?
  transparentHugePageDefrag;

  final KubernetesClusterNodePoolSysctlConfig? sysctlConfig;

  @internal
  Map<String, Object?> encode() => {
    'swap_file_size_mb': ?swapFileSizeMb?.toTfJson(),
    'transparent_huge_page': ?transparentHugePage?.toTfJson(),
    'transparent_huge_page_defrag': ?transparentHugePageDefrag?.toTfJson(),
    'sysctl_config': ?sysctlConfig?.encode(),
  };
}

/// `transparent_huge_page` — derived from the provider schema description.
extension type const KubernetesClusterNodePoolTransparentHugePage._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterNodePoolTransparentHugePage.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolTransparentHugePage.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolTransparentHugePage.arg(TfArg<String> arg)
    : this._(arg);

  static const always = KubernetesClusterNodePoolTransparentHugePage._(
    TfArgLiteral('always'),
  );
  static const madvise = KubernetesClusterNodePoolTransparentHugePage._(
    TfArgLiteral('madvise'),
  );
  static const never = KubernetesClusterNodePoolTransparentHugePage._(
    TfArgLiteral('never'),
  );

  static const List<KubernetesClusterNodePoolTransparentHugePage> values = [
    always,
    madvise,
    never,
  ];
}

/// `transparent_huge_page_defrag` — derived from the provider schema description.
extension type const KubernetesClusterNodePoolTransparentHugePageDefrag._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterNodePoolTransparentHugePageDefrag.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolTransparentHugePageDefrag.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolTransparentHugePageDefrag.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const always = KubernetesClusterNodePoolTransparentHugePageDefrag._(
    TfArgLiteral('always'),
  );
  static const defer = KubernetesClusterNodePoolTransparentHugePageDefrag._(
    TfArgLiteral('defer'),
  );
  static const deferMadvise =
      KubernetesClusterNodePoolTransparentHugePageDefrag._(
        TfArgLiteral('defer+madvise'),
      );
  static const madvise = KubernetesClusterNodePoolTransparentHugePageDefrag._(
    TfArgLiteral('madvise'),
  );
  static const never = KubernetesClusterNodePoolTransparentHugePageDefrag._(
    TfArgLiteral('never'),
  );

  static const List<KubernetesClusterNodePoolTransparentHugePageDefrag> values =
      [always, defer, deferMadvise, madvise, never];
}

/// Typed helper for the `linux_os_config.sysctl_config` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolSysctlConfig {
  const KubernetesClusterNodePoolSysctlConfig({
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

/// Typed helper for the `node_network_profile` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolNodeNetworkProfile {
  const KubernetesClusterNodePoolNodeNetworkProfile({
    this.applicationSecurityGroupIds,
    this.nodePublicIpTags,
    this.allowedHostPorts,
  });

  final TfArg<List<RefTo<AzurermApplicationSecurityGroup>>>?
  applicationSecurityGroupIds;

  final TfArg<Map<String, String>>? nodePublicIpTags;

  final List<KubernetesClusterNodePoolAllowedHostPorts>? allowedHostPorts;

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

/// Typed helper for the `node_network_profile.allowed_host_ports` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolAllowedHostPorts {
  const KubernetesClusterNodePoolAllowedHostPorts({
    this.portEnd,
    this.portStart,
    this.protocol,
  });

  final TfArg<num>? portEnd;

  final TfArg<num>? portStart;

  final KubernetesClusterNodePoolProtocol? protocol;

  @internal
  Map<String, Object?> encode() => {
    'port_end': ?portEnd?.toTfJson(),
    'port_start': ?portStart?.toTfJson(),
    'protocol': ?protocol?.toTfJson(),
  };
}

/// `protocol` — derived from the provider schema description.
extension type const KubernetesClusterNodePoolProtocol._(TfArg<String> _)
    implements TfArg<String> {
  KubernetesClusterNodePoolProtocol.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolProtocol.arg(TfArg<String> arg) : this._(arg);

  static const tcp = KubernetesClusterNodePoolProtocol._(TfArgLiteral('TCP'));
  static const udp = KubernetesClusterNodePoolProtocol._(TfArgLiteral('UDP'));

  static const List<KubernetesClusterNodePoolProtocol> values = [tcp, udp];
}

/// Typed helper for the `security` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolSecurity {
  const KubernetesClusterNodePoolSecurity({
    this.secureBootEnabled,
    this.vtpmEnabled,
  });

  final TfArg<bool>? secureBootEnabled;

  final TfArg<bool>? vtpmEnabled;

  @internal
  Map<String, Object?> encode() => {
    'secure_boot_enabled': ?secureBootEnabled?.toTfJson(),
    'vtpm_enabled': ?vtpmEnabled?.toTfJson(),
  };
}

/// Typed helper for the `upgrade_settings` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolUpgradeSettings {
  const KubernetesClusterNodePoolUpgradeSettings({
    this.drainTimeoutInMinutes,
    this.upgradeCapacity,
    this.nodeSoakDurationInMinutes,
    this.undrainableNodeBehavior,
  });

  final TfArg<num>? drainTimeoutInMinutes;

  final KubernetesClusterNodePoolUpgradeCapacity? upgradeCapacity;

  final TfArg<num>? nodeSoakDurationInMinutes;

  final KubernetesClusterNodePoolUndrainableNodeBehavior?
  undrainableNodeBehavior;

  @internal
  Map<String, Object?> encode() => {
    'drain_timeout_in_minutes': ?drainTimeoutInMinutes?.toTfJson(),
    ...?upgradeCapacity?.encode(),
    'node_soak_duration_in_minutes': ?nodeSoakDurationInMinutes?.toTfJson(),
    'undrainable_node_behavior': ?undrainableNodeBehavior?.toTfJson(),
  };
}

/// At most one of `max_surge`, `max_unavailable` on the `upgrade_settings` block of `azurerm_kubernetes_cluster_node_pool`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.maxSurge(...)`.
sealed class KubernetesClusterNodePoolUpgradeCapacity {
  const KubernetesClusterNodePoolUpgradeCapacity();

  /// Sets `max_surge`.
  const factory KubernetesClusterNodePoolUpgradeCapacity.maxSurge(
    TfArg<String> maxSurge,
  ) = KubernetesClusterNodePoolUpgradeCapacityMaxSurge;

  /// Sets `max_unavailable`.
  const factory KubernetesClusterNodePoolUpgradeCapacity.maxUnavailable(
    TfArg<String> maxUnavailable,
  ) = KubernetesClusterNodePoolUpgradeCapacityMaxUnavailable;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [KubernetesClusterNodePoolUpgradeCapacity.maxSurge] choice: sets `max_surge`.
final class KubernetesClusterNodePoolUpgradeCapacityMaxSurge
    extends KubernetesClusterNodePoolUpgradeCapacity {
  const KubernetesClusterNodePoolUpgradeCapacityMaxSurge(this.maxSurge);

  final TfArg<String> maxSurge;

  @internal
  @override
  String get blockKey => 'max_surge';

  @internal
  @override
  Map<String, Object?> encode() => {'max_surge': maxSurge.toTfJson()};
}

/// The [KubernetesClusterNodePoolUpgradeCapacity.maxUnavailable] choice: sets `max_unavailable`.
final class KubernetesClusterNodePoolUpgradeCapacityMaxUnavailable
    extends KubernetesClusterNodePoolUpgradeCapacity {
  const KubernetesClusterNodePoolUpgradeCapacityMaxUnavailable(
    this.maxUnavailable,
  );

  final TfArg<String> maxUnavailable;

  @internal
  @override
  String get blockKey => 'max_unavailable';

  @internal
  @override
  Map<String, Object?> encode() => {
    'max_unavailable': maxUnavailable.toTfJson(),
  };
}

/// `undrainable_node_behavior` — derived from the provider schema description.
extension type const KubernetesClusterNodePoolUndrainableNodeBehavior._(
  TfArg<String> _
)
    implements TfArg<String> {
  KubernetesClusterNodePoolUndrainableNodeBehavior.variable(String name)
    : this._(TfArg.variable(name));
  KubernetesClusterNodePoolUndrainableNodeBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const KubernetesClusterNodePoolUndrainableNodeBehavior.arg(TfArg<String> arg)
    : this._(arg);

  static const cordon = KubernetesClusterNodePoolUndrainableNodeBehavior._(
    TfArgLiteral('Cordon'),
  );
  static const schedule = KubernetesClusterNodePoolUndrainableNodeBehavior._(
    TfArgLiteral('Schedule'),
  );

  static const List<KubernetesClusterNodePoolUndrainableNodeBehavior> values = [
    cordon,
    schedule,
  ];
}

/// Typed helper for the `windows_profile` block of
/// `azurerm_kubernetes_cluster_node_pool` (derived from provider schema).
@immutable
final class KubernetesClusterNodePoolWindowsProfile {
  const KubernetesClusterNodePoolWindowsProfile({this.outboundNatEnabled});

  final TfArg<bool>? outboundNatEnabled;

  @internal
  Map<String, Object?> encode() => {
    'outbound_nat_enabled': ?outboundNatEnabled?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_kubernetes_cluster_node_pool`.
///
/// Manages a Node Pool within a Kubernetes Cluster.
final class AzurermKubernetesClusterNodePool extends Resource {
  AzurermKubernetesClusterNodePool(
    super.localName, {
    TfArg<bool>? autoScalingEnabled,
    RefTo<AzurermCapacityReservationGroup>? capacityReservationGroupId,
    KubernetesClusterNodePoolEvictionPolicy? evictionPolicy,
    TfArg<bool>? fipsEnabled,
    KubernetesClusterNodePoolGpuDriver? gpuDriver,
    KubernetesClusterNodePoolGpuInstance? gpuInstance,
    TfArg<bool>? hostEncryptionEnabled,
    RefTo<AzurermDedicatedHostGroup>? hostGroupId,
    KubernetesClusterNodePoolKubeletDiskType? kubeletDiskType,
    required RefTo<AzurermKubernetesCluster> kubernetesClusterId,
    TfArg<num>? maxCount,
    TfArg<num>? maxPods,
    TfArg<num>? minCount,
    KubernetesClusterNodePoolMode? mode,
    required TfArg<String> name,
    TfArg<num>? nodeCount,
    TfArg<Map<String, String>>? nodeLabels,
    TfArg<bool>? nodePublicIpEnabled,
    RefTo<AzurermPublicIpPrefix>? nodePublicIpPrefixId,
    TfArg<List<String>>? nodeTaints,
    TfArg<String>? orchestratorVersion,
    TfArg<num>? osDiskSizeGb,
    KubernetesClusterNodePoolOsDiskType? osDiskType,
    KubernetesClusterNodePoolOsSku? osSku,
    KubernetesClusterNodePoolOsType? osType,
    RefTo<AzurermSubnet>? podSubnetId,
    KubernetesClusterNodePoolPriority? priority,
    RefTo<AzurermProximityPlacementGroup>? proximityPlacementGroupId,
    KubernetesClusterNodePoolScaleDownMode? scaleDownMode,
    TfArg<String>? snapshotId,
    TfArg<num>? spotMaxPrice,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? temporaryNameForRotation,
    TfArg<bool>? ultraSsdEnabled,
    TfArg<String>? vmSize,
    RefTo<AzurermSubnet>? vnetSubnetId,
    KubernetesClusterNodePoolWorkloadRuntime? workloadRuntime,
    TfArg<List<String>>? zones,
    KubernetesClusterNodePoolKubeletConfig? kubeletConfig,
    KubernetesClusterNodePoolLinuxOsConfig? linuxOsConfig,
    KubernetesClusterNodePoolNodeNetworkProfile? nodeNetworkProfile,
    KubernetesClusterNodePoolSecurity? security,
    KubernetesClusterNodePoolUpgradeSettings? upgradeSettings,
    KubernetesClusterNodePoolWindowsProfile? windowsProfile,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_scaling_enabled': ?autoScalingEnabled,
           'capacity_reservation_group_id': ?capacityReservationGroupId
               ?.encodeAs('id'),
           'eviction_policy': ?evictionPolicy,
           'fips_enabled': ?fipsEnabled,
           'gpu_driver': ?gpuDriver,
           'gpu_instance': ?gpuInstance,
           'host_encryption_enabled': ?hostEncryptionEnabled,
           'host_group_id': ?hostGroupId?.encodeAs('id'),
           'kubelet_disk_type': ?kubeletDiskType,
           'kubernetes_cluster_id': kubernetesClusterId.encodeAs('id'),
           'max_count': ?maxCount,
           'max_pods': ?maxPods,
           'min_count': ?minCount,
           'mode': ?mode,
           'name': name,
           'node_count': ?nodeCount,
           'node_labels': ?nodeLabels,
           'node_public_ip_enabled': ?nodePublicIpEnabled,
           'node_public_ip_prefix_id': ?nodePublicIpPrefixId?.encodeAs('id'),
           'node_taints': ?nodeTaints,
           'orchestrator_version': ?orchestratorVersion,
           'os_disk_size_gb': ?osDiskSizeGb,
           'os_disk_type': ?osDiskType,
           'os_sku': ?osSku,
           'os_type': ?osType,
           'pod_subnet_id': ?podSubnetId?.encodeAs('id'),
           'priority': ?priority,
           'proximity_placement_group_id': ?proximityPlacementGroupId?.encodeAs(
             'id',
           ),
           'scale_down_mode': ?scaleDownMode,
           'snapshot_id': ?snapshotId,
           'spot_max_price': ?spotMaxPrice,
           'tags': ?tags,
           'temporary_name_for_rotation': ?temporaryNameForRotation,
           'ultra_ssd_enabled': ?ultraSsdEnabled,
           'vm_size': ?vmSize,
           'vnet_subnet_id': ?vnetSubnetId?.encodeAs('id'),
           'workload_runtime': ?workloadRuntime,
           'zones': ?zones,
           if (kubeletConfig != null)
             'kubelet_config': TfArg.literal(kubeletConfig.encode()),
           if (linuxOsConfig != null)
             'linux_os_config': TfArg.literal(linuxOsConfig.encode()),
           if (nodeNetworkProfile != null)
             'node_network_profile': TfArg.literal(nodeNetworkProfile.encode()),
           if (security != null) 'security': TfArg.literal(security.encode()),
           if (upgradeSettings != null)
             'upgrade_settings': TfArg.literal(upgradeSettings.encode()),
           if (windowsProfile != null)
             'windows_profile': TfArg.literal(windowsProfile.encode()),
         },
       );

  static const String tfType = 'azurerm_kubernetes_cluster_node_pool';

  @override
  Set<String> get sensitiveFields => _azurermKubernetesClusterNodePoolSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermKubernetesClusterNodePool>`.
  RefTo<AzurermKubernetesClusterNodePool> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `node_image_version` attribute.
  TfRef<String> get nodeImageVersion =>
      TfRef.attribute<String>(this, 'node_image_version');

  /// Reference to `auto_scaling_enabled` attribute.
  TfRef<bool> get autoScalingEnabled =>
      TfRef.attribute<bool>(this, 'auto_scaling_enabled');

  /// Reference to `capacity_reservation_group_id` attribute.
  TfRef<String> get capacityReservationGroupId =>
      TfRef.attribute<String>(this, 'capacity_reservation_group_id');

  /// Reference to `eviction_policy` attribute.
  TfRef<String> get evictionPolicy =>
      TfRef.attribute<String>(this, 'eviction_policy');

  /// Reference to `fips_enabled` attribute.
  TfRef<bool> get fipsEnabled => TfRef.attribute<bool>(this, 'fips_enabled');

  /// Reference to `gpu_driver` attribute.
  TfRef<String> get gpuDriver => TfRef.attribute<String>(this, 'gpu_driver');

  /// Reference to `gpu_instance` attribute.
  TfRef<String> get gpuInstance =>
      TfRef.attribute<String>(this, 'gpu_instance');

  /// Reference to `host_encryption_enabled` attribute.
  TfRef<bool> get hostEncryptionEnabled =>
      TfRef.attribute<bool>(this, 'host_encryption_enabled');

  /// Reference to `host_group_id` attribute.
  TfRef<String> get hostGroupId =>
      TfRef.attribute<String>(this, 'host_group_id');

  /// Reference to `kubelet_disk_type` attribute.
  TfRef<String> get kubeletDiskType =>
      TfRef.attribute<String>(this, 'kubelet_disk_type');

  /// Reference to `kubernetes_cluster_id` attribute.
  TfRef<String> get kubernetesClusterId =>
      TfRef.attribute<String>(this, 'kubernetes_cluster_id');

  /// Reference to `max_count` attribute.
  TfRef<num> get maxCount => TfRef.attribute<num>(this, 'max_count');

  /// Reference to `max_pods` attribute.
  TfRef<num> get maxPods => TfRef.attribute<num>(this, 'max_pods');

  /// Reference to `min_count` attribute.
  TfRef<num> get minCount => TfRef.attribute<num>(this, 'min_count');

  /// Reference to `mode` attribute.
  TfRef<String> get mode => TfRef.attribute<String>(this, 'mode');

  /// Reference to `node_count` attribute.
  TfRef<num> get nodeCount => TfRef.attribute<num>(this, 'node_count');

  /// Reference to `node_labels` attribute.
  TfRef<Map<String, String>> get nodeLabels =>
      TfRef.attribute<Map<String, String>>(this, 'node_labels');

  /// Reference to `node_public_ip_enabled` attribute.
  TfRef<bool> get nodePublicIpEnabled =>
      TfRef.attribute<bool>(this, 'node_public_ip_enabled');

  /// Reference to `node_public_ip_prefix_id` attribute.
  TfRef<String> get nodePublicIpPrefixId =>
      TfRef.attribute<String>(this, 'node_public_ip_prefix_id');

  /// Reference to `node_taints` attribute.
  TfRef<List<String>> get nodeTaints =>
      TfRef.attribute<List<String>>(this, 'node_taints');

  /// Reference to `orchestrator_version` attribute.
  TfRef<String> get orchestratorVersion =>
      TfRef.attribute<String>(this, 'orchestrator_version');

  /// Reference to `os_disk_size_gb` attribute.
  TfRef<num> get osDiskSizeGb => TfRef.attribute<num>(this, 'os_disk_size_gb');

  /// Reference to `os_disk_type` attribute.
  TfRef<String> get osDiskType => TfRef.attribute<String>(this, 'os_disk_type');

  /// Reference to `os_sku` attribute.
  TfRef<String> get osSku => TfRef.attribute<String>(this, 'os_sku');

  /// Reference to `os_type` attribute.
  TfRef<String> get osType => TfRef.attribute<String>(this, 'os_type');

  /// Reference to `pod_subnet_id` attribute.
  TfRef<String> get podSubnetId =>
      TfRef.attribute<String>(this, 'pod_subnet_id');

  /// Reference to `priority` attribute.
  TfRef<String> get priority => TfRef.attribute<String>(this, 'priority');

  /// Reference to `proximity_placement_group_id` attribute.
  TfRef<String> get proximityPlacementGroupId =>
      TfRef.attribute<String>(this, 'proximity_placement_group_id');

  /// Reference to `scale_down_mode` attribute.
  TfRef<String> get scaleDownMode =>
      TfRef.attribute<String>(this, 'scale_down_mode');

  /// Reference to `snapshot_id` attribute.
  TfRef<String> get snapshotId => TfRef.attribute<String>(this, 'snapshot_id');

  /// Reference to `spot_max_price` attribute.
  TfRef<num> get spotMaxPrice => TfRef.attribute<num>(this, 'spot_max_price');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `temporary_name_for_rotation` attribute.
  TfRef<String> get temporaryNameForRotation =>
      TfRef.attribute<String>(this, 'temporary_name_for_rotation');

  /// Reference to `ultra_ssd_enabled` attribute.
  TfRef<bool> get ultraSsdEnabled =>
      TfRef.attribute<bool>(this, 'ultra_ssd_enabled');

  /// Reference to `vm_size` attribute.
  TfRef<String> get vmSize => TfRef.attribute<String>(this, 'vm_size');

  /// Reference to `vnet_subnet_id` attribute.
  TfRef<String> get vnetSubnetId =>
      TfRef.attribute<String>(this, 'vnet_subnet_id');

  /// Reference to `workload_runtime` attribute.
  TfRef<String> get workloadRuntime =>
      TfRef.attribute<String>(this, 'workload_runtime');

  /// Reference to `zones` attribute.
  TfRef<List<String>> get zones => TfRef.attribute<List<String>>(this, 'zones');
}
