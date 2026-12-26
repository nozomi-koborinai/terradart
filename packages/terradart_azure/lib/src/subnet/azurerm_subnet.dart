// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_network_manager_ipam_pool.dart'
    show AzurermNetworkManagerIpamPool;
import '../network/azurerm_network_security_group.dart'
    show AzurermNetworkSecurityGroup;
import '../network/azurerm_virtual_network.dart' show AzurermVirtualNetwork;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../route/azurerm_route_table.dart' show AzurermRouteTable;
import '../subnet/azurerm_subnet_service_endpoint_storage_policy.dart'
    show AzurermSubnetServiceEndpointStoragePolicy;

/// Sensitive field paths for `azurerm_subnet`.
const Set<String> _azurermSubnetSensitive = <String>{};

/// Subnet Private Endpoint Network enum for `private_endpoint_network_policies`.
extension type const SubnetPrivateEndpointNetworkPolicies._(TfArg<String> _)
    implements TfArg<String> {
  SubnetPrivateEndpointNetworkPolicies.variable(String name)
    : this._(TfArg.variable(name));
  SubnetPrivateEndpointNetworkPolicies.expression(String template)
    : this._(TfArg.expression(template));
  const SubnetPrivateEndpointNetworkPolicies.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = SubnetPrivateEndpointNetworkPolicies._(
    TfArgLiteral('Disabled'),
  );
  static const enabled = SubnetPrivateEndpointNetworkPolicies._(
    TfArgLiteral('Enabled'),
  );
  static const networkSecurityGroupEnabled =
      SubnetPrivateEndpointNetworkPolicies._(
        TfArgLiteral('NetworkSecurityGroupEnabled'),
      );
  static const routeTableEnabled = SubnetPrivateEndpointNetworkPolicies._(
    TfArgLiteral('RouteTableEnabled'),
  );

  static const List<SubnetPrivateEndpointNetworkPolicies> values = [
    disabled,
    enabled,
    networkSecurityGroupEnabled,
    routeTableEnabled,
  ];
}

/// Subnet Sharing enum for `sharing_scope`.
extension type const SubnetSharingScope._(TfArg<String> _)
    implements TfArg<String> {
  SubnetSharingScope.variable(String name) : this._(TfArg.variable(name));
  SubnetSharingScope.expression(String template)
    : this._(TfArg.expression(template));
  const SubnetSharingScope.arg(TfArg<String> arg) : this._(arg);

  static const tenant = SubnetSharingScope._(TfArgLiteral('Tenant'));

  static const List<SubnetSharingScope> values = [tenant];
}

/// Exactly one of `address_prefixes`, `ip_address_pool` on `azurerm_subnet`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.addressPrefixes(...)`.
sealed class SubnetAddressing {
  const SubnetAddressing();

  /// Sets `address_prefixes`.
  const factory SubnetAddressing.addressPrefixes(
    TfArg<List<String>> addressPrefixes,
  ) = SubnetAddressingAddressPrefixes;

  /// Sets `ip_address_pool`.
  const factory SubnetAddressing.ipAddressPool(
    SubnetIpAddressPool ipAddressPool,
  ) = SubnetAddressingIpAddressPool;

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

/// The [SubnetAddressing.addressPrefixes] choice: sets `address_prefixes`.
final class SubnetAddressingAddressPrefixes extends SubnetAddressing {
  const SubnetAddressingAddressPrefixes(this.addressPrefixes);

  final TfArg<List<String>> addressPrefixes;

  @internal
  @override
  String get blockKey => 'address_prefixes';

  @internal
  @override
  Map<String, Object?> encode() => {
    'address_prefixes': addressPrefixes.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'address_prefixes': addressPrefixes,
  };
}

/// The [SubnetAddressing.ipAddressPool] choice: sets `ip_address_pool`.
final class SubnetAddressingIpAddressPool extends SubnetAddressing {
  const SubnetAddressingIpAddressPool(this.ipAddressPool);

  final SubnetIpAddressPool ipAddressPool;

  @internal
  @override
  String get blockKey => 'ip_address_pool';

  @internal
  @override
  Map<String, Object?> encode() => {'ip_address_pool': ipAddressPool.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'ip_address_pool': TfArg.literal(ipAddressPool.encode()),
  };
}

/// Typed helper for the `delegation` block of
/// `azurerm_subnet` (derived from provider schema).
@immutable
final class SubnetDelegation {
  const SubnetDelegation({required this.name, required this.serviceDelegation});

  final TfArg<String> name;

  final SubnetServiceDelegation serviceDelegation;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'service_delegation': serviceDelegation.encode(),
  };
}

/// Typed helper for the `delegation.service_delegation` block of
/// `azurerm_subnet` (derived from provider schema).
@immutable
final class SubnetServiceDelegation {
  const SubnetServiceDelegation({this.actions, required this.name});

  final EnumList<SubnetActions>? actions;

  final SubnetServiceDelegationName name;

  @internal
  Map<String, Object?> encode() => {
    'actions': ?actions?.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// `actions` — derived from the provider schema description.
extension type const SubnetActions._(TfArg<String> _) implements TfArg<String> {
  SubnetActions.variable(String name) : this._(TfArg.variable(name));
  SubnetActions.expression(String template)
    : this._(TfArg.expression(template));
  const SubnetActions.arg(TfArg<String> arg) : this._(arg);

  static const microsoftNetworkNetworkinterfaces = SubnetActions._(
    TfArgLiteral('Microsoft.Network/networkinterfaces/*'),
  );
  static const microsoftNetworkPublicIpaddressesJoinAction = SubnetActions._(
    TfArgLiteral('Microsoft.Network/publicIPAddresses/join/action'),
  );
  static const microsoftNetworkPublicIpaddressesRead = SubnetActions._(
    TfArgLiteral('Microsoft.Network/publicIPAddresses/read'),
  );
  static const microsoftNetworkVirtualNetworksRead = SubnetActions._(
    TfArgLiteral('Microsoft.Network/virtualNetworks/read'),
  );
  static const microsoftNetworkVirtualNetworksSubnetsAction = SubnetActions._(
    TfArgLiteral('Microsoft.Network/virtualNetworks/subnets/action'),
  );
  static const microsoftNetworkVirtualNetworksSubnetsJoinAction =
      SubnetActions._(
        TfArgLiteral('Microsoft.Network/virtualNetworks/subnets/join/action'),
      );
  static const microsoftNetworkVirtualNetworksSubnetsPrepareNetworkPoliciesAction =
      SubnetActions._(
        TfArgLiteral(
          'Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action',
        ),
      );
  static const microsoftNetworkVirtualNetworksSubnetsUnprepareNetworkPoliciesAction =
      SubnetActions._(
        TfArgLiteral(
          'Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action',
        ),
      );

  static const List<SubnetActions> values = [
    microsoftNetworkNetworkinterfaces,
    microsoftNetworkPublicIpaddressesJoinAction,
    microsoftNetworkPublicIpaddressesRead,
    microsoftNetworkVirtualNetworksRead,
    microsoftNetworkVirtualNetworksSubnetsAction,
    microsoftNetworkVirtualNetworksSubnetsJoinAction,
    microsoftNetworkVirtualNetworksSubnetsPrepareNetworkPoliciesAction,
    microsoftNetworkVirtualNetworksSubnetsUnprepareNetworkPoliciesAction,
  ];
}

/// `name` — derived from the provider schema description.
extension type const SubnetServiceDelegationName._(TfArg<String> _)
    implements TfArg<String> {
  SubnetServiceDelegationName.variable(String name)
    : this._(TfArg.variable(name));
  SubnetServiceDelegationName.expression(String template)
    : this._(TfArg.expression(template));
  const SubnetServiceDelegationName.arg(TfArg<String> arg) : this._(arg);

  static const gitHubNetworkNetworkSettings = SubnetServiceDelegationName._(
    TfArgLiteral('GitHub.Network/networkSettings'),
  );
  static const informaticaDataManagementOrganizations =
      SubnetServiceDelegationName._(
        TfArgLiteral('Informatica.DataManagement/organizations'),
      );
  static const microsoftApiManagementService = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.ApiManagement/service'),
  );
  static const microsoftApolloNpu = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Apollo/npu'),
  );
  static const microsoftAppEnvironments = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.App/environments'),
  );
  static const microsoftAppTestClients = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.App/testClients'),
  );
  static const microsoftAvsPrivateClouds = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.AVS/PrivateClouds'),
  );
  static const microsoftAzureCosmosDbClusters = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.AzureCosmosDB/clusters'),
  );
  static const microsoftBareMetalAzureHostedService =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.BareMetal/AzureHostedService'),
      );
  static const microsoftBareMetalAzureHpc = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.BareMetal/AzureHPC'),
  );
  static const microsoftBareMetalAzurePaymentHsm =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.BareMetal/AzurePaymentHSM'),
      );
  static const microsoftBareMetalAzureVmware = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.BareMetal/AzureVMware'),
  );
  static const microsoftBareMetalCrayServers = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.BareMetal/CrayServers'),
  );
  static const microsoftBareMetalMonitoringServers =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.BareMetal/MonitoringServers'),
      );
  static const microsoftBatchBatchAccounts = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Batch/batchAccounts'),
  );
  static const microsoftCloudTestHostedpools = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.CloudTest/hostedpools'),
  );
  static const microsoftCloudTestImages = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.CloudTest/images'),
  );
  static const microsoftCloudTestPools = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.CloudTest/pools'),
  );
  static const microsoftCodespacesPlans = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Codespaces/plans'),
  );
  static const microsoftContainerInstanceContainerGroups =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.ContainerInstance/containerGroups'),
      );
  static const microsoftContainerServiceManagedClusters =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.ContainerService/managedClusters'),
      );
  static const microsoftContainerServiceTestClients =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.ContainerService/TestClients'),
      );
  static const microsoftDatabricksWorkspaces = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Databricks/workspaces'),
  );
  static const microsoftDbforMySqlFlexibleServers =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DBforMySQL/flexibleServers'),
      );
  static const microsoftDbforMySqlServers = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.DBforMySQL/servers'),
  );
  static const microsoftDbforMySqlServersv2 = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.DBforMySQL/serversv2'),
  );
  static const microsoftDbforPostgreSqlFlexibleServers =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DBforPostgreSQL/flexibleServers'),
      );
  static const microsoftDbforPostgreSqlServersv2 =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DBforPostgreSQL/serversv2'),
      );
  static const microsoftDbforPostgreSqlSingleServers =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DBforPostgreSQL/singleServers'),
      );
  static const microsoftDelegatedNetworkController =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DelegatedNetwork/controller'),
      );
  static const microsoftDevCenterNetworkConnection =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DevCenter/networkConnection'),
      );
  static const microsoftDevOpsInfrastructurePools =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DevOpsInfrastructure/pools'),
      );
  static const microsoftDocumentDbCassandraClusters =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.DocumentDB/cassandraClusters'),
      );
  static const microsoftFidalgoNetworkSettings = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Fidalgo/networkSettings'),
  );
  static const microsoftHardwareSecurityModulesDedicatedHsms =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.HardwareSecurityModules/dedicatedHSMs'),
      );
  static const microsoftKustoClusters = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Kusto/clusters'),
  );
  static const microsoftLabServicesLabplans = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.LabServices/labplans'),
  );
  static const microsoftLogicIntegrationServiceEnvironments =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Logic/integrationServiceEnvironments'),
      );
  static const microsoftMachineLearningServicesWorkspaces =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.MachineLearningServices/workspaces'),
      );
  static const microsoftMessagingConnectorsConnectors =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.MessagingConnectors/connectors'),
      );
  static const microsoftNetappVolumes = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Netapp/volumes'),
  );
  static const microsoftNetworkApplicationGateways =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Network/applicationGateways'),
      );
  static const microsoftNetworkDnsResolvers = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Network/dnsResolvers'),
  );
  static const microsoftNetworkManagedResolvers = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Network/managedResolvers'),
  );
  static const microsoftNetworkFpgaNetworkInterfaces =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Network/fpgaNetworkInterfaces'),
      );
  static const microsoftNetworkNetworkWatchers = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Network/networkWatchers.'),
  );
  static const microsoftNetworkVirtualNetworkGateways =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Network/virtualNetworkGateways'),
      );
  static const microsoftOrbitalOrbitalGateways = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Orbital/orbitalGateways'),
  );
  static const microsoftPowerAutomateHostedRpa = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.PowerAutomate/hostedRpa'),
  );
  static const microsoftPowerPlatformEnterprisePolicies =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.PowerPlatform/enterprisePolicies'),
      );
  static const microsoftPowerPlatformVnetaccesslinks =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.PowerPlatform/vnetaccesslinks'),
      );
  static const microsoftServiceFabricMeshNetworks =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.ServiceFabricMesh/networks'),
      );
  static const microsoftServiceNetworkingTrafficControllers =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.ServiceNetworking/trafficControllers'),
      );
  static const microsoftSingularityAccountsNetworks =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Singularity/accounts/networks'),
      );
  static const microsoftSingularityAccountsNpu = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Singularity/accounts/npu'),
  );
  static const microsoftSqlManagedInstances = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Sql/managedInstances'),
  );
  static const microsoftSqlManagedInstancesOnebox =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Sql/managedInstancesOnebox'),
      );
  static const microsoftSqlManagedInstancesStage =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.Sql/managedInstancesStage'),
      );
  static const microsoftSqlManagedInstancesTest = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Sql/managedInstancesTest'),
  );
  static const microsoftSqlServers = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Sql/servers'),
  );
  static const microsoftStoragePoolDiskPools = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.StoragePool/diskPools'),
  );
  static const microsoftStreamAnalyticsStreamingJobs =
      SubnetServiceDelegationName._(
        TfArgLiteral('Microsoft.StreamAnalytics/streamingJobs'),
      );
  static const microsoftSynapseWorkspaces = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Synapse/workspaces'),
  );
  static const microsoftWebHostingEnvironments = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Web/hostingEnvironments'),
  );
  static const microsoftWebServerFarms = SubnetServiceDelegationName._(
    TfArgLiteral('Microsoft.Web/serverFarms'),
  );
  static const nginxNginxplusNginxDeployments = SubnetServiceDelegationName._(
    TfArgLiteral('NGINX.NGINXPLUS/nginxDeployments'),
  );
  static const oracleDatabaseNetworkAttachments = SubnetServiceDelegationName._(
    TfArgLiteral('Oracle.Database/networkAttachments'),
  );
  static const paloAltoNetworksCloudngfwFirewalls =
      SubnetServiceDelegationName._(
        TfArgLiteral('PaloAltoNetworks.Cloudngfw/firewalls'),
      );
  static const qumuloStorageFileSystems = SubnetServiceDelegationName._(
    TfArgLiteral('Qumulo.Storage/fileSystems'),
  );
  static const pureStorageBlockStoragePools = SubnetServiceDelegationName._(
    TfArgLiteral('PureStorage.Block/storagePools'),
  );

  static const List<SubnetServiceDelegationName> values = [
    gitHubNetworkNetworkSettings,
    informaticaDataManagementOrganizations,
    microsoftApiManagementService,
    microsoftApolloNpu,
    microsoftAppEnvironments,
    microsoftAppTestClients,
    microsoftAvsPrivateClouds,
    microsoftAzureCosmosDbClusters,
    microsoftBareMetalAzureHostedService,
    microsoftBareMetalAzureHpc,
    microsoftBareMetalAzurePaymentHsm,
    microsoftBareMetalAzureVmware,
    microsoftBareMetalCrayServers,
    microsoftBareMetalMonitoringServers,
    microsoftBatchBatchAccounts,
    microsoftCloudTestHostedpools,
    microsoftCloudTestImages,
    microsoftCloudTestPools,
    microsoftCodespacesPlans,
    microsoftContainerInstanceContainerGroups,
    microsoftContainerServiceManagedClusters,
    microsoftContainerServiceTestClients,
    microsoftDatabricksWorkspaces,
    microsoftDbforMySqlFlexibleServers,
    microsoftDbforMySqlServers,
    microsoftDbforMySqlServersv2,
    microsoftDbforPostgreSqlFlexibleServers,
    microsoftDbforPostgreSqlServersv2,
    microsoftDbforPostgreSqlSingleServers,
    microsoftDelegatedNetworkController,
    microsoftDevCenterNetworkConnection,
    microsoftDevOpsInfrastructurePools,
    microsoftDocumentDbCassandraClusters,
    microsoftFidalgoNetworkSettings,
    microsoftHardwareSecurityModulesDedicatedHsms,
    microsoftKustoClusters,
    microsoftLabServicesLabplans,
    microsoftLogicIntegrationServiceEnvironments,
    microsoftMachineLearningServicesWorkspaces,
    microsoftMessagingConnectorsConnectors,
    microsoftNetappVolumes,
    microsoftNetworkApplicationGateways,
    microsoftNetworkDnsResolvers,
    microsoftNetworkManagedResolvers,
    microsoftNetworkFpgaNetworkInterfaces,
    microsoftNetworkNetworkWatchers,
    microsoftNetworkVirtualNetworkGateways,
    microsoftOrbitalOrbitalGateways,
    microsoftPowerAutomateHostedRpa,
    microsoftPowerPlatformEnterprisePolicies,
    microsoftPowerPlatformVnetaccesslinks,
    microsoftServiceFabricMeshNetworks,
    microsoftServiceNetworkingTrafficControllers,
    microsoftSingularityAccountsNetworks,
    microsoftSingularityAccountsNpu,
    microsoftSqlManagedInstances,
    microsoftSqlManagedInstancesOnebox,
    microsoftSqlManagedInstancesStage,
    microsoftSqlManagedInstancesTest,
    microsoftSqlServers,
    microsoftStoragePoolDiskPools,
    microsoftStreamAnalyticsStreamingJobs,
    microsoftSynapseWorkspaces,
    microsoftWebHostingEnvironments,
    microsoftWebServerFarms,
    nginxNginxplusNginxDeployments,
    oracleDatabaseNetworkAttachments,
    paloAltoNetworksCloudngfwFirewalls,
    qumuloStorageFileSystems,
    pureStorageBlockStoragePools,
  ];
}

/// Typed helper for the `ip_address_pool` block of
/// `azurerm_subnet` (derived from provider schema).
@immutable
final class SubnetIpAddressPool {
  const SubnetIpAddressPool({
    required this.id,
    required this.numberOfIpAddresses,
  });

  final RefTo<AzurermNetworkManagerIpamPool> id;

  final TfArg<String> numberOfIpAddresses;

  @internal
  Map<String, Object?> encode() => {
    'id': id.encodeAs('id').toTfJson(),
    'number_of_ip_addresses': numberOfIpAddresses.toTfJson(),
  };
}

/// Typed helper for the `service_endpoint` block of
/// `azurerm_subnet` (derived from provider schema).
@immutable
final class SubnetServiceEndpoint {
  const SubnetServiceEndpoint({this.networkIdentifier, required this.service});

  final TfArg<String>? networkIdentifier;

  final TfArg<String> service;

  @internal
  Map<String, Object?> encode() => {
    'network_identifier': ?networkIdentifier?.toTfJson(),
    'service': service.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_subnet`.
///
/// Manages a subnet. Subnets represent network segments within the IP space
/// defined by the Virtual Network.
final class AzurermSubnet extends Resource {
  AzurermSubnet(
    super.localName, {
    required SubnetAddressing addressing,
    TfArg<bool>? defaultOutboundAccessEnabled,
    required TfArg<String> name,
    RefTo<AzurermNetworkSecurityGroup>? networkSecurityGroupIdWo,
    TfArg<num>? networkSecurityGroupIdWoVersion,
    SubnetPrivateEndpointNetworkPolicies? privateEndpointNetworkPolicies,
    TfArg<bool>? privateLinkServiceNetworkPoliciesEnabled,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    RefTo<AzurermRouteTable>? routeTableIdWo,
    TfArg<num>? routeTableIdWoVersion,
    TfArg<List<RefTo<AzurermSubnetServiceEndpointStoragePolicy>>>?
    serviceEndpointPolicyIds,
    SubnetSharingScope? sharingScope,
    required RefTo<AzurermVirtualNetwork> virtualNetworkName,
    List<SubnetDelegation>? delegation,
    List<SubnetServiceEndpoint>? serviceEndpoint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...addressing.argMap,
           'default_outbound_access_enabled': ?defaultOutboundAccessEnabled,
           'name': name,
           'network_security_group_id_wo': ?networkSecurityGroupIdWo?.encodeAs(
             'id',
           ),
           'network_security_group_id_wo_version':
               ?networkSecurityGroupIdWoVersion,
           'private_endpoint_network_policies': ?privateEndpointNetworkPolicies,
           'private_link_service_network_policies_enabled':
               ?privateLinkServiceNetworkPoliciesEnabled,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'route_table_id_wo': ?routeTableIdWo?.encodeAs('id'),
           'route_table_id_wo_version': ?routeTableIdWoVersion,
           'service_endpoint_policy_ids': ?serviceEndpointPolicyIds?.encodeAs(
             'id',
           ),
           'sharing_scope': ?sharingScope,
           'virtual_network_name': virtualNetworkName.encodeAs('name'),
           if (delegation != null)
             'delegation': TfArg.literal([
               for (final e in delegation) e.encode(),
             ]),
           if (serviceEndpoint != null)
             'service_endpoint': TfArg.literal([
               for (final e in serviceEndpoint) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_subnet';

  @override
  Set<String> get sensitiveFields => _azurermSubnetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSubnet>`.
  RefTo<AzurermSubnet> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `network_security_group_id` attribute.
  TfRef<String> get networkSecurityGroupId =>
      TfRef.attribute<String>(this, 'network_security_group_id');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');

  /// Reference to `address_prefixes` attribute.
  TfRef<List<String>> get addressPrefixes =>
      TfRef.attribute<List<String>>(this, 'address_prefixes');

  /// Reference to `default_outbound_access_enabled` attribute.
  TfRef<bool> get defaultOutboundAccessEnabled =>
      TfRef.attribute<bool>(this, 'default_outbound_access_enabled');

  /// Reference to `network_security_group_id_wo_version` attribute.
  TfRef<num> get networkSecurityGroupIdWoVersion =>
      TfRef.attribute<num>(this, 'network_security_group_id_wo_version');

  /// Reference to `private_endpoint_network_policies` attribute.
  TfRef<String> get privateEndpointNetworkPolicies =>
      TfRef.attribute<String>(this, 'private_endpoint_network_policies');

  /// Reference to `private_link_service_network_policies_enabled` attribute.
  TfRef<bool> get privateLinkServiceNetworkPoliciesEnabled =>
      TfRef.attribute<bool>(
        this,
        'private_link_service_network_policies_enabled',
      );

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `route_table_id_wo_version` attribute.
  TfRef<num> get routeTableIdWoVersion =>
      TfRef.attribute<num>(this, 'route_table_id_wo_version');

  /// Reference to `service_endpoint_policy_ids` attribute.
  TfRef<List<String>> get serviceEndpointPolicyIds =>
      TfRef.attribute<List<String>>(this, 'service_endpoint_policy_ids');

  /// Reference to `sharing_scope` attribute.
  TfRef<String> get sharingScope =>
      TfRef.attribute<String>(this, 'sharing_scope');

  /// Reference to `virtual_network_name` attribute.
  TfRef<String> get virtualNetworkName =>
      TfRef.attribute<String>(this, 'virtual_network_name');
}
