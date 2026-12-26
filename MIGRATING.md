# Migrating terradart

## Unreleased

### Azure inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_azure`).** An input that names another resource now
takes that resource's `ref` inside a nested block too, as `subnetId` on
`AzurermPrivateEndpoint` already did. So does every other input that takes a
subnet ID, such as `virtualNetworkSubnetId`, inside a block or not. These 190
inputs took a `TfArg<String>` or a `TfArg<List<String>>`. Pass the `ref` of the
resource, or of the data source that reads it:

- `.literal(...)`, `.variable(...)` and `.expression(...)` compile unchanged
  when you write them as dot shorthands outside a `const` expression. Drop an
  explicit `TfArg` from them.
- A `const` helper that holds a `.literal(...)` at one of these fields stops
  compiling, because `RefTo.literal` is not `const`. Drop the `const`.
- Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
- A list input (`virtualNetworkSubnetIds`, `subnetIds`) holds one `RefTo` per
  entry, so each string in it needs its own `.literal(...)`.

The Terraform JSON does not change for a Stack that passed the attribute
listed below.

| Before | After |
|---|---|
| `NetworkInterfaceIpConfiguration(name: ..., privateIpAddressAllocation: .dynamic, subnetId: AzurermSubnet('app', ...).id)` | `NetworkInterfaceIpConfiguration(name: ..., privateIpAddressAllocation: .dynamic, subnetId: AzurermSubnet('app', ...).ref)` |
| `NetworkInterfaceIpConfiguration(name: ..., privateIpAddressAllocation: .dynamic, subnetId: TfArg.variable('subnet_id'))` | `NetworkInterfaceIpConfiguration(name: ..., privateIpAddressAllocation: .dynamic, subnetId: .variable('subnet_id'))` |
| `const BastionHostIpConfiguration(name: .literal('b'), publicIpAddressId: .literal('/subscriptions/s/publicIPAddresses/b'), subnetId: .literal('/subscriptions/s/subnets/app'))` | `BastionHostIpConfiguration(name: .literal('b'), publicIpAddressId: .literal('/subscriptions/s/publicIPAddresses/b'), subnetId: .literal('/subscriptions/s/subnets/app'))` |
| `DataFactoryIntegrationRuntimeAzureSsisNetwork.subnetId(AzurermSubnet('app', ...).id)` | `DataFactoryIntegrationRuntimeAzureSsisNetwork.subnetId(AzurermSubnet('app', ...).ref)` |
| `ServiceFabricClusterDiagnosticsConfig(storageAccountName: AzurermStorageAccount('logs', ...).name, ...)` | `ServiceFabricClusterDiagnosticsConfig(storageAccountName: AzurermStorageAccount('logs', ...).ref, ...)` |
| `AzurermContainerAppEnvironment('app', infrastructureSubnetId: AzurermSubnet('app', ...).id, ...)` | `AzurermContainerAppEnvironment('app', infrastructureSubnetId: AzurermSubnet('app', ...).ref, ...)` |
| `LinuxWebAppIpRestriction(virtualNetworkSubnetId: AzurermSubnet('app', ...).id)` | `LinuxWebAppIpRestriction(virtualNetworkSubnetId: AzurermSubnet('app', ...).ref)` |
| `KeyVaultNetworkAcls(virtualNetworkSubnetIds: .literal(['/subscriptions/s/subnets/app']), ...)` | `KeyVaultNetworkAcls(virtualNetworkSubnetIds: .literal([.literal('/subscriptions/s/subnets/app')]), ...)` |
| `ContainerGroupAddress.subnetIds(.literal(['/subscriptions/s/subnets/app']))` | `ContainerGroupAddress.subnetIds(.literal([.literal('/subscriptions/s/subnets/app')]))` |

The fields, by the resource they name:

- `subnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `ActiveDirectoryDomainServiceInitialReplicaSet`,
  `ApiManagementVirtualNetworkConfiguration`,
  `ApplicationGatewayFrontendIpConfiguration`,
  `ApplicationGatewayIpConfiguration`,
  `ApplicationGatewayPrivateLinkConfigurationIpConfiguration`,
  `BastionHostIpConfiguration`, `BatchPoolNetworkConfiguration`,
  `CognitiveAccountNetworkInjection`, `CognitiveAccountVirtualNetworkRules`,
  `DataFactoryIntegrationRuntimeAzureSsisExpressVnetIntegration`,
  `DataFactoryIntegrationRuntimeAzureSsisNetworkSubnetId`,
  `DedicatedHardwareSecurityModuleManagementNetworkProfile`,
  `DedicatedHardwareSecurityModuleNetworkProfile`,
  `ElasticSanVolumeGroupNetworkRule`, `FirewallIpConfiguration`,
  `FirewallManagementIpConfiguration`, `HdinsightHadoopClusterHeadNode`,
  `HdinsightHadoopClusterIpConfiguration`, `HdinsightHadoopClusterWorkerNode`,
  `HdinsightHadoopClusterZookeeperNode`, `HdinsightHbaseClusterHeadNode`,
  `HdinsightHbaseClusterIpConfiguration`, `HdinsightHbaseClusterWorkerNode`,
  `HdinsightHbaseClusterZookeeperNode`,
  `HdinsightInteractiveQueryClusterHeadNode`,
  `HdinsightInteractiveQueryClusterIpConfiguration`,
  `HdinsightInteractiveQueryClusterWorkerNode`,
  `HdinsightInteractiveQueryClusterZookeeperNode`,
  `HdinsightKafkaClusterHeadNode`, `HdinsightKafkaClusterIpConfiguration`,
  `HdinsightKafkaClusterKafkaManagementNode`,
  `HdinsightKafkaClusterWorkerNode`, `HdinsightKafkaClusterZookeeperNode`,
  `HdinsightSparkClusterHeadNode`, `HdinsightSparkClusterIpConfiguration`,
  `HdinsightSparkClusterWorkerNode`, `HdinsightSparkClusterZookeeperNode`,
  `KubernetesAutomaticClusterApiServerAccess`,
  `KubernetesClusterApiServerAccessProfile`,
  `KubernetesClusterIngressApplicationGateway`, `LbFrontendIpConfiguration`,
  `LinuxVirtualMachineScaleSetIpConfiguration`,
  `MachineLearningWorkspaceServerlessCompute`,
  `ManagedDevopsPoolVirtualMachineScaleSetFabric`,
  `MssqlVirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration`,
  `MssqlVirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration`,
  `NetappVolumeGroupOracleVolume`, `NetappVolumeGroupSapHanaVolume`,
  `NetworkInterfaceIpConfiguration`, `NetworkProfileIpConfiguration`,
  `NginxDeploymentFrontendPrivate`, `NginxDeploymentNetworkInterface`,
  `OrchestratedVirtualMachineScaleSetIpConfiguration`,
  `PrivateDnsResolverInboundEndpointIpConfigurations`,
  `PrivateLinkServiceNatIpConfiguration`, `RedhatOpenshiftClusterMainProfile`,
  `RedhatOpenshiftClusterWorkerProfile`, `ServicebusNamespaceNetworkRules`,
  `VirtualMachineScaleSetIpConfiguration`,
  `VirtualNetworkGatewayIpConfiguration`,
  `WindowsVirtualMachineScaleSetIpConfiguration`,
  `WorkloadsSapSingleNodeVirtualInstanceSingleServerConfiguration`,
  `WorkloadsSapThreeTierVirtualInstanceApplicationServerConfiguration`,
  `WorkloadsSapThreeTierVirtualInstanceCentralServerConfiguration`,
  `WorkloadsSapThreeTierVirtualInstanceDatabaseServerConfiguration`.
- `virtualNetworkSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermContainerRegistryAgentPool`, `AzurermFunctionAppFlexConsumption`,
  `AzurermLinuxFunctionApp`, `AzurermLinuxFunctionAppSlot`,
  `AzurermLinuxWebApp`, `AzurermLinuxWebAppSlot`, `AzurermLogicAppStandard`,
  `AzurermWindowsFunctionApp`, `AzurermWindowsFunctionAppSlot`,
  `AzurermWindowsWebApp`, `AzurermWindowsWebAppSlot`,
  `FunctionAppFlexConsumptionIpRestriction`,
  `FunctionAppFlexConsumptionScmIpRestriction`,
  `LinuxFunctionAppIpRestriction`, `LinuxFunctionAppScmIpRestriction`,
  `LinuxFunctionAppSlotIpRestriction`, `LinuxFunctionAppSlotScmIpRestriction`,
  `LinuxWebAppIpRestriction`, `LinuxWebAppScmIpRestriction`,
  `LinuxWebAppSlotIpRestriction`, `LinuxWebAppSlotScmIpRestriction`,
  `LogicAppStandardIpRestriction`, `LogicAppStandardScmIpRestriction`,
  `WindowsFunctionAppIpRestriction`, `WindowsFunctionAppScmIpRestriction`,
  `WindowsFunctionAppSlotIpRestriction`,
  `WindowsFunctionAppSlotScmIpRestriction`, `WindowsWebAppIpRestriction`,
  `WindowsWebAppScmIpRestriction`, `WindowsWebAppSlotIpRestriction`,
  `WindowsWebAppSlotScmIpRestriction`.
- `trustedSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `PaloAltoNextGenerationFirewallVirtualNetworkLocalRulestackVnetConfiguration`,
  `PaloAltoNextGenerationFirewallVirtualNetworkPanoramaVnetConfiguration`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerVnetConfiguration`.
- `untrustedSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `PaloAltoNextGenerationFirewallVirtualNetworkLocalRulestackVnetConfiguration`,
  `PaloAltoNextGenerationFirewallVirtualNetworkPanoramaVnetConfiguration`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerVnetConfiguration`.
- `virtualNetworkSubnetIds` takes a list of `RefTo<AzurermSubnet>` and emits
  each `id`: `AzurermStorageAccountNetworkRules`, `KeyVaultNetworkAcls`,
  `StorageAccountNetworkRules`.
- `delegatedManagementSubnetId` takes `RefTo<AzurermSubnet>` and emits its
  `id`: `AzurermCosmosdbCassandraCluster`,
  `AzurermCosmosdbCassandraDatacenter`.
- `delegatedSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermMysqlFlexibleServer`, `AzurermPostgresqlFlexibleServer`.
- `podSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermKubernetesClusterNodePool`, `KubernetesClusterDefaultNodePool`.
- `subnetResourceId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermMachineLearningComputeCluster`,
  `AzurermMachineLearningComputeInstance`.
- `vnetSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermKubernetesClusterNodePool`, `KubernetesClusterDefaultNodePool`.
- `appSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `SpringCloudServiceNetwork`.
- `backendSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermApiManagementStandaloneGateway`.
- `computeSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermSynapseWorkspace`.
- `infrastructureSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `AzurermContainerAppEnvironment`.
- `nodeSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `KubernetesAutomaticClusterHostedSystem`.
- `serviceRuntimeSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `SpringCloudServiceNetwork`.
- `subnetIds` takes a list of `RefTo<AzurermSubnet>` and emits each `id`:
  `ContainerGroupAddressSubnetIds`.
- `systemNodeSubnetId` takes `RefTo<AzurermSubnet>` and emits its `id`:
  `KubernetesAutomaticClusterHostedSystem`.
- `virtualNetworkId` takes `RefTo<AzurermVirtualNetwork>` and emits its `id`:
  `DatabricksWorkspaceCustomParameters`, `HdinsightHadoopClusterHeadNode`,
  `HdinsightHadoopClusterWorkerNode`, `HdinsightHadoopClusterZookeeperNode`,
  `HdinsightHbaseClusterHeadNode`, `HdinsightHbaseClusterWorkerNode`,
  `HdinsightHbaseClusterZookeeperNode`,
  `HdinsightInteractiveQueryClusterHeadNode`,
  `HdinsightInteractiveQueryClusterWorkerNode`,
  `HdinsightInteractiveQueryClusterZookeeperNode`,
  `HdinsightKafkaClusterHeadNode`, `HdinsightKafkaClusterKafkaManagementNode`,
  `HdinsightKafkaClusterWorkerNode`, `HdinsightKafkaClusterZookeeperNode`,
  `HdinsightSparkClusterHeadNode`, `HdinsightSparkClusterWorkerNode`,
  `HdinsightSparkClusterZookeeperNode`,
  `PaloAltoNextGenerationFirewallVirtualNetworkLocalRulestackVnetConfiguration`,
  `PaloAltoNextGenerationFirewallVirtualNetworkPanoramaVnetConfiguration`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerVnetConfiguration`.
- `networkSecurityGroupId` takes `RefTo<AzurermNetworkSecurityGroup>` and
  emits its `id`: `LinuxVirtualMachineScaleSetNetworkInterface`,
  `OrchestratedVirtualMachineScaleSetNetworkInterface`,
  `VirtualMachineScaleSetNetworkProfile`,
  `WindowsVirtualMachineScaleSetNetworkInterface`.
- `keyVaultId` takes `RefTo<AzurermKeyVault>` and emits its `id`:
  `AiFoundryEncryption`, `AppServiceConnectionSecretStore`,
  `FunctionAppConnectionSecretStore`,
  `KubernetesAutomaticClusterCertificateAuthority`,
  `KubernetesClusterCertificateAuthority`,
  `KubernetesClusterKeyManagementService`,
  `LinuxVirtualMachineScaleSetSecret`, `LinuxVirtualMachineSecret`,
  `LogicAppIntegrationAccountCertificateKeyVaultKey`,
  `MachineLearningWorkspaceEncryption`,
  `OrchestratedVirtualMachineScaleSetLinuxConfigurationSecret`,
  `OrchestratedVirtualMachineScaleSetWindowsConfigurationSecret`,
  `SpringCloudConnectionSecretStore`, `WindowsVirtualMachineScaleSetSecret`,
  `WindowsVirtualMachineSecret`.
- `storageAccountId` takes `RefTo<AzurermStorageAccount>` and emits its `id`:
  `CognitiveAccountStorage`,
  `EventgridEventSubscriptionStorageBlobDeadLetterDestination`,
  `EventgridEventSubscriptionStorageQueueEndpoint`,
  `EventgridSystemTopicEventSubscriptionStorageBlobDeadLetterDestination`,
  `EventgridSystemTopicEventSubscriptionStorageQueueEndpoint`,
  `EventhubDestination`, `HdinsightHadoopClusterStorageAccount`,
  `HdinsightHadoopClusterStorageAccountGen2`,
  `HdinsightHbaseClusterStorageAccount`,
  `HdinsightHbaseClusterStorageAccountGen2`,
  `HdinsightInteractiveQueryClusterStorageAccount`,
  `HdinsightInteractiveQueryClusterStorageAccountGen2`,
  `HdinsightKafkaClusterStorageAccount`,
  `HdinsightKafkaClusterStorageAccountGen2`,
  `HdinsightSparkClusterStorageAccount`,
  `HdinsightSparkClusterStorageAccountGen2`, `HealthcareDicomServiceStorage`,
  `MapsAccountDataStore`, `MonitorDataCollectionRuleStorageBlob`,
  `MonitorDataCollectionRuleStorageBlobDirect`,
  `MonitorDataCollectionRuleStorageTableDirect`, `MssqlDatabaseImport`,
  `VideoIndexerAccountStorage`, `VirtualMachinePacketCaptureStorageLocation`,
  `VirtualMachineScaleSetPacketCaptureStorageLocation`.
- `storageAccountName` takes `RefTo<AzurermStorageAccount>` and emits its
  `name`: `ContainerGroupVolume`, `ServiceFabricClusterDiagnosticsConfig`.
- `resourceGroupName` takes `RefTo<AzurermResourceGroup>` and emits its
  `name`: `DataShareDatasetBlobStorageAccount`.

### Google subnetwork inputs take `RefTo<GoogleComputeSubnetwork>`

**Breaking (`terradart_google`).** Every input that names a Compute Engine
subnetwork takes the subnetwork's `ref`, like `subnetwork` on
`ComputeInstanceNetworkInterface`. These inputs took a `TfArg<String>` or a
`TfArg<List<String>>`:

- `ManagedKafkaConnectClusterNetworkConfigs.primarySubnet` emits the `id`.
- `ContainerClusterPrivateClusterConfig.privateEndpointSubnetwork` emits the
  `id`.
- `ComposerEnvironmentPrivateEnvironmentConfig.cloudComposerConnectionSubnetwork`
  emits the `id`.
- `NetworkConnectivityServiceConnectionPolicyPscConfig.subnetworks`, a list,
  emits each `id`.
- `DataplexTaskVpcNetwork.subNetwork` emits the `id`.
- `VpcAccessConnectorSubnet.name` emits the `name`, because the connector takes
  no path.

The `id` is `projects/{project}/regions/{region}/subnetworks/{subnet_id}`. The
Terraform JSON does not change for a Stack that passed the attribute listed
above. The rules above for `.literal(...)`, `const` and `.arg(...)` hold here
too, and each string in the `subnetworks` list needs its own `.literal(...)`.

| Before | After |
|---|---|
| `ManagedKafkaConnectClusterNetworkConfigs(primarySubnet: GoogleComputeSubnetwork('kafka', ...).id)` | `ManagedKafkaConnectClusterNetworkConfigs(primarySubnet: GoogleComputeSubnetwork('kafka', ...).ref)` |
| `ContainerClusterPrivateClusterConfig(privateEndpointSubnetwork: GoogleComputeSubnetwork('gke', ...).id)` | `ContainerClusterPrivateClusterConfig(privateEndpointSubnetwork: GoogleComputeSubnetwork('gke', ...).ref)` |
| `ComposerEnvironmentPrivateEnvironmentConfig(cloudComposerConnectionSubnetwork: GoogleComputeSubnetwork('composer', ...).id)` | `ComposerEnvironmentPrivateEnvironmentConfig(cloudComposerConnectionSubnetwork: GoogleComputeSubnetwork('composer', ...).ref)` |
| `NetworkConnectivityServiceConnectionPolicyPscConfig(subnetworks: .literal([GoogleComputeSubnetwork('psc', ...).id.interpolation]))` | `NetworkConnectivityServiceConnectionPolicyPscConfig(subnetworks: .literal([GoogleComputeSubnetwork('psc', ...).ref]))` |
| `NetworkConnectivityServiceConnectionPolicyPscConfig(subnetworks: .literal(['projects/p/regions/us-central1/subnetworks/psc']))` | `NetworkConnectivityServiceConnectionPolicyPscConfig(subnetworks: .literal([.literal('projects/p/regions/us-central1/subnetworks/psc')]))` |
| `DataplexTaskVpcNetwork(subNetwork: GoogleComputeSubnetwork('jobs', ...).id)` | `DataplexTaskVpcNetwork(subNetwork: GoogleComputeSubnetwork('jobs', ...).ref)` |
| `VpcAccessConnectorSubnet(name: GoogleComputeSubnetwork('connector', ...).name)` | `VpcAccessConnectorSubnet(name: GoogleComputeSubnetwork('connector', ...).ref)` |

### Google inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_google`, `terradart_google_beta`).** 975 inputs of
`terradart_google` and 31 of `terradart_google_beta` that took a
`TfArg<String>` or a `TfArg<List<String>>` now take the `ref` of the resource
they name, or of the data source that reads it. To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `GoogleComputeInstance('vm', resourcePolicies: .literal([GoogleComputeResourcePolicy('daily', ...).selfLink.interpolation]), ...)` | `GoogleComputeInstance('vm', resourcePolicies: .literal([GoogleComputeResourcePolicy('daily', ...).ref]), ...)` |
| `GoogleComputeInstance('vm', resourcePolicies: .literal(['projects/p/regions/us-central1/resourcePolicies/daily']), ...)` | `GoogleComputeInstance('vm', resourcePolicies: .literal([.literal('projects/p/regions/us-central1/resourcePolicies/daily')]), ...)` |
| `GoogleFirebaseHostingRelease('live', siteId: GoogleFirebaseHostingSite('app', ...).siteId, ...)` | `GoogleFirebaseHostingRelease('live', siteId: GoogleFirebaseHostingSite('app', ...).ref, ...)` |
| `GoogleFirebaseHostingRelease('live', siteId: TfArg.variable('site_id'), ...)` | `GoogleFirebaseHostingRelease('live', siteId: .variable('site_id'), ...)` |
| `GoogleFirebaseHostingRelease('live', siteId: GoogleFirebaseHostingSite('app', ...).name, ...)` | `GoogleFirebaseHostingRelease('live', siteId: .arg(GoogleFirebaseHostingSite('app', ...).name), ...)` |
| `const CloudRunV2ServiceCloudSqlInstance(instances: .literal(['p:us-central1:orders']))` | `CloudRunV2ServiceCloudSqlInstance(instances: .literal([.literal('p:us-central1:orders')]))` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_google/access_context_manager.dart`

- `GoogleAccessContextManagerAccessLevel`, `name`:
  `AccessContextManagerAccessLevelConditions.requiredAccessLevels`,
  `AccessContextManagerAccessLevelsConditions.requiredAccessLevels`,
  `AccessContextManagerGcpUserAccessBindingActiveSettings.accessLevels`,
  `AccessContextManagerGcpUserAccessBindingDryRunSettings.accessLevels`,
  `AccessContextManagerServicePerimeterDryRunEgressPolicySources.accessLevel`,
  `AccessContextManagerServicePerimeterDryRunIngressPolicySources.accessLevel`,
  `AccessContextManagerServicePerimeterEgressPolicySources.accessLevel`,
  `AccessContextManagerServicePerimeterIngressPolicySources.accessLevel`,
  `AccessContextManagerServicePerimeterSources.accessLevel`,
  `AccessContextManagerServicePerimeterSpec.accessLevels`,
  `AccessContextManagerServicePerimeterStatus.accessLevels`,
  `AccessContextManagerServicePerimetersSources.accessLevel`,
  `AccessContextManagerServicePerimetersSpec.accessLevels`,
  `AccessContextManagerServicePerimetersStatus.accessLevels`,
  `GoogleAccessContextManagerAccessLevelCondition.requiredAccessLevels`,
  `GoogleAccessContextManagerGcpUserAccessBinding.accessLevels`,
  `GoogleAccessContextManagerGcpUserAccessBinding.dryRunAccessLevels`.
- `GoogleAccessContextManagerAccessPolicy`, `name`:
  `DataGoogleAccessContextManagerAccessPolicyIamPolicy.name`.

#### `terradart_google/active_directory.dart`

- `GoogleComputeNetwork`, `id`:
  `GoogleActiveDirectoryDomain.authorizedNetworks`.

#### `terradart_google/agent.dart`

- `GoogleAgentIdentityAuthProvider`, `auth_provider_id`:
  `DataGoogleAgentIdentityAuthProviderIamPolicy.authProviderId`.
- `GoogleAgentIdentityAuthProvider`, `id`:
  `AgentIdentityAuthProviderIdTokenInput.idJagAuthProvider`,
  `AgentRegistryBindingAuthProviderBinding.authProvider`.

#### `terradart_google/agentic_applications.dart`

- `GoogleBigqueryDataset`, `id`:
  `AgenticApplicationsAnalystAgentPersonaBigqueryResource.bigqueryDataset`.
- `GoogleBigqueryTable`, `id`:
  `AgenticApplicationsAnalystAgentPersonaBigqueryResource.bigqueryTable`.

#### `terradart_google/alloydb.dart`

- `GoogleAlloydbBackup`, `name`:
  `AlloydbClusterRestoreBackupSource.backupName`.
- `GoogleAlloydbCluster`, `cluster_id`: `DataGoogleAlloydbInstance.clusterId`.
- `GoogleAlloydbCluster`, `name`:
  `AlloydbClusterRestoreContinuousBackupSource.cluster`,
  `AlloydbClusterSecondaryConfig.primaryClusterName`.
- `GoogleComputeGlobalAddress`, `name`:
  `AlloydbInstanceNetworkConfig.allocatedIpRangeOverride`.
- `GoogleComputeNetworkAttachment`, `id`:
  `AlloydbInstancePscInterfaceConfigs.networkAttachmentResource`.

#### `terradart_google/apigee.dart`

- `GoogleApigeeApi`, `name`: `GoogleApigeeApiDeployment.proxyId`,
  `GoogleApigeeEnvironmentApiRevisionDeployment.api`,
  `GoogleApigeeSecurityAction.apiProxies`.
- `GoogleApigeeApiProduct`, `name`: `GoogleApigeeDeveloperApp.apiProducts`.
- `GoogleApigeeDeveloper`, `email`: `GoogleApigeeDeveloperApp.developerEmail`.
- `GoogleApigeeEnvKeystore`, `name`:
  `GoogleApigeeKeystoresAliasesKeyCertFile.keystore`,
  `GoogleApigeeKeystoresAliasesPkcs12.keystore`,
  `GoogleApigeeKeystoresAliasesSelfSignedCert.keystore`.
- `GoogleApigeeEnvgroup`, `id`: `GoogleApigeeEnvgroupAttachment.envgroupId`.
- `GoogleApigeeEnvironment`, `id`: `GoogleApigeeEnvKeystore.envId`,
  `GoogleApigeeEnvReferences.envId`,
  `GoogleApigeeEnvironmentAddonsConfig.envId`,
  `GoogleApigeeEnvironmentDebugmask.envId`,
  `GoogleApigeeEnvironmentKeyvaluemaps.envId`,
  `GoogleApigeeTargetServer.envId`.
- `GoogleApigeeEnvironment`, `name`:
  `DataGoogleApigeeEnvironmentIamPolicy.envId`,
  `GoogleApigeeApiDeployment.environment`,
  `GoogleApigeeEnvgroupAttachment.environment`,
  `GoogleApigeeEnvironmentApiRevisionDeployment.environment`,
  `GoogleApigeeFlowhook.environment`,
  `GoogleApigeeInstanceAttachment.environment`,
  `GoogleApigeeKeystoresAliasesKeyCertFile.environment`,
  `GoogleApigeeKeystoresAliasesPkcs12.environment`,
  `GoogleApigeeKeystoresAliasesSelfSignedCert.environment`,
  `GoogleApigeeSecurityAction.envId`,
  `GoogleApigeeSharedflowDeployment.environment`.
- `GoogleApigeeEnvironmentKeyvaluemaps`, `id`:
  `GoogleApigeeEnvironmentKeyvaluemapsEntries.envKeyvaluemapId`.
- `GoogleApigeeInstance`, `id`: `GoogleApigeeInstanceAttachment.instanceId`,
  `GoogleApigeeNatAddress.instanceId`.
- `GoogleApigeeOrganization`, `name`: `GoogleApigeeAddonsConfig.org`,
  `GoogleApigeeControlPlaneAccess.name`, `GoogleApigeeSyncAuthorization.name`.
- `GoogleApigeeSharedflow`, `name`: `GoogleApigeeFlowhook.sharedflow`,
  `GoogleApigeeSharedflowDeployment.sharedflowId`.
- `GoogleApigeeSpace`, `space_id`: `GoogleApigeeApiProduct.space`.
- `GoogleBigqueryDataset`, `dataset_id`: `ApigeeDatastoreConfig.datasetName`.
- `GoogleComputeNetwork`, `id`: `ApigeeDnsZonePeeringConfig.targetNetworkId`.
- `GoogleComputeServiceAttachment`, `id`:
  `GoogleApigeeEndpointAttachment.serviceAttachment`.
- `GoogleKmsCryptoKey`, `id`: `GoogleApigeeInstance.diskEncryptionKeyName`,
  `GoogleApigeeOrganization.apiConsumerDataEncryptionKeyName`,
  `GoogleApigeeOrganization.runtimeDatabaseEncryptionKeyName`.

#### `terradart_google/apihub.dart`

- `GoogleApihubCuration`, `id`: `ApihubPluginInstanceCustomCuration.curation`.
- `GoogleApihubPlugin`, `plugin_id`: `GoogleApihubPluginInstance.plugin`.
- `GoogleApihubPluginInstance`, `id`:
  `ApihubAddonGatewayPluginConfigs.pluginInstance`.

#### `terradart_google/app.dart`

- `GoogleComputeNetwork`, `name`: `AppEngineFlexibleAppVersionNetwork.name`.
- `GoogleVpcAccessConnector`, `id`:
  `AppEngineFlexibleAppVersionVpcAccessConnector.name`,
  `AppEngineStandardAppVersionVpcAccessConnector.name`.

#### `terradart_google/apphub.dart`

- `GoogleApphubApplication`, `application_id`:
  `GoogleApphubService.applicationId`, `GoogleApphubWorkload.applicationId`.

#### `terradart_google/artifact_registry.dart`

- `GoogleArtifactRegistryRepository`, `id`:
  `ArtifactRegistryRepositoryUpstreamPolicies.repository`.
- `GoogleArtifactRegistryRepository`, `name`:
  `DataGoogleArtifactRegistryRepositoryIamPolicy.repository`.
- `GoogleSecretManagerSecretVersion`, `name`:
  `ArtifactRegistryRepositoryUsernamePasswordCredentials.passwordSecretVersion`.

#### `terradart_google/backup_dr.dart`

- `GoogleBackupDrAutoProtectionPolicy`, `auto_protection_policy_id`:
  `GoogleBackupDrAutoProtectionPolicyBinding.autoProtectionPolicyId`.
- `GoogleBackupDrBackupPlan`, `name`:
  `BackupDrAutoProtectionPolicyBackupPlanDetails.backupPlan`,
  `GoogleBackupDrBackupPlanAssociation.backupPlan`.
- `GoogleBackupDrBackupVault`, `backup_vault_id`:
  `DataGoogleBackupDrBackup.backupVaultId`,
  `DataGoogleBackupDrDataSource.backupVaultId`,
  `GoogleBackupDrRestoreWorkload.backupVaultId`.
- `GoogleBackupDrBackupVault`, `id`: `GoogleBackupDrBackupPlan.backupVault`.

#### `terradart_google/beyondcorp.dart`

- `GoogleBeyondcorpSecurityGateway`, `security_gateway_id`:
  `DataGoogleBeyondcorpSecurityGatewayApplicationIamPolicy.securityGatewayId`,
  `DataGoogleBeyondcorpSecurityGatewayIamPolicy.securityGatewayId`,
  `GoogleBeyondcorpSecurityGatewayApplication.securityGatewayId`.
- `GoogleBeyondcorpSecurityGatewayApplication`, `application_id`:
  `DataGoogleBeyondcorpSecurityGatewayApplicationIamPolicy.applicationId`.
- `GoogleComputeNetwork`, `id`:
  `BeyondcorpSecurityGatewayApplicationNetwork.name`.

#### `terradart_google/biglake.dart`

- `GoogleBiglakeHiveCatalog`, `name`:
  `DataGoogleBiglakeHiveCatalogIamPolicy.name`,
  `GoogleBiglakeHiveDatabase.catalog`, `GoogleBiglakeHiveTable.catalog`.
- `GoogleBiglakeHiveDatabase`, `name`:
  `DataGoogleBiglakeHiveDatabaseIamPolicy.name`,
  `GoogleBiglakeHiveTable.database`.
- `GoogleBiglakeHiveTable`, `name`: `DataGoogleBiglakeHiveTableIamPolicy.name`.
- `GoogleBiglakeIcebergCatalog`, `name`:
  `DataGoogleBiglakeIcebergCatalogIamPolicy.name`,
  `DataGoogleBiglakeIcebergNamespaceIamPolicy.catalog`,
  `DataGoogleBiglakeIcebergTableIamPolicy.catalog`.
- `GoogleBiglakeIcebergNamespace`, `id`:
  `DataGoogleBiglakeIcebergNamespaceIamPolicy.namespaceId`.
- `GoogleBiglakeIcebergTable`, `name`:
  `DataGoogleBiglakeIcebergTableIamPolicy.name`.
- `GoogleSecretManagerRegionalSecret`, `id`:
  `BiglakeIcebergCatalogFederatedCatalogOptions.secretName`.

#### `terradart_google/bigquery.dart`

- `GoogleBigqueryAnalyticsHubDataExchange`, `data_exchange_id`:
  `DataGoogleBigqueryAnalyticsHubDataExchangeIamPolicy.dataExchangeId`,
  `DataGoogleBigqueryAnalyticsHubListingIamPolicy.dataExchangeId`,
  `GoogleBigqueryAnalyticsHubListing.dataExchangeId`,
  `GoogleBigqueryAnalyticsHubListingSubscription.dataExchangeId`,
  `GoogleBigqueryAnalyticsHubQueryTemplate.dataExchangeId`.
- `GoogleBigqueryAnalyticsHubListing`, `listing_id`:
  `DataGoogleBigqueryAnalyticsHubListingIamPolicy.listingId`,
  `GoogleBigqueryAnalyticsHubListingSubscription.listingId`.
- `GoogleBigqueryConnection`, `connection_id`:
  `DataGoogleBigqueryConnectionIamPolicy.connectionId`.
- `GoogleBigqueryConnection`, `id`:
  `BigqueryDatasetExternalDatasetReference.connection`,
  `BigqueryTableExternalDataConfiguration.connectionId`.
- `GoogleBigqueryConnection`, `name`:
  `BigqueryRoutineRemoteFunctionOptions.connection`,
  `BigqueryRoutineSparkOptions.connection`,
  `BigqueryTableBiglakeConfiguration.connectionId`,
  `BigqueryTableExternalCatalogTableOptions.connectionId`.
- `GoogleBigqueryDatapolicyDataPolicy`, `data_policy_id`:
  `DataGoogleBigqueryDatapolicyDataPolicyIamPolicy.dataPolicyId`.
- `GoogleBigqueryDatapolicyv2DataPolicy`, `data_policy_id`:
  `DataGoogleBigqueryDatapolicyv2DataPolicyIamPolicy.dataPolicyId`.
- `GoogleBigqueryDataset`, `dataset_id`:
  `BigqueryTableReplicationInfo.sourceDatasetId`.
- `GoogleBigqueryDataset`, `id`:
  `BigqueryAnalyticsHubListingBigqueryDataset.dataset`.
- `GoogleBigqueryRoutine`, `id`:
  `BigqueryAnalyticsHubListingSelectedResources.routine`,
  `BigqueryDatapolicyDataPolicyDataMaskingPolicyRoutine.routine`,
  `BigqueryDatapolicyv2DataPolicyDataMaskingPolicy.routine`.
- `GoogleBigqueryRoutine`, `routine_id`:
  `BigqueryDatasetAccessAuthorizedRoutine.routineId`,
  `BigqueryDatasetRoutineRef.routineId`,
  `DataGoogleBigqueryRoutineIamPolicy.routineId`.
- `GoogleBigqueryTable`, `id`:
  `BigqueryAnalyticsHubListingSelectedResources.table`,
  `BigqueryJobSourceTables.tableId`.
- `GoogleBigqueryTable`, `table_id`:
  `BigqueryBiReservationPreferredTables.tableId`,
  `BigqueryDatasetAccessAuthorizedView.tableId`, `BigqueryDatasetView.tableId`,
  `BigqueryJobDestinationTable.tableId`, `BigqueryJobSourceTable.tableId`,
  `BigqueryTableReferencedTable.tableId`,
  `DataGoogleBigqueryTableIamPolicy.tableId`.
- `GoogleBigtableTable`, `id`:
  `BigqueryAnalyticsHubListingSubscriptionBigqueryConfig.table`.
- `GoogleComputeNetworkAttachment`, `id`:
  `BigqueryConnectionConfigurationNetworkPrivateServiceConnect.networkAttachment`.
- `GoogleDataCatalogPolicyTag`, `name`:
  `GoogleBigqueryDatapolicyDataPolicy.policyTag`.
- `GoogleDataprocCluster`, `id`:
  `BigqueryConnectionSparkSparkHistoryServerConfig.dataprocCluster`.
- `GoogleDataprocMetastoreService`, `id`:
  `BigqueryConnectionSparkMetastoreServiceConfig.metastoreService`.
- `GooglePubsubSubscription`, `id`:
  `BigqueryAnalyticsHubListingSubscriptionPubsubSubscription.name`,
  `BigqueryDataTransferConfigEventDrivenSchedule.pubsubSubscription`.
- `GooglePubsubTopic`, `id`:
  `BigqueryAnalyticsHubListingSubscriptionDeadLetterPolicy.deadLetterTopic`,
  `GoogleBigqueryDataTransferConfig.notificationPubsubTopic`.
- `GoogleServiceAccount`, `email`:
  `GoogleBigqueryDataTransferConfig.serviceAccountName`.
- `GoogleTagsTagKey`, `namespaced_name`:
  `BigqueryDatapolicyv2DataPolicyDataGovernanceTag.key`.

#### `terradart_google/bigtable.dart`

- `GoogleBigtableInstance`, `name`:
  `DataGoogleBigtableInstanceIamPolicy.instance`,
  `DataGoogleBigtableTableIamPolicy.instanceName`.
- `GoogleBigtableTable`, `name`: `DataGoogleBigtableTableIamPolicy.table`.

#### `terradart_google/billing.dart`

- `GoogleMonitoringNotificationChannel`, `id`:
  `BillingBudgetAllUpdatesRule.monitoringNotificationChannels`.

#### `terradart_google/binary_authorization.dart`

- `GoogleBinaryAuthorizationAttestor`, `name`:
  `BinaryAuthorizationPolicyClusterAdmissionRules.requireAttestationsBy`,
  `BinaryAuthorizationPolicyDefaultAdmissionRule.requireAttestationsBy`,
  `DataGoogleBinaryAuthorizationAttestorIamPolicy.attestor`.
- `GoogleContainerAnalysisNote`, `name`:
  `BinaryAuthorizationAttestorAttestationAuthorityNote.noteReference`.

#### `terradart_google/certificate_manager.dart`

- `GoogleCertificateManagerCertificate`, `id`:
  `GoogleCertificateManagerCertificateMapEntry.certificates`.
- `GoogleCertificateManagerCertificateIssuanceConfig`, `id`:
  `CertificateManagerCertificateManaged.issuanceConfig`.
- `GoogleCertificateManagerDnsAuthorization`, `id`:
  `CertificateManagerCertificateManaged.dnsAuthorizations`.

#### `terradart_google/ces.dart`

- `GoogleCesAgent`, `agent_id`: `GoogleCesAppRootAgentAssociation.agentId`.
- `GoogleCesAgent`, `id`: `CesAgentTransferRules.childAgent`,
  `CesExampleAgentTransfer.targetAgent`, `CesGuardrailTransferAgent.agent`,
  `GoogleCesAgent.childAgents`.
- `GoogleCesGuardrail`, `id`: `GoogleCesAgent.guardrails`.
- `GoogleCesTool`, `id`: `CesExampleToolCall.tool`,
  `CesExampleToolResponse.tool`, `CesToolDataMapping.sourceToolName`,
  `GoogleCesAgent.tools`.
- `GoogleDialogflowCxAgent`, `id`: `CesAgentRemoteDialogflowAgent.agent`.
- `GoogleDiscoveryEngineDataStore`, `name`: `CesToolBoostSpecs.dataStores`,
  `CesToolDataStore.name`.
- `GoogleDiscoveryEngineSearchEngine`, `name`: `CesToolEngineSource.engine`.
- `GoogleIntegrationConnectorsConnection`, `id`:
  `CesToolsetConnectorToolset.connection`.
- `GoogleVertexAiRagCorpus`, `id`: `CesToolFileSearchTool.fileCorpus`.

#### `terradart_google/chronicle.dart`

- `GoogleChronicleDataAccessLabel`, `data_access_label_id`:
  `ChronicleDataAccessScopeAllowedDataAccessLabels.dataAccessLabel`,
  `ChronicleDataAccessScopeDeniedDataAccessLabels.dataAccessLabel`.
- `GoogleChronicleDataAccessScope`, `id`: `GoogleChronicleRule.scope`.
- `GoogleChronicleDataAccessScope`, `name`:
  `ChronicleDataTableScopeInfo.dataAccessScopes`,
  `ChronicleReferenceListScope.scopeNames`.
- `GoogleChronicleDataTable`, `data_table_id`:
  `GoogleChronicleDataTableRow.dataTableId`.
- `GoogleChronicleFindingsRefinement`, `name`:
  `GoogleChronicleFindingsRefinementDeployment.findingsRefinement`.
- `GoogleChronicleRule`, `id`:
  `ChronicleFindingsRefinementDeploymentDetectionExclusionApplication.rules`.
- `GoogleChronicleRule`, `rule_id`: `GoogleChronicleRetrohunt.rule`,
  `GoogleChronicleRuleDeployment.rule`.

#### `terradart_google/cloud_build.dart`

- `GoogleCloudbuildBitbucketServerConfig`, `id`:
  `CloudbuildTriggerGitFileSource.bitbucketServerConfig`,
  `CloudbuildTriggerSourceToBuild.bitbucketServerConfig`.
- `GoogleCloudbuildv2Connection`, `name`:
  `DataGoogleCloudbuildv2ConnectionIamPolicy.name`.
- `GoogleCloudbuildv2Repository`, `id`:
  `CloudbuildTriggerGitFileSource.repository`,
  `CloudbuildTriggerRepositoryEventConfig.repository`,
  `CloudbuildTriggerSourceToBuild.repository`.
- `GoogleComputeNetwork`, `id`:
  `CloudbuildWorkerPoolNetworkConfig.peeredNetwork`,
  `GoogleCloudbuildBitbucketServerConfig.peeredNetwork`.
- `GoogleSecretManagerSecretVersion`, `id`:
  `CloudbuildTriggerWebhookConfig.secret`,
  `Cloudbuildv2ConnectionBitbucketCloudConfig.webhookSecretSecretVersion`,
  `Cloudbuildv2ConnectionBitbucketDataCenterConfig.webhookSecretSecretVersion`,
  `Cloudbuildv2ConnectionGithubAuthorizerCredential.oauthTokenSecretVersion`,
  `Cloudbuildv2ConnectionGithubEnterpriseConfig.privateKeySecretVersion`,
  `Cloudbuildv2ConnectionGithubEnterpriseConfig.webhookSecretSecretVersion`,
  `Cloudbuildv2ConnectionGitlabConfig.webhookSecretSecretVersion`,
  `Cloudbuildv2ConnectionUserCredential.userTokenSecretVersion`.

#### `terradart_google/cloud_functions.dart`

- `GoogleArtifactRegistryRepository`, `id`:
  `Cloudfunctions2FunctionBuildConfig.dockerRepository`.
- `GoogleCloudbuildWorkerPool`, `id`:
  `Cloudfunctions2FunctionBuildConfig.workerPool`.
- `GoogleCloudfunctions2Function`, `name`:
  `DataGoogleCloudfunctions2FunctionIamPolicy.cloudFunction`.
- `GoogleSecretManagerSecret`, `secret_id`:
  `Cloudfunctions2FunctionSecretEnvironmentVariables.secret`,
  `Cloudfunctions2FunctionSecretVolumes.secret`.

#### `terradart_google/cloud_run.dart`

- `GoogleCloudRunService`, `name`:
  `DataGoogleCloudRunServiceIamPolicy.service`.
- `GoogleCloudRunV2Instance`, `name`:
  `DataGoogleCloudRunV2InstanceIamPolicy.name`.
- `GoogleCloudRunV2Job`, `name`: `DataGoogleCloudRunV2JobIamPolicy.name`.
- `GoogleCloudRunV2Service`, `name`:
  `DataGoogleCloudRunV2ServiceIamPolicy.name`.
- `GoogleCloudRunV2WorkerPool`, `id`:
  `CloudRunV2ServiceBuildConfig.workerPool`.
- `GoogleCloudRunV2WorkerPool`, `name`:
  `DataGoogleCloudRunV2WorkerPoolIamPolicy.name`.
- `GoogleSecretManagerSecret`, `secret_id`: `CloudRunServiceSecret.secretName`,
  `CloudRunServiceSecretKeyRef.name`, `CloudRunV2InstanceSecret.secret`.
- `GoogleServiceAccount`, `email`: `CloudRunServiceSpec.serviceAccountName`.
- `GoogleSqlDatabaseInstance`, `connection_name`:
  `CloudRunV2JobCloudSqlInstance.instances`,
  `CloudRunV2ServiceCloudSqlInstance.instances`,
  `CloudRunV2WorkerPoolCloudSqlInstance.instances`.
- `GoogleVpcAccessConnector`, `id`: `CloudRunV2JobVpcAccess.connector`,
  `CloudRunV2WorkerPoolVpcAccess.connector`.
- `GoogleVpcAccessConnector`, `self_link`:
  `CloudRunV2ServiceConnectionConnector.connector`.

#### `terradart_google/cloud_security_compliance.dart`

- `GoogleCloudSecurityComplianceCloudControl`, `name`:
  `CloudSecurityComplianceFrameworkCloudControlDetails.name`,
  `CloudSecurityComplianceFrameworkDeploymentCloudControlDetails.name`.
- `GoogleCloudSecurityComplianceFramework`, `name`:
  `CloudSecurityComplianceFrameworkDeploymentFramework.framework`.

#### `terradart_google/cloud_sql.dart`

- `GoogleComputeNetworkAttachment`, `id`:
  `SqlDatabaseInstancePscConfig.networkAttachmentUri`.
- `GooglePrivatecaCaPool`, `id`:
  `SqlDatabaseInstanceIpConfiguration.serverCaPool`.
- `GoogleSecretManagerSecret`, `id`:
  `SqlDatabaseInstanceActiveDirectoryConfig.adminCredentialSecretName`.
- `GoogleSqlDatabase`, `name`: `GoogleSqlProvisionScript.database`.
- `GoogleSqlDatabaseInstance`, `name`:
  `GoogleSqlDatabaseInstance.masterInstanceName`,
  `GoogleSqlDatabaseInstance.replicaNames`,
  `SqlDatabaseInstanceClone.sourceInstanceName`.
- `GoogleSqlUser`, `name`: `GoogleSqlProvisionScript.user`.

#### `terradart_google/cloud_support.dart`

- `GooglePubsubTopic`, `id`:
  `GoogleCloudSupportSupportEventSubscription.pubSubTopic`.

#### `terradart_google/cloud_tasks.dart`

- `GoogleCloudTasksQueue`, `name`: `DataGoogleCloudTasksQueueIamPolicy.name`.

#### `terradart_google/clouddeploy.dart`

- `GoogleCloudbuildWorkerPool`, `id`:
  `ClouddeployTargetExecutionConfigs.workerPool`,
  `ClouddeployTargetPrivatePool.workerPool`.
- `GoogleCloudbuildv2Repository`, `id`:
  `ClouddeployCustomTargetTypeGoogleCloudBuildRepo.repository`.
- `GoogleClouddeployCustomTargetType`, `id`:
  `ClouddeployTargetCustomTarget.customTargetType`.
- `GoogleClouddeployCustomTargetType`, `name`:
  `DataGoogleClouddeployCustomTargetTypeIamPolicy.name`.
- `GoogleClouddeployDeliveryPipeline`, `name`:
  `DataGoogleClouddeployDeliveryPipelineIamPolicy.name`.
- `GoogleClouddeployTarget`, `id`:
  `ClouddeployDeliveryPipelineStages.targetId`.
- `GoogleClouddeployTarget`, `name`:
  `DataGoogleClouddeployTargetIamPolicy.name`.
- `GoogleContainerCluster`, `id`: `ClouddeployTargetGke.cluster`,
  `ClouddeployTargetGkeClusters.cluster`.
- `GoogleGkeHubMembership`, `id`: `ClouddeployTargetAnthosCluster.membership`,
  `ClouddeployTargetAnthosClusters.membership`.

#### `terradart_google/cloudfunctions.dart`

- `GoogleArtifactRegistryRepository`, `id`:
  `GoogleCloudfunctionsFunction.dockerRepository`.
- `GoogleCloudbuildWorkerPool`, `id`:
  `GoogleCloudfunctionsFunction.buildWorkerPool`.
- `GoogleCloudfunctionsFunction`, `name`:
  `DataGoogleCloudfunctionsFunctionIamPolicy.cloudFunction`.
- `GoogleSecretManagerSecret`, `secret_id`:
  `CloudfunctionsFunctionSecretEnvironmentVariables.secret`,
  `CloudfunctionsFunctionSecretVolumes.secret`.
- `GoogleStorageBucket`, `name`:
  `GoogleCloudfunctionsFunction.sourceArchiveBucket`.
- `GoogleStorageBucketObject`, `name`:
  `GoogleCloudfunctionsFunction.sourceArchiveObject`.
- `GoogleVpcAccessConnector`, `id`:
  `GoogleCloudfunctionsFunction.vpcConnector`.

#### `terradart_google/colab.dart`

- `GoogleColabRuntimeTemplate`, `id`:
  `ColabNotebookExecutionComputeNotebookRuntimeTemplateResourceName.notebookRuntimeTemplateResourceName`,
  `ColabRuntimeNotebookRuntimeTemplateRef.notebookRuntimeTemplate`,
  `ColabScheduleComputeNotebookRuntimeTemplateResourceName.notebookRuntimeTemplateResourceName`.
- `GoogleColabRuntimeTemplate`, `name`:
  `DataGoogleColabRuntimeTemplateIamPolicy.runtimeTemplate`.
- `GoogleComputeNetwork`, `id`: `ColabScheduleDnsPeeringConfigs.targetNetwork`.
- `GoogleDataformRepository`, `id`:
  `ColabNotebookExecutionDataformRepositorySource.dataformRepositoryResourceName`,
  `ColabScheduleDataformRepositorySource.dataformRepositoryResourceName`.

#### `terradart_google/composer.dart`

- `GoogleComposerEnvironment`, `name`:
  `DataGoogleComposerUserWorkloadsConfigMap.environment`,
  `DataGoogleComposerUserWorkloadsSecret.environment`,
  `GoogleComposerUserWorkloadsConfigMap.environment`,
  `GoogleComposerUserWorkloadsSecret.environment`.
- `GoogleComputeNetworkAttachment`, `id`:
  `ComposerEnvironmentNodeConfig.composerNetworkAttachment`.

#### `terradart_google/compute.dart`

- `GoogleCertificateManagerCertificate`, `id`:
  `ComputeRegionTargetHttpsProxyCertificateManagerCertificates.certificateManagerCertificates`,
  `ComputeTargetHttpsProxyCertificateManagerCertificates.certificateManagerCertificates`.
- `GoogleCertificateManagerCertificateMap`, `id`:
  `GoogleComputeTargetHttpsProxy.certificateMap`,
  `GoogleComputeTargetSslProxy.certificateMap`.
- `GoogleComputeDisk`, `id`: `ComputeDiskAsyncPrimaryDisk.disk`.
- `GoogleComputeDisk`, `name`: `DataGoogleComputeDiskIamPolicy.name`.
- `GoogleComputeFirewallPolicy`, `name`:
  `DataGoogleComputeFirewallPolicyIamPolicy.name`.
- `GoogleComputeForwardingRule`, `id`:
  `GoogleComputeNetworkFirewallPolicyRule.targetForwardingRules`,
  `GoogleComputeRegionNetworkFirewallPolicyRule.targetForwardingRules`.
- `GoogleComputeForwardingRule`, `self_link`:
  `ComputeRegionNetworkFirewallPolicyWithRulesRule.targetForwardingRules`.
- `GoogleComputeHttpHealthCheck`, `self_link`:
  `GoogleComputeTargetPool.healthChecks`.
- `GoogleComputeImage`, `name`: `DataGoogleComputeImageIamPolicy.image`.
- `GoogleComputeImage`, `self_link`: `ComputeImageSourceImage.sourceImage`,
  `ComputeInstanceFromTemplateInitializeParams.image`,
  `ComputeInstanceInitializeParams.image`,
  `ComputeInstanceTemplateDisk.sourceImage`,
  `ComputeRegionInstanceTemplateDisk.sourceImage`, `GoogleComputeDisk.image`,
  `GoogleComputeRegionDisk.image`.
- `GoogleComputeInstance`, `id`: `GoogleComputeInstanceGroup.instances`.
- `GoogleComputeInstance`, `name`:
  `ComputeRegionBackendServiceNetworkEndpoint.instance`,
  `DataGoogleComputeInstanceGuestAttributes.name`,
  `DataGoogleComputeInstanceIamPolicy.instanceName`,
  `DataGoogleComputeInstanceSerialPort.instance`.
- `GoogleComputeInstance`, `self_link`: `GoogleComputeAttachedDisk.instance`,
  `GoogleComputeRouterPeer.routerApplianceInstance`,
  `GoogleComputeTargetPool.instances`.
- `GoogleComputeInstanceTemplate`, `name`:
  `DataGoogleComputeInstanceTemplateIamPolicy.name`.
- `GoogleComputeInstantSnapshot`, `id`:
  `GoogleComputeDisk.sourceInstantSnapshot`.
- `GoogleComputeInstantSnapshot`, `name`:
  `DataGoogleComputeInstantSnapshotIamPolicy.name`.
- `GoogleComputeInterconnect`, `id`:
  `GoogleComputeInterconnectAttachment.interconnect`.
- `GoogleComputeNetwork`, `id`: `ComputeFirewallPolicyRuleMatch.srcNetworks`,
  `ComputeNetworkFirewallPolicyRuleMatch.srcNetworks`,
  `ComputeRegionNetworkFirewallPolicyRuleMatch.srcNetworks`.
- `GoogleComputeNetwork`, `self_link`:
  `ComputeFirewallPolicyWithRulesRule.targetResources`,
  `GoogleComputeFirewallPolicyRule.targetResources`.
- `GoogleComputeNetworkAttachment`, `id`:
  `ComputeInstanceTemplateNetworkInterface.networkAttachment`,
  `ComputeRegionInstanceTemplateNetworkInterface.networkAttachment`.
- `GoogleComputeNetworkAttachment`, `self_link`:
  `ComputeInstanceFromTemplateNetworkInterface.networkAttachment`.
- `GoogleComputeNetworkEndpointGroup`, `self_link`:
  `ComputeRegionBackendServiceLeader.backendGroup`.
- `GoogleComputeNetworkFirewallPolicy`, `name`:
  `DataGoogleComputeNetworkFirewallPolicyIamPolicy.name`.
- `GoogleComputeNetworkPeering`, `name`:
  `GoogleComputeNetworkPeeringRoutesConfig.peering`.
- `GoogleComputePublicDelegatedPrefix`, `id`:
  `GoogleComputeForwardingRule.ipCollection`,
  `GoogleComputeSubnetwork.ipCollection`.
- `GoogleComputePublicDelegatedPrefix`, `self_link`:
  `GoogleComputeAddress.ipCollection`.
- `GoogleComputeRegionDisk`, `id`: `ComputeRegionDiskAsyncPrimaryDisk.disk`.
- `GoogleComputeRegionDisk`, `name`:
  `DataGoogleComputeRegionDiskIamPolicy.name`.
- `GoogleComputeRegionHealthAggregationPolicy`, `id`:
  `GoogleComputeRegionHealthSource.healthAggregationPolicy`.
- `GoogleComputeRegionHealthSource`, `id`:
  `GoogleComputeRegionCompositeHealthCheck.healthSources`.
- `GoogleComputeRegionInstanceGroupManager`, `self_link`:
  `GoogleComputeRegionAutoscaler.target`.
- `GoogleComputeRegionInstantSnapshot`, `name`:
  `DataGoogleComputeRegionInstantSnapshotIamPolicy.name`.
- `GoogleComputeRegionNetworkFirewallPolicy`, `name`:
  `DataGoogleComputeRegionNetworkFirewallPolicyIamPolicy.name`.
- `GoogleComputeRegionSecurityPolicy`, `id`:
  `GoogleComputeRegionBackendService.securityPolicy`.
- `GoogleComputeRegionSecurityPolicy`, `self_link`:
  `GoogleComputeNetworkEdgeSecurityService.securityPolicy`.
- `GoogleComputeReservation`, `name`:
  `DataGoogleComputeReservationBlock.reservation`,
  `DataGoogleComputeReservationSubBlock.reservation`.
- `GoogleComputeResourcePolicy`, `id`:
  `ComputeInstanceInitializeParams.resourcePolicies`,
  `ComputeInstanceTemplateDisk.resourcePolicies`.
- `GoogleComputeResourcePolicy`, `name`:
  `ComputeRegionInstanceTemplateDisk.resourcePolicies`.
- `GoogleComputeResourcePolicy`, `self_link`:
  `ComputeInstanceGroupManagerResourcePolicies.workloadPolicy`,
  `GoogleComputeInstance.resourcePolicies`,
  `GoogleComputeInstanceTemplate.resourcePolicies`,
  `GoogleComputeRegionInstanceTemplate.resourcePolicies`.
- `GoogleComputeRouter`, `name`: `DataGoogleComputeRouterNat.router`,
  `DataGoogleComputeRouterStatus.name`.
- `GoogleComputeRouterInterface`, `name`:
  `GoogleComputeRouterInterface.redundantInterface`,
  `GoogleComputeRouterPeer.interface`.
- `GoogleComputeRouterRoutePolicy`, `name`:
  `GoogleComputeRouterPeer.exportPolicies`,
  `GoogleComputeRouterPeer.importPolicies`.
- `GoogleComputeSecurityPolicy`, `id`:
  `GoogleComputeBackendBucket.edgeSecurityPolicy`.
- `GoogleComputeServiceAttachment`, `self_link`:
  `GoogleComputeRegionNetworkEndpointGroup.pscTargetService`.
- `GoogleComputeSnapshot`, `name`: `ComputeInstanceInitializeParams.snapshot`,
  `DataGoogleComputeSnapshotIamPolicy.name`.
- `GoogleComputeSnapshot`, `self_link`:
  `ComputeInstanceTemplateDisk.sourceSnapshot`,
  `ComputeRegionInstanceTemplateDisk.sourceSnapshot`.
- `GoogleComputeStoragePool`, `id`:
  `ComputeInstanceInitializeParams.storagePool`,
  `ComputeInstanceTemplateDisk.storagePool`,
  `ComputeRegionInstanceTemplateDisk.storagePool`,
  `GoogleComputeDisk.storagePool`.
- `GoogleComputeStoragePool`, `name`:
  `DataGoogleComputeStoragePoolIamPolicy.name`.
- `GoogleComputeUrlMap`, `id`: `GoogleComputeTargetGrpcProxy.urlMap`.
- `GoogleComputeVpnTunnel`, `name`: `GoogleComputeRouterInterface.vpnTunnel`.
- `GoogleNetworkConnectivityInternalRange`, `id`:
  `ComputeSubnetworkSecondaryIpRange.reservedInternalRange`,
  `GoogleComputeSubnetwork.reservedInternalRange`.
- `GoogleNetworkConnectivitySpoke`, `id`:
  `ComputeRouterNetworkNccGateway.nccGateway`.
- `GoogleNetworkSecurityAddressGroup`, `id`:
  `ComputeFirewallPolicyRuleMatch.destAddressGroups`,
  `ComputeFirewallPolicyRuleMatch.srcAddressGroups`,
  `ComputeFirewallPolicyWithRulesMatch.destAddressGroups`,
  `ComputeFirewallPolicyWithRulesMatch.srcAddressGroups`,
  `ComputeNetworkFirewallPolicyRuleMatch.destAddressGroups`,
  `ComputeNetworkFirewallPolicyRuleMatch.srcAddressGroups`,
  `ComputeNetworkFirewallPolicyWithRulesMatch.destAddressGroups`,
  `ComputeNetworkFirewallPolicyWithRulesMatch.srcAddressGroups`,
  `ComputeRegionNetworkFirewallPolicyRuleMatch.destAddressGroups`,
  `ComputeRegionNetworkFirewallPolicyRuleMatch.srcAddressGroups`,
  `ComputeRegionNetworkFirewallPolicyWithRulesMatch.destAddressGroups`,
  `ComputeRegionNetworkFirewallPolicyWithRulesMatch.srcAddressGroups`.
- `GoogleNetworkSecurityServerTlsPolicy`, `id`:
  `GoogleComputeTargetHttpsProxy.serverTlsPolicy`.
- `GoogleRecaptchaEnterpriseKey`, `name`:
  `ComputeSecurityPolicyRecaptchaOptionsConfig.redirectSiteKey`.
- `GoogleServiceAccount`, `email`:
  `ComputeDiskEncryptionKey.kmsKeyServiceAccount`,
  `ComputeImageEncryptionKey.kmsKeyServiceAccount`,
  `ComputeInstanceTemplateDiskEncryptionKey.kmsKeyServiceAccount`,
  `ComputeInstanceTemplateSourceImageEncryptionKey.kmsKeyServiceAccount`,
  `ComputeInstanceTemplateSourceSnapshotEncryptionKey.kmsKeyServiceAccount`,
  `ComputeRegionInstanceTemplateSourceImageEncryptionKey.kmsKeyServiceAccount`,
  `ComputeRegionInstanceTemplateSourceSnapshotEncryptionKey.kmsKeyServiceAccount`,
  `ComputeSnapshotEncryptionKey.kmsKeyServiceAccount`,
  `GoogleComputeFirewall.sourceServiceAccounts`,
  `GoogleComputeFirewall.targetServiceAccounts`,
  `GoogleComputeFirewallPolicyRule.targetServiceAccounts`,
  `GoogleComputeNetworkFirewallPolicyRule.targetServiceAccounts`,
  `GoogleComputeRegionNetworkFirewallPolicyRule.targetServiceAccounts`.
- `GoogleServiceDirectoryNamespace`, `namespace_id`:
  `ComputeForwardingRuleServiceDirectoryRegistration.namespace`.
- `GoogleServiceDirectoryService`, `service_id`:
  `ComputeForwardingRuleServiceDirectoryRegistration.service`.
- `GoogleTagsTagValue`, `id`: `ComputeFirewallPolicyRuleSrcSecureTags.name`,
  `ComputeFirewallPolicyRuleTargetSecureTags.name`,
  `ComputeFirewallPolicyWithRulesSrcSecureTag.name`,
  `ComputeFirewallPolicyWithRulesTargetSecureTag.name`,
  `ComputeNetworkFirewallPolicyRuleSrcSecureTags.name`,
  `ComputeNetworkFirewallPolicyRuleTargetSecureTags.name`,
  `ComputeNetworkFirewallPolicyWithRulesSrcSecureTag.name`,
  `ComputeNetworkFirewallPolicyWithRulesTargetSecureTag.name`,
  `ComputeRegionNetworkFirewallPolicyRuleSrcSecureTags.name`,
  `ComputeRegionNetworkFirewallPolicyRuleTargetSecureTags.name`,
  `ComputeRegionNetworkFirewallPolicyWithRulesSrcSecureTag.name`,
  `ComputeRegionNetworkFirewallPolicyWithRulesTargetSecureTag.name`.

#### `terradart_google/config.dart`

- `GoogleCloudbuildWorkerPool`, `id`: `GoogleConfigDeployment.workerPool`.

#### `terradart_google/contact.dart`

- `GoogleContactCenterInsightsQaScorecard`, `qa_scorecard_id`:
  `GoogleContactCenterInsightsQaQuestion.qaScorecard`,
  `GoogleContactCenterInsightsQaScorecardRevision.qaScorecard`.
- `GoogleContactCenterInsightsQaScorecardRevision`, `qa_scorecard_revision_id`:
  `GoogleContactCenterInsightsQaQuestion.revision`.
- `GoogleDialogflowConversationProfile`, `id`:
  `ContactCenterInsightsAnalysisRuleSummarizationConfig.conversationProfile`.

#### `terradart_google/container.dart`

- `GoogleComputeNodeGroup`, `name`: `ContainerClusterNodeConfig.nodeGroup`.
- `GoogleComputeResourcePolicy`, `name`:
  `ContainerClusterPlacementPolicy.policyName`,
  `ContainerNodePoolPlacementPolicy.policyName`.
- `GoogleGkeHubFeature`, `name`: `DataGoogleGkeHubFeatureIamPolicy.name`,
  `GoogleGkeHubFeatureMembership.feature`.
- `GoogleGkeHubMembership`, `id`:
  `GkeHubFeatureMulticlusteringress.configMembership`.
- `GoogleGkeHubMembership`, `membership_id`:
  `DataGoogleGkeHubMembershipBinding.membershipId`,
  `DataGoogleGkeHubMembershipIamPolicy.membershipId`,
  `GoogleGkeHubFeatureMembership.membership`,
  `GoogleGkeHubMembershipBinding.membershipId`.
- `GoogleGkeHubScope`, `scope_id`: `DataGoogleGkeHubScopeIamPolicy.scopeId`.
- `GoogleIamWorkloadIdentityPool`, `name`:
  `GkeHubFeatureWorkloadidentity.scopeTenancyPool`.
- `GoogleKmsCryptoKey`, `id`: `ContainerNodePoolNodeConfig.bootDiskKmsKey`.
- `GooglePrivatecaCaPool`, `id`:
  `ContainerClusterUserManagedKeysConfig.aggregationCa`,
  `ContainerClusterUserManagedKeysConfig.clusterCa`,
  `ContainerClusterUserManagedKeysConfig.etcdApiCa`,
  `ContainerClusterUserManagedKeysConfig.etcdPeerCa`.
- `GoogleSecretManagerSecretVersion`, `name`:
  `ContainerClusterCa.gcpSecretManagerSecretUri`,
  `ContainerClusterCert.gcpSecretManagerSecretUri`,
  `ContainerClusterGcpSecretManagerCertificateConfig.secretUri`,
  `ContainerClusterInitScript.gcpSecretManagerSecretUri`,
  `ContainerClusterKey.gcpSecretManagerSecretUri`,
  `ContainerNodePoolCa.gcpSecretManagerSecretUri`,
  `ContainerNodePoolCert.gcpSecretManagerSecretUri`,
  `ContainerNodePoolGcpSecretManagerCertificateConfig.secretUri`,
  `ContainerNodePoolInitScript.gcpSecretManagerSecretUri`,
  `ContainerNodePoolKey.gcpSecretManagerSecretUri`.
- `GoogleServiceAccount`, `email`:
  `GkeHubFeatureMembershipOci.gcpServiceAccountEmail`.

#### `terradart_google/container_analysis.dart`

- `GoogleContainerAnalysisNote`, `id`:
  `GoogleContainerAnalysisOccurrence.noteName`.
- `GoogleContainerAnalysisNote`, `name`:
  `DataGoogleContainerAnalysisNoteIamPolicy.note`.

#### `terradart_google/container_aws.dart`

- `GoogleContainerAwsCluster`, `name`: `GoogleContainerAwsNodePool.cluster`.

#### `terradart_google/container_azure.dart`

- `GoogleContainerAzureClient`, `id`: `GoogleContainerAzureCluster.client`.
- `GoogleContainerAzureCluster`, `name`:
  `GoogleContainerAzureNodePool.cluster`.

#### `terradart_google/data_catalog.dart`

- `GoogleDataCatalogEntryGroup`, `name`:
  `DataGoogleDataCatalogEntryGroupIamPolicy.entryGroup`.
- `GoogleDataCatalogPolicyTag`, `id`:
  `GoogleDataCatalogPolicyTag.parentPolicyTag`.
- `GoogleDataCatalogPolicyTag`, `name`:
  `DataGoogleDataCatalogPolicyTagIamPolicy.policyTag`.
- `GoogleDataCatalogTagTemplate`, `name`:
  `DataGoogleDataCatalogTagTemplateIamPolicy.tagTemplate`.
- `GoogleDataCatalogTaxonomy`, `name`:
  `DataGoogleDataCatalogTaxonomyIamPolicy.taxonomy`.

#### `terradart_google/data_fusion.dart`

- `GoogleComputeNetworkAttachment`, `id`:
  `DataFusionInstancePrivateServiceConnectConfig.networkAttachment`.
- `GoogleDataFusionInstance`, `name`:
  `DataGoogleDataFusionInstanceIamPolicy.name`.
- `GoogleKmsCryptoKey`, `id`: `DataFusionInstanceCryptoKeyConfig.keyReference`.

#### `terradart_google/database_migration.dart`

- `GoogleComputeNetwork`, `id`:
  `DatabaseMigrationServiceMigrationJobVpcPeeringConnectivity.vpc`.
- `GoogleComputeNetworkAttachment`, `id`:
  `DatabaseMigrationServicePrivateConnectionPscInterfaceConfig.networkAttachment`.
- `GoogleDatabaseMigrationServiceConnectionProfile`, `name`:
  `GoogleDatabaseMigrationServiceMigrationJob.destination`,
  `GoogleDatabaseMigrationServiceMigrationJob.source`.
- `GoogleDatabaseMigrationServicePrivateConnection`, `id`:
  `DatabaseMigrationServiceConnectionProfilePrivateConnectivity.privateConnection`.
- `GoogleSqlDatabaseInstance`, `name`:
  `DatabaseMigrationServiceConnectionProfilePostgresql.cloudSqlId`.

#### `terradart_google/dataform.dart`

- `GoogleDataformRepository`, `name`:
  `DataGoogleDataformRepositoryIamPolicy.repository`,
  `GoogleDataformRepositoryReleaseConfig.repository`,
  `GoogleDataformRepositoryWorkflowConfig.repository`.
- `GoogleDataformRepositoryReleaseConfig`, `id`:
  `GoogleDataformRepositoryWorkflowConfig.releaseConfig`.
- `GoogleDeveloperConnectGitRepositoryLink`, `id`:
  `DataformRepositoryAuthenticationGitRepositoryLink.gitRepositoryLink`.
- `GoogleKmsCryptoKey`, `id`: `GoogleDataformConfig.defaultKmsKeyName`.
- `GoogleSecretManagerSecretVersion`, `id`:
  `DataformRepositoryAuthenticationTokenSecretVersion.authenticationTokenSecretVersion`,
  `DataformRepositorySshAuthenticationConfig.userPrivateKeySecretVersion`,
  `GoogleDataformRepository.npmrcEnvironmentVariablesSecretVersion`.

#### `terradart_google/dataplex.dart`

- `GoogleBigqueryConnection`, `id`:
  `DataplexDatascanBigqueryPublishingConfig.connection`.
- `GoogleDataplexAspectType`, `aspect_type_id`:
  `DataGoogleDataplexAspectTypeIamPolicy.aspectTypeId`.
- `GoogleDataplexAspectType`, `id`: `DataplexMetadataFeedFilters.aspectTypes`.
- `GoogleDataplexAspectType`, `name`: `DataplexEntryTypeRequiredAspects.type`.
- `GoogleDataplexAsset`, `name`: `DataGoogleDataplexAssetIamPolicy.asset`.
- `GoogleDataplexDataProduct`, `data_product_id`:
  `DataGoogleDataplexDataProductIamPolicy.dataProductId`.
- `GoogleDataplexDatascan`, `data_scan_id`:
  `DataGoogleDataplexDataQualityRules.dataScanId`,
  `DataGoogleDataplexDatascanIamPolicy.dataScanId`.
- `GoogleDataplexEntry`, `id`: `GoogleDataplexEntry.parentEntry`.
- `GoogleDataplexEntry`, `name`: `DataplexDatascanTemplateReference.name`,
  `DataplexEntryLinkEntryReferences.name`.
- `GoogleDataplexEntryGroup`, `entry_group_id`:
  `DataGoogleDataplexEntryGroupIamPolicy.entryGroupId`,
  `GoogleDataplexEntry.entryGroupId`, `GoogleDataplexEntryLink.entryGroupId`.
- `GoogleDataplexEntryGroup`, `id`: `DataplexMetadataFeedScope.entryGroups`.
- `GoogleDataplexEntryType`, `entry_type_id`:
  `DataGoogleDataplexEntryTypeIamPolicy.entryTypeId`.
- `GoogleDataplexEntryType`, `id`: `DataplexMetadataFeedFilters.entryTypes`.
- `GoogleDataplexEntryType`, `name`: `GoogleDataplexEntry.entryType`.
- `GoogleDataplexGlossary`, `glossary_id`:
  `DataGoogleDataplexGlossaryIamPolicy.glossaryId`,
  `GoogleDataplexGlossaryCategory.glossaryId`,
  `GoogleDataplexGlossaryTerm.glossaryId`.
- `GoogleDataplexLake`, `name`: `DataGoogleDataplexLakeIamPolicy.lake`.
- `GoogleDataplexTask`, `task_id`: `DataGoogleDataplexTaskIamPolicy.taskId`.
- `GoogleDataplexZone`, `name`: `DataGoogleDataplexZoneIamPolicy.dataplexZone`.
- `GoogleDataprocMetastoreService`, `id`: `DataplexLakeMetastore.service`.

#### `terradart_google/dataproc.dart`

- `GoogleComputeNodeGroup`, `name`:
  `DataprocClusterNodeGroupAffinity.nodeGroupUri`.
- `GoogleContainerCluster`, `id`:
  `DataprocClusterGkeClusterConfig.gkeClusterTarget`.
- `GoogleDataprocAutoscalingPolicy`, `name`:
  `DataprocClusterAutoscalingConfig.policyUri`.
- `GoogleDataprocAutoscalingPolicy`, `policy_id`:
  `DataGoogleDataprocAutoscalingPolicyIamPolicy.policyId`.
- `GoogleDataprocCluster`, `id`:
  `DataprocBatchSparkHistoryServerConfig.dataprocCluster`,
  `DataprocSessionTemplateSparkHistoryServerConfig.dataprocCluster`.
- `GoogleDataprocCluster`, `name`:
  `DataGoogleDataprocClusterIamPolicy.cluster`,
  `DataprocJobPlacement.clusterName`.
- `GoogleDataprocGdcApplicationEnvironment`, `name`:
  `GoogleDataprocGdcSparkApplication.applicationEnvironment`.
- `GoogleDataprocMetastoreFederation`, `federation_id`:
  `DataGoogleDataprocMetastoreFederationIamPolicy.federationId`.
- `GoogleDataprocMetastoreService`, `id`:
  `DataprocClusterAuxiliaryServicesConfigMetastoreConfig.dataprocMetastoreService`.
- `GoogleDataprocMetastoreService`, `name`:
  `DataprocBatchPeripheralsConfig.metastoreService`,
  `DataprocClusterMetastoreConfig.dataprocMetastoreService`,
  `DataprocSessionTemplatePeripheralsConfig.metastoreService`.
- `GoogleDataprocMetastoreService`, `service_id`:
  `DataGoogleDataprocMetastoreDatabaseIamPolicy.serviceId`,
  `DataGoogleDataprocMetastoreServiceIamPolicy.serviceId`,
  `DataGoogleDataprocMetastoreTableIamPolicy.serviceId`,
  `GoogleDataprocMetastoreDatabaseIamBinding.serviceId`,
  `GoogleDataprocMetastoreDatabaseIamMember.serviceId`,
  `GoogleDataprocMetastoreDatabaseIamPolicy.serviceId`,
  `GoogleDataprocMetastoreTableIamBinding.serviceId`,
  `GoogleDataprocMetastoreTableIamMember.serviceId`,
  `GoogleDataprocMetastoreTableIamPolicy.serviceId`.
- `GoogleStorageBucket`, `name`: `DataprocBatchExecutionConfig.stagingBucket`,
  `DataprocClusterConfig.stagingBucket`, `DataprocClusterConfig.tempBucket`,
  `DataprocSessionTemplateExecutionConfig.stagingBucket`.

#### `terradart_google/datastream.dart`

- `GoogleComputeNetwork`, `id`:
  `DatastreamPrivateConnectionVpcPeeringConfig.vpc`.
- `GoogleComputeNetworkAttachment`, `id`:
  `DatastreamPrivateConnectionPscInterfaceConfig.networkAttachment`.
- `GoogleDatastreamConnectionProfile`, `id`:
  `DatastreamStreamDestinationConfig.destinationConnectionProfile`,
  `DatastreamStreamSourceConfig.sourceConnectionProfile`.
- `GoogleDatastreamPrivateConnection`, `id`:
  `DatastreamConnectionProfilePrivateConnectivity.privateConnection`.
- `GoogleSqlDatabase`, `name`:
  `DatastreamConnectionProfilePostgresqlProfile.database`,
  `DatastreamConnectionProfileSqlServerProfile.database`.

#### `terradart_google/design.dart`

- `GoogleDesignCenterSpace`, `space_id`:
  `DataGoogleDesignCenterSpaceIamPolicy.spaceId`.

#### `terradart_google/developer_connect.dart`

- `GoogleApphubApplication`, `id`:
  `DeveloperConnectInsightsConfigScopeAppHubApplication.appHubApplication`.
- `GoogleDeveloperConnectConnection`, `connection_id`:
  `GoogleDeveloperConnectGitRepositoryLink.parentConnection`.
- `GoogleSecretManagerSecretVersion`, `id`:
  `DeveloperConnectConnectionBitbucketCloudConfig.webhookSecretSecretVersion`,
  `DeveloperConnectConnectionBitbucketCloudConfigAuthorizerCredential.userTokenSecretVersion`,
  `DeveloperConnectConnectionBitbucketDataCenterConfig.webhookSecretSecretVersion`,
  `DeveloperConnectConnectionGithubConfigAuthorizerCredential.oauthTokenSecretVersion`,
  `DeveloperConnectConnectionGithubEnterpriseConfig.privateKeySecretVersion`,
  `DeveloperConnectConnectionGithubEnterpriseConfig.webhookSecretSecretVersion`,
  `DeveloperConnectConnectionGitlabConfig.webhookSecretSecretVersion`,
  `DeveloperConnectConnectionGitlabEnterpriseConfig.webhookSecretSecretVersion`,
  `DeveloperConnectConnectionReadAuthorizerCredential.userTokenSecretVersion`.

#### `terradart_google/dialogflow.dart`

- `GoogleCesTool`, `id`: `DialogflowCompanionAgentCesToolSpecs.cesTool`.
- `GoogleCesToolset`, `id`: `DialogflowCompanionAgentToolsetTools.toolset`.
- `GoogleDataLossPreventionDeidentifyTemplate`, `id`:
  `GoogleDialogflowCxSecuritySettings.deidentifyTemplate`.
- `GoogleDataLossPreventionInspectTemplate`, `id`:
  `GoogleDialogflowCxSecuritySettings.inspectTemplate`.
- `GoogleDialogflowCxAgent`, `id`: `GoogleDialogflowCxEntityType.parent`,
  `GoogleDialogflowCxEnvironment.parent`, `GoogleDialogflowCxFlow.parent`,
  `GoogleDialogflowCxGenerativeSettings.parent`,
  `GoogleDialogflowCxGenerator.parent`, `GoogleDialogflowCxIntent.parent`,
  `GoogleDialogflowCxPlaybook.parent`, `GoogleDialogflowCxTestCase.parent`,
  `GoogleDialogflowCxTool.parent`, `GoogleDialogflowCxWebhook.parent`.
- `GoogleDialogflowCxFlow`, `id`: `DialogflowCxTestCaseStartFlow.flow`.
- `GoogleDialogflowCxIntent`, `id`: `DialogflowCxFlowTransitionRoutes.intent`,
  `DialogflowCxPageTransitionRoutes.intent`,
  `DialogflowCxTestCaseTriggeredIntent.name`.
- `GoogleDialogflowCxPage`, `id`: `DialogflowCxFlowEventHandlers.targetPage`,
  `DialogflowCxFlowKnowledgeConnectorSettings.targetPage`,
  `DialogflowCxFlowTransitionRoutes.targetPage`,
  `DialogflowCxPageEventHandlers.targetPage`,
  `DialogflowCxPageKnowledgeConnectorSettings.targetPage`,
  `DialogflowCxPageRepromptEventHandlers.targetPage`,
  `DialogflowCxPageTransitionRoutes.targetPage`,
  `DialogflowCxTestCaseCurrentPage.name`, `DialogflowCxTestCaseStartPage.page`.
- `GoogleDialogflowCxSecuritySettings`, `id`:
  `GoogleDialogflowConversationProfile.securitySettings`,
  `GoogleDialogflowCxAgent.securitySettings`.
- `GoogleDialogflowCxTool`, `id`: `GoogleDialogflowCxPlaybook.referencedTools`,
  `GoogleDialogflowCxToolVersion.parent`.
- `GoogleDialogflowCxVersion`, `id`:
  `DialogflowCxEnvironmentVersionConfigs.version`.
- `GoogleDialogflowCxWebhook`, `id`:
  `DialogflowCxFlowEventHandlersTriggerFulfillment.webhook`,
  `DialogflowCxFlowKnowledgeConnectorSettingsTriggerFulfillment.webhook`,
  `DialogflowCxFlowTransitionRoutesTriggerFulfillment.webhook`,
  `DialogflowCxPageEntryFulfillment.webhook`,
  `DialogflowCxPageEventHandlersTriggerFulfillment.webhook`,
  `DialogflowCxPageInitialPromptFulfillment.webhook`,
  `DialogflowCxPageKnowledgeConnectorSettingsTriggerFulfillment.webhook`.
- `GoogleDialogflowGenerator`, `name`:
  `DialogflowConversationProfileEndUserSuggestionConfig.generators`,
  `DialogflowConversationProfileHumanAgentSuggestionConfig.generators`.
- `GoogleDialogflowIntent`, `name`:
  `GoogleDialogflowIntent.parentFollowupIntentName`.
- `GoogleDialogflowTool`, `name`: `GoogleDialogflowGenerator.tools`.
- `GoogleDiscoveryEngineDataStore`, `id`:
  `DialogflowCxFlowDataStoreConnections.dataStore`,
  `DialogflowCxPageDataStoreConnections.dataStore`,
  `DialogflowCxToolDataStoreConnections.dataStore`,
  `DialogflowCxToolVersionDataStoreConnections.dataStore`.
- `GoogleIntegrationConnectorsConnection`, `id`:
  `DialogflowToolConnectorSpec.name`.

#### `terradart_google/discovery_engine.dart`

- `GoogleDialogflowCxAgent`, `id`:
  `DiscoveryEngineChatEngineAgentDialogflowAgentToLink.dialogflowAgentToLink`.
- `GoogleDiscoveryEngineControl`, `control_id`:
  `GoogleDiscoveryEngineServingConfig.boostControlIds`,
  `GoogleDiscoveryEngineServingConfig.filterControlIds`,
  `GoogleDiscoveryEngineServingConfig.promoteControlIds`,
  `GoogleDiscoveryEngineServingConfig.redirectControlIds`,
  `GoogleDiscoveryEngineServingConfig.synonymsControlIds`.
- `GoogleDiscoveryEngineDataStore`, `data_store_id`:
  `GoogleDiscoveryEngineChatEngine.dataStoreIds`,
  `GoogleDiscoveryEngineRecommendationEngine.dataStoreIds`,
  `GoogleDiscoveryEngineSearchEngine.dataStoreIds`.
- `GoogleDiscoveryEngineLicenseConfig`, `id`:
  `GoogleDiscoveryEngineUserStore.defaultLicenseConfig`.
- `GoogleDiscoveryEngineSearchEngine`, `collection_id`:
  `DataGoogleDiscoveryEngineSearchEngineIamPolicy.collectionId`.
- `GoogleDiscoveryEngineSearchEngine`, `engine_id`:
  `DataGoogleDiscoveryEngineSearchEngineIamPolicy.engineId`,
  `GoogleDiscoveryEngineAssistant.engineId`,
  `GoogleDiscoveryEngineWidgetConfig.engineId`.
- `GoogleIamWorkforcePool`, `id`:
  `DiscoveryEngineAclConfigExternalIdpConfig.workforcePoolName`.
- `GoogleModelArmorTemplate`, `id`:
  `DiscoveryEngineAssistantModelArmorConfig.responseTemplate`,
  `DiscoveryEngineAssistantModelArmorConfig.userPromptTemplate`.

#### `terradart_google/dlp.dart`

- `GoogleBigqueryTable`, `table_id`:
  `DataLossPreventionContentPolicyLogToBigQuery.tableId`,
  `DataLossPreventionDiscoveryConfigTableReference.tableId`,
  `DataLossPreventionJobTriggerTable.tableId`.
- `GoogleDataLossPreventionStoredInfoType`, `id`:
  `DataLossPreventionContentPolicyStoredType.name`,
  `DataLossPreventionJobTriggerStoredType.name`.
- `GoogleSqlDatabaseInstance`, `name`:
  `DataLossPreventionDiscoveryConfigDatabaseResourceReference.instance`.

#### `terradart_google/dns.dart`

- `GoogleContainerCluster`, `id`:
  `DnsManagedZonePrivateVisibilityGkeCluster.gkeClusterName`,
  `DnsResponsePolicyGkeClusters.gkeClusterName`.
- `GoogleDnsManagedZone`, `name`:
  `DataGoogleDnsManagedZoneIamPolicy.managedZone`.

#### `terradart_google/document_ai.dart`

- `GoogleDocumentAiSchema`, `name`: `GoogleDocumentAiSchemaVersion.schemaId`.

#### `terradart_google/edgecontainer.dart`

- `GoogleComputeNetwork`, `name`: `GoogleEdgecontainerVpnConnection.vpc`.
- `GoogleEdgecontainerCluster`, `id`:
  `GoogleEdgecontainerVpnConnection.cluster`.
- `GoogleEdgecontainerCluster`, `name`: `GoogleEdgecontainerNodePool.cluster`.

#### `terradart_google/endpoints.dart`

- `GoogleEndpointsService`, `service_name`:
  `DataGoogleEndpointsServiceConsumersIamPolicy.serviceName`,
  `DataGoogleEndpointsServiceIamPolicy.serviceName`,
  `GoogleEndpointsServiceConsumersIamBinding.serviceName`,
  `GoogleEndpointsServiceConsumersIamMember.serviceName`,
  `GoogleEndpointsServiceConsumersIamPolicy.serviceName`.

#### `terradart_google/eventarc.dart`

- `GoogleComputeNetworkAttachment`, `id`:
  `EventarcPipelineNetworkConfig.networkAttachment`,
  `EventarcTriggerNetworkConfig.networkAttachment`.
- `GoogleEventarcChannel`, `id`: `GoogleEventarcTrigger.channel`.
- `GoogleEventarcMessageBus`, `id`: `EventarcPipelineDestinations.messageBus`.
- `GoogleEventarcPipeline`, `pipeline_id`:
  `DataGoogleEventarcPipelineIamPolicy.pipelineId`.
- `GoogleWorkflowsWorkflow`, `id`: `EventarcPipelineDestinations.workflow`,
  `EventarcTriggerDestination.workflow`.

#### `terradart_google/filestore.dart`

- `GoogleFilestoreBackup`, `id`: `FilestoreInstanceFileShares.sourceBackup`.
- `GoogleFilestoreInstance`, `id`: `FilestoreInstanceReplicas.peerInstance`.

#### `terradart_google/firebase_app_hosting.dart`

- `GoogleDeveloperConnectGitRepositoryLink`, `name`:
  `FirebaseAppHostingBackendCodebase.repository`.

#### `terradart_google/firebaserules.dart`

- `GoogleFirebaserulesRuleset`, `id`: `GoogleFirebaserulesRelease.rulesetName`.

#### `terradart_google/folder.dart`

- `GoogleKmsCryptoKeyVersion`, `name`:
  `GoogleFolderAccessApprovalSettings.activeKeyVersion`.

#### `terradart_google/gemini.dart`

- `GoogleBigqueryRoutine`, `routine_id`:
  `GeminiDataAnalyticsDataAgentRoutineReference.routineId`.
- `GoogleBigqueryTable`, `table_id`:
  `GeminiDataAnalyticsDataAgentTableReferences.tableId`.
- `GoogleDeveloperConnectAccountConnector`, `id`:
  `GeminiCodeToolsSettingEnabledTool.accountConnector`.
- `GoogleGeminiDataAnalyticsDataAgent`, `data_agent_id`:
  `DataGoogleGeminiDataAnalyticsDataAgentIamPolicy.dataAgentId`.

#### `terradart_google/gke_backup.dart`

- `GoogleGkeBackupBackupPlan`, `name`:
  `DataGoogleGkeBackupBackupPlanIamPolicy.name`.
- `GoogleGkeBackupRestorePlan`, `name`:
  `DataGoogleGkeBackupRestorePlanIamPolicy.name`.
- `GoogleKmsCryptoKey`, `id`:
  `GkeBackupBackupPlanEncryptionKey.gcpKmsEncryptionKey`.

#### `terradart_google/healthcare.dart`

- `GoogleHealthcareConsentStore`, `name`:
  `DataGoogleHealthcareConsentStoreIamPolicy.consentStoreId`.
- `GoogleHealthcareDataset`, `id`:
  `DataGoogleHealthcareConsentStoreIamPolicy.dataset`,
  `DataGoogleHealthcareDatasetIamPolicy.datasetId`,
  `GoogleHealthcarePipelineJob.dataset`.
- `GoogleHealthcareDicomStore`, `id`:
  `DataGoogleHealthcareDicomStoreIamPolicy.dicomStoreId`.
- `GoogleHealthcareFhirStore`, `id`:
  `DataGoogleHealthcareFhirStoreIamPolicy.fhirStoreId`.
- `GoogleHealthcareHl7V2Store`, `id`:
  `DataGoogleHealthcareHl7V2StoreIamPolicy.hl7V2StoreId`.

#### `terradart_google/hypercomputecluster.dart`

- `GoogleComputeReservation`, `id`:
  `HypercomputeclusterClusterNewReservedInstances.reservation`.
- `GoogleFilestoreInstance`, `id`:
  `HypercomputeclusterClusterExistingFilestore.filestore`.
- `GoogleLustreInstance`, `id`:
  `HypercomputeclusterClusterExistingLustre.lustre`.

#### `terradart_google/iam.dart`

- `GoogleIamOauthClient`, `oauth_client_id`:
  `GoogleIamOauthClientCredential.oauthclient`.
- `GoogleIamWorkforcePool`, `workforce_pool_id`:
  `DataGoogleIamWorkforcePoolIamPolicy.workforcePoolId`,
  `GoogleIamWorkforcePoolProvider.workforcePoolId`,
  `GoogleIamWorkforcePoolProviderKey.workforcePoolId`,
  `GoogleIamWorkforcePoolProviderScimTenant.workforcePoolId`,
  `GoogleIamWorkforcePoolProviderScimToken.workforcePoolId`.
- `GoogleIamWorkforcePoolProvider`, `provider_id`:
  `GoogleIamWorkforcePoolProviderKey.providerId`,
  `GoogleIamWorkforcePoolProviderScimTenant.providerId`,
  `GoogleIamWorkforcePoolProviderScimToken.providerId`.
- `GoogleIamWorkforcePoolProviderScimTenant`, `scim_tenant_id`:
  `GoogleIamWorkforcePoolProviderScimToken.scimTenantId`.
- `GoogleIamWorkloadIdentityPool`, `workload_identity_pool_id`:
  `DataGoogleIamWorkloadIdentityPoolIamPolicy.workloadIdentityPoolId`.
- `GoogleIamWorkloadIdentityPoolNamespace`,
  `workload_identity_pool_namespace_id`:
  `GoogleIamWorkloadIdentityPoolManagedIdentity.workloadIdentityPoolNamespaceId`.
- `GoogleIamWorkloadIdentityPoolProvider`, `id`:
  `GoogleIamWorkloadIdentityPoolProvider.actorProviders`.

#### `terradart_google/iap.dart`

- `GoogleAppEngineApplication`, `app_id`:
  `DataGoogleIapWebTypeAppEngineIamPolicy.appId`,
  `GoogleIapWebTypeAppEngineIamBinding.appId`,
  `GoogleIapWebTypeAppEngineIamMember.appId`,
  `GoogleIapWebTypeAppEngineIamPolicy.appId`.
- `GoogleComputeBackendService`, `name`:
  `DataGoogleIapWebBackendServiceIamPolicy.webBackendService`,
  `GoogleIapWebBackendServiceIamBinding.webBackendService`,
  `GoogleIapWebBackendServiceIamMember.webBackendService`,
  `GoogleIapWebBackendServiceIamPolicy.webBackendService`.
- `GoogleComputeForwardingRule`, `name`:
  `DataGoogleIapWebRegionForwardingRuleServiceIamPolicy.forwardingRuleRegionServiceName`,
  `GoogleIapWebRegionForwardingRuleServiceIamBinding.forwardingRuleRegionServiceName`,
  `GoogleIapWebRegionForwardingRuleServiceIamMember.forwardingRuleRegionServiceName`,
  `GoogleIapWebRegionForwardingRuleServiceIamPolicy.forwardingRuleRegionServiceName`.
- `GoogleComputeGlobalForwardingRule`, `name`:
  `DataGoogleIapWebForwardingRuleServiceIamPolicy.forwardingRuleServiceName`,
  `GoogleIapWebForwardingRuleServiceIamBinding.forwardingRuleServiceName`,
  `GoogleIapWebForwardingRuleServiceIamMember.forwardingRuleServiceName`,
  `GoogleIapWebForwardingRuleServiceIamPolicy.forwardingRuleServiceName`.
- `GoogleComputeInstance`, `name`:
  `DataGoogleIapTunnelInstanceIamPolicy.instance`,
  `GoogleIapTunnelInstanceIamBinding.instance`,
  `GoogleIapTunnelInstanceIamMember.instance`,
  `GoogleIapTunnelInstanceIamPolicy.instance`.
- `GoogleComputeRegionBackendService`, `name`:
  `DataGoogleIapWebRegionBackendServiceIamPolicy.webRegionBackendService`,
  `GoogleIapWebRegionBackendServiceIamBinding.webRegionBackendService`,
  `GoogleIapWebRegionBackendServiceIamMember.webRegionBackendService`,
  `GoogleIapWebRegionBackendServiceIamPolicy.webRegionBackendService`.
- `GoogleIapTunnelDestGroup`, `group_name`:
  `DataGoogleIapTunnelDestGroupIamPolicy.destGroup`.

#### `terradart_google/identity.dart`

- `GoogleCloudIdentityGroup`, `id`:
  `DataGoogleCloudIdentityGroupTransitiveMemberships.group`.

#### `terradart_google/integration_connectors.dart`

- `GoogleComputeServiceAttachment`, `id`:
  `IntegrationConnectorsConnectionDestination.serviceAttachment`.
- `GoogleSecretManagerSecretVersion`, `name`:
  `IntegrationConnectorsConnectionClientCertificate.secretVersion`,
  `IntegrationConnectorsConnectionClientKey.secretVersion`,
  `IntegrationConnectorsConnectionClientPrivateKey.secretVersion`,
  `IntegrationConnectorsConnectionClientPrivateKeyPass.secretVersion`,
  `IntegrationConnectorsConnectionClientSecret.secretVersion`,
  `IntegrationConnectorsConnectionPassword.secretVersion`,
  `IntegrationConnectorsConnectionPrivateServerCertificate.secretVersion`,
  `IntegrationConnectorsConnectionSecretValue.secretVersion`,
  `IntegrationConnectorsConnectionSshClientCert.secretVersion`,
  `IntegrationConnectorsConnectionSshClientCertPass.secretVersion`.

#### `terradart_google/kms.dart`

- `GoogleKmsCryptoKey`, `id`: `DataGoogleKmsCryptoKeyIamPolicy.cryptoKeyId`.
- `GoogleKmsCryptoKeyVersion`, `id`:
  `DataGoogleKmsSecretAsymmetric.cryptoKeyVersion`.
- `GoogleKmsEkmConnection`, `id`: `GoogleKmsCryptoKey.cryptoKeyBackend`.
- `GoogleKmsEkmConnection`, `name`: `DataGoogleKmsEkmConnectionIamPolicy.name`.
- `GoogleKmsKeyRing`, `id`: `DataGoogleKmsKeyRingIamPolicy.keyRingId`.
- `GoogleServiceDirectoryService`, `id`:
  `KmsEkmConnectionServiceResolvers.serviceDirectoryService`.

#### `terradart_google/logging.dart`

- `GoogleLoggingLogView`, `name`: `DataGoogleLoggingLogViewIamPolicy.name`.

#### `terradart_google/looker.dart`

- `GoogleComputeGlobalAddress`, `name`: `GoogleLookerInstance.reservedRange`.

#### `terradart_google/lustre.dart`

- `GoogleComputeResourcePolicy`, `id`: `GoogleLustreInstance.placementPolicy`.

#### `terradart_google/managed.dart`

- `GoogleManagedKafkaAcl`, `acl_id`: `GoogleManagedKafkaAclBinding.aclId`.
- `GoogleManagedKafkaCluster`, `cluster_id`: `GoogleManagedKafkaAcl.cluster`,
  `GoogleManagedKafkaAclBinding.cluster`, `GoogleManagedKafkaTopic.cluster`.
- `GoogleManagedKafkaCluster`, `id`:
  `GoogleManagedKafkaConnectCluster.kafkaCluster`.
- `GoogleManagedKafkaConnectCluster`, `connect_cluster_id`:
  `GoogleManagedKafkaConnector.connectCluster`.
- `GooglePrivatecaCaPool`, `id`: `ManagedKafkaClusterCasConfigs.caPool`.

#### `terradart_google/memorystore.dart`

- `GoogleComputeForwardingRule`, `id`:
  `MemorystoreInstanceDesiredUserCreatedEndpointsPscConnection.forwardingRule`.
- `GoogleMemorystoreAclPolicy`, `id`: `GoogleMemorystoreInstance.aclPolicy`.
- `GoogleMemorystoreInstance`, `id`:
  `MemorystoreInstancePrimaryInstance.instance`,
  `MemorystoreInstanceSecondaryInstances.instance`.
- `GooglePrivatecaCaPool`, `id`: `GoogleMemorystoreInstance.serverCaPool`.

#### `terradart_google/migration.dart`

- `GoogleMigrationCenterImportJob`, `import_job_id`:
  `GoogleMigrationCenterImportDataFile.importJob`.
- `GoogleMigrationCenterReportConfig`, `report_config_id`:
  `GoogleMigrationCenterReport.reportConfig`.

#### `terradart_google/model_armor.dart`

- `GoogleDataLossPreventionInspectTemplate`, `id`:
  `ModelArmorFloorsettingAdvancedConfig.inspectTemplate`.

#### `terradart_google/monitoring.dart`

- `GoogleCloudfunctions2Function`, `id`:
  `MonitoringUptimeCheckConfigCloudFunctionV2.name`.
- `GoogleMonitoringAlertPolicy`, `id`: `MonitoringSnoozeCriteria.policies`.
- `GoogleMonitoringGroup`, `name`: `GoogleMonitoringGroup.parentName`.
- `GoogleMonitoringNotificationChannel`, `id`:
  `GoogleMonitoringAlertPolicy.notificationChannels`.
- `GoogleMonitoringNotificationChannel`, `name`:
  `MonitoringAlertPolicyNotificationChannelStrategy.notificationChannelNames`.

#### `terradart_google/netapp.dart`

- `GoogleNetappActiveDirectory`, `id`:
  `GoogleNetappStoragePool.activeDirectory`.
- `GoogleNetappBackup`, `id`:
  `NetappVolumeRestoreParametersSourceBackup.sourceBackup`.
- `GoogleNetappBackupPolicy`, `id`: `NetappVolumeBackupConfig.backupPolicies`.
- `GoogleNetappBackupVault`, `id`: `NetappVolumeBackupConfig.backupVault`.
- `GoogleNetappBackupVault`, `name`: `GoogleNetappBackup.vaultName`.
- `GoogleNetappHostGroup`, `id`: `NetappVolumeBlockDevices.hostGroups`.
- `GoogleNetappKmsconfig`, `id`: `GoogleNetappBackupVault.kmsConfig`,
  `GoogleNetappStoragePool.kmsConfig`.
- `GoogleNetappStoragePool`, `id`: `NetappBackupOntapSource.storagePool`,
  `NetappVolumeReplicationDestinationVolumeParameters.storagePool`.
- `GoogleNetappStoragePool`, `name`: `GoogleNetappVolume.storagePool`.
- `GoogleNetappVolume`, `id`: `GoogleNetappBackup.sourceVolume`.
- `GoogleNetappVolume`, `name`: `GoogleNetappVolumeQuotaRule.volumeName`,
  `GoogleNetappVolumeReplication.volumeName`,
  `GoogleNetappVolumeSnapshot.volumeName`.
- `GoogleNetappVolumeSnapshot`, `id`: `GoogleNetappBackup.sourceSnapshot`,
  `NetappVolumeRestoreParametersSourceSnapshot.sourceSnapshot`.

#### `terradart_google/network.dart`

- `GoogleCertificateManagerCertificate`, `id`:
  `GoogleNetworkSecurityBackendAuthenticationConfig.clientCertificate`,
  `GoogleNetworkServicesGateway.certificateUrls`.
- `GoogleCertificateManagerTrustConfig`, `id`:
  `GoogleNetworkSecurityBackendAuthenticationConfig.trustConfig`,
  `GoogleNetworkSecurityTlsInspectionPolicy.trustConfig`,
  `NetworkSecurityServerTlsPolicyMtlsPolicy.clientValidationTrustConfig`,
  `NetworkServicesAgentConnectivityTemplateTlsConfig.trustConfig`.
- `GoogleComputeForwardingRule`, `id`:
  `GoogleNetworkSecurityInterceptDeployment.forwardingRule`,
  `GoogleNetworkSecurityMirroringDeployment.forwardingRule`,
  `GoogleNetworkSecurityUllMirroringCollector.forwardingRule`.
- `GoogleComputeGlobalForwardingRule`, `self_link`:
  `GoogleNetworkServicesLbEdgeExtension.forwardingRules`.
- `GoogleComputeInstance`, `id`:
  `NetworkManagementConnectivityTestDestination.instance`,
  `NetworkManagementConnectivityTestSource.instance`.
- `GoogleComputeInstance`, `self_link`:
  `NetworkConnectivitySpokeInstances.virtualMachine`.
- `GoogleComputeInterconnectAttachment`, `id`:
  `GoogleNetworkManagementVpcFlowLogsConfig.interconnectAttachment`.
- `GoogleComputeInterconnectAttachment`, `self_link`:
  `NetworkConnectivitySpokeLinkedInterconnectAttachments.uris`.
- `GoogleComputeNetwork`, `id`:
  `GoogleNetworkSecurityDnsThreatDetector.excludedNetworks`,
  `GoogleNetworkServicesMulticastDomain.adminNetwork`,
  `NetworkServicesAgentConnectivityTemplateDnsPeeringConfig.targetNetwork`,
  `NetworkServicesAgentGatewayDnsPeeringConfig.targetNetwork`.
- `GoogleComputeNetworkAttachment`, `id`:
  `NetworkServicesAgentConnectivityTemplateEgressNetworkConfig.networkAttachment`,
  `NetworkServicesAgentGatewayEgress.networkAttachment`.
- `GoogleComputeVpnTunnel`, `id`:
  `GoogleNetworkManagementVpcFlowLogsConfig.vpnTunnel`.
- `GoogleComputeVpnTunnel`, `self_link`:
  `NetworkConnectivitySpokeLinkedVpnTunnels.uris`.
- `GoogleNetworkConnectivityHub`, `id`:
  `NetworkServicesMulticastDomainConnectionConfig.nccHub`.
- `GoogleNetworkConnectivityHub`, `name`:
  `DataGoogleNetworkConnectivityHubIamPolicy.hub`.
- `GoogleNetworkConnectivityInternalRange`, `id`:
  `GoogleNetworkServicesMulticastGroupRange.reservedInternalRange`.
- `GoogleNetworkConnectivityMulticloudDataTransferConfig`, `name`:
  `GoogleNetworkConnectivityDestination.multicloudDataTransferConfig`.
- `GoogleNetworkConnectivitySpoke`, `name`:
  `GoogleNetworkConnectivityGatewayAdvertisedRoute.spoke`.
- `GoogleNetworkManagementConnectivityTest`, `name`:
  `DataGoogleNetworkManagementConnectivityTestRun.name`.
- `GoogleNetworkSecurityAddressGroup`, `name`:
  `DataGoogleNetworkSecurityAddressGroupIamPolicy.name`.
- `GoogleNetworkSecurityFirewallEndpoint`, `id`:
  `GoogleNetworkSecurityFirewallEndpointAssociation.firewallEndpoint`.
- `GoogleNetworkSecurityInterceptDeploymentGroup`, `id`:
  `GoogleNetworkSecurityInterceptDeployment.interceptDeploymentGroup`,
  `GoogleNetworkSecurityInterceptEndpointGroup.interceptDeploymentGroup`.
- `GoogleNetworkSecurityInterceptEndpointGroup`, `id`:
  `GoogleNetworkSecurityInterceptEndpointGroupAssociation.interceptEndpointGroup`,
  `NetworkSecuritySecurityProfileCustomInterceptProfile.interceptEndpointGroup`.
- `GoogleNetworkSecurityMirroringDeploymentGroup`, `id`:
  `GoogleNetworkSecurityMirroringDeployment.mirroringDeploymentGroup`,
  `NetworkSecurityMirroringEndpointGroupBrokerDeploymentLink.mirroringDeploymentGroups`,
  `NetworkSecurityMirroringEndpointGroupDirectDeploymentLink.mirroringDeploymentGroup`,
  `NetworkSecuritySecurityProfileCustomMirroringProfile.mirroringDeploymentGroups`.
- `GoogleNetworkSecurityMirroringEndpointGroup`, `id`:
  `GoogleNetworkSecurityMirroringEndpoint.mirroringEndpointGroup`,
  `GoogleNetworkSecurityMirroringEndpointGroupAssociation.mirroringEndpointGroup`,
  `NetworkSecuritySecurityProfileCustomMirroringProfile.mirroringEndpointGroup`.
- `GoogleNetworkSecuritySecurityProfile`, `id`:
  `GoogleNetworkSecuritySecurityProfileGroup.customInterceptProfile`,
  `GoogleNetworkSecuritySecurityProfileGroup.customMirroringProfile`,
  `GoogleNetworkSecuritySecurityProfileGroup.threatPreventionProfile`,
  `GoogleNetworkSecuritySecurityProfileGroup.urlFilteringProfile`,
  `GoogleNetworkSecuritySecurityProfileGroup.wildfireAnalysisProfile`.
- `GoogleNetworkSecurityServerTlsPolicy`, `id`:
  `GoogleNetworkServicesGateway.serverTlsPolicy`.
- `GoogleNetworkSecurityTlsInspectionPolicy`, `id`:
  `GoogleNetworkSecurityGatewaySecurityPolicy.tlsInspectionPolicy`.
- `GoogleNetworkServicesAgentConnectivityTemplate`, `id`:
  `GoogleNetworkServicesAgentGateway.agentConnectivityTemplate`.
- `GoogleNetworkServicesAuthzExtension`, `id`:
  `NetworkSecurityAuthzPolicyAuthzExtension.resources`.
- `GoogleNetworkServicesEdgeCacheKeyset`, `id`:
  `NetworkServicesEdgeCacheServiceAddSignatures.keyset`,
  `NetworkServicesEdgeCacheServiceCdnPolicy.signedRequestKeyset`.
- `GoogleNetworkServicesEdgeCacheOrigin`, `id`:
  `GoogleNetworkServicesEdgeCacheOrigin.failoverOrigin`.
- `GoogleNetworkServicesEdgeCacheOrigin`, `name`:
  `NetworkServicesEdgeCacheServiceRouteRule.origin`.
- `GoogleNetworkServicesGateway`, `id`:
  `GoogleNetworkServicesHttpRoute.gateways`,
  `GoogleNetworkServicesTcpRoute.gateways`,
  `GoogleNetworkServicesTlsRoute.gateways`.
- `GoogleNetworkServicesMesh`, `id`: `GoogleNetworkServicesHttpRoute.meshes`,
  `GoogleNetworkServicesTcpRoute.meshes`,
  `GoogleNetworkServicesTlsRoute.meshes`.
- `GoogleNetworkServicesMulticastConsumerAssociation`, `id`:
  `GoogleNetworkServicesMulticastGroupConsumerActivation.multicastConsumerAssociation`.
- `GoogleNetworkServicesMulticastDomain`, `id`:
  `GoogleNetworkServicesMulticastDomainActivation.multicastDomain`,
  `GoogleNetworkServicesMulticastGroupRange.multicastDomain`.
- `GoogleNetworkServicesMulticastDomainActivation`, `id`:
  `GoogleNetworkServicesMulticastConsumerAssociation.multicastDomainActivation`,
  `GoogleNetworkServicesMulticastGroupRangeActivation.multicastDomainActivation`,
  `GoogleNetworkServicesMulticastProducerAssociation.multicastDomainActivation`.
- `GoogleNetworkServicesMulticastDomainGroup`, `id`:
  `GoogleNetworkServicesMulticastDomain.multicastDomainGroup`.
- `GoogleNetworkServicesMulticastGroupRange`, `id`:
  `GoogleNetworkServicesMulticastGroupRangeActivation.multicastGroupRange`.
- `GoogleNetworkServicesMulticastGroupRangeActivation`, `id`:
  `GoogleNetworkServicesMulticastGroupConsumerActivation.multicastGroupRangeActivation`,
  `GoogleNetworkServicesMulticastGroupProducerActivation.multicastGroupRangeActivation`.
- `GoogleNetworkServicesMulticastProducerAssociation`, `id`:
  `GoogleNetworkServicesMulticastGroupProducerActivation.multicastProducerAssociation`.
- `GoogleNetworkServicesWasmPlugin`, `id`:
  `NetworkServicesLbEdgeExtensionExtensions.service`.
- `GooglePrivatecaCaPool`, `id`:
  `GoogleNetworkSecurityTlsInspectionPolicy.caPool`.
- `GoogleRedisCluster`, `id`:
  `NetworkManagementConnectivityTestDestination.redisCluster`.
- `GoogleRedisInstance`, `id`:
  `NetworkManagementConnectivityTestDestination.redisInstance`.
- `GoogleSecretManagerSecretVersion`, `id`:
  `NetworkServicesEdgeCacheKeysetValidationSharedKeys.secretVersion`,
  `NetworkServicesEdgeCacheOriginAwsV4Authentication.secretAccessKeyVersion`.
- `GoogleServiceDirectoryService`, `id`:
  `GoogleNetworkServicesServiceBinding.service`.

#### `terradart_google/oracle.dart`

- `GoogleOracleDatabaseCloudExadataInfrastructure`,
  `cloud_exadata_infrastructure_id`:
  `DataGoogleOracleDatabaseDbServers.cloudExadataInfrastructure`.
- `GoogleOracleDatabaseGoldengateDeployment`, `id`:
  `OracleDatabaseGoldengateConnectionGoldengateConnectionProperties.goldengateDeploymentId`.
- `GoogleOracleDatabaseOdbDnsZone`, `id`:
  `GoogleOracleDatabaseCloudVmCluster.odbDnsZone`.

#### `terradart_google/organization.dart`

- `GoogleKmsCryptoKeyVersion`, `name`:
  `GoogleOrganizationAccessApprovalSettings.activeKeyVersion`.

#### `terradart_google/os_config.dart`

- `GoogleComputeInstance`, `id`:
  `OsConfigPatchDeploymentInstanceFilter.instances`.

#### `terradart_google/parameter_manager.dart`

- `GoogleParameterManagerParameter`, `parameter_id`:
  `DataGoogleParameterManagerParameterVersion.parameter`,
  `DataGoogleParameterManagerParameterVersionRender.parameter`.
- `GoogleParameterManagerParameterVersion`, `parameter_version_id`:
  `DataGoogleParameterManagerParameterVersionRender.parameterVersionId`.
- `GoogleParameterManagerRegionalParameter`, `parameter_id`:
  `DataGoogleParameterManagerRegionalParameterVersion.parameter`,
  `DataGoogleParameterManagerRegionalParameterVersionRender.parameter`.
- `GoogleParameterManagerRegionalParameterVersion`, `parameter_version_id`:
  `DataGoogleParameterManagerRegionalParameterVersionRender.parameterVersionId`.

#### `terradart_google/privateca.dart`

- `GoogleKmsCryptoKeyVersion`, `name`:
  `PrivatecaCertificateAuthorityKeySpecCloudKmsKeyVersion.cloudKmsKeyVersion`.
- `GooglePrivatecaCaPool`, `id`: `DataGooglePrivatecaCaPoolIamPolicy.caPool`.
- `GooglePrivatecaCertificateAuthority`, `certificate_authority_id`:
  `GooglePrivatecaCertificate.certificateAuthority`.
- `GooglePrivatecaCertificateAuthority`, `name`:
  `PrivatecaCertificateAuthoritySubordinateConfigCertificateAuthority.certificateAuthority`.
- `GooglePrivatecaCertificateTemplate`, `id`:
  `DataGooglePrivatecaCertificateTemplateIamPolicy.certificateTemplate`.

#### `terradart_google/project.dart`

- `GoogleKmsCryptoKeyVersion`, `name`:
  `GoogleProjectAccessApprovalSettings.activeKeyVersion`.
- `GoogleResourceManagerBoundary`, `name`:
  `GoogleResourceManagerCapabilityConfig.boundaries`.
- `GoogleTagsTagKey`, `namespaced_name`:
  `GoogleResourceManagerBoundaryConfig.tagKey`.
- `GoogleTagsTagValue`, `short_name`:
  `ResourceManagerBoundaryTagFilter.tagValue`.

#### `terradart_google/pubsub.dart`

- `GoogleBigtableAppProfile`, `app_profile_id`:
  `PubsubSubscriptionBigtableConfig.appProfileId`.
- `GoogleBigtableTable`, `id`: `PubsubSubscriptionBigtableConfig.table`.
- `GooglePubsubSchema`, `id`: `PubsubTopicSchemaSettings.schema`.
- `GooglePubsubSchema`, `name`: `DataGooglePubsubSchemaIamPolicy.schema`.
- `GooglePubsubSubscription`, `id`:
  `DataGooglePubsubSubscriptionIamPolicy.subscription`.
- `GooglePubsubTopic`, `id`:
  `PubsubSubscriptionDeadLetterPolicy.deadLetterTopic`.

#### `terradart_google/redis.dart`

- `GoogleComputeForwardingRule`, `id`:
  `RedisClusterUserCreatedConnectionsPscConnection.forwardingRule`.
- `GooglePrivatecaCaPool`, `id`: `GoogleRedisCluster.serverCaPool`.
- `GoogleRedisCluster`, `id`: `RedisClusterPrimaryCluster.cluster`,
  `RedisClusterSecondaryClusters.cluster`.
- `GoogleRedisCluster`, `name`: `DataGoogleRedisClusterTokenAuthUser.cluster`.
- `GoogleRedisClusterAclPolicy`, `id`: `GoogleRedisCluster.aclPolicy`.

#### `terradart_google/saas_runtime.dart`

- `GoogleApphubApplication`, `id`: `GoogleSaasRuntimeUnit.application`.
- `GoogleSaasRuntimeRelease`, `id`: `GoogleSaasRuntimeUnitKind.defaultRelease`,
  `SaasRuntimeReleaseRequirements.upgradeableFromReleases`,
  `SaasRuntimeUnitOperationProvision.release`,
  `SaasRuntimeUnitOperationUpgrade.release`.
- `GoogleSaasRuntimeSaas`, `id`: `GoogleSaasRuntimeTenant.saas`,
  `GoogleSaasRuntimeUnitKind.saas`.
- `GoogleSaasRuntimeTenant`, `id`: `GoogleSaasRuntimeUnit.tenant`.
- `GoogleSaasRuntimeUnit`, `id`: `GoogleSaasRuntimeUnitOperation.unit`.
- `GoogleSaasRuntimeUnitKind`, `id`: `GoogleSaasRuntimeRelease.unitKind`,
  `GoogleSaasRuntimeRolloutKind.unitKind`, `GoogleSaasRuntimeUnit.unitKind`,
  `SaasRuntimeUnitKindDependencies.unitKind`.

#### `terradart_google/scc.dart`

- `GoogleBigqueryDataset`, `id`: `GoogleSccFolderSccBigQueryExport.dataset`,
  `GoogleSccOrganizationSccBigQueryExport.dataset`,
  `GoogleSccProjectSccBigQueryExport.dataset`,
  `GoogleSccV2FolderSccBigQueryExport.dataset`,
  `GoogleSccV2OrganizationSccBigQueryExport.dataset`,
  `GoogleSccV2OrganizationSccBigQueryExports.dataset`,
  `GoogleSccV2ProjectSccBigQueryExport.dataset`.
- `GoogleSccSource`, `name`: `DataGoogleSccSourceIamPolicy.source`.
- `GoogleSccV2OrganizationSource`, `name`:
  `DataGoogleSccV2OrganizationSourceIamPolicy.source`.

#### `terradart_google/secret_manager.dart`

- `GooglePubsubTopic`, `id`: `SecretManagerRegionalSecretTopics.name`,
  `SecretManagerSecretTopics.name`.
- `GoogleSecretManagerRegionalSecret`, `secret_id`:
  `DataGoogleSecretManagerRegionalSecretIamPolicy.secretId`,
  `DataGoogleSecretManagerRegionalSecretVersion.secret`,
  `GoogleSecretManagerRegionalSecretManagedRotation.secretId`.
- `GoogleSecretManagerSecret`, `secret_id`:
  `DataGoogleSecretManagerSecretIamPolicy.secretId`.
- `GoogleSecretManagerSecretVersion`, `secret`:
  `DataGoogleSecretManagerSecretVersionAccess.secret`.
- `GoogleSqlDatabaseInstance`, `name`:
  `SecretManagerRegionalSecretManagedRotationCloudSqlSingleUserCredentials.instanceId`.

#### `terradart_google/secure.dart`

- `GoogleDataLossPreventionInspectTemplate`, `id`:
  `SecureSourceManagerRepositorySecretScanConfig.inspectTemplate`.
- `GooglePrivatecaCaPool`, `id`:
  `SecureSourceManagerInstancePrivateConfig.caPool`.
- `GoogleSecureSourceManagerInstance`, `instance_id`:
  `DataGoogleSecureSourceManagerInstanceIamPolicy.instanceId`.
- `GoogleSecureSourceManagerInstance`, `name`:
  `GoogleSecureSourceManagerRepository.instance`.
- `GoogleSecureSourceManagerRepository`, `repository_id`:
  `DataGoogleSecureSourceManagerRepositoryIamPolicy.repositoryId`,
  `GoogleSecureSourceManagerBranchRule.repositoryId`,
  `GoogleSecureSourceManagerHook.repositoryId`.

#### `terradart_google/securityposture.dart`

- `GoogleSecurityposturePosture`, `name`:
  `GoogleSecurityposturePostureDeployment.postureId`.

#### `terradart_google/service_directory.dart`

- `GoogleServiceDirectoryNamespace`, `name`:
  `DataGoogleServiceDirectoryNamespaceIamPolicy.name`.
- `GoogleServiceDirectoryService`, `name`:
  `DataGoogleServiceDirectoryServiceIamPolicy.name`.

#### `terradart_google/service_networking.dart`

- `GoogleComputeGlobalAddress`, `name`:
  `GoogleServiceNetworkingConnection.reservedPeeringRanges`.

#### `terradart_google/site_verification.dart`

- `GoogleSiteVerificationWebResource`, `id`:
  `GoogleSiteVerificationOwner.webResourceId`.

#### `terradart_google/sourcerepo.dart`

- `GoogleSourcerepoRepository`, `name`:
  `DataGoogleSourcerepoRepositoryIamPolicy.repository`.

#### `terradart_google/spanner.dart`

- `GoogleSpannerDatabase`, `name`:
  `DataGoogleSpannerDatabaseIamPolicy.database`.
- `GoogleSpannerInstance`, `name`: `DataGoogleSpannerDatabase.instance`,
  `DataGoogleSpannerDatabaseIamPolicy.instance`,
  `DataGoogleSpannerInstanceIamPolicy.instance`.

#### `terradart_google/storage.dart`

- `GoogleKmsCryptoKey`, `id`: `StorageBucketEncryption.defaultKmsKeyName`.
- `GoogleSecretManagerSecret`, `name`:
  `StorageTransferJobAwsS3DataSource.credentialsSecret`,
  `StorageTransferJobAzureBlobStorageDataSource.credentialsSecret`.
- `GoogleStorageAnywhereCache`, `anywhere_cache_id`:
  `StorageManagedFolderPolicies.rapidCacheId`.
- `GoogleStorageBucketObject`, `name`:
  `DataGoogleStorageBucketObjectContent.name`,
  `DataGoogleStorageObjectSignedUrl.path`,
  `GoogleStorageObjectAccessControl.object`.
- `GoogleStorageFtpServer`, `server_id`: `GoogleStorageFtpUser.serverId`.
- `GoogleStorageManagedFolder`, `name`:
  `DataGoogleStorageManagedFolderIamPolicy.managedFolder`.
- `GoogleStorageTransferAgentPool`, `id`:
  `StorageTransferJobTransferSpec.sinkAgentPoolName`,
  `StorageTransferJobTransferSpec.sourceAgentPoolName`.

#### `terradart_google/tags.dart`

- `GoogleTagsTagKey`, `name`: `DataGoogleTagsTagKeyIamPolicy.tagKey`.
- `GoogleTagsTagValue`, `name`: `DataGoogleTagsTagValueIamPolicy.tagValue`.

#### `terradart_google/transcoder.dart`

- `GoogleSecretManagerSecretVersion`, `name`:
  `TranscoderJobSecretManagerKeySource.secretVersion`,
  `TranscoderJobTemplateSecretManagerKeySource.secretVersion`.
- `GoogleTranscoderJobTemplate`, `name`: `GoogleTranscoderJob.templateId`.

#### `terradart_google/vertex_ai.dart`

- `GoogleComputeGlobalAddress`, `name`:
  `GoogleVertexAiPersistentResource.reservedIpRanges`,
  `GoogleVertexAiPipelineJob.reservedIpRanges`,
  `VertexAiCustomJobSpec.reservedIpRanges`.
- `GoogleComputeNetwork`, `name`:
  `VertexAiPersistentResourceDnsPeeringConfigs.targetNetwork`,
  `VertexAiReasoningEngineDnsPeeringConfigs.targetNetwork`.
- `GoogleComputeNetworkAttachment`, `id`:
  `VertexAiCustomJobPscInterfaceConfig.networkAttachment`,
  `VertexAiPersistentResourcePscInterfaceConfig.networkAttachment`,
  `VertexAiReasoningEnginePscInterfaceConfig.networkAttachment`.
- `GoogleDiscoveryEngineServingConfig`, `id`:
  `VertexAiRagCorpusVertexAiSearchConfig.servingConfig`.
- `GoogleDnsManagedZone`, `name`:
  `VertexAiSemanticGovernancePolicyEngineGatewayConfigs.dnsZoneName`.
- `GoogleDocumentAiProcessor`, `id`:
  `VertexAiRagFileLayoutParser.processorName`.
- `GoogleNetworkServicesAgentGateway`, `id`:
  `VertexAiReasoningEngineAgentToAnywhereConfig.agentGateway`,
  `VertexAiReasoningEngineClientToAgentConfig.agentGateway`.
- `GoogleSecretManagerSecret`, `secret_id`:
  `VertexAiReasoningEngineSecretRef.secret`.
- `GoogleSecretManagerSecretVersion`, `name`:
  `VertexAiRagCorpusApiKeyConfigApiKeySecretVersion.apiKeySecretVersion`.
- `GoogleServiceAccount`, `email`:
  `VertexAiIndexEndpointDeployedIndexAuthProvider.allowedIssuers`.
- `GoogleVertexAiEndpoint`, `id`:
  `VertexAiRagCorpusVertexPredictionEndpoint.endpoint`.
- `GoogleVertexAiEvaluationMetric`, `id`:
  `VertexAiOnlineEvaluatorMetricSources.metricResourceName`.
- `GoogleVertexAiFeatureGroup`, `name`:
  `VertexAiFeatureOnlineStoreFeatureviewFeatureGroups.featureGroupId`.
- `GoogleVertexAiFeatureGroupFeature`, `name`:
  `VertexAiFeatureOnlineStoreFeatureviewFeatureGroups.featureIds`.
- `GoogleVertexAiFeatureOnlineStore`, `name`:
  `GoogleVertexAiFeatureOnlineStoreFeatureview.featureOnlineStore`.
- `GoogleVertexAiFeaturestore`, `id`:
  `GoogleVertexAiFeaturestoreEntitytype.featurestore`.
- `GoogleVertexAiFeaturestoreEntitytype`, `id`:
  `GoogleVertexAiFeaturestoreEntitytypeFeature.entitytype`.
- `GoogleVertexAiIndex`, `id`:
  `GoogleVertexAiIndexEndpointDeployedIndex.index`,
  `VertexAiRagCorpusVertexVectorSearch.index`.
- `GoogleVertexAiIndexEndpoint`, `id`:
  `VertexAiRagCorpusVertexVectorSearch.indexEndpoint`.
- `GoogleVertexAiRagCorpus`, `name`: `GoogleVertexAiRagFile.ragCorpus`.
- `GoogleVertexAiReasoningEngine`, `id`:
  `GoogleVertexAiOnlineEvaluator.agentResource`.
- `GoogleVertexAiReasoningEngine`, `name`:
  `DataGoogleVertexAiReasoningEngineIamPolicy.reasoningEngine`,
  `DataGoogleVertexAiReasoningEngineQuery.reasoningEngineId`.
- `GoogleVertexAiTensorboard`, `id`: `VertexAiCustomJobSpec.tensorboard`.
- `GoogleVertexAiTensorboardExperiment`, `tensorboard_experiment_id`:
  `GoogleVertexAiTensorboardRun.experiment`.

#### `terradart_google/vmwareengine.dart`

- `GoogleFilestoreInstance`, `id`:
  `VmwareengineDatastoreGoogleFileService.filestoreInstance`.
- `GoogleNetappVolume`, `id`:
  `VmwareengineDatastoreGoogleFileService.netappVolume`.
- `GoogleVmwareengineDatastore`, `id`:
  `VmwareengineClusterDatastoreMountConfig.datastore`.
- `GoogleVmwareengineExternalAddress`, `id`:
  `VmwareengineExternalAccessRuleDestinationIpRanges.externalAddress`.
- `GoogleVmwareengineNetwork`, `id`:
  `GoogleVmwareengineNetworkPeering.vmwareEngineNetwork`,
  `GoogleVmwareengineNetworkPolicy.vmwareEngineNetwork`,
  `VmwareenginePrivateCloudNetworkConfig.vmwareEngineNetwork`.
- `GoogleVmwareengineNetworkPolicy`, `id`:
  `DataGoogleVmwareengineExternalAccessRule.parent`,
  `GoogleVmwareengineExternalAccessRule.parent`.
- `GoogleVmwareenginePrivateCloud`, `id`:
  `DataGoogleVmwareengineCluster.parent`,
  `DataGoogleVmwareengineExternalAddress.parent`,
  `DataGoogleVmwareengineNsxCredentials.parent`,
  `DataGoogleVmwareengineSubnet.parent`,
  `DataGoogleVmwareengineUpgrades.parent`,
  `DataGoogleVmwareengineVcenterCredentials.parent`,
  `GoogleVmwareengineCluster.parent`,
  `GoogleVmwareengineExternalAddress.parent`,
  `GoogleVmwareengineSubnet.parent`.
- `GoogleVmwareengineSubnet`, `id`:
  `VmwareengineClusterDatastoreNetwork.subnet`.

#### `terradart_google/workbench.dart`

- `GoogleComputeResourcePolicy`, `id`:
  `WorkbenchInstanceDataDisks.resourcePolicies`.
- `GoogleWorkbenchInstance`, `name`:
  `DataGoogleWorkbenchInstanceIamPolicy.name`.

#### `terradart_google/workstations.dart`

- `GoogleComputeImage`, `id`:
  `WorkstationsWorkstationConfigEphemeralDirectoriesGcePd.sourceImage`.
- `GoogleComputeSnapshot`, `id`:
  `WorkstationsWorkstationConfigEphemeralDirectoriesGcePd.sourceSnapshot`,
  `WorkstationsWorkstationConfigGceHd.sourceSnapshot`,
  `WorkstationsWorkstationConfigPersistentDirectoriesGcePd.sourceSnapshot`.
- `GoogleServiceAccount`, `email`:
  `WorkstationsWorkstationConfigEncryptionKey.kmsKeyServiceAccount`.
- `GoogleWorkstationsWorkstation`, `workstation_id`:
  `DataGoogleWorkstationsWorkstationIamPolicy.workstationId`.
- `GoogleWorkstationsWorkstationCluster`, `workstation_cluster_id`:
  `DataGoogleWorkstationsWorkstationConfigIamPolicy.workstationClusterId`,
  `DataGoogleWorkstationsWorkstationIamPolicy.workstationClusterId`,
  `GoogleWorkstationsWorkstation.workstationClusterId`,
  `GoogleWorkstationsWorkstationConfig.workstationClusterId`.
- `GoogleWorkstationsWorkstationConfig`, `workstation_config_id`:
  `DataGoogleWorkstationsWorkstationConfigIamPolicy.workstationConfigId`,
  `DataGoogleWorkstationsWorkstationIamPolicy.workstationConfigId`,
  `GoogleWorkstationsWorkstation.workstationConfigId`.

#### `terradart_google_beta/active_directory.dart`

- `GoogleActiveDirectoryDomain`, `name`:
  `GoogleActiveDirectoryPeering.domainResource`.

#### `terradart_google_beta/api_gateway.dart`

- `GoogleApiGatewayApi`, `api_id`: `GoogleApiGatewayApiConfig.api`.
- `GoogleApiGatewayApiConfig`, `id`: `GoogleApiGatewayGateway.apiConfig`.

#### `terradart_google_beta/bigquery.dart`

- `GoogleBigqueryAnalyticsHubDataExchange`, `data_exchange_id`:
  `GoogleBigqueryAnalyticsHubDataExchangeSubscription.dataExchangeId`.

#### `terradart_google_beta/ces.dart`

- `GoogleCesAgent`, `id`: `CesEvaluationAgentTransfer.targetAgent`,
  `CesEvaluationExpectationAgentTransfer.targetAgent`.
- `GoogleCesTool`, `id`: `CesEvaluationExpectationMockToolResponse.tool`,
  `CesEvaluationExpectedToolCall.tool`, `CesEvaluationMockToolResponse.tool`,
  `CesEvaluationToolCall.tool`, `CesEvaluationToolResponse.tool`,
  `CesEvaluationToolResponsesToolResponses.tool`.

#### `terradart_google_beta/compute.dart`

- `GoogleComputeMachineImage`, `self_link`:
  `GoogleComputeInstanceFromMachineImage.sourceMachineImage`.
- `GoogleComputeNetworkAttachment`, `self_link`:
  `ComputeInstanceFromMachineImageNetworkInterface.networkAttachment`.
- `GoogleServiceAccount`, `email`:
  `ComputeInstanceFromMachineImageSourceMachineImageEncryptionKey.kmsKeyServiceAccount`,
  `ComputeMachineImageEncryptionKey.kmsKeyServiceAccount`.
- `GoogleTagsTagValue`, `id`:
  `ComputeRegionNetworkPolicyTrafficClassificationRuleTargetSecureTags.name`.

#### `terradart_google_beta/container.dart`

- `GoogleGkeHubMembership`, `membership_id`:
  `GoogleGkeHubMembershipRbacRoleBinding.membershipId`.

#### `terradart_google_beta/firebase.dart`

- `GoogleEventarcChannel`, `id`:
  `FirebaseExtensionsInstanceConfig.eventarcChannel`.
- `GoogleFirebaseAiLogicPromptTemplate`, `template_id`:
  `GoogleFirebaseAiLogicPromptTemplateLock.templateId`.
- `GoogleFirebaseHostingChannel`, `channel_id`:
  `GoogleFirebaseHostingRelease.channelId`.
- `GoogleFirebaseHostingSite`, `site_id`:
  `GoogleFirebaseHostingChannel.siteId`,
  `GoogleFirebaseHostingCustomDomain.siteId`,
  `GoogleFirebaseHostingRelease.siteId`, `GoogleFirebaseHostingVersion.siteId`.
- `GoogleFirebaseWebApp`, `app_id`: `GoogleFirebaseHostingSite.appId`.
- `GoogleStorageBucket`, `name`: `GoogleFirebaseStorageBucket.bucketId`.

#### `terradart_google_beta/network.dart`

- `GoogleNetworkSecuritySacRealm`, `id`:
  `GoogleNetworkSecuritySacAttachment.sacRealm`.

#### `terradart_google_beta/os_config.dart`

- `GoogleComputeInstance`, `id`: `OsConfigGuestPoliciesAssignment.instances`.

#### `terradart_google_beta/runtimeconfig.dart`

- `GoogleRuntimeconfigConfig`, `name`: `GoogleRuntimeconfigVariable.parent`.

#### `terradart_google_beta/tpu.dart`

- `GoogleComputeDisk`, `id`: `TpuV2VmDataDisks.sourceDisk`.

### AWS inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_aws`).** 2031 inputs of `terradart_aws` that took a
`TfArg<String>` or a `TfArg<List<String>>` now take the `ref` of the resource
they name, or of the data source that reads it. To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `AwsApigatewayv2Route('get', apiId: AwsApigatewayv2Api('items', ...).id, ...)` | `AwsApigatewayv2Route('get', apiId: AwsApigatewayv2Api('items', ...).ref, ...)` |
| `AwsApigatewayv2Route('get', apiId: TfArg.variable('api_id'), ...)` | `AwsApigatewayv2Route('get', apiId: .variable('api_id'), ...)` |
| `AwsApigatewayv2Route('get', apiId: AwsApigatewayv2Api('items', ...).arn, ...)` | `AwsApigatewayv2Route('get', apiId: .arg(AwsApigatewayv2Api('items', ...).arn), ...)` |
| `AwsAcmCertificateValidation('site', validationRecordFqdns: .literal([AwsRoute53Record('cert', ...).fqdn.interpolation]), ...)` | `AwsAcmCertificateValidation('site', validationRecordFqdns: .literal([AwsRoute53Record('cert', ...).ref]), ...)` |
| `AwsAcmCertificateValidation('site', validationRecordFqdns: .literal(['_abc.example.com']), ...)` | `AwsAcmCertificateValidation('site', validationRecordFqdns: .literal([.literal('_abc.example.com')]), ...)` |
| `const Apigatewayv2DomainNameConfiguration(certificateArn: .literal('arn:aws:acm:...'), endpointType: .regional, securityPolicy: .tls12)` | `Apigatewayv2DomainNameConfiguration(certificateArn: .literal('arn:aws:acm:...'), endpointType: .regional, securityPolicy: .tls12)` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_aws/accessanalyzer.dart`

- `AwsAccessanalyzerAnalyzer`, `analyzer_name`:
  `AwsAccessanalyzerArchiveRule.analyzerName`.

#### `terradart_aws/accountaccess.dart`

- `AwsAccountaccessApplication`, `arn`:
  `AwsAccountaccessEntitlement.applicationArn`,
  `DataAwsAccountaccessEntitlements.applicationArn`.

#### `terradart_aws/acm.dart`

- `AwsAcmpcaCertificateAuthority`, `arn`:
  `AwsAcmCertificate.certificateAuthorityArn`.
- `AwsRoute53Record`, `fqdn`:
  `AwsAcmCertificateValidation.validationRecordFqdns`.

#### `terradart_aws/acmpca.dart`

- `AwsAcmpcaCertificateAuthority`, `arn`:
  `AwsAcmpcaCertificate.certificateAuthorityArn`,
  `AwsAcmpcaCertificateAuthorityCertificate.certificateAuthorityArn`,
  `AwsAcmpcaPermission.certificateAuthorityArn`,
  `DataAwsAcmpcaCertificate.certificateAuthorityArn`.

#### `terradart_aws/amplify.dart`

- `AwsAcmCertificate`, `arn`:
  `AmplifyDomainAssociationCertificateSettings.customCertificateArn`.
- `AwsAmplifyApp`, `id`: `AwsAmplifyBackendEnvironment.appId`,
  `AwsAmplifyBranch.appId`, `AwsAmplifyDomainAssociation.appId`,
  `AwsAmplifyWebhook.appId`.
- `AwsAmplifyBackendEnvironment`, `arn`:
  `AwsAmplifyBranch.backendEnvironmentArn`.
- `AwsAmplifyBranch`, `branch_name`:
  `AmplifyDomainAssociationSubDomain.branchName`,
  `AwsAmplifyWebhook.branchName`.
- `AwsIamRole`, `arn`: `AwsAmplifyApp.computeRoleArn`.

#### `terradart_aws/api_gateway.dart`

- `AwsAcmCertificate`, `arn`: `AwsApiGatewayDomainName.certificateArn`,
  `AwsApiGatewayDomainName.ownershipVerificationCertificateArn`,
  `AwsApiGatewayDomainName.regionalCertificateArn`.
- `AwsApiGatewayApiKey`, `id`: `AwsApiGatewayUsagePlanKey.keyId`.
- `AwsApiGatewayAuthorizer`, `id`: `AwsApiGatewayMethod.authorizerId`.
- `AwsApiGatewayDeployment`, `id`:
  `ApiGatewayStageCanarySettings.deploymentId`,
  `AwsApiGatewayStage.deploymentId`.
- `AwsApiGatewayDomainName`, `arn`:
  `AwsApiGatewayDomainNameAccessAssociation.domainNameArn`.
- `AwsApiGatewayDomainName`, `domain_name`:
  `AwsApiGatewayBasePathMapping.domainName`.
- `AwsApiGatewayDomainName`, `domain_name_id`:
  `AwsApiGatewayBasePathMapping.domainNameId`.
- `AwsApiGatewayRequestValidator`, `id`:
  `AwsApiGatewayMethod.requestValidatorId`.
- `AwsApiGatewayRestApi`, `id`: `ApiGatewayUsagePlanApiStages.apiId`,
  `AwsApiGatewayAuthorizer.restApiId`, `AwsApiGatewayBasePathMapping.apiId`,
  `AwsApiGatewayDeployment.restApiId`,
  `AwsApiGatewayDocumentationPart.restApiId`,
  `AwsApiGatewayDocumentationVersion.restApiId`,
  `AwsApiGatewayGatewayResponse.restApiId`,
  `AwsApiGatewayIntegration.restApiId`,
  `AwsApiGatewayIntegrationResponse.restApiId`,
  `AwsApiGatewayMethod.restApiId`, `AwsApiGatewayMethodResponse.restApiId`,
  `AwsApiGatewayMethodSettings.restApiId`, `AwsApiGatewayModel.restApiId`,
  `AwsApiGatewayRequestValidator.restApiId`, `AwsApiGatewayResource.restApiId`,
  `AwsApiGatewayRestApiPolicy.restApiId`, `AwsApiGatewayRestApiPut.restApiId`,
  `AwsApiGatewayStage.restApiId`, `DataAwsApiGatewayAuthorizer.restApiId`,
  `DataAwsApiGatewayAuthorizers.restApiId`,
  `DataAwsApiGatewayExport.restApiId`, `DataAwsApiGatewayResource.restApiId`,
  `DataAwsApiGatewaySdk.restApiId`.
- `AwsApiGatewayStage`, `stage_name`: `ApiGatewayUsagePlanApiStages.stage`,
  `AwsApiGatewayBasePathMapping.stageName`,
  `AwsApiGatewayMethodSettings.stageName`, `DataAwsApiGatewayExport.stageName`,
  `DataAwsApiGatewaySdk.stageName`.
- `AwsApiGatewayUsagePlan`, `id`: `AwsApiGatewayUsagePlanKey.usagePlanId`.
- `AwsCognitoUserPool`, `arn`: `AwsApiGatewayAuthorizer.providerArns`.
- `AwsIamRole`, `arn`: `AwsApiGatewayAccount.cloudwatchRoleArn`,
  `AwsApiGatewayAuthorizer.authorizerCredentials`,
  `AwsApiGatewayIntegration.credentials`.
- `AwsLambdaFunction`, `invoke_arn`: `AwsApiGatewayAuthorizer.authorizerUri`.
- `AwsLb`, `arn`: `AwsApiGatewayIntegration.integrationTarget`.
- `AwsS3Object`, `version_id`:
  `ApiGatewayDomainNameMutualTlsAuthentication.truststoreVersion`.
- `AwsVpcEndpoint`, `id`:
  `ApiGatewayRestApiEndpointConfiguration.vpcEndpointIds`,
  `AwsApiGatewayDomainNameAccessAssociation.accessAssociationSource`.

#### `terradart_aws/apigatewayv2.dart`

- `AwsAcmCertificate`, `arn`:
  `Apigatewayv2DomainNameConfiguration.certificateArn`,
  `Apigatewayv2DomainNameConfiguration.ownershipVerificationCertificateArn`.
- `AwsApiGatewayClientCertificate`, `id`:
  `AwsApigatewayv2Stage.clientCertificateId`.
- `AwsApiGatewayRestApi`, `id`: `Apigatewayv2RoutingRuleInvokeApi.apiId`.
- `AwsApiGatewayStage`, `stage_name`: `Apigatewayv2RoutingRuleInvokeApi.stage`.
- `AwsApigatewayv2Api`, `id`: `AwsApigatewayv2ApiMapping.apiId`,
  `AwsApigatewayv2Authorizer.apiId`, `AwsApigatewayv2Deployment.apiId`,
  `AwsApigatewayv2Integration.apiId`,
  `AwsApigatewayv2IntegrationResponse.apiId`, `AwsApigatewayv2Model.apiId`,
  `AwsApigatewayv2Route.apiId`, `AwsApigatewayv2RouteResponse.apiId`,
  `AwsApigatewayv2Stage.apiId`, `DataAwsApigatewayv2Export.apiId`.
- `AwsApigatewayv2Authorizer`, `id`: `AwsApigatewayv2Route.authorizerId`.
- `AwsApigatewayv2Deployment`, `id`: `AwsApigatewayv2Stage.deploymentId`.
- `AwsApigatewayv2DomainName`, `id`: `AwsApigatewayv2ApiMapping.domainName`.
- `AwsApigatewayv2Integration`, `id`:
  `AwsApigatewayv2IntegrationResponse.integrationId`.
- `AwsApigatewayv2Route`, `id`: `AwsApigatewayv2RouteResponse.routeId`.
- `AwsApigatewayv2Route`, `route_key`:
  `Apigatewayv2StageRouteSettings.routeKey`.
- `AwsApigatewayv2Stage`, `id`: `AwsApigatewayv2ApiMapping.stage`.
- `AwsApigatewayv2Stage`, `name`: `DataAwsApigatewayv2Export.stageName`.
- `AwsCloudwatchLogGroup`, `arn`:
  `Apigatewayv2StageAccessLogSettings.destinationArn`.
- `AwsIamRole`, `arn`: `AwsApigatewayv2Authorizer.authorizerCredentialsArn`.
- `AwsLambdaFunction`, `invoke_arn`: `AwsApigatewayv2Authorizer.authorizerUri`.
- `AwsS3Object`, `version_id`:
  `Apigatewayv2DomainNameMutualTlsAuthentication.truststoreVersion`.

#### `terradart_aws/appconfig.dart`

- `AwsAppconfigApplication`, `id`:
  `AwsAppconfigConfigurationProfile.applicationId`,
  `AwsAppconfigDeployment.applicationId`,
  `AwsAppconfigEnvironment.applicationId`,
  `AwsAppconfigHostedConfigurationVersion.applicationId`,
  `DataAwsAppconfigConfigurationProfile.applicationId`,
  `DataAwsAppconfigConfigurationProfiles.applicationId`,
  `DataAwsAppconfigEnvironment.applicationId`,
  `DataAwsAppconfigEnvironments.applicationId`.
- `AwsAppconfigConfigurationProfile`, `configuration_profile_id`:
  `AwsAppconfigDeployment.configurationProfileId`,
  `AwsAppconfigHostedConfigurationVersion.configurationProfileId`.
- `AwsAppconfigDeploymentStrategy`, `id`:
  `AwsAppconfigDeployment.deploymentStrategyId`.
- `AwsAppconfigEnvironment`, `environment_id`:
  `AwsAppconfigDeployment.environmentId`.
- `AwsAppconfigExtension`, `arn`:
  `AwsAppconfigExtensionAssociation.extensionArn`.
- `AwsCloudwatchMetricAlarm`, `arn`: `AppconfigEnvironmentMonitor.alarmArn`.
- `AwsIamRole`, `arn`: `AppconfigEnvironmentMonitor.alarmRoleArn`.

#### `terradart_aws/appfabric.dart`

- `AwsAppfabricAppAuthorization`, `arn`:
  `AwsAppfabricAppAuthorizationConnection.appAuthorizationArn`.
- `AwsAppfabricAppBundle`, `arn`: `AwsAppfabricAppAuthorization.appBundleArn`,
  `AwsAppfabricAppAuthorizationConnection.appBundleArn`,
  `AwsAppfabricIngestion.appBundleArn`,
  `AwsAppfabricIngestionDestination.appBundleArn`.
- `AwsAppfabricIngestion`, `arn`:
  `AwsAppfabricIngestionDestination.ingestionArn`.
- `AwsKinesisFirehoseDeliveryStream`, `name`:
  `AppfabricIngestionDestinationFirehoseStream.streamName`.
- `AwsKmsKey`, `arn`: `AwsAppfabricAppBundle.customerManagedKeyArn`.

#### `terradart_aws/appflow.dart`

- `AwsIamRole`, `arn`:
  `AppflowConnectorProfilePropertiesRedshift.dataApiRoleArn`.
- `AwsRedshiftCluster`, `cluster_identifier`:
  `AppflowConnectorProfilePropertiesRedshift.clusterIdentifier`.

#### `terradart_aws/applicationinsights.dart`

- `AwsResourcegroupsGroup`, `name`:
  `AwsApplicationinsightsApplication.resourceGroupName`.

#### `terradart_aws/appmesh.dart`

- `AwsAcmCertificate`, `arn`: `AppmeshVirtualGatewayAcm.certificateArn`,
  `AppmeshVirtualNodeAcm.certificateArn`.
- `AwsAcmpcaCertificateAuthority`, `arn`:
  `AppmeshVirtualNodeTrustAcm.certificateAuthorityArns`.
- `AwsAppmeshMesh`, `id`: `AwsAppmeshRoute.meshName`,
  `AwsAppmeshVirtualRouter.meshName`, `DataAwsAppmeshRoute.meshName`.
- `AwsAppmeshMesh`, `name`: `AwsAppmeshGatewayRoute.meshName`,
  `DataAwsAppmeshGatewayRoute.meshName`,
  `DataAwsAppmeshVirtualGateway.meshName`,
  `DataAwsAppmeshVirtualNode.meshName`, `DataAwsAppmeshVirtualRouter.meshName`,
  `DataAwsAppmeshVirtualService.meshName`.
- `AwsAppmeshVirtualGateway`, `name`:
  `AwsAppmeshGatewayRoute.virtualGatewayName`,
  `DataAwsAppmeshGatewayRoute.virtualGatewayName`.
- `AwsAppmeshVirtualNode`, `name`: `AppmeshRouteWeightedTarget.virtualNode`,
  `AppmeshVirtualServiceVirtualNode.virtualNodeName`.
- `AwsAppmeshVirtualRouter`, `name`:
  `AppmeshVirtualServiceVirtualRouter.virtualRouterName`,
  `AwsAppmeshRoute.virtualRouterName`, `DataAwsAppmeshRoute.virtualRouterName`.
- `AwsAppmeshVirtualService`, `name`:
  `AppmeshGatewayRouteVirtualService.virtualServiceName`.
- `AwsServiceDiscoveryHttpNamespace`, `name`:
  `AppmeshVirtualNodeAwsCloudMap.namespaceName`.

#### `terradart_aws/apprunner.dart`

- `AwsApprunnerAutoScalingConfigurationVersion`, `arn`:
  `AwsApprunnerDefaultAutoScalingConfigurationVersion.autoScalingConfigurationArn`,
  `AwsApprunnerService.autoScalingConfigurationArn`.
- `AwsApprunnerConnection`, `arn`:
  `ApprunnerServiceAuthenticationConfiguration.connectionArn`.
- `AwsApprunnerObservabilityConfiguration`, `arn`:
  `ApprunnerServiceObservabilityConfiguration.observabilityConfigurationArn`.
- `AwsApprunnerService`, `arn`:
  `AwsApprunnerCustomDomainAssociation.serviceArn`,
  `AwsApprunnerDeployment.serviceArn`,
  `AwsApprunnerVpcIngressConnection.serviceArn`.
- `AwsApprunnerVpcConnector`, `arn`:
  `ApprunnerServiceEgressConfiguration.vpcConnectorArn`.
- `AwsIamRole`, `arn`: `ApprunnerServiceInstanceConfiguration.instanceRoleArn`.
- `AwsVpcEndpoint`, `id`:
  `ApprunnerVpcIngressConnectionIngressVpcConfiguration.vpcEndpointId`.

#### `terradart_aws/appstream.dart`

- `AwsAcmpcaCertificateAuthority`, `arn`:
  `AppstreamDirectoryConfigCertificateBasedAuthProperties.certificateAuthorityArn`.
- `AwsAppstreamFleet`, `name`: `AwsAppstreamFleetStackAssociation.fleetName`.
- `AwsAppstreamStack`, `name`: `AwsAppstreamFleetStackAssociation.stackName`,
  `AwsAppstreamUserStackAssociation.stackName`.
- `AwsAppstreamUser`, `user_name`: `AwsAppstreamUserStackAssociation.userName`.

#### `terradart_aws/appsync.dart`

- `AwsAcmCertificate`, `arn`: `AwsAppsyncDomainName.certificateArn`.
- `AwsAppsyncApi`, `api_id`: `AwsAppsyncChannelNamespace.apiId`.
- `AwsAppsyncDomainName`, `domain_name`:
  `AwsAppsyncDomainNameApiAssociation.domainName`.
- `AwsAppsyncFunction`, `function_id`:
  `AppsyncResolverPipelineConfig.functions`.
- `AwsAppsyncGraphqlApi`, `id`:
  `AppsyncSourceApiAssociationMergedApiId.mergedApiId`,
  `AppsyncSourceApiAssociationSourceApiId.sourceApiId`,
  `AwsAppsyncApiCache.apiId`, `AwsAppsyncApiKey.apiId`,
  `AwsAppsyncDomainNameApiAssociation.apiId`, `AwsAppsyncFunction.apiId`,
  `AwsAppsyncResolver.apiId`, `AwsAppsyncType.apiId`.
- `AwsCloudwatchEventBus`, `arn`:
  `AppsyncDatasourceEventBridgeConfig.eventBusArn`.
- `AwsCognitoUserPool`, `id`: `AppsyncApiCognitoConfig.userPoolId`,
  `AppsyncGraphqlApiAdditionalAuthenticationProviderUserPoolConfig.userPoolId`,
  `AppsyncGraphqlApiUserPoolConfig.userPoolId`.
- `AwsDynamodbTable`, `name`:
  `AppsyncDatasourceDeltaSyncConfig.deltaSyncTableName`,
  `AppsyncDatasourceDynamodbConfig.tableName`.
- `AwsIamRole`, `arn`: `AppsyncApiLogConfig.cloudwatchLogsRoleArn`,
  `AppsyncGraphqlApiLogConfig.cloudwatchLogsRoleArn`,
  `AwsAppsyncGraphqlApi.mergedApiExecutionRoleArn`.
- `AwsLambdaFunction`, `arn`: `AppsyncApiLambdaAuthorizerConfig.authorizerUri`,
  `AppsyncGraphqlApiLambdaAuthorizerConfig.authorizerUri`.
- `AwsRdsCluster`, `id`:
  `AppsyncDatasourceHttpEndpointConfig.dbClusterIdentifier`.
- `AwsSecretsmanagerSecret`, `arn`:
  `AppsyncDatasourceHttpEndpointConfig.awsSecretStoreArn`.

#### `terradart_aws/arcregionswitch.dart`

- `AwsArcregionswitchPlan`, `arn`:
  `DataAwsArcregionswitchRoute53HealthChecks.planArn`.
- `AwsAutoscalingGroup`, `arn`: `ArcregionswitchPlanAsg.arn`.
- `AwsEcsCluster`, `arn`: `ArcregionswitchPlanService.clusterArn`.
- `AwsEcsService`, `arn`: `ArcregionswitchPlanService.serviceArn`.
- `AwsIamRole`, `arn`:
  `ArcregionswitchPlanExecutionApprovalConfig.approvalRole`,
  `AwsArcregionswitchPlan.executionRole`.
- `AwsLambdaFunction`, `arn`: `ArcregionswitchPlanLambda.arn`.
- `AwsRoute53Record`, `name`:
  `ArcregionswitchPlanRoute53HealthCheckConfig.recordName`.
- `AwsRoute53Zone`, `zone_id`:
  `ArcregionswitchPlanRoute53HealthCheckConfig.hostedZoneId`.
- `AwsS3Bucket`, `bucket`: `ArcregionswitchPlanS3Configuration.bucketPath`.

#### `terradart_aws/arczonalshift.dart`

- `AwsCloudwatchMetricAlarm`, `arn`:
  `ArczonalshiftZonalAutoshiftConfigurationBlockingAlarms.alarmIdentifier`,
  `ArczonalshiftZonalAutoshiftConfigurationOutcomeAlarms.alarmIdentifier`.

#### `terradart_aws/athena.dart`

- `AwsAthenaDatabase`, `name`: `AwsAthenaNamedQuery.database`.
- `AwsAthenaWorkgroup`, `id`: `AwsAthenaDatabase.workgroup`,
  `AwsAthenaNamedQuery.workgroup`, `DataAwsAthenaNamedQuery.workgroup`.
- `AwsAthenaWorkgroup`, `name`: `AwsAthenaPreparedStatement.workgroup`.
- `AwsIamRole`, `arn`: `AthenaWorkgroupConfiguration.executionRole`.

#### `terradart_aws/auditmanager.dart`

- `AwsAuditmanagerAssessment`, `id`:
  `AwsAuditmanagerAssessmentDelegation.assessmentId`,
  `AwsAuditmanagerAssessmentReport.assessmentId`.
- `AwsAuditmanagerControl`, `id`: `AuditmanagerFrameworkControls.id`.
- `AwsAuditmanagerFramework`, `id`: `AwsAuditmanagerAssessment.frameworkId`,
  `AwsAuditmanagerFrameworkShare.frameworkId`.

#### `terradart_aws/autoscaling.dart`

- `AwsAutoscalingGroup`, `id`: `AwsAutoscalingAttachment.autoscalingGroupName`,
  `AwsAutoscalingTrafficSourceAttachment.autoscalingGroupName`.
- `AwsAutoscalingGroup`, `name`: `AwsAutoscalingGroupTag.autoscalingGroupName`,
  `AwsAutoscalingLifecycleHook.autoscalingGroupName`,
  `AwsAutoscalingNotification.groupNames`,
  `AwsAutoscalingPolicy.autoscalingGroupName`,
  `AwsAutoscalingSchedule.autoscalingGroupName`.
- `AwsEc2CapacityReservation`, `id`:
  `AutoscalingGroupCapacityReservationTargetCapacityReservationIds.capacityReservationIds`.
- `AwsElb`, `id`: `AutoscalingAttachmentTargetElb.elb`.
- `AwsIamInstanceProfile`, `name`: `AwsLaunchConfiguration.iamInstanceProfile`.
- `AwsIamRole`, `arn`: `AwsAutoscalingGroup.serviceLinkedRoleArn`.
- `AwsLaunchConfiguration`, `name`:
  `AutoscalingGroupInstanceSourceLaunchConfiguration.launchConfiguration`.
- `AwsLaunchTemplate`, `id`: `AutoscalingGroupIdentifierId.id`,
  `AutoscalingGroupLaunchTemplateSpecification.launchTemplateId`.
- `AwsLaunchTemplate`, `name`: `AutoscalingGroupIdentifierName.name`,
  `AutoscalingGroupLaunchTemplateSpecification.launchTemplateName`.
- `AwsLbTargetGroup`, `arn`:
  `AutoscalingAttachmentTargetLbTargetGroupArn.lbTargetGroupArn`,
  `AwsAutoscalingGroup.targetGroupArns`.
- `AwsResourcegroupsGroup`, `arn`:
  `AutoscalingGroupCapacityReservationTargetCapacityReservationResourceGroupArns.capacityReservationResourceGroupArns`.
- `AwsSqsQueue`, `arn`: `AwsAutoscalingLifecycleHook.notificationTargetArn`.
- `AwsSubnet`, `id`:
  `AutoscalingGroupPlacementVpcZoneIdentifier.vpcZoneIdentifier`.

#### `terradart_aws/backup.dart`

- `AwsBackupLogicallyAirGappedVault`, `arn`:
  `BackupPlanRule.targetLogicallyAirGappedBackupVaultArn`.
- `AwsBackupPlan`, `id`: `AwsBackupSelection.planId`,
  `DataAwsBackupSelection.planId`.
- `AwsBackupRestoreTestingPlan`, `name`:
  `AwsBackupRestoreTestingSelection.restoreTestingPlanName`.
- `AwsBackupVault`, `arn`: `BackupPlanCopyAction.destinationVaultArn`.
- `AwsBackupVault`, `name`: `AwsBackupVaultLockConfiguration.backupVaultName`,
  `AwsBackupVaultNotifications.backupVaultName`,
  `AwsBackupVaultPolicy.backupVaultName`, `BackupPlanRule.targetVaultName`.
- `AwsIamRole`, `arn`: `BackupPlanScanSetting.scannerRoleArn`.

#### `terradart_aws/batch.dart`

- `AwsAmi`, `id`: `BatchComputeEnvironmentComputeResources.imageId`,
  `BatchComputeEnvironmentEc2Configuration.imageIdOverride`.
- `AwsBatchComputeEnvironment`, `arn`:
  `BatchJobQueueComputeEnvironmentOrder.computeEnvironment`.
- `AwsBatchSchedulingPolicy`, `arn`: `AwsBatchJobQueue.schedulingPolicyArn`.
- `AwsEksCluster`, `arn`:
  `BatchComputeEnvironmentEksConfiguration.eksClusterArn`.
- `AwsIamInstanceProfile`, `arn`:
  `BatchComputeEnvironmentComputeResources.instanceRole`.
- `AwsIamRole`, `arn`:
  `BatchComputeEnvironmentComputeResources.spotIamFleetRole`.
- `AwsKeyPair`, `id`: `BatchComputeEnvironmentComputeResources.ec2KeyPair`.
- `AwsLaunchTemplate`, `id`:
  `BatchComputeEnvironmentIdentifierLaunchTemplateId.launchTemplateId`.
- `AwsLaunchTemplate`, `name`:
  `BatchComputeEnvironmentIdentifierLaunchTemplateName.launchTemplateName`.
- `AwsPlacementGroup`, `name`:
  `BatchComputeEnvironmentComputeResources.placementGroup`.

#### `terradart_aws/bedrock.dart`

- `AwsBedrockGuardrail`, `guardrail_arn`:
  `AwsBedrockEnforcedGuardrailConfiguration.guardrailArn`,
  `AwsBedrockGuardrailVersion.guardrailArn`.
- `AwsKmsKey`, `arn`: `AwsBedrockCustomModel.customModelKmsKeyId`.

#### `terradart_aws/bedrockagent.dart`

- `AwsBedrockagentAgent`, `agent_id`:
  `AwsBedrockagentAgentActionGroup.agentId`,
  `AwsBedrockagentAgentAlias.agentId`,
  `AwsBedrockagentAgentCollaborator.agentId`,
  `DataAwsBedrockagentAgentVersions.agentId`.
- `AwsBedrockagentAgent`, `id`:
  `AwsBedrockagentAgentKnowledgeBaseAssociation.agentId`.
- `AwsBedrockagentAgentAlias`, `agent_alias_arn`:
  `BedrockagentAgentCollaboratorAgentDescriptor.aliasArn`,
  `BedrockagentPromptAgent.agentIdentifier`.
- `AwsBedrockagentKnowledgeBase`, `id`:
  `AwsBedrockagentAgentKnowledgeBaseAssociation.knowledgeBaseId`,
  `AwsBedrockagentDataSource.knowledgeBaseId`.
- `AwsBedrockagentPrompt`, `arn`: `BedrockagentFlowResource.promptArn`.
- `AwsIamRole`, `arn`: `AwsBedrockagentAgent.agentResourceRoleArn`.
- `AwsKmsKey`, `arn`: `AwsBedrockagentAgent.customerEncryptionKeyArn`,
  `AwsBedrockagentFlow.customerEncryptionKeyArn`,
  `AwsBedrockagentPrompt.customerEncryptionKeyArn`.
- `AwsLambdaFunction`, `arn`: `BedrockagentAgentActionGroupExecutor.lambda`.
- `AwsNeptunegraphGraph`, `arn`:
  `BedrockagentKnowledgeBaseNeptuneAnalyticsConfiguration.graphArn`.
- `AwsOpensearchDomain`, `arn`:
  `BedrockagentKnowledgeBaseOpensearchManagedClusterConfiguration.domainArn`.
- `AwsOpensearchserverlessCollection`, `arn`:
  `BedrockagentKnowledgeBaseOpensearchServerlessConfiguration.collectionArn`.
- `AwsRdsCluster`, `arn`:
  `BedrockagentKnowledgeBaseRdsConfiguration.resourceArn`.
- `AwsRdsCluster`, `database_name`:
  `BedrockagentKnowledgeBaseRdsConfiguration.databaseName`.
- `AwsRedshiftCluster`, `cluster_identifier`:
  `BedrockagentKnowledgeBaseProvisionedConfiguration.clusterIdentifier`.
- `AwsRedshiftserverlessWorkgroup`, `arn`:
  `BedrockagentKnowledgeBaseServerlessConfiguration.workgroupArn`.
- `AwsS3Object`, `key`: `BedrockagentAgentActionGroupS3.s3ObjectKey`.
- `AwsS3vectorsIndex`, `index_arn`:
  `BedrockagentKnowledgeBaseS3VectorsConfiguration.indexArn`.
- `AwsS3vectorsIndex`, `index_name`:
  `BedrockagentKnowledgeBaseS3VectorsConfiguration.indexName`.
- `AwsS3vectorsVectorBucket`, `vector_bucket_arn`:
  `BedrockagentKnowledgeBaseS3VectorsConfiguration.vectorBucketArn`.

#### `terradart_aws/bedrockagentcore.dart`

- `AwsApiGatewayRestApi`, `id`:
  `BedrockagentcoreGatewayTargetApiGateway.restApiId`.
- `AwsApiGatewayStage`, `stage_name`:
  `BedrockagentcoreGatewayTargetApiGateway.stage`.
- `AwsBedrockagentcoreAgentRuntime`, `agent_runtime_arn`:
  `BedrockagentcoreGatewayTargetAgentcoreRuntime.arn`.
- `AwsBedrockagentcoreAgentRuntime`, `agent_runtime_id`:
  `AwsBedrockagentcoreAgentRuntimeEndpoint.agentRuntimeId`.
- `AwsBedrockagentcoreApiKeyCredentialProvider`, `credential_provider_arn`:
  `BedrockagentcoreGatewayTargetApiKey.providerArn`.
- `AwsBedrockagentcoreGateway`, `gateway_id`:
  `AwsBedrockagentcoreGatewayRule.gatewayIdentifier`,
  `AwsBedrockagentcoreGatewayTarget.gatewayIdentifier`.
- `AwsBedrockagentcoreGatewayTarget`, `name`:
  `BedrockagentcoreGatewayRuleStaticRoute.targetName`,
  `BedrockagentcoreGatewayRuleWeightedRouteTrafficSplit.targetName`.
- `AwsBedrockagentcoreMemory`, `arn`:
  `BedrockagentcoreHarnessAgentcoreMemoryConfiguration.arn`.
- `AwsBedrockagentcoreMemory`, `id`:
  `AwsBedrockagentcoreMemoryStrategy.memoryId`.
- `AwsBedrockagentcoreOauth2CredentialProvider`, `credential_provider_arn`:
  `BedrockagentcoreGatewayTargetOauth.providerArn`.
- `AwsBedrockagentcorePolicyEngine`, `policy_engine_arn`:
  `BedrockagentcoreGatewayPolicyEngineConfiguration.arn`.
- `AwsBedrockagentcorePolicyEngine`, `policy_engine_id`:
  `AwsBedrockagentcorePolicy.policyEngineId`.
- `AwsCloudwatchLogGroup`, `name`:
  `BedrockagentcoreOnlineEvaluationConfigCloudwatchLogs.logGroupNames`.
- `AwsEfsAccessPoint`, `arn`:
  `BedrockagentcoreHarnessEfsAccessPoint.accessPointArn`.
- `AwsIamRole`, `arn`: `AwsBedrockagentcoreMemory.memoryExecutionRoleArn`,
  `AwsBedrockagentcoreMemoryStrategy.memoryExecutionRoleArn`,
  `AwsBedrockagentcoreOnlineEvaluationConfig.evaluationExecutionRoleArn`.
- `AwsKinesisStream`, `arn`: `BedrockagentcoreMemoryKinesis.dataStreamArn`.
- `AwsLambdaFunction`, `arn`: `BedrockagentcoreGatewayLambda.arn`.
- `AwsS3Bucket`, `bucket`:
  `BedrockagentcoreMemoryStrategyInvocationConfiguration.payloadDeliveryBucketName`.
- `AwsS3filesAccessPoint`, `arn`:
  `BedrockagentcoreHarnessS3FilesAccessPoint.accessPointArn`.
- `AwsSecretsmanagerSecret`, `id`:
  `BedrockagentcoreApiKeyCredentialProviderApiKeySecretConfig.secretId`.
- `AwsSecretsmanagerSecretVersion`, `arn`:
  `BedrockagentcoreBrowserSecretsManager.secretArn`,
  `BedrockagentcoreCodeInterpreterSecretsManager.secretArn`.
- `AwsVpc`, `id`:
  `BedrockagentcoreAgentRuntimeManagedVpcResource.vpcIdentifier`,
  `BedrockagentcoreGatewayTargetManagedVpcResource.vpcIdentifier`.
- `AwsVpclatticeResourceConfiguration`, `arn`:
  `BedrockagentcoreGatewayTargetSelfManagedLatticeResource.resourceConfigurationIdentifier`.

#### `terradart_aws/bedrockdataautomation.dart`

- `AwsBedrockdataautomationBlueprint`, `arn`:
  `BedrockdataautomationProjectBlueprint.blueprintArn`.
- `AwsBedrockdataautomationLibrary`, `arn`:
  `BedrockdataautomationProjectLibrary.libraryArn`.

#### `terradart_aws/budgets.dart`

- `AwsBudgetsBudget`, `name`: `AwsBudgetsBudgetAction.budgetName`.
- `AwsSnsTopic`, `arn`: `BudgetsBudgetNotification.subscriberSnsTopicArns`.

#### `terradart_aws/ce.dart`

- `AwsCeAnomalyMonitor`, `arn`: `AwsCeAnomalySubscription.monitorArnList`.
- `AwsCeCostCategory`, `id`: `CeCostCategorySplitChargeRule.source`.

#### `terradart_aws/chime.dart`

- `AwsChimeVoiceConnector`, `id`:
  `AwsChimeVoiceConnectorLogging.voiceConnectorId`,
  `AwsChimeVoiceConnectorOrigination.voiceConnectorId`,
  `AwsChimeVoiceConnectorStreaming.voiceConnectorId`,
  `AwsChimeVoiceConnectorTermination.voiceConnectorId`,
  `AwsChimeVoiceConnectorTerminationCredentials.voiceConnectorId`,
  `ChimeVoiceConnectorGroupConnector.voiceConnectorId`.
- `AwsChimesdkmediapipelinesMediaInsightsPipelineConfiguration`, `arn`:
  `ChimeVoiceConnectorStreamingMediaInsightsConfiguration.configurationArn`.

#### `terradart_aws/chimesdkmediapipelines.dart`

- `AwsIamRole`, `arn`:
  `AwsChimesdkmediapipelinesMediaInsightsPipelineConfiguration.resourceAccessRoleArn`,
  `ChimesdkmediapipelinesMediaInsightsPipelineConfigurationPostCallAnalyticsSettings.dataAccessRoleArn`.
- `AwsKinesisStream`, `arn`:
  `ChimesdkmediapipelinesMediaInsightsPipelineConfigurationKinesisDataStreamSinkConfiguration.insightsTarget`.

#### `terradart_aws/chimesdkvoice.dart`

- `AwsChimesdkvoiceSipMediaApplication`, `id`:
  `ChimesdkvoiceSipRuleTargetApplications.sipMediaApplicationId`.
- `AwsS3Bucket`, `id`: `ChimesdkvoiceGlobalSettingsVoiceConnector.cdrBucket`.

#### `terradart_aws/cleanrooms.dart`

- `AwsCleanroomsCollaboration`, `id`:
  `AwsCleanroomsMembership.collaborationId`.

#### `terradart_aws/cloud9.dart`

- `AwsCloud9EnvironmentEc2`, `id`:
  `AwsCloud9EnvironmentMembership.environmentId`.
- `AwsIamUser`, `arn`: `AwsCloud9EnvironmentMembership.userArn`.

#### `terradart_aws/cloudformation.dart`

- `AwsCloudformationStackSet`, `arn`:
  `CloudformationStackSetAutoDeployment.dependsOnStackSets`.
- `AwsCloudformationStackSet`, `name`:
  `AwsCloudformationStackInstances.stackSetName`,
  `AwsCloudformationStackSetInstance.stackSetName`.
- `AwsIamRole`, `arn`: `AwsCloudformationStackSet.administrationRoleArn`,
  `CloudformationTypeLoggingConfig.logRoleArn`.
- `AwsIamRole`, `name`: `AwsCloudformationStackSet.executionRoleName`.
- `AwsSnsTopic`, `arn`: `AwsCloudformationStack.notificationArns`.

#### `terradart_aws/cloudfront.dart`

- `AwsAcmCertificate`, `arn`: `CloudfrontDistributionTenantCertificate.arn`.
- `AwsCloudfrontConnectionFunction`, `id`:
  `CloudfrontDistributionConnectionFunctionAssociation.id`.
- `AwsCloudfrontContinuousDeploymentPolicy`, `id`:
  `AwsCloudfrontDistribution.continuousDeploymentPolicyId`.
- `AwsCloudfrontDistribution`, `domain_name`:
  `CloudfrontContinuousDeploymentPolicyStagingDistributionDnsNames.items`.
- `AwsCloudfrontDistribution`, `id`:
  `AwsCloudfrontMonitoringSubscription.distributionId`.
- `AwsCloudfrontFieldLevelEncryptionProfile`, `id`:
  `CloudfrontFieldLevelEncryptionConfigContentTypeProfilesItems.profileId`,
  `CloudfrontFieldLevelEncryptionConfigQueryArgProfilesItems.profileId`.
- `AwsCloudfrontFunction`, `arn`:
  `CloudfrontDistributionFunctionAssociation.functionArn`,
  `CloudfrontMultitenantDistributionFunctionAssociation.functionArn`.
- `AwsCloudfrontKeyGroup`, `id`:
  `CloudfrontDistributionDefaultCacheBehavior.trustedKeyGroups`.
- `AwsCloudfrontKeyValueStore`, `arn`:
  `AwsCloudfrontFunction.keyValueStoreAssociations`,
  `CloudfrontConnectionFunctionKeyValueStoreAssociation.keyValueStoreArn`.
- `AwsCloudfrontMultitenantDistribution`, `id`:
  `AwsCloudfrontDistributionTenant.distributionId`.
- `AwsCloudfrontOriginRequestPolicy`, `id`:
  `CloudfrontDistributionDefaultCacheBehavior.originRequestPolicyId`,
  `CloudfrontDistributionOrderedCacheBehavior.originRequestPolicyId`.
- `AwsCloudfrontPublicKey`, `id`: `AwsCloudfrontKeyGroup.items`,
  `CloudfrontFieldLevelEncryptionProfileItems.publicKeyId`.
- `AwsCloudfrontRealtimeLogConfig`, `arn`:
  `CloudfrontDistributionDefaultCacheBehavior.realtimeLogConfigArn`,
  `CloudfrontDistributionOrderedCacheBehavior.realtimeLogConfigArn`.
- `AwsCloudfrontResponseHeadersPolicy`, `id`:
  `CloudfrontDistributionDefaultCacheBehavior.responseHeadersPolicyId`,
  `CloudfrontDistributionOrderedCacheBehavior.responseHeadersPolicyId`.
- `AwsCloudfrontTrustStore`, `id`:
  `CloudfrontDistributionTrustStoreConfig.trustStoreId`.
- `AwsCloudfrontVpcOrigin`, `id`:
  `CloudfrontDistributionVpcOriginConfig.vpcOriginId`.
- `AwsKinesisStream`, `arn`:
  `CloudfrontRealtimeLogConfigKinesisStreamConfig.streamArn`.
- `AwsS3Object`, `key`:
  `CloudfrontTrustStoreCaCertificatesBundleS3Location.key`.
- `AwsS3Object`, `version_id`:
  `CloudfrontTrustStoreCaCertificatesBundleS3Location.version`.
- `AwsWafv2WebAcl`, `arn`: `AwsCloudfrontDistribution.webAclId`,
  `CloudfrontDistributionTenantWebAcl.arn`.

#### `terradart_aws/cloudfrontkeyvaluestore.dart`

- `AwsCloudfrontKeyValueStore`, `arn`:
  `AwsCloudfrontkeyvaluestoreKey.keyValueStoreArn`,
  `AwsCloudfrontkeyvaluestoreKeysExclusive.keyValueStoreArn`.

#### `terradart_aws/cloudhsm.dart`

- `AwsCloudhsmV2Cluster`, `cluster_id`: `AwsCloudhsmV2Hsm.clusterId`.

#### `terradart_aws/cloudsearch.dart`

- `AwsCloudsearchDomain`, `id`:
  `AwsCloudsearchDomainServiceAccessPolicy.domainName`.

#### `terradart_aws/cloudtrail.dart`

- `AwsIamRole`, `arn`: `AwsCloudtrail.cloudWatchLogsRoleArn`.
- `AwsSnsTopic`, `arn`: `AwsCloudtrail.snsTopicName`.

#### `terradart_aws/cloudwatch.dart`

- `AwsBatchJobDefinition`, `arn`:
  `CloudwatchEventTargetBatchTarget.jobDefinition`.
- `AwsCloudwatchEventBus`, `arn`: `AwsCloudwatchEventArchive.eventSourceArn`,
  `CloudwatchEventEndpointEventBus.eventBusArn`.
- `AwsCloudwatchEventBus`, `name`: `AwsCloudwatchEventBusPolicy.eventBusName`,
  `AwsCloudwatchEventPermission.eventBusName`,
  `DataAwsCloudwatchEventBuses.namePrefix`.
- `AwsCloudwatchEventConnection`, `arn`:
  `AwsCloudwatchEventApiDestination.connectionArn`.
- `AwsCloudwatchLogDeliveryDestination`, `arn`:
  `AwsCloudwatchLogDelivery.deliveryDestinationArn`.
- `AwsCloudwatchLogDeliveryDestination`, `name`:
  `AwsCloudwatchLogDeliveryDestinationPolicy.deliveryDestinationName`.
- `AwsCloudwatchLogDeliverySource`, `name`:
  `AwsCloudwatchLogDelivery.deliverySourceName`.
- `AwsCloudwatchLogDestination`, `name`:
  `AwsCloudwatchLogDestinationPolicy.destinationName`.
- `AwsCloudwatchLogGroup`, `arn`:
  `AwsCloudwatchLogAnomalyDetector.logGroupArnList`.
- `AwsCloudwatchMetricAlarm`, `alarm_name`:
  `CloudwatchAlarmMuteRuleMuteTargets.alarmNames`,
  `CloudwatchCompositeAlarmActionsSuppressor.alarm`.
- `AwsEcsTaskDefinition`, `arn`:
  `CloudwatchEventTargetEcsTarget.taskDefinitionArn`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `AwsCloudwatchMetricStream.firehoseArn`.
- `AwsKinesisFirehoseDeliveryStream`, `name`:
  `DataCloudwatchLogDataProtectionPolicyDocumentFirehose.deliveryStream`.
- `AwsObservabilityadminS3TableIntegration`, `arn`:
  `AwsCloudwatchLogS3TableIntegrationSource.integrationArn`.
- `AwsRoute53HealthCheck`, `arn`: `CloudwatchEventEndpointPrimary.healthCheck`.
- `AwsSqsQueue`, `arn`: `CloudwatchEventBusDeadLetterConfig.arn`,
  `CloudwatchEventTargetDeadLetterConfig.arn`.
- `AwsVpclatticeResourceConfiguration`, `arn`:
  `CloudwatchEventConnectionResourceParameters.resourceConfigurationArn`.

#### `terradart_aws/cloudwatchomni.dart`

- `AwsCloudwatchomniAccessProfile`, `profile_id`:
  `AwsCloudwatchomniAlert.profileId`.
- `AwsCloudwatchomniDomain`, `domain_id`:
  `AwsCloudwatchomniAccessGrant.domainId`, `AwsCloudwatchomniSpace.domainId`.
- `AwsCloudwatchomniOrganizationDomain`, `domain_id`:
  `AwsCloudwatchomniOrganizationAccessGrant.domainId`.
- `AwsCloudwatchomniSpace`, `space_id`: `AwsCloudwatchomniAccessGrant.spaceId`,
  `AwsCloudwatchomniAccessProfile.spaceId`, `AwsCloudwatchomniAlert.spaceId`,
  `AwsCloudwatchomniDashboard.spaceId`.
- `AwsIamRole`, `arn`:
  `AwsCloudwatchomniOrganizationDomain.domainAccessRoleArn`,
  `AwsCloudwatchomniSpace.agentCoreEvaluationRoleArn`,
  `AwsCloudwatchomniSpace.dataAccessRoleArn`.
- `AwsSnsTopic`, `arn`: `CloudwatchomniAlertTarget.arn`.

#### `terradart_aws/codeartifact.dart`

- `AwsCodeartifactDomain`, `domain`:
  `AwsCodeartifactDomainPermissionsPolicy.domain`,
  `AwsCodeartifactRepositoryPermissionsPolicy.domain`.
- `AwsCodeartifactRepository`, `repository`:
  `AwsCodeartifactRepositoryPermissionsPolicy.repository`,
  `CodeartifactRepositoryUpstream.repositoryName`,
  `DataAwsCodeartifactRepositoryEndpoint.repository`.
- `AwsKmsKey`, `arn`: `AwsCodeartifactDomain.encryptionKey`.

#### `terradart_aws/codebuild.dart`

- `AwsCodebuildFleet`, `arn`: `CodebuildProjectFleet.fleetArn`.
- `AwsCodebuildProject`, `name`: `AwsCodebuildWebhook.projectName`.
- `AwsIamRole`, `arn`: `AwsCodebuildFleet.fleetServiceRole`,
  `AwsCodebuildProject.resourceAccessRole`.
- `AwsKmsKey`, `arn`: `AwsCodebuildProject.encryptionKey`,
  `CodebuildReportGroupS3Destination.encryptionKey`.

#### `terradart_aws/codecommit.dart`

- `AwsCodecommitApprovalRuleTemplate`, `name`:
  `AwsCodecommitApprovalRuleTemplateAssociation.approvalRuleTemplateName`.
- `AwsCodecommitRepository`, `repository_name`:
  `AwsCodecommitApprovalRuleTemplateAssociation.repositoryName`.

#### `terradart_aws/codeconnections.dart`

- `AwsCodeconnectionsHost`, `arn`: `CodeconnectionsConnectionHostArn.hostArn`.

#### `terradart_aws/codedeploy.dart`

- `AwsAutoscalingGroup`, `name`:
  `AwsCodedeployDeploymentGroup.autoscalingGroups`.
- `AwsCodedeployApp`, `name`: `AwsCodedeployDeploymentGroup.appName`.
- `AwsCodedeployDeploymentConfig`, `id`:
  `AwsCodedeployDeploymentGroup.deploymentConfigName`.
- `AwsElb`, `name`: `CodedeployDeploymentGroupElbInfo.name`.
- `AwsLbListener`, `arn`:
  `CodedeployDeploymentGroupProdTrafficRoute.listenerArns`.
- `AwsLbTargetGroup`, `name`: `CodedeployDeploymentGroupTargetGroup.name`.
- `AwsSnsTopic`, `arn`:
  `CodedeployDeploymentGroupTriggerConfiguration.triggerTargetArn`.

#### `terradart_aws/codegurureviewer.dart`

- `AwsCodecommitRepository`, `repository_name`:
  `CodegurureviewerRepositoryAssociationCodecommit.name`.

#### `terradart_aws/codestarconnections.dart`

- `AwsCodestarconnectionsHost`, `arn`:
  `CodestarconnectionsConnectionHostArn.hostArn`.

#### `terradart_aws/cognito.dart`

- `AwsAcmCertificate`, `arn`: `AwsCognitoUserPoolDomain.certificateArn`.
- `AwsCognitoIdentityPool`, `id`:
  `AwsCognitoIdentityPoolProviderPrincipalTag.identityPoolId`,
  `AwsCognitoIdentityPoolRolesAttachment.identityPoolId`.
- `AwsCognitoUserGroup`, `name`: `AwsCognitoUserInGroup.groupName`.
- `AwsCognitoUserPool`, `id`: `AwsCognitoIdentityProvider.userPoolId`,
  `AwsCognitoLogDeliveryConfiguration.userPoolId`,
  `AwsCognitoManagedLoginBranding.userPoolId`,
  `AwsCognitoManagedUserPoolClient.userPoolId`,
  `AwsCognitoResourceServer.userPoolId`,
  `AwsCognitoRiskConfiguration.userPoolId`, `AwsCognitoUser.userPoolId`,
  `AwsCognitoUserGroup.userPoolId`, `AwsCognitoUserInGroup.userPoolId`,
  `AwsCognitoUserPoolClient.userPoolId`, `AwsCognitoUserPoolDomain.userPoolId`,
  `AwsCognitoUserPoolUiCustomization.userPoolId`,
  `DataAwsCognitoUserGroup.userPoolId`, `DataAwsCognitoUserGroups.userPoolId`,
  `DataAwsCognitoUserPoolClient.userPoolId`,
  `DataAwsCognitoUserPoolClients.userPoolId`,
  `DataAwsCognitoUserPoolSigningCertificate.userPoolId`.
- `AwsCognitoUserPoolClient`, `id`: `AwsCognitoManagedLoginBranding.clientId`,
  `AwsCognitoRiskConfiguration.clientId`,
  `AwsCognitoUserPoolUiCustomization.clientId`,
  `CognitoIdentityPoolCognitoIdentityProviders.clientId`.
- `AwsIamOpenidConnectProvider`, `arn`:
  `AwsCognitoIdentityPool.openidConnectProviderArns`.
- `AwsIamRole`, `arn`: `CognitoUserPoolSmsConfiguration.snsCallerArn`.
- `AwsIamSamlProvider`, `arn`: `AwsCognitoIdentityPool.samlProviderArns`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `CognitoLogDeliveryConfigurationFirehoseConfiguration.streamArn`.
- `AwsLambdaFunction`, `arn`:
  `CognitoUserPoolLambdaConfig.createAuthChallenge`,
  `CognitoUserPoolLambdaConfig.customMessage`,
  `CognitoUserPoolLambdaConfig.defineAuthChallenge`,
  `CognitoUserPoolLambdaConfig.postAuthentication`,
  `CognitoUserPoolLambdaConfig.postConfirmation`,
  `CognitoUserPoolLambdaConfig.preAuthentication`,
  `CognitoUserPoolLambdaConfig.preSignUp`,
  `CognitoUserPoolLambdaConfig.preTokenGeneration`,
  `CognitoUserPoolLambdaConfig.userMigration`,
  `CognitoUserPoolLambdaConfig.verifyAuthChallengeResponse`.
- `AwsSesConfigurationSet`, `name`:
  `CognitoUserPoolEmailConfiguration.configurationSet`.

#### `terradart_aws/comprehend.dart`

- `AwsIamRole`, `arn`: `AwsComprehendDocumentClassifier.dataAccessRoleArn`,
  `AwsComprehendEntityRecognizer.dataAccessRoleArn`.

#### `terradart_aws/config.dart`

- `AwsConfigConfigRule`, `name`:
  `AwsConfigRemediationConfiguration.configRuleName`.
- `AwsConfigConfigurationRecorder`, `name`:
  `AwsConfigConfigurationRecorderStatus.name`.
- `AwsKmsKey`, `arn`: `AwsConfigDeliveryChannel.s3KmsKeyArn`.
- `AwsLambdaFunction`, `arn`: `ConfigConfigRuleSource.sourceIdentifier`.
- `AwsS3Bucket`, `bucket`: `AwsConfigConformancePack.deliveryS3Bucket`.
- `AwsS3Bucket`, `id`: `AwsConfigOrganizationConformancePack.deliveryS3Bucket`.

#### `terradart_aws/connect.dart`

- `AwsConnectContactFlow`, `contact_flow_id`:
  `AwsConnectPhoneNumberContactFlowAssociation.contactFlowId`.
- `AwsConnectHoursOfOperation`, `hours_of_operation_id`:
  `AwsConnectQueue.hoursOfOperationId`.
- `AwsConnectInstance`, `arn`: `AwsConnectPhoneNumber.targetArn`.
- `AwsConnectInstance`, `id`: `AwsConnectBotAssociation.instanceId`,
  `AwsConnectContactFlow.instanceId`, `AwsConnectContactFlowModule.instanceId`,
  `AwsConnectHoursOfOperation.instanceId`,
  `AwsConnectInstanceStorageConfig.instanceId`,
  `AwsConnectLambdaFunctionAssociation.instanceId`,
  `AwsConnectPhoneNumberContactFlowAssociation.instanceId`,
  `AwsConnectQueue.instanceId`, `AwsConnectQuickConnect.instanceId`,
  `AwsConnectRoutingProfile.instanceId`,
  `AwsConnectSecurityProfile.instanceId`, `AwsConnectUser.instanceId`,
  `AwsConnectUserHierarchyGroup.instanceId`,
  `AwsConnectUserHierarchyStructure.instanceId`,
  `AwsConnectVocabulary.instanceId`, `DataAwsConnectBotAssociation.instanceId`,
  `DataAwsConnectContactFlow.instanceId`,
  `DataAwsConnectContactFlowModule.instanceId`,
  `DataAwsConnectHoursOfOperation.instanceId`,
  `DataAwsConnectInstanceStorageConfig.instanceId`,
  `DataAwsConnectLambdaFunctionAssociation.instanceId`,
  `DataAwsConnectPrompt.instanceId`, `DataAwsConnectQueue.instanceId`,
  `DataAwsConnectQuickConnect.instanceId`,
  `DataAwsConnectRoutingProfile.instanceId`,
  `DataAwsConnectSecurityProfile.instanceId`, `DataAwsConnectUser.instanceId`,
  `DataAwsConnectUserHierarchyGroup.instanceId`,
  `DataAwsConnectUserHierarchyStructure.instanceId`,
  `DataAwsConnectVocabulary.instanceId`.
- `AwsConnectPhoneNumber`, `id`:
  `AwsConnectPhoneNumberContactFlowAssociation.phoneNumberId`.
- `AwsConnectQueue`, `queue_id`:
  `AwsConnectRoutingProfile.defaultOutboundQueueId`,
  `ConnectRoutingProfileQueueConfigs.queueId`.
- `AwsConnectQuickConnect`, `quick_connect_id`:
  `AwsConnectQueue.quickConnectIds`.
- `AwsConnectRoutingProfile`, `routing_profile_id`:
  `AwsConnectUser.routingProfileId`.
- `AwsConnectSecurityProfile`, `security_profile_id`:
  `AwsConnectUser.securityProfileIds`.
- `AwsConnectUserHierarchyGroup`, `hierarchy_group_id`:
  `AwsConnectUser.hierarchyGroupId`,
  `AwsConnectUserHierarchyGroup.parentGroupId`.
- `AwsDirectoryServiceDirectory`, `id`: `AwsConnectInstance.directoryId`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `ConnectInstanceStorageConfigKinesisFirehoseConfig.firehoseArn`.
- `AwsKinesisStream`, `arn`:
  `ConnectInstanceStorageConfigKinesisStreamConfig.streamArn`.
- `AwsLexBot`, `name`: `ConnectBotAssociationLexBot.name`,
  `DataConnectBotAssociationLexBot.name`.

#### `terradart_aws/controltower.dart`

- `AwsOrganizationsOrganizationalUnit`, `arn`:
  `AwsControltowerControl.targetIdentifier`.

#### `terradart_aws/customerprofiles.dart`

- `AwsCustomerprofilesDomain`, `domain_name`:
  `AwsCustomerprofilesProfile.domainName`.
- `AwsKmsKey`, `arn`: `AwsCustomerprofilesDomain.defaultEncryptionKey`.
- `AwsSqsQueue`, `id`: `AwsCustomerprofilesDomain.deadLetterQueueUrl`.

#### `terradart_aws/data.dart`

- `AwsVpcIpam`, `id`: `DataAwsVpcIpams.ipamIds`.

#### `terradart_aws/dataexchange.dart`

- `AwsDataexchangeDataSet`, `id`: `AwsDataexchangeRevision.dataSetId`,
  `AwsDataexchangeRevisionAssets.dataSetId`,
  `DataexchangeEventActionRevisionPublished.dataSetId`.

#### `terradart_aws/datapipeline.dart`

- `AwsDatapipelinePipeline`, `id`:
  `AwsDatapipelinePipelineDefinition.pipelineId`,
  `DataAwsDatapipelinePipelineDefinition.pipelineId`.

#### `terradart_aws/datasync.dart`

- `AwsDatasyncAgent`, `arn`: `AwsDatasyncLocationAzureBlob.agentArns`,
  `AwsDatasyncLocationHdfs.agentArns`,
  `AwsDatasyncLocationObjectStorage.agentArns`,
  `AwsDatasyncLocationS3.agentArns`, `AwsDatasyncLocationSmb.agentArns`,
  `DatasyncLocationNfsOnPremConfig.agentArns`.
- `AwsEfsAccessPoint`, `arn`: `AwsDatasyncLocationEfs.accessPointArn`.
- `AwsEfsMountTarget`, `file_system_arn`:
  `AwsDatasyncLocationEfs.efsFileSystemArn`.
- `AwsFsxLustreFileSystem`, `arn`:
  `AwsDatasyncLocationFsxLustreFileSystem.fsxFilesystemArn`.
- `AwsFsxOntapStorageVirtualMachine`, `arn`:
  `AwsDatasyncLocationFsxOntapFileSystem.storageVirtualMachineArn`.
- `AwsFsxOpenzfsFileSystem`, `arn`:
  `AwsDatasyncLocationFsxOpenzfsFileSystem.fsxFilesystemArn`.
- `AwsFsxWindowsFileSystem`, `arn`:
  `AwsDatasyncLocationFsxWindowsFileSystem.fsxFilesystemArn`.
- `AwsIamRole`, `arn`: `DatasyncLocationS3Config.bucketAccessRoleArn`,
  `DatasyncTaskS3Destination.bucketAccessRoleArn`.
- `AwsSecurityGroup`, `arn`: `AwsDatasyncAgent.securityGroupArns`,
  `AwsDatasyncLocationFsxLustreFileSystem.securityGroupArns`,
  `AwsDatasyncLocationFsxOntapFileSystem.securityGroupArns`,
  `AwsDatasyncLocationFsxOpenzfsFileSystem.securityGroupArns`,
  `AwsDatasyncLocationFsxWindowsFileSystem.securityGroupArns`,
  `DatasyncLocationEfsEc2Config.securityGroupArns`.
- `AwsSubnet`, `arn`: `AwsDatasyncAgent.subnetArns`,
  `DatasyncLocationEfsEc2Config.subnetArn`.
- `AwsVpcEndpoint`, `id`: `AwsDatasyncAgent.vpcEndpointId`.

#### `terradart_aws/datazone.dart`

- `AwsDatazoneDomain`, `id`: `AwsDatazoneAssetType.domainIdentifier`,
  `AwsDatazoneEnvironment.domainIdentifier`,
  `AwsDatazoneEnvironmentBlueprintConfiguration.domainId`,
  `AwsDatazoneEnvironmentProfile.domainIdentifier`,
  `AwsDatazoneFormType.domainIdentifier`,
  `AwsDatazoneGlossary.domainIdentifier`,
  `AwsDatazoneGlossaryTerm.domainIdentifier`,
  `AwsDatazonePolicyGrant.domainIdentifier`,
  `AwsDatazoneProject.domainIdentifier`,
  `AwsDatazoneUserProfile.domainIdentifier`,
  `DataAwsDatazoneEnvironmentBlueprint.domainId`.
- `AwsDatazoneEnvironmentBlueprintConfiguration`, `environment_blueprint_id`:
  `AwsDatazoneEnvironment.blueprintIdentifier`.
- `AwsDatazoneEnvironmentProfile`, `id`:
  `AwsDatazoneEnvironment.profileIdentifier`.
- `AwsDatazoneGlossary`, `id`: `AwsDatazoneGlossaryTerm.glossaryIdentifier`.
- `AwsDatazoneGlossaryTerm`, `id`: `AwsDatazoneEnvironment.glossaryTerms`,
  `DatazoneGlossaryTermRelations.classifies`,
  `DatazoneGlossaryTermRelations.isA`.
- `AwsDatazoneProject`, `id`: `AwsDatazoneAssetType.owningProjectIdentifier`,
  `AwsDatazoneEnvironment.projectIdentifier`,
  `AwsDatazoneEnvironmentProfile.projectIdentifier`,
  `AwsDatazoneFormType.owningProjectIdentifier`,
  `AwsDatazoneGlossary.owningProjectIdentifier`,
  `DatazonePolicyGrantProject.projectIdentifier`.
- `AwsIamRole`, `arn`: `AwsDatazoneDomain.domainExecutionRole`,
  `AwsDatazoneEnvironmentBlueprintConfiguration.manageAccessRoleArn`,
  `AwsDatazoneEnvironmentBlueprintConfiguration.provisioningRoleArn`.
- `AwsIamUser`, `arn`: `AwsDatazoneUserProfile.userIdentifier`.

#### `terradart_aws/db.dart`

- `AwsDbInstance`, `resource_id`:
  `DbInstanceRestoreToPointInTime.sourceDbiResourceId`.
- `AwsDbOptionGroup`, `name`: `AwsDbInstance.optionGroupName`.
- `AwsDbParameterGroup`, `name`: `AwsDbInstance.parameterGroupName`.
- `AwsDbProxy`, `name`: `AwsDbProxyDefaultTargetGroup.dbProxyName`,
  `AwsDbProxyEndpoint.dbProxyName`, `AwsDbProxyTarget.dbProxyName`.
- `AwsDbProxyDefaultTargetGroup`, `name`: `AwsDbProxyTarget.targetGroupName`.
- `AwsDbSnapshot`, `db_snapshot_arn`:
  `AwsDbSnapshotCopy.sourceDbSnapshotIdentifier`.
- `AwsDbSnapshot`, `id`: `AwsDbInstance.snapshotIdentifier`.
- `AwsIamRole`, `arn`: `AwsDbInstance.monitoringRoleArn`,
  `DbInstanceS3Import.ingestionRole`.
- `AwsIamRole`, `name`: `AwsDbInstance.domainIamRoleName`.
- `AwsRdsCluster`, `cluster_identifier`:
  `AwsDbInstance.replicateSourceDbCluster`,
  `DbProxyTargetDatabaseDbClusterIdentifier.dbClusterIdentifier`.
- `AwsSecretsmanagerSecret`, `arn`: `DbProxyAuth.secretArn`.
- `AwsSecretsmanagerSecretVersion`, `arn`: `AwsDbInstance.domainAuthSecretArn`.
- `AwsSecurityGroup`, `id`: `DbOptionGroupOption.vpcSecurityGroupMemberships`.
- `AwsSubnet`, `id`: `AwsDbProxy.vpcSubnetIds`,
  `AwsDbProxyEndpoint.vpcSubnetIds`.

#### `terradart_aws/detective.dart`

- `AwsDetectiveGraph`, `graph_arn`: `AwsDetectiveInvitationAccepter.graphArn`,
  `AwsDetectiveMember.graphArn`,
  `AwsDetectiveOrganizationConfiguration.graphArn`.

#### `terradart_aws/devicefarm.dart`

- `AwsDevicefarmProject`, `arn`: `AwsDevicefarmDevicePool.projectArn`,
  `AwsDevicefarmNetworkProfile.projectArn`, `AwsDevicefarmUpload.projectArn`.

#### `terradart_aws/devopsagent.dart`

- `AwsDevopsagentAgentSpace`, `agent_space_id`:
  `AwsDevopsagentAsset.agentSpaceId`, `AwsDevopsagentAssetFile.agentSpaceId`.
- `AwsDevopsagentAsset`, `asset_id`: `AwsDevopsagentAssetFile.assetId`.

#### `terradart_aws/devopsguru.dart`

- `AwsCloudformationStack`, `name`:
  `DevopsguruResourceCollectionCloudformation.stackNames`.

#### `terradart_aws/directory_service.dart`

- `AwsDirectoryServiceDirectory`, `id`:
  `AwsDirectoryServiceConditionalForwarder.directoryId`,
  `AwsDirectoryServiceDirectorySetting.directoryId`,
  `AwsDirectoryServiceIpRoute.directoryId`,
  `AwsDirectoryServiceIpRoutesExclusive.directoryId`,
  `AwsDirectoryServiceLogSubscription.directoryId`,
  `AwsDirectoryServiceRadiusSettings.directoryId`,
  `AwsDirectoryServiceRegion.directoryId`,
  `AwsDirectoryServiceSharedDirectory.directoryId`,
  `AwsDirectoryServiceTrust.directoryId`.
- `AwsDirectoryServiceSharedDirectory`, `shared_directory_id`:
  `AwsDirectoryServiceSharedDirectoryAccepter.sharedDirectoryId`.

#### `terradart_aws/directoryservicedata.dart`

- `AwsDirectoryServiceDirectory`, `id`:
  `AwsDirectoryservicedataGroup.directoryId`,
  `AwsDirectoryservicedataUser.directoryId`.

#### `terradart_aws/dlm.dart`

- `AwsKmsKey`, `arn`: `DlmLifecyclePolicyCrossRegionCopyRule.cmkArn`.
- `AwsSsmDocument`, `arn`: `DlmLifecyclePolicyScripts.executionHandler`.

#### `terradart_aws/dms.dart`

- `AwsDmsCertificate`, `certificate_arn`: `AwsDmsEndpoint.certificateArn`.
- `AwsDmsDataProvider`, `arn`:
  `DmsMigrationProjectSourceDataProviderDescriptor.dataProviderArn`,
  `DmsMigrationProjectTargetDataProviderDescriptor.dataProviderArn`.
- `AwsDmsEndpoint`, `endpoint_arn`:
  `AwsDmsReplicationConfig.sourceEndpointArn`,
  `AwsDmsReplicationConfig.targetEndpointArn`,
  `AwsDmsReplicationTask.targetEndpointArn`.
- `AwsDmsInstanceProfile`, `arn`: `AwsDmsMigrationProject.instanceProfileArn`.
- `AwsDmsReplicationInstance`, `replication_instance_arn`:
  `AwsDmsReplicationTask.replicationInstanceArn`.
- `AwsDmsReplicationSubnetGroup`, `id`:
  `AwsDmsInstanceProfile.subnetGroupIdentifier`.
- `AwsDmsReplicationSubnetGroup`, `replication_subnet_group_id`:
  `DmsReplicationConfigComputeConfig.replicationSubnetGroupId`.
- `AwsIamRole`, `arn`: `AwsDmsEndpoint.secretsManagerAccessRoleArn`,
  `AwsDmsEndpoint.serviceAccessRole`, `AwsDmsS3Endpoint.serviceAccessRoleArn`,
  `DmsEndpointElasticsearchSettings.serviceAccessRoleArn`,
  `DmsEndpointKinesisSettings.serviceAccessRoleArn`,
  `DmsEndpointPostgresSettings.serviceAccessRoleArn`,
  `DmsEndpointRedshiftSettings.serviceAccessRoleArn`,
  `DmsMigrationProjectSchemaConversionApplicationAttributes.s3BucketRoleArn`,
  `DmsMigrationProjectSourceDataProviderDescriptor.secretsManagerAccessRoleArn`,
  `DmsMigrationProjectTargetDataProviderDescriptor.secretsManagerAccessRoleArn`,
  `DmsReplicationInstanceKerberosAuthenticationSettings.keyCacheSecretIamArn`.
- `AwsKinesisStream`, `arn`: `DmsEndpointKinesisSettings.streamArn`.
- `AwsKmsKey`, `arn`: `AwsDmsS3Endpoint.serverSideEncryptionKmsKeyId`.
- `AwsSecretsmanagerSecret`, `id`: `AwsDmsEndpoint.secretsManagerArn`,
  `DmsReplicationInstanceKerberosAuthenticationSettings.keyCacheSecretId`.

#### `terradart_aws/docdb.dart`

- `AwsDocdbCluster`, `arn`:
  `DocdbGlobalClusterSourceDbClusterIdentifier.sourceDbClusterIdentifier`.
- `AwsDocdbCluster`, `cluster_identifier`:
  `DocdbClusterRestoreToPointInTime.sourceClusterIdentifier`.
- `AwsDocdbCluster`, `id`: `AwsDocdbClusterInstance.clusterIdentifier`,
  `AwsDocdbClusterSnapshot.dbClusterIdentifier`.
- `AwsDocdbGlobalCluster`, `id`: `AwsDocdbCluster.globalClusterIdentifier`.
- `AwsDocdbSubnetGroup`, `name`: `AwsDocdbCluster.dbSubnetGroupName`.

#### `terradart_aws/drs.dart`

- `AwsSecurityGroup`, `id`:
  `AwsDrsReplicationConfigurationTemplate.replicationServersSecurityGroupsIds`.
- `AwsSubnet`, `id`:
  `AwsDrsReplicationConfigurationTemplate.stagingAreaSubnetId`.

#### `terradart_aws/dsql.dart`

- `AwsDsqlCluster`, `arn`: `AwsDsqlClusterPeering.clusters`.
- `AwsDsqlCluster`, `identifier`: `AwsDsqlClusterPeering.identifier`,
  `AwsDsqlClusterPolicy.identifier`, `AwsDsqlStream.clusterIdentifier`.
- `AwsKinesisStream`, `arn`: `DsqlStreamKinesis.streamArn`.
- `AwsKmsKey`, `arn`: `AwsDsqlCluster.kmsEncryptionKey`.

#### `terradart_aws/dx.dart`

- `AwsDxConnection`, `id`: `AwsDxConnectionAssociation.connectionId`,
  `AwsDxHostedTransitVirtualInterface.connectionId`, `AwsDxLag.connectionId`,
  `AwsDxMacsecKeyAssociation.connectionId`,
  `AwsDxTransitVirtualInterface.connectionId`.
- `AwsDxGateway`, `id`: `AwsDxGatewayAssociation.dxGatewayId`,
  `AwsDxGatewayAssociationProposal.dxGatewayId`,
  `AwsDxHostedTransitVirtualInterfaceAccepter.dxGatewayId`,
  `AwsDxTransitVirtualInterface.dxGatewayId`,
  `DxPrivateVirtualInterfaceDxGatewayId.dxGatewayId`.
- `AwsDxGateway`, `owner_account_id`:
  `AwsDxGatewayAssociationProposal.dxGatewayOwnerAccountId`.
- `AwsDxGatewayAssociationProposal`, `id`:
  `AwsDxGatewayAssociation.proposalId`.
- `AwsDxHostedConnection`, `id`: `AwsDxConnectionConfirmation.connectionId`.
- `AwsDxHostedPrivateVirtualInterface`, `id`:
  `AwsDxHostedPrivateVirtualInterfaceAccepter.virtualInterfaceId`.
- `AwsDxHostedPublicVirtualInterface`, `id`:
  `AwsDxHostedPublicVirtualInterfaceAccepter.virtualInterfaceId`.
- `AwsDxHostedTransitVirtualInterface`, `id`:
  `AwsDxHostedTransitVirtualInterfaceAccepter.virtualInterfaceId`.
- `AwsDxLag`, `id`: `AwsDxConnectionAssociation.lagId`.
- `AwsDxPrivateVirtualInterface`, `id`: `AwsDxBgpPeer.virtualInterfaceId`.
- `AwsSecretsmanagerSecret`, `arn`: `AwsDxMacsecKeyAssociation.secretArn`.
- `AwsVpnGateway`, `id`:
  `DxHostedPrivateVirtualInterfaceAccepterVpnGatewayId.vpnGatewayId`,
  `DxPrivateVirtualInterfaceVpnGatewayId.vpnGatewayId`.

#### `terradart_aws/dynamodb.dart`

- `AwsDynamodbTable`, `arn`: `AwsDynamodbTableExport.tableArn`,
  `AwsDynamodbTableReplica.globalTableArn`,
  `DynamodbTableSourceRestoreSourceTableArn.restoreSourceTableArn`.
- `AwsDynamodbTable`, `name`: `AwsDynamodbContributorInsights.tableName`,
  `AwsDynamodbGlobalSecondaryIndex.tableName`, `AwsDynamodbGlobalTable.name`,
  `AwsDynamodbKinesisStreamingDestination.tableName`,
  `AwsDynamodbTableItem.tableName`, `DataAwsDynamodbBackups.tableName`,
  `DataAwsDynamodbTableItem.tableName`.
- `AwsKinesisStream`, `arn`:
  `AwsDynamodbKinesisStreamingDestination.streamArn`.
- `AwsKmsKey`, `id`: `AwsDynamodbTableExport.s3SseKmsKeyId`.

#### `terradart_aws/ec2.dart`

- `AwsAcmCertificate`, `arn`: `AwsCustomerGateway.certificateArn`,
  `AwsEc2ClientVpnEndpoint.serverCertificateArn`,
  `Ec2ClientVpnEndpointAuthenticationOptions.rootCertificateChainArn`.
- `AwsAlbTargetGroup`, `arn`: `AwsSpotFleetRequest.targetGroupArns`.
- `AwsAmi`, `id`: `AwsAmiCopy.sourceAmiId`, `AwsLaunchTemplate.imageId`,
  `AwsSpotInstanceRequest.ami`, `SpotFleetRequestLaunchSpecification.ami`.
- `AwsAmiCopy`, `id`: `AwsAmiLaunchPermission.imageId`.
- `AwsCloudwatchLogGroup`, `arn`:
  `VpnConnectionCloudwatchLogOptions.bgpLogGroupArn`.
- `AwsCloudwatchLogGroup`, `name`:
  `Ec2ClientVpnEndpointConnectionLogOptions.cloudwatchLogGroup`.
- `AwsCloudwatchLogStream`, `name`:
  `Ec2ClientVpnEndpointConnectionLogOptions.cloudwatchLogStream`.
- `AwsCustomerGateway`, `id`: `AwsVpnConnection.customerGatewayId`.
- `AwsDirectoryServiceDirectory`, `id`:
  `Ec2ClientVpnEndpointAuthenticationOptions.activeDirectoryId`.
- `AwsDxGateway`, `id`:
  `DataAwsEc2TransitGatewayDxGatewayAttachment.dxGatewayId`.
- `AwsEbsSnapshot`, `id`: `AmiEbsBlockDevice.snapshotId`,
  `AwsEbsFastSnapshotRestore.snapshotId`,
  `AwsEbsSnapshotCopy.sourceSnapshotId`, `AwsEbsVolume.snapshotId`,
  `AwsSnapshotCreateVolumePermission.snapshotId`.
- `AwsEbsVolume`, `id`: `AwsEbsSnapshot.volumeId`,
  `AwsEbsVolumeCopy.sourceVolumeId`, `AwsVolumeAttachment.volumeId`.
- `AwsEc2CapacityReservation`, `id`:
  `InstanceCapacityReservationTargetCapacityReservationId.capacityReservationId`,
  `LaunchTemplateCapacityReservationTargetCapacityReservationId.capacityReservationId`.
- `AwsEc2CarrierGateway`, `id`: `DataAwsRoute.carrierGatewayId`,
  `RouteCarrierIpv6CarrierGatewayId.carrierGatewayId`.
- `AwsEc2ClientVpnEndpoint`, `id`:
  `AwsEc2ClientVpnAuthorizationRule.clientVpnEndpointId`,
  `AwsEc2ClientVpnNetworkAssociation.clientVpnEndpointId`,
  `AwsEc2ClientVpnRoute.clientVpnEndpointId`.
- `AwsEc2LocalGatewayRouteTable`, `local_gateway_id`:
  `DataAwsEc2LocalGatewayVirtualInterfaceGroup.localGatewayId`.
- `AwsEc2ManagedPrefixList`, `id`: `AwsEc2ManagedPrefixListEntry.prefixListId`,
  `AwsEc2TransitGatewayPrefixListReference.prefixListId`,
  `DataAwsRoute.destinationPrefixListId`,
  `RoutePrefixListEndpointDestinationPrefixListId.destinationPrefixListId`.
- `AwsEc2NetworkInsightsPath`, `id`:
  `AwsEc2NetworkInsightsAnalysis.networkInsightsPathId`.
- `AwsEc2SecondaryNetwork`, `id`: `AwsEc2SecondarySubnet.secondaryNetworkId`.
- `AwsEc2SecondarySubnet`, `id`:
  `InstanceSecondaryNetworkInterface.secondarySubnetId`,
  `LaunchTemplateSecondaryInterfaces.secondarySubnetId`.
- `AwsEc2TrafficMirrorFilter`, `id`:
  `AwsEc2TrafficMirrorFilterRule.trafficMirrorFilterId`,
  `AwsEc2TrafficMirrorSession.trafficMirrorFilterId`.
- `AwsEc2TrafficMirrorTarget`, `id`:
  `AwsEc2TrafficMirrorSession.trafficMirrorTargetId`.
- `AwsEc2TransitGateway`, `association_default_route_table_id`:
  `AwsEc2TransitGatewayPrefixListReference.transitGatewayRouteTableId`.
- `AwsEc2TransitGateway`, `id`: `AwsEc2TransitGatewayConnect.transitGatewayId`,
  `AwsEc2TransitGatewayDefaultRouteTableAssociation.transitGatewayId`,
  `AwsEc2TransitGatewayDefaultRouteTablePropagation.transitGatewayId`,
  `AwsEc2TransitGatewayMeteringPolicy.transitGatewayId`,
  `AwsEc2TransitGatewayMulticastDomain.transitGatewayId`,
  `AwsEc2TransitGatewayPeeringAttachment.peerTransitGatewayId`,
  `AwsEc2TransitGatewayPeeringAttachment.transitGatewayId`,
  `AwsEc2TransitGatewayPolicyTable.transitGatewayId`,
  `AwsEc2TransitGatewayRouteTable.transitGatewayId`,
  `AwsEc2TransitGatewayVpcAttachment.transitGatewayId`,
  `AwsRoute.transitGatewayId`, `AwsVpnConcentrator.transitGatewayId`,
  `AwsVpnConnection.transitGatewayId`,
  `DataAwsEc2TransitGatewayVpnAttachment.transitGatewayId`,
  `DataAwsRoute.transitGatewayId`,
  `FlowLogSourceTransitGatewayId.transitGatewayId`.
- `AwsEc2TransitGateway`, `owner_id`:
  `AwsEc2TransitGatewayPeeringAttachment.peerAccountId`.
- `AwsEc2TransitGatewayConnect`, `id`:
  `AwsEc2TransitGatewayConnectPeer.transitGatewayAttachmentId`.
- `AwsEc2TransitGatewayMeteringPolicy`, `transit_gateway_metering_policy_id`:
  `AwsEc2TransitGatewayMeteringPolicyEntry.transitGatewayMeteringPolicyId`.
- `AwsEc2TransitGatewayMulticastDomain`, `id`:
  `AwsEc2TransitGatewayMulticastDomainAssociation.transitGatewayMulticastDomainId`,
  `AwsEc2TransitGatewayMulticastGroupMember.transitGatewayMulticastDomainId`,
  `AwsEc2TransitGatewayMulticastGroupSource.transitGatewayMulticastDomainId`.
- `AwsEc2TransitGatewayPeeringAttachment`, `id`:
  `AwsEc2TransitGatewayPeeringAttachmentAccepter.transitGatewayAttachmentId`.
- `AwsEc2TransitGatewayPolicyTable`, `id`:
  `AwsEc2TransitGatewayPolicyTableAssociation.transitGatewayPolicyTableId`,
  `AwsEc2TransitGatewayPolicyTableEntry.transitGatewayPolicyTableId`.
- `AwsEc2TransitGatewayRouteTable`, `id`:
  `AwsEc2TransitGatewayDefaultRouteTableAssociation.transitGatewayRouteTableId`,
  `AwsEc2TransitGatewayDefaultRouteTablePropagation.transitGatewayRouteTableId`,
  `AwsEc2TransitGatewayPolicyTableEntry.targetRouteTableId`,
  `AwsEc2TransitGatewayRouteTableAssociation.transitGatewayRouteTableId`,
  `AwsEc2TransitGatewayRouteTablePropagation.transitGatewayRouteTableId`,
  `DataAwsEc2TransitGatewayRouteTableAssociations.transitGatewayRouteTableId`,
  `DataAwsEc2TransitGatewayRouteTablePropagations.transitGatewayRouteTableId`,
  `DataAwsEc2TransitGatewayRouteTableRoutes.transitGatewayRouteTableId`.
- `AwsEc2TransitGatewayVpcAttachment`, `id`:
  `AwsEc2TransitGatewayConnect.transportAttachmentId`,
  `AwsEc2TransitGatewayMeteringPolicy.middleboxAttachmentIds`,
  `AwsEc2TransitGatewayMeteringPolicyEntry.destinationTransitGatewayAttachmentId`,
  `AwsEc2TransitGatewayMeteringPolicyEntry.sourceTransitGatewayAttachmentId`,
  `AwsEc2TransitGatewayMulticastDomainAssociation.transitGatewayAttachmentId`,
  `AwsEc2TransitGatewayPrefixListReference.transitGatewayAttachmentId`,
  `AwsEc2TransitGatewayVpcAttachmentAccepter.transitGatewayAttachmentId`,
  `DataAwsEc2TransitGatewayAttachment.transitGatewayAttachmentId`,
  `FlowLogSourceTransitGatewayAttachmentId.transitGatewayAttachmentId`.
- `AwsEgressOnlyInternetGateway`, `id`: `DataAwsRoute.egressOnlyGatewayId`,
  `RouteIpv4EgressOnlyGatewayId.egressOnlyGatewayId`.
- `AwsEip`, `id`: `AwsEipAssociation.allocationId`,
  `AwsNatGateway.allocationId`, `AwsNatGateway.secondaryAllocationIds`,
  `AwsNatGatewayEipAssociation.allocationId`,
  `NatGatewayAvailabilityZoneAddress.allocationIds`.
- `AwsIamInstanceProfile`, `arn`: `LaunchTemplateIamInstanceProfileArn.arn`,
  `SpotFleetRequestLaunchSpecification.iamInstanceProfileArn`.
- `AwsIamInstanceProfile`, `name`: `AwsInstance.iamInstanceProfile`,
  `AwsSpotInstanceRequest.iamInstanceProfile`,
  `LaunchTemplateIamInstanceProfileName.name`.
- `AwsIamRole`, `arn`: `AwsFlowLog.deliverCrossAccountRole`,
  `AwsSpotFleetRequest.iamFleetRole`.
- `AwsIamSamlProvider`, `arn`:
  `Ec2ClientVpnEndpointAuthenticationOptions.samlProviderArn`,
  `Ec2ClientVpnEndpointAuthenticationOptions.selfServiceSamlProviderArn`.
- `AwsInstance`, `id`: `AwsAmiFromInstance.sourceInstanceId`,
  `AwsEc2InstanceState.instanceId`, `AwsEip.instance`,
  `AwsNetworkInterfaceAttachment.instanceId`, `AwsVolumeAttachment.instanceId`,
  `NetworkInterfaceAttachment.instance`.
- `AwsInternetGateway`, `id`: `AwsInternetGatewayAttachment.internetGatewayId`,
  `DataAwsRouteTable.gatewayId`,
  `RouteTableAssociationTargetGatewayId.gatewayId`.
- `AwsKeyPair`, `key_name`: `AwsInstance.keyName`, `AwsLaunchTemplate.keyName`,
  `AwsSpotInstanceRequest.keyName`,
  `SpotFleetRequestLaunchSpecification.keyName`.
- `AwsLaunchTemplate`, `id`:
  `Ec2FleetLaunchTemplateSpecification.launchTemplateId`,
  `InstanceIdentifierId.id`, `SpotFleetRequestLaunchTemplateSpecification.id`.
- `AwsLaunchTemplate`, `name`: `InstanceIdentifierName.name`,
  `SpotFleetRequestLaunchTemplateSpecification.name`.
- `AwsLicensemanagerLicenseConfiguration`, `id`:
  `LaunchTemplateLicenseSpecification.licenseConfigurationArn`.
- `AwsNatGateway`, `id`: `AwsNatGatewayEipAssociation.natGatewayId`,
  `AwsRoute.natGatewayId`, `DataAwsRoute.natGatewayId`,
  `FlowLogSourceRegionalNatGatewayId.regionalNatGatewayId`.
- `AwsNetworkAcl`, `id`: `AwsNetworkAclRule.networkAclId`.
- `AwsNetworkInterface`, `id`: `AwsEip.networkInterface`,
  `AwsNetworkInterfaceAttachment.networkInterfaceId`,
  `AwsNetworkInterfacePermission.networkInterfaceId`,
  `EipAssociationTargetNetworkInterfaceId.networkInterfaceId`,
  `InstanceNetworkInterface.networkInterfaceId`,
  `InstancePrimaryNetworkInterface.networkInterfaceId`,
  `LaunchTemplateNetworkInterfaces.networkInterfaceId`,
  `SpotInstanceRequestNetworkInterface.networkInterfaceId`.
- `AwsNetworkmanagerTransitGatewayPeering`,
  `transit_gateway_peering_attachment_id`:
  `AwsEc2TransitGatewayPolicyTableAssociation.transitGatewayAttachmentId`.
- `AwsOrganizationsOrganization`, `arn`:
  `AmiLaunchPermissionGranteeOrganizationArn.organizationArn`.
- `AwsOrganizationsOrganizationalUnit`, `arn`:
  `AmiLaunchPermissionGranteeOrganizationalUnitArn.organizationalUnitArn`.
- `AwsPlacementGroup`, `name`: `InstancePlacementGroup.placementGroup`,
  `SpotFleetRequestLaunchSpecification.placementGroup`.
- `AwsPlacementGroup`, `placement_group_id`: `AwsInstance.placementGroupId`,
  `LaunchTemplateGroupId.groupId`.
- `AwsResourcegroupsGroup`, `arn`:
  `LaunchTemplateHostResourceGroupArn.hostResourceGroupArn`.
- `AwsRouteTable`, `id`: `AwsMainRouteTableAssociation.routeTableId`,
  `AwsVpcRouteServerPropagation.routeTableId`,
  `AwsVpnGatewayRoutePropagation.routeTableId`.
- `AwsS3Object`, `key`: `EbsSnapshotImportUserBucket.s3Key`.
- `AwsSnsTopic`, `arn`:
  `AwsVpcEndpointConnectionNotification.connectionNotificationArn`.
- `AwsSubnet`, `id`: `AwsEc2ClientVpnRoute.targetVpcSubnetId`.
- `AwsVpc`, `id`: `DataAwsVpnGateway.attachedVpcId`.
- `AwsVpcDhcpOptions`, `id`: `AwsVpcDhcpOptionsAssociation.dhcpOptionsId`.
- `AwsVpcEndpoint`, `id`: `AwsVpcEndpointConnectionAccepter.vpcEndpointId`,
  `AwsVpcEndpointPolicy.vpcEndpointId`,
  `AwsVpcEndpointPrivateDns.vpcEndpointId`,
  `AwsVpcEndpointRouteTableAssociation.vpcEndpointId`,
  `AwsVpcEndpointSecurityGroupAssociation.vpcEndpointId`,
  `AwsVpcEndpointSubnetAssociation.vpcEndpointId`,
  `DataAwsVpcEndpointAssociations.vpcEndpointId`,
  `Ec2TrafficMirrorTargetDestinationGatewayLoadBalancerEndpointId.gatewayLoadBalancerEndpointId`,
  `RoutePrefixListEndpointVpcEndpointId.vpcEndpointId`.
- `AwsVpcEndpoint`, `prefix_list_id`:
  `AwsVpcSecurityGroupIngressRule.prefixListId`.
- `AwsVpcEndpointService`, `id`:
  `AwsVpcEndpointConnectionAccepter.vpcEndpointServiceId`,
  `AwsVpcEndpointServiceAllowedPrincipal.vpcEndpointServiceId`,
  `AwsVpcEndpointServicePrivateDnsVerification.serviceId`,
  `VpcEndpointConnectionNotificationVpcEndpointServiceId.vpcEndpointServiceId`.
- `AwsVpcEndpointService`, `service_name`: `DataAwsVpcEndpoint.serviceName`,
  `VpcEndpointServiceName.serviceName`.
- `AwsVpcIpam`, `id`: `AwsVpcIpamResourceDiscoveryAssociation.ipamId`,
  `AwsVpcIpamScope.ipamId`.
- `AwsVpcIpamPool`, `id`: `AwsEip.ipamPoolId`, `AwsSubnet.ipv4IpamPoolId`,
  `AwsSubnet.ipv6IpamPoolId`, `AwsVpc.ipv4IpamPoolId`, `AwsVpc.ipv6IpamPoolId`,
  `AwsVpcIpamPool.sourceIpamPoolId`, `AwsVpcIpamPoolCidr.ipamPoolId`,
  `AwsVpcIpamPoolCidrAllocation.ipamPoolId`,
  `AwsVpcIpamPreviewNextCidr.ipamPoolId`,
  `AwsVpcIpv4CidrBlockAssociation.ipv4IpamPoolId`,
  `AwsVpcIpv6CidrBlockAssociation.ipv6IpamPoolId`,
  `DataAwsVpcIpamPoolCidrs.ipamPoolId`,
  `DataAwsVpcIpamPreviewNextCidr.ipamPoolId`.
- `AwsVpcIpamResourceDiscovery`, `id`:
  `AwsVpcIpamResourceDiscoveryAssociation.ipamResourceDiscoveryId`.
- `AwsVpcPeeringConnection`, `id`: `AwsRoute.vpcPeeringConnectionId`,
  `AwsVpcPeeringConnectionAccepter.vpcPeeringConnectionId`,
  `DataAwsRoute.vpcPeeringConnectionId`.
- `AwsVpcRouteServer`, `route_server_id`:
  `AwsVpcRouteServerEndpoint.routeServerId`,
  `AwsVpcRouteServerPropagation.routeServerId`,
  `AwsVpcRouteServerVpcAssociation.routeServerId`.
- `AwsVpcRouteServerEndpoint`, `route_server_endpoint_id`:
  `AwsVpcRouteServerPeer.routeServerEndpointId`.
- `AwsVpcSecurityGroupEgressRule`, `id`:
  `AwsVpcSecurityGroupRulesExclusive.egressRuleIds`.
- `AwsVpcSecurityGroupIngressRule`, `id`:
  `AwsVpcSecurityGroupRulesExclusive.ingressRuleIds`,
  `DataAwsVpcSecurityGroupRule.securityGroupRuleId`.
- `AwsVpclatticeResourceConfiguration`, `arn`:
  `VpcEndpointServiceResourceConfigurationArn.resourceConfigurationArn`.
- `AwsVpclatticeServiceNetwork`, `arn`:
  `VpcEndpointServiceNetworkArn.serviceNetworkArn`.
- `AwsVpnConcentrator`, `vpn_concentrator_id`:
  `AwsVpnConnection.vpnConcentratorId`.
- `AwsVpnGateway`, `id`: `AwsVpnConnection.vpnGatewayId`,
  `AwsVpnGatewayAttachment.vpnGatewayId`,
  `AwsVpnGatewayRoutePropagation.vpnGatewayId`.

#### `terradart_aws/ecr.dart`

- `AwsEcrRepository`, `name`: `DataAwsEcrImages.repositoryName`.
- `AwsEcrRepository`, `registry_id`: `DataAwsEcrAuthorizationToken.registryId`.
- `AwsIamRole`, `arn`: `AwsEcrPullThroughCacheRule.customRoleArn`.

#### `terradart_aws/ecrpublic.dart`

- `AwsEcrpublicRepository`, `repository_name`:
  `AwsEcrpublicRepositoryPolicy.repositoryName`,
  `DataAwsEcrpublicImages.repositoryName`.

#### `terradart_aws/ecs.dart`

- `AwsAcmpcaCertificateAuthority`, `arn`:
  `EcsServiceIssuerCertAuthority.awsPcaAuthorityArn`.
- `AwsAutoscalingGroup`, `arn`:
  `EcsCapacityProviderAutoScalingGroupProvider.autoScalingGroupArn`.
- `AwsCloudwatchLogGroup`, `name`:
  `EcsClusterLogConfiguration.cloudWatchLogGroupName`.
- `AwsCloudwatchMetricAlarm`, `alarm_name`: `EcsServiceAlarms.alarmNames`.
- `AwsEbsSnapshot`, `id`: `EcsServiceManagedEbsVolume.snapshotId`.
- `AwsEcsCapacityProvider`, `arn`: `AwsEcsDaemon.capacityProviderArns`.
- `AwsEcsCapacityProvider`, `name`:
  `AwsEcsClusterCapacityProviders.capacityProviders`,
  `EcsClusterCapacityProvidersDefaultCapacityProviderStrategy.capacityProvider`,
  `EcsServiceCapacityProviderStrategy.capacityProvider`,
  `EcsTaskSetCapacityProviderStrategy.capacityProvider`.
- `AwsEcsCluster`, `arn`: `AwsEcsDaemon.clusterArn`,
  `DataAwsEcsService.clusterArn`.
- `AwsEcsDaemonTaskDefinition`, `arn`: `AwsEcsDaemon.daemonTaskDefinitionArn`.
- `AwsEcsService`, `id`: `AwsEcsTaskSet.service`.
- `AwsEcsTaskDefinition`, `arn`: `AwsEcsService.taskDefinition`,
  `AwsEcsTaskSet.taskDefinition`, `DataAwsEcsTaskExecution.taskDefinition`.
- `AwsEcsTaskDefinition`, `id`: `DataAwsEcsContainerDefinition.taskDefinition`.
- `AwsEfsAccessPoint`, `id`:
  `EcsTaskDefinitionEfsVolumeConfigurationAuthorizationConfig.accessPointId`.
- `AwsEfsFileSystem`, `id`:
  `EcsTaskDefinitionEfsVolumeConfiguration.fileSystemId`.
- `AwsElb`, `id`: `EcsServiceLoadBalancer.elbName`.
- `AwsFsxWindowsFileSystem`, `id`:
  `EcsTaskDefinitionFsxWindowsFileServerVolumeConfiguration.fileSystemId`.
- `AwsIamInstanceProfile`, `arn`:
  `EcsCapacityProviderInstanceLaunchTemplate.ec2InstanceProfileArn`.
- `AwsKmsKey`, `arn`:
  `EcsClusterManagedStorageConfiguration.fargateEphemeralStorageKmsKeyId`.
- `AwsLambdaFunction`, `arn`: `EcsServiceLifecycleHook.hookTargetArn`.
- `AwsLbListenerRule`, `arn`:
  `EcsServiceAdvancedConfiguration.productionListenerRule`,
  `EcsServiceAdvancedConfiguration.testListenerRule`.
- `AwsLbTargetGroup`, `arn`:
  `EcsServiceAdvancedConfiguration.alternateTargetGroupArn`.
- `AwsS3filesAccessPoint`, `arn`:
  `EcsTaskDefinitionS3filesVolumeConfiguration.accessPointArn`.
- `AwsS3filesFileSystem`, `arn`:
  `EcsTaskDefinitionS3filesVolumeConfiguration.fileSystemArn`.
- `AwsSecretsmanagerSecret`, `arn`: `EcsDaemonTaskDefinitionSecret.valueFrom`,
  `EcsExpressGatewayServiceSecret.valueFrom`.
- `AwsServiceDiscoveryHttpNamespace`, `arn`:
  `EcsClusterServiceConnectDefaults.namespace`,
  `EcsServiceConnectConfiguration.namespace`.
- `AwsServiceDiscoveryService`, `arn`: `EcsServiceRegistries.registryArn`,
  `EcsTaskSetServiceRegistries.registryArn`.
- `AwsSsmParameter`, `arn`: `EcsDaemonTaskDefinitionSecretOption.valueFrom`.
- `AwsVpclatticeTargetGroup`, `arn`:
  `EcsServiceVpcLatticeConfigurations.targetGroupArn`.

#### `terradart_aws/efs.dart`

- `AwsEfsAccessPoint`, `id`: `DataAwsEfsMountTarget.accessPointId`.
- `AwsEfsFileSystem`, `id`: `AwsEfsAccessPoint.fileSystemId`,
  `AwsEfsBackupPolicy.fileSystemId`, `AwsEfsFileSystemPolicy.fileSystemId`,
  `AwsEfsMountTarget.fileSystemId`,
  `AwsEfsReplicationConfiguration.sourceFileSystemId`,
  `DataAwsEfsAccessPoints.fileSystemId`, `DataAwsEfsMountTarget.fileSystemId`,
  `EfsReplicationConfigurationDestination.fileSystemId`.

#### `terradart_aws/eks.dart`

- `AwsEksCluster`, `name`: `AwsEksAccessEntry.clusterName`,
  `AwsEksAccessPolicyAssociation.clusterName`, `AwsEksAddon.clusterName`,
  `AwsEksCapability.clusterName`, `AwsEksFargateProfile.clusterName`,
  `AwsEksIdentityProviderConfig.clusterName`, `AwsEksNodeGroup.clusterName`,
  `AwsEksPodIdentityAssociation.clusterName`,
  `DataAwsEksAccessEntry.clusterName`, `DataAwsEksAddon.clusterName`,
  `DataAwsEksNodeGroup.clusterName`, `DataAwsEksNodeGroups.clusterName`.
- `AwsIamRole`, `arn`: `AwsEksAddon.serviceAccountRoleArn`,
  `AwsEksFargateProfile.podExecutionRoleArn`, `AwsEksNodeGroup.nodeRoleArn`,
  `AwsEksPodIdentityAssociation.targetRoleArn`,
  `EksClusterComputeConfig.nodeRoleArn`.
- `AwsKeyPair`, `key_name`: `EksNodeGroupRemoteAccess.ec2SshKey`.
- `AwsLaunchTemplate`, `id`: `EksNodeGroupIdentifierId.id`.
- `AwsLaunchTemplate`, `name`: `EksNodeGroupIdentifierName.name`.
- `AwsSecurityGroup`, `id`: `EksNodeGroupRemoteAccess.sourceSecurityGroupIds`.

#### `terradart_aws/elastic_beanstalk.dart`

- `AwsElasticBeanstalkApplication`, `name`:
  `AwsElasticBeanstalkApplicationVersion.application`,
  `AwsElasticBeanstalkConfigurationTemplate.application`,
  `AwsElasticBeanstalkEnvironment.application`.
- `AwsElasticBeanstalkApplicationVersion`, `name`:
  `AwsElasticBeanstalkEnvironment.versionLabel`.
- `AwsElasticBeanstalkConfigurationTemplate`, `name`:
  `ElasticBeanstalkEnvironmentPlatformTemplateName.templateName`.
- `AwsS3Object`, `key`: `AwsElasticBeanstalkApplicationVersion.key`.

#### `terradart_aws/elasticache.dart`

- `AwsElasticacheCluster`, `cluster_id`:
  `DataAwsElasticacheServiceUpdateActions.cacheClusterId`.
- `AwsElasticacheParameterGroup`, `name`:
  `AwsElasticacheGlobalReplicationGroup.parameterGroupName`,
  `AwsElasticacheReplicationGroup.parameterGroupName`.
- `AwsElasticacheReplicationGroup`, `id`:
  `AwsElasticacheGlobalReplicationGroup.primaryReplicationGroupId`,
  `ElasticacheClusterSourceReplicationGroupId.replicationGroupId`.
- `AwsElasticacheReplicationGroup`, `replication_group_id`:
  `DataAwsElasticacheServiceUpdateActions.replicationGroupId`.
- `AwsElasticacheSubnetGroup`, `name`: `AwsElasticacheCluster.subnetGroupName`,
  `AwsElasticacheReplicationGroup.subnetGroupName`.
- `AwsElasticacheUser`, `user_id`: `AwsElasticacheUserGroup.userIds`,
  `AwsElasticacheUserGroupAssociation.userId`.
- `AwsElasticacheUserGroup`, `id`: `AwsElasticacheServerlessCache.userGroupId`,
  `ElasticacheReplicationGroupAuthUserGroupIds.userGroupIds`.
- `AwsElasticacheUserGroup`, `user_group_id`:
  `AwsElasticacheUserGroupAssociation.userGroupId`.
- `AwsSnsTopic`, `arn`: `AwsElasticacheCluster.notificationTopicArn`.

#### `terradart_aws/elasticsearch.dart`

- `AwsAcmCertificate`, `arn`:
  `ElasticsearchDomainEndpointOptions.customEndpointCertificateArn`.
- `AwsElasticsearchDomain`, `arn`: `AwsElasticsearchVpcEndpoint.domainArn`.
- `AwsElasticsearchDomain`, `domain_name`:
  `AwsElasticsearchDomainPolicy.domainName`,
  `AwsElasticsearchDomainSamlOptions.domainName`.
- `AwsIamUser`, `arn`: `ElasticsearchDomainMasterUserOptions.masterUserArn`.

#### `terradart_aws/elastictranscoder.dart`

- `AwsKmsKey`, `arn`: `AwsElastictranscoderPipeline.awsKmsKeyArn`.
- `AwsS3Bucket`, `bucket`: `AwsElastictranscoderPipeline.outputBucket`.
- `AwsSnsTopic`, `arn`: `ElastictranscoderPipelineNotifications.completed`,
  `ElastictranscoderPipelineNotifications.warning`.

#### `terradart_aws/elb.dart`

- `AwsAlbListener`, `arn`: `AwsAlbListenerRule.listenerArn`.
- `AwsAlbTargetGroup`, `arn`: `AlbListenerRuleAction.targetGroupArn`.
- `AwsCognitoUserPool`, `arn`: `LbListenerAuthenticateCognito.userPoolArn`,
  `LbListenerRuleAuthenticateCognito.userPoolArn`.
- `AwsCognitoUserPoolClient`, `id`:
  `LbListenerAuthenticateCognito.userPoolClientId`,
  `LbListenerRuleAuthenticateCognito.userPoolClientId`.
- `AwsCognitoUserPoolDomain`, `domain`:
  `LbListenerAuthenticateCognito.userPoolDomain`,
  `LbListenerRuleAuthenticateCognito.userPoolDomain`.
- `AwsEip`, `id`: `LbSubnetMapping.allocationId`.
- `AwsElb`, `id`: `AwsElbAttachment.elb`.
- `AwsIamServerCertificate`, `arn`: `ElbListener.sslCertificateId`.
- `AwsInstance`, `id`: `AwsElb.instances`, `AwsElbAttachment.instance`.
- `AwsLbListener`, `arn`: `AwsLbListenerCertificate.listenerArn`,
  `AwsLbListenerRule.listenerArn`, `DataAwsLbListenerRule.listenerArn`.
- `AwsLbTargetGroup`, `arn`: `AwsAlbTargetGroupAttachment.targetGroupArn`,
  `AwsLbTargetGroupAttachment.targetGroupArn`,
  `LbListenerRuleAction.targetGroupArn`, `LbListenerRuleTargetGroup.arn`,
  `LbListenerTargetGroup.arn`.
- `AwsLbTrustStore`, `arn`: `AwsLbTrustStoreRevocation.trustStoreArn`,
  `LbListenerMutualAuthentication.trustStoreArn`.
- `AwsLoadBalancerPolicy`, `policy_name`:
  `AwsLoadBalancerBackendServerPolicy.policyNames`,
  `AwsLoadBalancerListenerPolicy.policyNames`.
- `AwsS3Bucket`, `bucket`: `AwsLbTrustStore.caCertificatesBundleS3Bucket`,
  `AwsLbTrustStoreRevocation.revocationsS3Bucket`.
- `AwsS3Object`, `key`: `AwsLbTrustStore.caCertificatesBundleS3Key`,
  `AwsLbTrustStoreRevocation.revocationsS3Key`.
- `AwsVpcIpamPool`, `id`: `LbIpamPools.ipv4IpamPoolId`.

#### `terradart_aws/emr.dart`

- `AwsAmi`, `id`: `AwsEmrCluster.customAmiId`.
- `AwsEmrCluster`, `id`: `AwsEmrInstanceFleet.clusterId`,
  `AwsEmrInstanceGroup.clusterId`, `AwsEmrManagedScalingPolicy.clusterId`.
- `AwsEmrSecurityConfiguration`, `name`: `AwsEmrCluster.securityConfiguration`.
- `AwsEmrStudio`, `id`: `AwsEmrStudioSessionMapping.studioId`.
- `AwsIamInstanceProfile`, `arn`: `EmrClusterEc2Attributes.instanceProfile`.
- `AwsIamPolicy`, `arn`: `AwsEmrStudioSessionMapping.sessionPolicyArn`.
- `AwsIamRole`, `arn`: `AwsEmrCluster.autoscalingRole`,
  `AwsEmrStudio.userRole`.
- `AwsKmsKey`, `arn`: `AwsEmrCluster.logEncryptionKmsKeyId`.
- `AwsSecurityGroup`, `id`: `AwsEmrStudio.engineSecurityGroupId`,
  `AwsEmrStudio.workspaceSecurityGroupId`,
  `EmrClusterEc2Attributes.additionalMasterSecurityGroups`,
  `EmrClusterEc2Attributes.additionalSlaveSecurityGroups`,
  `EmrClusterEc2Attributes.emrManagedMasterSecurityGroup`,
  `EmrClusterEc2Attributes.emrManagedSlaveSecurityGroup`,
  `EmrClusterEc2Attributes.serviceAccessSecurityGroup`.

#### `terradart_aws/evidently.dart`

- `AwsEvidentlyFeature`, `name`: `EvidentlyLaunchGroups.feature`.
- `AwsEvidentlyProject`, `name`: `AwsEvidentlyFeature.project`,
  `AwsEvidentlyLaunch.project`.
- `AwsEvidentlySegment`, `name`: `EvidentlyLaunchSegmentOverrides.segment`.

#### `terradart_aws/finspace.dart`

- `AwsEc2TransitGateway`, `id`:
  `FinspaceKxEnvironmentTransitGatewayConfiguration.transitGatewayId`.
- `AwsFinspaceKxDatabase`, `name`: `AwsFinspaceKxDataview.databaseName`,
  `FinspaceKxClusterDatabase.databaseName`.
- `AwsFinspaceKxDataview`, `name`: `FinspaceKxClusterDatabase.dataviewName`.
- `AwsFinspaceKxEnvironment`, `id`: `AwsFinspaceKxCluster.environmentId`,
  `AwsFinspaceKxDatabase.environmentId`, `AwsFinspaceKxDataview.environmentId`,
  `AwsFinspaceKxScalingGroup.environmentId`, `AwsFinspaceKxUser.environmentId`,
  `AwsFinspaceKxVolume.environmentId`.
- `AwsFinspaceKxScalingGroup`, `name`:
  `FinspaceKxClusterScalingGroupConfiguration.scalingGroupName`.
- `AwsFinspaceKxVolume`, `name`:
  `FinspaceKxClusterSavedownStorageConfiguration.volumeName`,
  `FinspaceKxClusterTickerplantLogConfiguration.tickerplantLogVolumes`,
  `FinspaceKxDataviewSegmentConfigurations.volumeName`.
- `AwsIamRole`, `arn`: `AwsFinspaceKxCluster.executionRole`,
  `AwsFinspaceKxUser.iamRole`.
- `AwsS3Object`, `key`: `FinspaceKxClusterCode.s3Key`.

#### `terradart_aws/fis.dart`

- `AwsCloudwatchDashboard`, `dashboard_arn`:
  `FisExperimentTemplateCloudwatchDashboard.dashboardArn`.
- `AwsFisExperimentTemplate`, `id`:
  `AwsFisTargetAccountConfiguration.experimentTemplateId`.

#### `terradart_aws/fms.dart`

- `AwsFmsResourceSet`, `id`: `AwsFmsPolicy.resourceSetIds`.

#### `terradart_aws/fsx.dart`

- `AwsCloudwatchLogGroup`, `arn`:
  `FsxLustreFileSystemLogConfiguration.destination`,
  `FsxWindowsFileSystemAuditLogConfiguration.auditLogDestination`.
- `AwsDirectoryServiceDirectory`, `id`:
  `FsxWindowsFileSystemActiveDirectoryId.activeDirectoryId`.
- `AwsDirectoryServiceDirectory`, `name`:
  `FsxWindowsFileSystemSelfManagedActiveDirectory.domainName`.
- `AwsFsxBackup`, `id`: `AwsFsxLustreFileSystem.backupId`,
  `AwsFsxWindowsFileSystem.backupId`.
- `AwsFsxLustreFileSystem`, `id`:
  `AwsFsxDataRepositoryAssociation.fileSystemId`.
- `AwsFsxOntapFileSystem`, `id`:
  `AwsFsxOntapStorageVirtualMachine.fileSystemId`.
- `AwsFsxOntapStorageVirtualMachine`, `id`:
  `AwsFsxOntapVolume.storageVirtualMachineId`.
- `AwsFsxOntapVolume`, `id`: `AwsFsxBackup.volumeId`,
  `FsxS3AccessPointAttachmentOntapConfiguration.volumeId`.
- `AwsFsxOpenzfsVolume`, `id`:
  `FsxS3AccessPointAttachmentOpenzfsConfiguration.volumeId`.
- `AwsRouteTable`, `id`: `AwsFsxOntapFileSystem.routeTableIds`,
  `AwsFsxOpenzfsFileSystem.routeTableIds`.
- `AwsSecretsmanagerSecret`, `arn`:
  `FsxWindowsFileSystemSelfManagedActiveDirectory.domainJoinServiceAccountSecret`.
- `AwsSubnet`, `id`: `AwsFsxOntapFileSystem.preferredSubnetId`,
  `AwsFsxOpenzfsFileSystem.preferredSubnetId`,
  `AwsFsxWindowsFileSystem.preferredSubnetId`.

#### `terradart_aws/gamelift.dart`

- `AwsGameliftBuild`, `id`: `GameliftFleetArtifactBuildId.buildId`.
- `AwsGameliftFleet`, `id`: `GameliftAliasRoutingStrategy.fleetId`.
- `AwsGameliftScript`, `id`: `GameliftFleetArtifactScriptId.scriptId`.
- `AwsIamRole`, `arn`: `AwsGameliftFleet.instanceRoleArn`.
- `AwsLaunchTemplate`, `id`: `GameliftGameServerGroupIdentifierId.id`.
- `AwsLaunchTemplate`, `name`: `GameliftGameServerGroupIdentifierName.name`.
- `AwsSnsTopic`, `arn`: `AwsGameliftGameSessionQueue.notificationTarget`.

#### `terradart_aws/glacier.dart`

- `AwsGlacierVault`, `name`: `AwsGlacierVaultLock.vaultName`.

#### `terradart_aws/globalaccelerator.dart`

- `AwsGlobalacceleratorAccelerator`, `arn`:
  `AwsGlobalacceleratorListener.acceleratorArn`.
- `AwsGlobalacceleratorCrossAccountAttachment`, `arn`:
  `GlobalacceleratorEndpointGroupEndpointConfiguration.attachmentArn`.
- `AwsGlobalacceleratorCustomRoutingAccelerator`, `arn`:
  `AwsGlobalacceleratorCustomRoutingListener.acceleratorArn`.
- `AwsGlobalacceleratorCustomRoutingListener`, `arn`:
  `AwsGlobalacceleratorCustomRoutingEndpointGroup.listenerArn`.
- `AwsGlobalacceleratorListener`, `arn`:
  `AwsGlobalacceleratorEndpointGroup.listenerArn`.
- `AwsS3Bucket`, `bucket`:
  `GlobalacceleratorAcceleratorAttributes.flowLogsS3Bucket`.
- `AwsSubnet`, `id`:
  `GlobalacceleratorCustomRoutingEndpointGroupEndpointConfiguration.endpointId`.

#### `terradart_aws/glue.dart`

- `AwsDynamodbTable`, `name`: `GlueCrawlerDynamodbTarget.path`.
- `AwsGlueCatalogDatabase`, `name`: `AwsGlueCatalogTable.databaseName`,
  `AwsGlueCatalogTableOptimizer.databaseName`, `AwsGlueCrawler.databaseName`,
  `AwsGluePartition.databaseName`, `AwsGluePartitionIndex.databaseName`,
  `AwsGlueUserDefinedFunction.databaseName`,
  `DataAwsGlueCatalogTable.databaseName`,
  `GlueCatalogDatabaseTargetDatabase.databaseName`,
  `GlueCatalogTableTargetTable.databaseName`,
  `GlueCrawlerCatalogTarget.databaseName`,
  `GlueDataQualityRulesetTargetTable.databaseName`,
  `GlueMlTransformInputRecordTables.databaseName`.
- `AwsGlueCatalogTable`, `name`: `AwsGlueCatalogTableOptimizer.tableName`,
  `AwsGluePartition.tableName`, `AwsGluePartitionIndex.tableName`,
  `GlueCatalogTableTargetTable.name`, `GlueCrawlerCatalogTarget.tables`,
  `GlueDataQualityRulesetTargetTable.tableName`,
  `GlueMlTransformInputRecordTables.tableName`.
- `AwsGlueClassifier`, `id`: `AwsGlueCrawler.classifiers`.
- `AwsGlueConnection`, `name`: `AwsGlueJob.connections`,
  `GlueCatalogFederatedCatalog.connectionName`,
  `GlueCatalogFederatedCatalog.identifier`,
  `GlueCatalogTableRepresentations.validationConnection`,
  `GlueCrawlerDeltaTarget.connectionName`,
  `GlueCrawlerHudiTarget.connectionName`,
  `GlueCrawlerIcebergTarget.connectionName`,
  `GlueCrawlerJdbcTarget.connectionName`,
  `GlueCrawlerMongodbTarget.connectionName`,
  `GlueCrawlerS3Target.connectionName`.
- `AwsGlueCrawler`, `name`: `GlueTriggerActions.crawlerName`,
  `GlueTriggerConditions.crawlerName`.
- `AwsGlueJob`, `name`: `GlueTriggerActions.jobName`,
  `GlueTriggerConditions.jobName`.
- `AwsGlueRegistry`, `arn`: `AwsGlueSchema.registryArn`.
- `AwsGlueSchema`, `arn`: `GlueCatalogTableSchemaIdSchemaArn.schemaArn`.
- `AwsGlueSchema`, `registry_name`: `GlueCatalogTableSchemaId.registryName`.
- `AwsGlueSchema`, `schema_name`:
  `GlueCatalogTableSchemaIdSchemaName.schemaName`.
- `AwsGlueSecurityConfiguration`, `name`:
  `AwsGlueCrawler.securityConfiguration`,
  `AwsGlueDevEndpoint.securityConfiguration`,
  `GlueTriggerActions.securityConfiguration`.
- `AwsGlueWorkflow`, `name`: `AwsGlueTrigger.workflowName`.
- `AwsIamRole`, `arn`: `GlueCatalogDataLakeAccessProperties.dataTransferRole`,
  `GlueDataCatalogEncryptionSettingsEncryptionAtRest.catalogEncryptionServiceRole`.
- `AwsKmsKey`, `arn`:
  `GlueDataCatalogEncryptionSettingsConnectionPasswordEncryption.awsKmsKeyId`,
  `GlueDataCatalogEncryptionSettingsEncryptionAtRest.sseAwsKmsKeyId`.
- `AwsSecretsmanagerSecret`, `arn`:
  `GlueConnectionAuthenticationConfiguration.secretArn`.
- `AwsSecurityGroup`, `id`:
  `GlueConnectionPhysicalConnectionRequirements.securityGroupIdList`.
- `AwsSqsQueue`, `arn`: `GlueCrawlerCatalogTarget.dlqEventQueueArn`,
  `GlueCrawlerCatalogTarget.eventQueueArn`,
  `GlueCrawlerS3Target.dlqEventQueueArn`, `GlueCrawlerS3Target.eventQueueArn`.

#### `terradart_aws/grafana.dart`

- `AwsEc2ManagedPrefixList`, `id`:
  `GrafanaWorkspaceNetworkAccessControl.prefixListIds`.
- `AwsGrafanaWorkspace`, `id`: `AwsGrafanaLicenseAssociation.workspaceId`,
  `AwsGrafanaRoleAssociation.workspaceId`,
  `AwsGrafanaWorkspaceApiKey.workspaceId`,
  `AwsGrafanaWorkspaceSamlConfiguration.workspaceId`,
  `AwsGrafanaWorkspaceServiceAccount.workspaceId`,
  `AwsGrafanaWorkspaceServiceAccountToken.workspaceId`.
- `AwsGrafanaWorkspaceServiceAccount`, `service_account_id`:
  `AwsGrafanaWorkspaceServiceAccountToken.serviceAccountId`.
- `AwsOrganizationsOrganizationalUnit`, `id`:
  `AwsGrafanaWorkspace.organizationalUnits`.
- `AwsVpcEndpoint`, `id`: `GrafanaWorkspaceNetworkAccessControl.vpceIds`.

#### `terradart_aws/guardduty.dart`

- `AwsGuarddutyDetector`, `id`: `AwsGuarddutyDetectorFeature.detectorId`,
  `AwsGuarddutyFilter.detectorId`, `AwsGuarddutyInviteAccepter.detectorId`,
  `AwsGuarddutyIpset.detectorId`, `AwsGuarddutyMember.detectorId`,
  `AwsGuarddutyMemberDetectorFeature.detectorId`,
  `AwsGuarddutyOrganizationConfiguration.detectorId`,
  `AwsGuarddutyOrganizationConfigurationFeature.detectorId`,
  `AwsGuarddutyPublishingDestination.detectorId`,
  `AwsGuarddutyThreatintelset.detectorId`,
  `DataAwsGuarddutyFindingIds.detectorId`.

#### `terradart_aws/iam.dart`

- `AwsIamGroupPolicy`, `name`: `AwsIamGroupPoliciesExclusive.policyNames`.
- `AwsIamRole`, `arn`: `DataAwsIamSessionContext.arn`.
- `AwsIamRolePolicy`, `name`: `AwsIamRolePoliciesExclusive.policyNames`.
- `AwsIamUser`, `arn`: `DataAwsIamPrincipalPolicySimulation.policySourceArn`.
- `AwsIamUserPolicy`, `name`: `AwsIamUserPoliciesExclusive.policyNames`.

#### `terradart_aws/identitystore.dart`

- `AwsIdentitystoreGroup`, `group_id`:
  `AwsIdentitystoreGroupMembership.groupId`,
  `DataAwsIdentitystoreGroupMemberships.groupId`.

#### `terradart_aws/imagebuilder.dart`

- `AwsAmi`, `id`: `ImagebuilderContainerRecipeInstanceConfiguration.image`.
- `AwsCloudwatchLogGroup`, `name`:
  `ImagebuilderImagePipelineLoggingConfiguration.imageLogGroupName`,
  `ImagebuilderImagePipelineLoggingConfiguration.pipelineLogGroupName`.
- `AwsEbsSnapshot`, `id`: `ImagebuilderContainerRecipeEbs.snapshotId`,
  `ImagebuilderImageRecipeEbs.snapshotId`.
- `AwsEcrRepository`, `name`:
  `ImagebuilderContainerRecipeTargetRepository.repositoryName`,
  `ImagebuilderImageEcrConfiguration.repositoryName`,
  `ImagebuilderImagePipelineEcrConfiguration.repositoryName`.
- `AwsIamInstanceProfile`, `name`:
  `AwsImagebuilderInfrastructureConfiguration.instanceProfileName`.
- `AwsIamRole`, `arn`: `AwsImagebuilderImage.executionRole`,
  `AwsImagebuilderLifecyclePolicy.executionRole`.
- `AwsImagebuilderComponent`, `arn`:
  `ImagebuilderContainerRecipeComponent.componentArn`,
  `ImagebuilderImageRecipeComponent.componentArn`.
- `AwsImagebuilderContainerRecipe`, `arn`:
  `ImagebuilderImageContainerRecipeArn.containerRecipeArn`,
  `ImagebuilderImagePipelineContainerRecipeArn.containerRecipeArn`.
- `AwsImagebuilderDistributionConfiguration`, `arn`:
  `AwsImagebuilderImage.distributionConfigurationArn`,
  `AwsImagebuilderImagePipeline.distributionConfigurationArn`.
- `AwsImagebuilderImageRecipe`, `arn`:
  `ImagebuilderImagePipelineImageRecipeArn.imageRecipeArn`,
  `ImagebuilderImageRecipeArnChoice.imageRecipeArn`.
- `AwsImagebuilderImageRecipe`, `name`:
  `ImagebuilderLifecyclePolicyRecipe.name`.
- `AwsImagebuilderInfrastructureConfiguration`, `arn`:
  `AwsImagebuilderImage.infrastructureConfigurationArn`,
  `AwsImagebuilderImagePipeline.infrastructureConfigurationArn`.
- `AwsImagebuilderWorkflow`, `arn`:
  `ImagebuilderImagePipelineWorkflow.workflowArn`,
  `ImagebuilderImageWorkflow.workflowArn`.
- `AwsKeyPair`, `key_name`:
  `AwsImagebuilderInfrastructureConfiguration.keyPair`.
- `AwsLaunchTemplate`, `id`:
  `ImagebuilderDistributionConfigurationLaunchTemplate.launchTemplateId`,
  `ImagebuilderDistributionConfigurationLaunchTemplateConfiguration.launchTemplateId`.
- `AwsLaunchTemplate`, `name`:
  `ImagebuilderDistributionConfigurationLaunchTemplate.launchTemplateName`.
- `AwsLicensemanagerLicenseConfiguration`, `id`:
  `ImagebuilderDistributionConfigurationDistribution.licenseConfigurationArns`.
- `AwsOrganizationsOrganization`, `arn`:
  `ImagebuilderDistributionConfigurationLaunchPermission.organizationArns`.
- `AwsOrganizationsOrganizationalUnit`, `arn`:
  `ImagebuilderDistributionConfigurationLaunchPermission.organizationalUnitArns`.

#### `terradart_aws/inspector.dart`

- `AwsInspectorAssessmentTarget`, `arn`:
  `AwsInspectorAssessmentTemplate.targetArn`.
- `AwsInspectorResourceGroup`, `arn`:
  `AwsInspectorAssessmentTarget.resourceGroupArn`.

#### `terradart_aws/iot.dart`

- `AwsAcmCertificate`, `arn`:
  `AwsIotDomainConfiguration.serverCertificateArns`.
- `AwsIamRole`, `arn`: `AwsIotProvisioningTemplate.provisioningRoleArn`.
- `AwsIotAuthorizer`, `name`:
  `IotDomainConfigurationAuthorizerConfig.defaultAuthorizerName`.
- `AwsIotPolicy`, `name`: `AwsIotPolicyAttachment.policy`.
- `AwsIotThing`, `name`: `AwsIotThingGroupMembership.thingName`,
  `AwsIotThingPrincipalAttachment.thing`.
- `AwsIotThingGroup`, `name`: `AwsIotThingGroup.parentGroupName`,
  `AwsIotThingGroupMembership.thingGroupName`.
- `AwsIotThingType`, `name`: `AwsIotThing.thingTypeName`.
- `AwsLambdaFunction`, `arn`: `AwsIotAuthorizer.authorizerFunctionArn`.
- `AwsSnsTopic`, `arn`: `IotTopicRuleSns.targetArn`.

#### `terradart_aws/ivs.dart`

- `AwsIvsChannel`, `arn`: `DataAwsIvsStreamKey.channelArn`.

#### `terradart_aws/ivschat.dart`

- `AwsIvschatLoggingConfiguration`, `arn`:
  `AwsIvschatRoom.loggingConfigurationIdentifiers`.
- `AwsKinesisFirehoseDeliveryStream`, `name`:
  `IvschatLoggingConfigurationFirehose.deliveryStreamName`.

#### `terradart_aws/kendra.dart`

- `AwsKendraFaq`, `faq_id`:
  `KendraExperienceContentSourceConfiguration.faqIds`.
- `AwsKendraIndex`, `id`: `AwsKendraDataSource.indexId`,
  `AwsKendraExperience.indexId`, `AwsKendraFaq.indexId`,
  `AwsKendraQuerySuggestionsBlockList.indexId`, `AwsKendraThesaurus.indexId`,
  `DataAwsKendraExperience.indexId`, `DataAwsKendraFaq.indexId`,
  `DataAwsKendraQuerySuggestionsBlockList.indexId`,
  `DataAwsKendraThesaurus.indexId`.
- `AwsS3Object`, `key`: `KendraFaqS3Path.key`,
  `KendraQuerySuggestionsBlockListSourceS3Path.key`,
  `KendraThesaurusSourceS3Path.key`.

#### `terradart_aws/keyspaces.dart`

- `AwsKeyspacesKeyspace`, `name`: `AwsKeyspacesTable.keyspaceName`.

#### `terradart_aws/kinesis.dart`

- `AwsCloudwatchLogStream`, `arn`:
  `KinesisAnalyticsApplicationCloudwatchLoggingOptions.logStreamArn`.
- `AwsCloudwatchLogStream`, `name`:
  `KinesisFirehoseDeliveryStreamCloudwatchLoggingOptions.logStreamName`.
- `AwsElasticsearchDomain`, `arn`:
  `KinesisFirehoseDeliveryStreamElasticsearchConfigurationDomainArn.domainArn`.
- `AwsGlueCatalogDatabase`, `name`:
  `KinesisFirehoseDeliveryStreamDestinationTableConfiguration.databaseName`.
- `AwsGlueCatalogTable`, `name`:
  `KinesisFirehoseDeliveryStreamDestinationTableConfiguration.tableName`,
  `KinesisFirehoseDeliveryStreamSchemaConfiguration.tableName`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `KinesisAnalyticsApplicationKinesisFirehose.resourceArn`.
- `AwsKinesisStream`, `arn`: `AwsKinesisStreamConsumer.streamArn`,
  `DataAwsKinesisStreamConsumer.streamArn`,
  `KinesisAnalyticsApplicationKinesisStream.resourceArn`,
  `KinesisFirehoseDeliveryStreamKinesisSourceConfiguration.kinesisStreamArn`.
- `AwsLambdaFunction`, `arn`: `KinesisAnalyticsApplicationLambda.resourceArn`.
- `AwsMskServerlessCluster`, `arn`:
  `KinesisFirehoseDeliveryStreamMskSourceConfiguration.mskClusterArn`.
- `AwsOpensearchDomain`, `arn`:
  `KinesisFirehoseDeliveryStreamOpensearchConfigurationDomainArn.domainArn`.
- `AwsSecretsmanagerSecret`, `arn`:
  `KinesisFirehoseDeliveryStreamSecretsManagerConfiguration.secretArn`.

#### `terradart_aws/kinesisanalyticsv2.dart`

- `AwsCloudwatchLogStream`, `arn`:
  `Kinesisanalyticsv2ApplicationCloudwatchLoggingOptions.logStreamArn`.
- `AwsIamRole`, `arn`: `AwsKinesisanalyticsv2Application.serviceExecutionRole`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `Kinesisanalyticsv2ApplicationKinesisFirehoseInput.resourceArn`,
  `Kinesisanalyticsv2ApplicationKinesisFirehoseOutput.resourceArn`.
- `AwsKinesisStream`, `arn`:
  `Kinesisanalyticsv2ApplicationKinesisStreamsInput.resourceArn`,
  `Kinesisanalyticsv2ApplicationKinesisStreamsOutput.resourceArn`.
- `AwsKinesisanalyticsv2Application`, `name`:
  `AwsKinesisanalyticsv2ApplicationSnapshot.applicationName`.
- `AwsLambdaFunction`, `arn`:
  `Kinesisanalyticsv2ApplicationInputLambdaProcessor.resourceArn`,
  `Kinesisanalyticsv2ApplicationLambdaOutput.resourceArn`.
- `AwsS3Object`, `key`:
  `Kinesisanalyticsv2ApplicationS3ContentLocation.fileKey`.
- `AwsS3Object`, `version_id`:
  `Kinesisanalyticsv2ApplicationS3ContentLocation.objectVersion`.

#### `terradart_aws/kms.dart`

- `AwsKmsExternalKey`, `arn`: `AwsKmsReplicaExternalKey.primaryKeyArn`.
- `AwsKmsKey`, `arn`: `AwsKmsReplicaKey.primaryKeyArn`.

#### `terradart_aws/lakeformation.dart`

- `AwsGlueCatalogDatabase`, `name`:
  `DataLakeformationPermissionsDatabase.name`,
  `DataLakeformationPermissionsTable.databaseName`,
  `DataLakeformationPermissionsTableWithColumns.databaseName`,
  `LakeformationDataCellsFilterTableData.databaseName`,
  `LakeformationOptInDatabase.name`, `LakeformationOptInTable.databaseName`,
  `LakeformationPermissionsDatabase.name`,
  `LakeformationPermissionsTable.databaseName`,
  `LakeformationPermissionsTableWithColumns.databaseName`,
  `LakeformationResourceLfTagDatabase.name`,
  `LakeformationResourceLfTagTable.databaseName`,
  `LakeformationResourceLfTagTableWithColumns.databaseName`,
  `LakeformationResourceLfTagsDatabase.name`,
  `LakeformationResourceLfTagsTable.databaseName`,
  `LakeformationResourceLfTagsTableWithColumns.databaseName`.
- `AwsGlueCatalogTable`, `name`: `DataLakeformationPermissionsTable.name`,
  `DataLakeformationPermissionsTableWithColumns.name`,
  `LakeformationDataCellsFilterTableData.tableName`,
  `LakeformationOptInTable.name`, `LakeformationPermissionsTable.name`,
  `LakeformationPermissionsTableWithColumns.name`,
  `LakeformationResourceLfTagTable.name`,
  `LakeformationResourceLfTagTableWithColumns.name`,
  `LakeformationResourceLfTagsTable.name`,
  `LakeformationResourceLfTagsTableWithColumns.name`.
- `AwsLakeformationLfTag`, `key`: `DataLakeformationPermissionsExpression.key`,
  `DataLakeformationPermissionsLfTag.key`,
  `LakeformationLfTagExpression.tagKey`,
  `LakeformationPermissionsExpression.key`,
  `LakeformationPermissionsLfTag.key`, `LakeformationResourceLfTag.key`,
  `LakeformationResourceLfTagsLfTag.key`.

#### `terradart_aws/lambda.dart`

- `AwsGlueRegistry`, `arn`:
  `LambdaEventSourceMappingSchemaRegistryConfig.schemaRegistryUri`.
- `AwsIamRole`, `arn`:
  `LambdaCapacityProviderPermissionsConfig.capacityProviderOperatorRoleArn`.
- `AwsLambdaCapacityProvider`, `arn`:
  `LambdaFunctionLambdaManagedInstancesCapacityProviderConfig.capacityProviderArn`.
- `AwsLambdaCodeSigningConfig`, `arn`:
  `AwsLambdaFunction.codeSigningConfigArn`.
- `AwsLambdaLayerVersion`, `arn`: `AwsLambdaFunction.layers`.
- `AwsS3Object`, `key`: `AwsLambdaLayerVersion.s3Key`.
- `AwsSecurityGroup`, `id`: `AwsLambdaFunction.replacementSecurityGroupIds`.
- `AwsSignerSigningProfile`, `version_arn`:
  `LambdaCodeSigningConfigAllowedPublishers.signingProfileVersionArns`.

#### `terradart_aws/lambdacore.dart`

- `AwsIamRole`, `arn`: `AwsLambdacoreNetworkConnector.operatorRole`.

#### `terradart_aws/lambdamicrovms.dart`

- `AwsIamRole`, `arn`: `AwsLambdamicrovmsImage.buildRoleArn`.
- `AwsLambdamicrovmsImage`, `arn`: `AwsLambdamicrovmsMicrovm.imageArn`,
  `DataAwsLambdamicrovmsImageVersion.imageIdentifier`.

#### `terradart_aws/lambdaweb.dart`

- `AwsLambdawebFunctionRevision`, `revision_id`:
  `LambdawebFunctionEndpointRevisionWeight.revisionId`.
- `AwsS3Object`, `key`: `LambdawebFunctionRevisionS3Object.key`.

#### `terradart_aws/lex.dart`

- `AwsLambdaFunction`, `arn`: `LexIntentCodeHook.uri`,
  `LexIntentDialogCodeHook.uri`.
- `AwsLexBot`, `name`: `AwsLexBotAlias.botName`, `DataAwsLexBotAlias.botName`.
- `AwsLexIntent`, `name`: `LexBotIntent.intentName`.
- `AwsLexSlotType`, `name`: `LexIntentSlot.slotType`.

#### `terradart_aws/lexv2models.dart`

- `AwsKendraIndex`, `arn`:
  `Lexv2modelsIntentDataSourceConfigurationKendraConfiguration.kendraIndex`.
- `AwsLexv2modelsBot`, `id`: `AwsLexv2modelsBotLocale.botId`,
  `AwsLexv2modelsBotVersion.botId`, `AwsLexv2modelsIntent.botId`,
  `AwsLexv2modelsSlot.botId`, `AwsLexv2modelsSlotType.botId`.
- `AwsLexv2modelsBotLocale`, `locale_id`: `AwsLexv2modelsIntent.localeId`,
  `AwsLexv2modelsSlot.localeId`, `AwsLexv2modelsSlotType.localeId`.
- `AwsLexv2modelsSlotType`, `slot_type_id`:
  `Lexv2modelsSlotSpecification.slotTypeId`.

#### `terradart_aws/licensemanager.dart`

- `AwsLicensemanagerGrant`, `arn`: `AwsLicensemanagerGrantAccepter.grantArn`.

#### `terradart_aws/lightsail.dart`

- `AwsLightsailBucket`, `id`: `AwsLightsailBucketAccessKey.bucketName`,
  `AwsLightsailBucketResourceAccess.bucketName`.
- `AwsLightsailContainerService`, `name`:
  `AwsLightsailContainerServiceDeploymentVersion.serviceName`.
- `AwsLightsailDisk`, `name`: `AwsLightsailDiskAttachment.diskName`.
- `AwsLightsailInstance`, `name`: `AwsLightsailDiskAttachment.instanceName`,
  `AwsLightsailInstancePublicPorts.instanceName`,
  `AwsLightsailLbAttachment.instanceName`,
  `AwsLightsailStaticIpAttachment.instanceName`.
- `AwsLightsailKeyPair`, `name`: `AwsLightsailInstance.keyPairName`.
- `AwsLightsailLb`, `id`: `AwsLightsailLbCertificate.lbName`.
- `AwsLightsailLb`, `name`: `AwsLightsailLbAttachment.lbName`,
  `AwsLightsailLbCertificateAttachment.lbName`,
  `AwsLightsailLbHttpsRedirectionPolicy.lbName`,
  `AwsLightsailLbStickinessPolicy.lbName`.
- `AwsLightsailLbCertificate`, `name`:
  `AwsLightsailLbCertificateAttachment.certificateName`.
- `AwsLightsailStaticIp`, `name`:
  `AwsLightsailStaticIpAttachment.staticIpName`.

#### `terradart_aws/location.dart`

- `AwsLocationGeofenceCollection`, `collection_arn`:
  `AwsLocationTrackerAssociation.consumerArn`,
  `DataAwsLocationTrackerAssociation.consumerArn`.
- `AwsLocationTracker`, `tracker_name`:
  `AwsLocationTrackerAssociation.trackerName`,
  `DataAwsLocationTrackerAssociation.trackerName`,
  `DataAwsLocationTrackerAssociations.trackerName`.

#### `terradart_aws/m2.dart`

- `AwsEfsFileSystem`, `id`: `M2EnvironmentEfs.fileSystemId`.
- `AwsFsxLustreFileSystem`, `id`: `M2EnvironmentFsx.fileSystemId`.
- `AwsM2Application`, `id`: `AwsM2Deployment.applicationId`.
- `AwsM2Environment`, `id`: `AwsM2Deployment.environmentId`.

#### `terradart_aws/macie2.dart`

- `AwsMacie2CustomDataIdentifier`, `id`:
  `AwsMacie2ClassificationJob.customDataIdentifierIds`.
- `AwsS3Bucket`, `bucket`: `Macie2ClassificationJobBucketDefinitions.buckets`.

#### `terradart_aws/mailmanager.dart`

- `AwsMailmanagerRuleSet`, `id`: `AwsMailmanagerIngressPoint.ruleSetId`.
- `AwsMailmanagerTrafficPolicy`, `id`:
  `AwsMailmanagerIngressPoint.trafficPolicyId`.
- `AwsSecretsmanagerSecretVersion`, `arn`:
  `MailmanagerRelayAuthenticationSecretArn.secretArn`.
- `AwsVpcEndpoint`, `id`:
  `MailmanagerIngressPointPrivateNetworkConfiguration.vpcEndpointId`.

#### `terradart_aws/media.dart`

- `AwsMediaStoreContainer`, `name`:
  `AwsMediaStoreContainerPolicy.containerName`.

#### `terradart_aws/medialive.dart`

- `AwsMedialiveInput`, `id`: `MedialiveChannelInputAttachments.inputId`.
- `AwsMedialiveInputSecurityGroup`, `id`:
  `AwsMedialiveInput.inputSecurityGroups`.
- `AwsMedialiveMultiplex`, `id`: `AwsMedialiveMultiplexProgram.multiplexId`.

#### `terradart_aws/memorydb.dart`

- `AwsMemorydbAcl`, `id`: `AwsMemorydbCluster.aclName`.
- `AwsMemorydbCluster`, `name`: `AwsMemorydbSnapshot.clusterName`.
- `AwsMemorydbMultiRegionCluster`, `multi_region_cluster_name`:
  `AwsMemorydbCluster.multiRegionClusterName`.
- `AwsMemorydbSnapshot`, `name`: `MemorydbClusterSnapshotName.snapshotName`.
- `AwsMemorydbSubnetGroup`, `id`: `AwsMemorydbCluster.subnetGroupName`.
- `AwsMemorydbUser`, `id`: `AwsMemorydbAcl.userNames`.

#### `terradart_aws/mq.dart`

- `AwsMqBroker`, `arn`: `AwsMqBroker.dataReplicationPrimaryBrokerArn`.
- `AwsMqConfiguration`, `id`: `MqBrokerConfiguration.id`.
- `AwsRamResourceShare`, `arn`: `AwsMqBroker.resourceShareArns`.

#### `terradart_aws/msk.dart`

- `AwsAcmpcaCertificateAuthority`, `arn`:
  `MskClusterTls.certificateAuthorityArns`.
- `AwsGlueSchema`, `arn`: `MskChannelRecordSchema.gsrArn`.
- `AwsIamRole`, `arn`: `AwsMskReplicator.serviceExecutionRoleArn`,
  `MskChannelIcebergDestination.serviceExecutionRoleArn`,
  `MskChannelS3Destination.serviceExecutionRoleArn`.
- `AwsKinesisFirehoseDeliveryStream`, `name`:
  `MskClusterFirehose.deliveryStream`, `MskReplicatorFirehose.deliveryStream`.
- `AwsKmsKey`, `arn`: `MskClusterEncryptionInfo.encryptionAtRestKmsKeyArn`.
- `AwsMskCluster`, `arn`: `AwsMskChannel.clusterArn`,
  `AwsMskScramSecretAssociation.clusterArn`,
  `AwsMskSingleScramSecretAssociation.clusterArn`, `AwsMskTopic.clusterArn`,
  `AwsMskVpcConnection.targetClusterArn`,
  `DataAwsMskBootstrapBrokers.clusterArn`, `DataAwsMskBrokerNodes.clusterArn`,
  `DataAwsMskTopic.clusterArn`, `MskReplicatorAmazonMskCluster.mskClusterArn`,
  `MskReplicatorSourceKafkaClusterArn.sourceKafkaClusterArn`,
  `MskReplicatorTargetKafkaClusterArn.targetKafkaClusterArn`.
- `AwsMskConfiguration`, `arn`: `MskClusterConfigurationInfo.arn`.
- `AwsMskTopic`, `arn`: `MskChannelTopicConfiguration.topicArn`.
- `AwsS3tablesTableBucket`, `arn`: `MskChannelCatalog.warehouseLocation`.
- `AwsSecretsmanagerSecret`, `arn`:
  `AwsMskScramSecretAssociation.secretArnList`,
  `AwsMskSingleScramSecretAssociation.secretArn`,
  `MskReplicatorEncryptionInTransit.rootCaCertificate`,
  `MskReplicatorSaslScram.secretArn`.
- `AwsSecurityGroup`, `id`: `MskReplicatorVpcConfig.securityGroupsIds`.
- `AwsSubnet`, `id`: `AwsMskVpcConnection.clientSubnets`,
  `MskClusterBrokerNodeGroupInfo.clientSubnets`.

#### `terradart_aws/mskconnect.dart`

- `AwsIamRole`, `arn`: `AwsMskconnectConnector.serviceExecutionRoleArn`.
- `AwsMskconnectCustomPlugin`, `arn`: `MskconnectConnectorCustomPlugin.arn`.
- `AwsMskconnectWorkerConfiguration`, `arn`:
  `MskconnectConnectorWorkerConfiguration.arn`.
- `AwsS3Object`, `key`: `MskconnectCustomPluginS3.fileKey`.
- `AwsS3Object`, `version_id`: `MskconnectCustomPluginS3.objectVersion`.

#### `terradart_aws/mwaa.dart`

- `AwsS3Object`, `key`: `AwsMwaaEnvironment.dagS3Path`,
  `AwsMwaaEnvironment.pluginsS3Path`, `AwsMwaaEnvironment.requirementsS3Path`,
  `AwsMwaaEnvironment.startupScriptS3Path`.
- `AwsS3Object`, `version_id`: `AwsMwaaEnvironment.pluginsS3ObjectVersion`.

#### `terradart_aws/neptune.dart`

- `AwsIamRole`, `arn`: `AwsNeptuneCluster.iamRoles`.
- `AwsNeptuneCluster`, `arn`:
  `NeptuneGlobalClusterSourceDbClusterIdentifier.sourceDbClusterIdentifier`.
- `AwsNeptuneCluster`, `cluster_identifier`:
  `AwsNeptuneClusterEndpoint.clusterIdentifier`.
- `AwsNeptuneCluster`, `id`: `AwsNeptuneClusterSnapshot.dbClusterIdentifier`.
- `AwsNeptuneClusterParameterGroup`, `id`:
  `AwsNeptuneCluster.neptuneClusterParameterGroupName`.
- `AwsNeptuneClusterSnapshot`, `id`: `AwsNeptuneCluster.snapshotIdentifier`.
- `AwsNeptuneGlobalCluster`, `id`: `AwsNeptuneCluster.globalClusterIdentifier`.
- `AwsNeptuneSubnetGroup`, `name`: `AwsNeptuneCluster.neptuneSubnetGroupName`.

#### `terradart_aws/neptunegraph.dart`

- `AwsNeptunegraphGraph`, `id`:
  `AwsNeptunegraphPrivateGraphEndpoint.graphIdentifier`.

#### `terradart_aws/networkfirewall.dart`

- `AwsAcmCertificate`, `arn`:
  `NetworkfirewallTlsInspectionConfigurationServerCertificate.resourceArn`,
  `NetworkfirewallTlsInspectionConfigurationServerCertificateConfiguration.certificateAuthorityArn`.
- `AwsEc2TransitGateway`, `id`:
  `NetworkfirewallFirewallAttachmentTransitGatewayId.transitGatewayId`.
- `AwsNetworkfirewallFirewall`, `arn`:
  `AwsNetworkfirewallLoggingConfiguration.firewallArn`,
  `AwsNetworkfirewallVpcEndpointAssociation.firewallArn`.
- `AwsNetworkfirewallFirewallPolicy`, `arn`:
  `AwsNetworkfirewallFirewall.firewallPolicyArn`.
- `AwsNetworkfirewallRuleGroup`, `arn`:
  `NetworkfirewallFirewallPolicyStatefulRuleGroupReference.resourceArn`,
  `NetworkfirewallFirewallPolicyStatelessRuleGroupReference.resourceArn`.
- `AwsRoute53ResolverFirewallRuleGroup`, `id`:
  `NetworkfirewallFirewallPolicyRoute53ResolvedIpValidation.dnsFirewallRuleGroupId`.

#### `terradart_aws/networkflowmonitor.dart`

- `AwsNetworkflowmonitorScope`, `scope_arn`:
  `AwsNetworkflowmonitorMonitor.scopeArn`.

#### `terradart_aws/networkmanager.dart`

- `AwsCustomerGateway`, `arn`:
  `AwsNetworkmanagerCustomerGatewayAssociation.customerGatewayArn`.
- `AwsDxGateway`, `arn`:
  `AwsNetworkmanagerDxGatewayAttachment.directConnectGatewayArn`.
- `AwsEc2ManagedPrefixList`, `arn`:
  `AwsNetworkmanagerPrefixListAssociation.prefixListArn`.
- `AwsEc2TransitGateway`, `arn`:
  `AwsNetworkmanagerTransitGatewayPeering.transitGatewayArn`,
  `AwsNetworkmanagerTransitGatewayRegistration.transitGatewayArn`.
- `AwsEc2TransitGatewayConnectPeer`, `arn`:
  `AwsNetworkmanagerTransitGatewayConnectPeerAssociation.transitGatewayConnectPeerArn`.
- `AwsEc2TransitGatewayRouteTable`, `arn`:
  `AwsNetworkmanagerTransitGatewayRouteTableAttachment.transitGatewayRouteTableArn`.
- `AwsNetworkmanagerConnectAttachment`, `id`:
  `AwsNetworkmanagerConnectPeer.connectAttachmentId`.
- `AwsNetworkmanagerCoreNetworkPolicyAttachment`, `core_network_id`:
  `AwsNetworkmanagerDxGatewayAttachment.coreNetworkId`,
  `AwsNetworkmanagerSiteToSiteVpnAttachment.coreNetworkId`.
- `AwsNetworkmanagerDevice`, `id`:
  `AwsNetworkmanagerConnection.connectedDeviceId`,
  `AwsNetworkmanagerConnection.deviceId`,
  `AwsNetworkmanagerCustomerGatewayAssociation.deviceId`,
  `AwsNetworkmanagerLinkAssociation.deviceId`,
  `AwsNetworkmanagerTransitGatewayConnectPeerAssociation.deviceId`.
- `AwsNetworkmanagerGlobalNetwork`, `id`:
  `AwsNetworkmanagerConnection.globalNetworkId`,
  `AwsNetworkmanagerCoreNetwork.globalNetworkId`,
  `AwsNetworkmanagerCustomerGatewayAssociation.globalNetworkId`,
  `AwsNetworkmanagerDevice.globalNetworkId`,
  `AwsNetworkmanagerLink.globalNetworkId`,
  `AwsNetworkmanagerLinkAssociation.globalNetworkId`,
  `AwsNetworkmanagerSite.globalNetworkId`,
  `AwsNetworkmanagerTransitGatewayConnectPeerAssociation.globalNetworkId`,
  `AwsNetworkmanagerTransitGatewayRegistration.globalNetworkId`,
  `DataAwsNetworkmanagerConnection.globalNetworkId`,
  `DataAwsNetworkmanagerConnections.globalNetworkId`,
  `DataAwsNetworkmanagerDevice.globalNetworkId`,
  `DataAwsNetworkmanagerDevices.globalNetworkId`,
  `DataAwsNetworkmanagerLink.globalNetworkId`,
  `DataAwsNetworkmanagerLinks.globalNetworkId`,
  `DataAwsNetworkmanagerSite.globalNetworkId`,
  `DataAwsNetworkmanagerSites.globalNetworkId`.
- `AwsNetworkmanagerLink`, `id`: `AwsNetworkmanagerConnection.connectedLinkId`,
  `AwsNetworkmanagerConnection.linkId`,
  `AwsNetworkmanagerLinkAssociation.linkId`.
- `AwsNetworkmanagerSite`, `id`: `AwsNetworkmanagerDevice.siteId`,
  `AwsNetworkmanagerLink.siteId`.
- `AwsNetworkmanagerTransitGatewayPeering`, `id`:
  `AwsNetworkmanagerTransitGatewayRouteTableAttachment.peeringId`.
- `AwsNetworkmanagerVpcAttachment`, `id`:
  `AwsNetworkmanagerAttachmentRoutingPolicyLabel.attachmentId`,
  `AwsNetworkmanagerConnectAttachment.transportAttachmentId`.
- `AwsSubnet`, `arn`: `AwsNetworkmanagerConnectPeer.subnetArn`,
  `AwsNetworkmanagerVpcAttachment.subnetArns`,
  `NetworkmanagerDeviceAwsLocationSubnetArn.subnetArn`.
- `AwsVpc`, `arn`: `AwsNetworkmanagerVpcAttachment.vpcArn`.

#### `terradart_aws/networkmonitor.dart`

- `AwsNetworkmonitorMonitor`, `monitor_name`:
  `AwsNetworkmonitorProbe.monitorName`.

#### `terradart_aws/networksecuritymanager.dart`

- `AwsNetworksecuritymanagerPolicy`, `arn`:
  `AwsNetworksecuritymanagerDeployment.policyArns`.
- `AwsNetworksecuritymanagerRule`, `arn`:
  `AwsNetworksecuritymanagerTemplate.ruleArns`,
  `NetworksecuritymanagerPolicyTemplateOrRuleIdentifier.ruleIdentifier`.
- `AwsNetworksecuritymanagerScope`, `arn`:
  `AwsNetworksecuritymanagerDeployment.scopeArn`,
  `NetworksecuritymanagerPolicySubnetConnectivityOverride.scopeArn`.
- `AwsOrganizationsOrganizationalUnit`, `id`:
  `NetworksecuritymanagerAdminAccountIncludeOnly.organizationalUnits`.

#### `terradart_aws/notifications.dart`

- `AwsNotificationsNotificationConfiguration`, `arn`:
  `AwsNotificationsChannelAssociation.notificationConfigurationArn`,
  `AwsNotificationsEventRule.notificationConfigurationArn`,
  `AwsNotificationsOrganizationalUnitAssociation.notificationConfigurationArn`.

#### `terradart_aws/oam.dart`

- `AwsOamSink`, `arn`: `AwsOamLink.sinkIdentifier`,
  `AwsOamSinkPolicy.sinkIdentifier`.

#### `terradart_aws/observabilityadmin.dart`

- `AwsIamRole`, `arn`:
  `ObservabilityadminCentralizationRuleForOrganizationTagPropagationConfiguration.destinationRoleArn`.

#### `terradart_aws/odb.dart`

- `AwsOdbCloudExadataInfrastructure`, `arn`:
  `AwsOdbCloudAutonomousVmCluster.cloudExadataInfrastructureArn`,
  `AwsOdbCloudVmCluster.cloudExadataInfrastructureArn`.
- `AwsOdbCloudExadataInfrastructure`, `id`:
  `AwsOdbCloudAutonomousVmCluster.cloudExadataInfrastructureId`,
  `AwsOdbCloudVmCluster.cloudExadataInfrastructureId`,
  `DataAwsOdbDbServer.cloudExadataInfrastructureId`.
- `AwsOdbCloudVmCluster`, `id`: `DataAwsOdbDbNode.cloudVmClusterId`,
  `DataAwsOdbDbNodes.cloudVmClusterId`.
- `AwsOdbNetwork`, `arn`: `AwsOdbCloudAutonomousVmCluster.odbNetworkArn`,
  `AwsOdbCloudVmCluster.odbNetworkArn`.
- `AwsOdbNetwork`, `id`: `AwsOdbAutonomousDatabase.odbNetworkId`,
  `AwsOdbCloudAutonomousVmCluster.odbNetworkId`,
  `AwsOdbCloudVmCluster.odbNetworkId`.
- `AwsVpc`, `id`: `AwsOdbNetworkPeeringConnection.peerNetworkId`.

#### `terradart_aws/opensearch.dart`

- `AwsAcmCertificate`, `arn`:
  `OpensearchDomainEndpointOptions.customEndpointCertificateArn`.
- `AwsCognitoIdentityPool`, `id`:
  `OpensearchDomainCognitoOptions.identityPoolId`.
- `AwsCognitoUserPool`, `id`: `OpensearchDomainCognitoOptions.userPoolId`.
- `AwsIamRole`, `arn`:
  `OpensearchApplicationIamIdentityCenterOptions.iamRoleForIdentityCenterApplicationArn`.
- `AwsIamUser`, `arn`: `OpensearchDomainMasterUserOptions.masterUserArn`.
- `AwsOpensearchDomain`, `arn`: `AwsOpensearchVpcEndpoint.domainArn`,
  `OpensearchApplicationDataSource.dataSourceArn`.
- `AwsOpensearchDomain`, `domain_name`:
  `AwsOpensearchAuthorizeVpcEndpointAccess.domainName`,
  `AwsOpensearchDomainPolicy.domainName`,
  `AwsOpensearchDomainSamlOptions.domainName`,
  `AwsOpensearchPackageAssociation.domainName`,
  `OpensearchOutboundConnectionLocalDomainInfo.domainName`,
  `OpensearchOutboundConnectionRemoteDomainInfo.domainName`.
- `AwsOpensearchOutboundConnection`, `id`:
  `AwsOpensearchInboundConnectionAccepter.connectionId`.
- `AwsOpensearchPackage`, `id`: `AwsOpensearchPackageAssociation.packageId`.
- `AwsS3Object`, `key`: `OpensearchPackageSource.s3Key`.

#### `terradart_aws/opensearchserverless.dart`

- `AwsOpensearchserverlessCollectionGroup`, `name`:
  `AwsOpensearchserverlessCollection.collectionGroupName`.

#### `terradart_aws/organizations.dart`

- `AwsOrganizationsOrganizationalUnit`, `id`:
  `DataAwsOrganizationsEntityPath.entityId`.
- `AwsOrganizationsPolicy`, `id`: `AwsOrganizationsPolicyAttachment.policyId`.

#### `terradart_aws/osis.dart`

- `AwsOsisPipeline`, `pipeline_arn`: `AwsOsisPipelineEndpoint.pipelineArn`.

#### `terradart_aws/paymentcryptography.dart`

- `AwsPaymentcryptographyKey`, `arn`: `AwsPaymentcryptographyKeyAlias.keyArn`.

#### `terradart_aws/pinpoint.dart`

- `AwsIamRole`, `arn`: `AwsPinpointEmailChannel.orchestrationSendingRoleArn`.
- `AwsKinesisStream`, `arn`: `AwsPinpointEventStream.destinationStreamArn`.
- `AwsLambdaFunction`, `arn`: `PinpointAppCampaignHook.lambdaFunctionName`.
- `AwsSesDomainIdentity`, `arn`: `AwsPinpointEmailChannel.identity`.

#### `terradart_aws/pinpointsmsvoicev2.dart`

- `AwsIamRole`, `arn`: `AwsPinpointsmsvoicev2PhoneNumber.twoWayChannelRole`,
  `AwsPinpointsmsvoicev2Pool.twoWayChannelRole`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `Pinpointsmsvoicev2EventDestinationKinesisFirehoseDestination.deliveryStreamArn`.
- `AwsPinpointsmsvoicev2ConfigurationSet`, `name`:
  `AwsPinpointsmsvoicev2ProtectConfigurationAssociation.configurationSetName`.
- `AwsPinpointsmsvoicev2OptOutList`, `name`:
  `AwsPinpointsmsvoicev2PhoneNumber.optOutListName`,
  `AwsPinpointsmsvoicev2Pool.optOutListName`.
- `AwsPinpointsmsvoicev2PhoneNumber`, `arn`:
  `AwsPinpointsmsvoicev2Pool.originationIdentities`.
- `AwsPinpointsmsvoicev2ProtectConfiguration`, `id`:
  `AwsPinpointsmsvoicev2AccountDefaultProtectConfiguration.protectConfigurationId`,
  `AwsPinpointsmsvoicev2ProtectConfigurationAssociation.protectConfigurationId`.

#### `terradart_aws/pipes.dart`

- `AwsBatchJobDefinition`, `arn`: `PipesPipeBatchJobParameters.jobDefinition`.
- `AwsCloudwatchLogStream`, `name`:
  `PipesPipeCloudwatchLogsParameters.logStreamName`.
- `AwsEcsTaskDefinition`, `arn`:
  `PipesPipeEcsTaskParameters.taskDefinitionArn`.

#### `terradart_aws/prometheus.dart`

- `AwsEksCluster`, `arn`: `PrometheusScraperEks.clusterArn`.
- `AwsIamRole`, `arn`: `PrometheusScraperRoleConfiguration.targetRoleArn`.
- `AwsOpensearchDomain`, `arn`: `PrometheusScraperOpensearch.domainArn`.
- `AwsPrometheusScraper`, `id`:
  `AwsPrometheusScraperLoggingConfiguration.scraperId`.
- `AwsPrometheusWorkspace`, `arn`: `PrometheusScraperAmp.workspaceArn`.
- `AwsPrometheusWorkspace`, `id`:
  `AwsPrometheusAlertManagerDefinition.workspaceId`,
  `AwsPrometheusAnomalyDetector.workspaceId`,
  `AwsPrometheusQueryLoggingConfiguration.workspaceId`,
  `AwsPrometheusResourcePolicy.workspaceId`,
  `AwsPrometheusRuleGroupNamespace.workspaceId`,
  `AwsPrometheusWorkspaceConfiguration.workspaceId`.

#### `terradart_aws/qldb.dart`

- `AwsKinesisStream`, `arn`: `QldbStreamKinesisConfiguration.streamArn`.
- `AwsQldbLedger`, `id`: `AwsQldbStream.ledgerName`.

#### `terradart_aws/quicksight.dart`

- `AwsAthenaWorkgroup`, `name`: `QuicksightDataSourceAthena.workGroup`.
- `AwsGlueCatalogTable`, `name`: `QuicksightDataSetRelationalTable.name`.
- `AwsQuicksightCustomPermissions`, `custom_permissions_name`:
  `AwsQuicksightAccountCustomPermission.customPermissionsName`,
  `AwsQuicksightRoleCustomPermission.customPermissionsName`,
  `AwsQuicksightUserCustomPermission.customPermissionsName`.
- `AwsQuicksightDataSet`, `arn`:
  `QuicksightAnalysisDataSetIdentifiersDeclarations.dataSetArn`,
  `QuicksightAnalysisDataSetReferences.dataSetArn`,
  `QuicksightDashboardDataSetIdentifiersDeclarations.dataSetArn`,
  `QuicksightDashboardDataSetReferences.dataSetArn`,
  `QuicksightDataSetSource.dataSetArn`.
- `AwsQuicksightDataSet`, `data_set_id`: `AwsQuicksightIngestion.dataSetId`,
  `AwsQuicksightRefreshSchedule.dataSetId`.
- `AwsQuicksightDataSource`, `arn`:
  `QuicksightDataSetRelationalTable.dataSourceArn`,
  `QuicksightDataSetS3Source.dataSourceArn`.
- `AwsQuicksightFolder`, `arn`: `AwsQuicksightFolder.parentFolderArn`.
- `AwsQuicksightFolder`, `folder_id`: `AwsQuicksightFolderMembership.folderId`.
- `AwsQuicksightGroup`, `group_name`: `AwsQuicksightGroupMembership.groupName`.
- `AwsQuicksightNamespace`, `namespace`: `AwsQuicksightGroup.namespace`,
  `AwsQuicksightGroupMembership.namespace`, `AwsQuicksightUser.namespace`,
  `DataAwsQuicksightGroup.namespace`, `DataAwsQuicksightUser.namespace`.
- `AwsQuicksightTemplate`, `arn`: `QuicksightAnalysisSourceTemplate.arn`,
  `QuicksightDashboardSourceTemplate.arn`,
  `QuicksightTemplateSourceTemplate.arn`.
- `AwsQuicksightTemplate`, `template_id`:
  `AwsQuicksightTemplateAlias.templateId`.
- `AwsQuicksightUser`, `arn`:
  `QuicksightDataSetColumnLevelPermissionRules.principals`.
- `AwsQuicksightUser`, `user_name`:
  `AwsQuicksightUserCustomPermission.userName`.
- `AwsQuicksightVpcConnection`, `arn`:
  `QuicksightDataSourceVpcConnectionProperties.vpcConnectionArn`.
- `AwsRdsCluster`, `database_name`: `QuicksightDataSourceRds.database`.
- `AwsRdsClusterInstance`, `identifier`: `QuicksightDataSourceRds.instanceId`.
- `AwsSecretsmanagerSecret`, `arn`:
  `QuicksightDataSourceCredentials.secretArn`.

#### `terradart_aws/ram.dart`

- `AwsOrganizationsOrganization`, `arn`:
  `AwsRamResourceShareAssociationsExclusive.principals`.
- `AwsRamPrincipalAssociation`, `resource_share_arn`:
  `AwsRamResourceShareAccepter.shareArn`.
- `AwsRamResourceShare`, `arn`:
  `AwsRamResourceShareAssociationsExclusive.resourceShareArn`.

#### `terradart_aws/rds.dart`

- `AwsAmiCopy`, `id`: `AwsRdsCustomDbEngineVersion.sourceImageId`.
- `AwsDbClusterSnapshot`, `db_cluster_snapshot_arn`:
  `AwsRdsClusterSnapshotCopy.sourceDbClusterSnapshotIdentifier`.
- `AwsDbClusterSnapshot`, `id`: `AwsRdsCluster.snapshotIdentifier`.
- `AwsDbParameterGroup`, `name`: `AwsRdsCluster.dbInstanceParameterGroupName`,
  `AwsRdsClusterInstance.dbParameterGroupName`.
- `AwsDbSnapshot`, `db_instance_identifier`:
  `DataAwsRdsSnapshots.dbInstanceIdentifier`.
- `AwsDbSubnetGroup`, `name`: `AwsRdsClusterInstance.dbSubnetGroupName`.
- `AwsIamRole`, `arn`: `AwsRdsCluster.iamRoles`,
  `AwsRdsCluster.monitoringRoleArn`, `AwsRdsClusterInstance.monitoringRoleArn`.
- `AwsIamRole`, `name`: `AwsRdsCluster.domainIamRoleName`.
- `AwsRdsCertificate`, `id`: `AwsRdsCluster.caCertificateIdentifier`.
- `AwsRdsCluster`, `arn`: `AwsRdsGlobalCluster.sourceDbClusterIdentifier`.
- `AwsRdsCluster`, `cluster_identifier`:
  `RdsClusterSourceClusterIdentifier.sourceClusterIdentifier`.
- `AwsRdsCluster`, `cluster_resource_id`:
  `RdsClusterSourceClusterResourceId.sourceClusterResourceId`.
- `AwsRdsCluster`, `id`: `AwsRdsClusterEndpoint.clusterIdentifier`,
  `AwsRdsClusterRoleAssociation.dbClusterIdentifier`,
  `AwsRdsShardGroup.dbClusterIdentifier`.
- `AwsRdsClusterParameterGroup`, `name`:
  `AwsRdsCluster.dbClusterParameterGroupName`.

#### `terradart_aws/redshift.dart`

- `AwsIamRole`, `arn`: `AwsRedshiftCluster.iamRoles`,
  `AwsRedshiftClusterIamRoles.iamRoleArns`,
  `AwsRedshiftScheduledAction.iamRole`.
- `AwsRedshiftCluster`, `cluster_identifier`:
  `AwsRedshiftClusterIamRoles.clusterIdentifier`,
  `AwsRedshiftClusterSnapshot.clusterIdentifier`,
  `AwsRedshiftEndpointAccess.clusterIdentifier`,
  `AwsRedshiftEndpointAuthorization.clusterIdentifier`,
  `AwsRedshiftNamespaceRegistration.provisionedClusterIdentifier`,
  `DataAwsRedshiftClusterCredentials.clusterIdentifier`.
- `AwsRedshiftCluster`, `id`: `AwsRedshiftPartner.clusterIdentifier`,
  `AwsRedshiftSnapshotCopy.clusterIdentifier`,
  `AwsRedshiftSnapshotScheduleAssociation.clusterIdentifier`,
  `AwsRedshiftUsageLimit.clusterIdentifier`.
- `AwsRedshiftClusterSnapshot`, `arn`:
  `RedshiftClusterSnapshotArn.snapshotArn`.
- `AwsRedshiftClusterSnapshot`, `id`:
  `RedshiftClusterSnapshotIdentifier.snapshotIdentifier`.
- `AwsRedshiftSnapshotSchedule`, `id`:
  `AwsRedshiftSnapshotScheduleAssociation.scheduleIdentifier`.
- `AwsRedshiftSubnetGroup`, `id`: `AwsRedshiftEndpointAccess.subnetGroupName`.
- `AwsRedshiftserverlessWorkgroup`, `workgroup_name`:
  `AwsRedshiftNamespaceRegistration.serverlessWorkgroupIdentifier`.
- `AwsSsoadminTrustedTokenIssuer`, `arn`:
  `RedshiftIdcApplicationAuthorizedTokenIssuer.trustedTokenIssuerArn`.
- `AwsVpc`, `id`: `AwsRedshiftEndpointAuthorization.vpcIds`.

#### `terradart_aws/redshiftdata.dart`

- `AwsRedshiftCluster`, `cluster_identifier`:
  `AwsRedshiftdataStatement.clusterIdentifier`.
- `AwsRedshiftserverlessWorkgroup`, `workgroup_name`:
  `AwsRedshiftdataStatement.workgroupName`.

#### `terradart_aws/redshiftserverless.dart`

- `AwsAcmCertificate`, `arn`:
  `AwsRedshiftserverlessCustomDomainAssociation.customDomainCertificateArn`.
- `AwsIamRole`, `arn`: `AwsRedshiftserverlessNamespace.defaultIamRoleArn`,
  `AwsRedshiftserverlessNamespace.iamRoles`.
- `AwsRedshiftserverlessNamespace`, `namespace_name`:
  `AwsRedshiftserverlessSnapshot.namespaceName`,
  `AwsRedshiftserverlessWorkgroup.namespaceName`.
- `AwsRedshiftserverlessWorkgroup`, `workgroup_name`:
  `AwsRedshiftserverlessCustomDomainAssociation.workgroupName`,
  `AwsRedshiftserverlessEndpointAccess.workgroupName`,
  `DataAwsRedshiftserverlessCredentials.workgroupName`.

#### `terradart_aws/rekognition.dart`

- `AwsKinesisStream`, `arn`: `RekognitionStreamProcessorKinesisDataStream.arn`.
- `AwsKinesisVideoStream`, `arn`:
  `RekognitionStreamProcessorKinesisVideoStream.arn`.
- `AwsRekognitionCollection`, `id`:
  `RekognitionStreamProcessorFaceSearch.collectionId`.

#### `terradart_aws/resiliencehubv2.dart`

- `AwsResiliencehubv2Policy`, `arn`: `AwsResiliencehubv2Service.policyArn`,
  `AwsResiliencehubv2UserJourney.policyArn`.
- `AwsResiliencehubv2Service`, `arn`: `AwsResiliencehubv2Assertion.serviceArn`,
  `AwsResiliencehubv2InputSource.serviceArn`,
  `AwsResiliencehubv2ServiceFunction.serviceArn`.
- `AwsResiliencehubv2System`, `arn`: `AwsResiliencehubv2UserJourney.systemArn`,
  `Resiliencehubv2ServiceAssociatedSystem.systemArn`.

#### `terradart_aws/resourcegroups.dart`

- `AwsResourcegroupsGroup`, `arn`: `AwsResourcegroupsResource.groupArn`.

#### `terradart_aws/rolesanywhere.dart`

- `AwsAcmpcaCertificateAuthority`, `arn`:
  `RolesanywhereTrustAnchorSourceData.acmPcaArn`.
- `AwsIamRole`, `arn`: `AwsRolesanywhereProfile.roleArns`.

#### `terradart_aws/route53.dart`

- `AwsCloudwatchMetricAlarm`, `alarm_name`:
  `AwsRoute53HealthCheck.cloudwatchAlarmName`.
- `AwsElb`, `zone_id`: `Route53RecordsExclusiveAliasTarget.hostedZoneId`.
- `AwsKmsKey`, `arn`: `AwsRoute53KeySigningKey.keyManagementServiceArn`.
- `AwsRoute53CidrCollection`, `id`: `AwsRoute53CidrLocation.cidrCollectionId`,
  `Route53RecordCidrRoutingPolicy.collectionId`.
- `AwsRoute53DelegationSet`, `id`:
  `Route53ZoneVisibilityDelegationSetId.delegationSetId`.
- `AwsRoute53HealthCheck`, `id`: `AwsRoute53Record.healthCheckId`,
  `Route53RecordsExclusiveResourceRecordSet.healthCheckId`.
- `AwsRoute53ResolverEndpoint`, `id`:
  `AwsRoute53ResolverRule.resolverEndpointId`,
  `DataAwsRoute53ResolverRule.resolverEndpointId`,
  `DataAwsRoute53ResolverRules.resolverEndpointId`.
- `AwsRoute53ResolverFirewallDomainList`, `id`:
  `AwsRoute53ResolverFirewallRule.firewallDomainListId`.
- `AwsRoute53ResolverFirewallRuleGroup`, `id`:
  `AwsRoute53ResolverFirewallRule.firewallRuleGroupId`,
  `AwsRoute53ResolverFirewallRuleGroupAssociation.firewallRuleGroupId`,
  `DataAwsRoute53ResolverFirewallRules.firewallRuleGroupId`.
- `AwsRoute53ResolverQueryLogConfig`, `id`:
  `AwsRoute53ResolverQueryLogConfigAssociation.resolverQueryLogConfigId`.
- `AwsRoute53ResolverRule`, `id`:
  `AwsRoute53ResolverRuleAssociation.resolverRuleId`.
- `AwsRoute53TrafficPolicy`, `id`:
  `AwsRoute53TrafficPolicyInstance.trafficPolicyId`.
- `AwsRoute53Zone`, `id`: `AwsRoute53HostedZoneDnssec.hostedZoneId`,
  `AwsRoute53KeySigningKey.hostedZoneId`.
- `AwsRoute53Zone`, `zone_id`: `AwsRoute53TrafficPolicyInstance.hostedZoneId`.
- `AwsRoute53recoverycontrolconfigRoutingControl`, `arn`:
  `AwsRoute53HealthCheck.routingControlArn`.

#### `terradart_aws/route53domains.dart`

- `AwsRoute53KeySigningKey`, `public_key`:
  `Route53domainsDelegationSignerRecordSigningAttributes.publicKey`.

#### `terradart_aws/route53profiles.dart`

- `AwsRoute53profilesProfile`, `id`: `AwsRoute53profilesAssociation.profileId`,
  `AwsRoute53profilesResourceAssociation.profileId`.

#### `terradart_aws/route53recoverycontrolconfig.dart`

- `AwsRoute53recoverycontrolconfigCluster`, `arn`:
  `AwsRoute53recoverycontrolconfigControlPanel.clusterArn`,
  `AwsRoute53recoverycontrolconfigRoutingControl.clusterArn`.
- `AwsRoute53recoverycontrolconfigControlPanel`, `arn`:
  `AwsRoute53recoverycontrolconfigRoutingControl.controlPanelArn`,
  `AwsRoute53recoverycontrolconfigSafetyRule.controlPanelArn`.
- `AwsRoute53recoverycontrolconfigRoutingControl`, `arn`:
  `AwsRoute53recoverycontrolconfigSafetyRule.targetControls`,
  `Route53recoverycontrolconfigSafetyRuleAssertedControls.assertedControls`,
  `Route53recoverycontrolconfigSafetyRuleGatingControls.gatingControls`.

#### `terradart_aws/route53recoveryreadiness.dart`

- `AwsLb`, `arn`: `Route53recoveryreadinessResourceSetNlbResource.arn`.
- `AwsRoute53recoveryreadinessCell`, `arn`:
  `AwsRoute53recoveryreadinessRecoveryGroup.cells`.
- `AwsRoute53recoveryreadinessResourceSet`, `resource_set_name`:
  `AwsRoute53recoveryreadinessReadinessCheck.resourceSetName`.

#### `terradart_aws/rum.dart`

- `AwsRumAppMonitor`, `name`: `AwsRumMetricsDestination.appMonitorName`.

#### `terradart_aws/s3.dart`

- `AwsKmsKey`, `arn`: `S3BucketDestination.replicaKmsKeyId`,
  `S3BucketReplicationConfigurationEncryptionConfiguration.replicaKmsKeyId`.
- `AwsS3AccessPoint`, `arn`: `S3BucketMetricFilter.accessPoint`.
- `AwsSqsQueue`, `arn`: `S3BucketNotificationQueue.queueArn`.

#### `terradart_aws/s3control.dart`

- `AwsS3AccessPoint`, `arn`: `AwsS3controlAccessPointPolicy.accessPointArn`,
  `S3controlObjectLambdaAccessPointConfiguration.supportingAccessPoint`.
- `AwsS3AccessPoint`, `name`:
  `AwsS3controlDirectoryBucketAccessPointScope.name`.
- `AwsS3Bucket`, `arn`: `S3controlStorageLensConfigurationExclude.buckets`,
  `S3controlStorageLensConfigurationInclude.buckets`,
  `S3controlStorageLensConfigurationS3BucketDestination.arn`.
- `AwsS3controlAccessGrantsLocation`, `access_grants_location_id`:
  `AwsS3controlAccessGrant.accessGrantsLocationId`.
- `AwsS3controlBucket`, `arn`:
  `AwsS3controlBucketLifecycleConfiguration.bucket`,
  `AwsS3controlBucketPolicy.bucket`.
- `AwsS3controlMultiRegionAccessPoint`, `arn`:
  `AwsS3controlMultiRegionAccessPointRoutes.mrap`.
- `AwsS3controlObjectLambdaAccessPoint`, `name`:
  `AwsS3controlObjectLambdaAccessPointPolicy.name`.

#### `terradart_aws/s3files.dart`

- `AwsS3filesFileSystem`, `id`: `AwsS3filesAccessPoint.fileSystemId`,
  `AwsS3filesFileSystemPolicy.fileSystemId`,
  `AwsS3filesMountTarget.fileSystemId`,
  `AwsS3filesSynchronizationConfiguration.fileSystemId`.

#### `terradart_aws/s3tables.dart`

- `AwsS3tablesNamespace`, `namespace`: `AwsS3tablesTable.namespace`.
- `AwsS3tablesTable`, `arn`: `AwsS3tablesTableReplication.tableArn`.
- `AwsS3tablesTableBucket`, `arn`: `AwsS3tablesNamespace.tableBucketArn`,
  `AwsS3tablesTable.tableBucketArn`,
  `AwsS3tablesTableBucketPolicy.tableBucketArn`,
  `AwsS3tablesTableBucketReplication.tableBucketArn`,
  `AwsS3tablesTablePolicy.tableBucketArn`,
  `S3tablesTableBucketReplicationDestination.destinationTableBucketArn`,
  `S3tablesTableReplicationDestination.destinationTableBucketArn`.

#### `terradart_aws/s3vectors.dart`

- `AwsS3vectorsVectorBucket`, `vector_bucket_name`:
  `AwsS3vectorsIndex.vectorBucketName`.

#### `terradart_aws/sagemaker.dart`

- `AwsCloudwatchMetricAlarm`, `alarm_name`:
  `SagemakerEndpointAlarms.alarmName`,
  `SagemakerInferenceComponentAlarms.alarmName`.
- `AwsCognitoUserPool`, `id`: `SagemakerWorkforceCognitoConfig.userPool`,
  `SagemakerWorkteamCognitoMemberDefinition.userPool`.
- `AwsCognitoUserPoolClient`, `id`: `SagemakerWorkforceCognitoConfig.clientId`,
  `SagemakerWorkteamCognitoMemberDefinition.clientId`.
- `AwsEfsFileSystem`, `id`: `SagemakerDomainEfsFileSystemConfig.fileSystemId`,
  `SagemakerSpaceEfsFileSystem.fileSystemId`.
- `AwsGlueCatalogDatabase`, `name`:
  `SagemakerFeatureGroupDataCatalogConfig.database`.
- `AwsGlueCatalogTable`, `name`:
  `SagemakerFeatureGroupDataCatalogConfig.tableName`.
- `AwsIamRole`, `arn`:
  `SagemakerAlgorithmValidationSpecification.validationRole`,
  `SagemakerDomainDefaultSpaceSettings.executionRole`,
  `SagemakerDomainDefaultUserSettings.executionRole`,
  `SagemakerDomainEmrSettings.assumableRoleArns`,
  `SagemakerDomainEmrSettings.executionRoleArns`,
  `SagemakerDomainGenerativeAiSettings.amazonBedrockRoleArn`,
  `SagemakerDomainRStudioServerProDomainSettings.domainExecutionRoleArn`,
  `SagemakerUserProfileUserSettings.executionRole`.
- `AwsKmsKey`, `arn`:
  `SagemakerDataQualityJobDefinitionClusterConfig.volumeKmsKeyId`,
  `SagemakerTrainingJobResourceConfig.volumeKmsKeyId`.
- `AwsKmsKey`, `key_id`: `SagemakerDomainSharingSettings.s3KmsKeyId`.
- `AwsSagemakerAlgorithm`, `arn`:
  `SagemakerHyperParameterTuningJobAlgorithmName.algorithmName`.
- `AwsSagemakerAppImageConfig`, `app_image_config_name`:
  `SagemakerDomainCustomImage.appImageConfigName`.
- `AwsSagemakerCodeRepository`, `code_repository_name`:
  `AwsSagemakerNotebookInstance.defaultCodeRepository`.
- `AwsSagemakerDataQualityJobDefinition`, `name`:
  `SagemakerMonitoringScheduleConfig.monitoringJobDefinitionName`.
- `AwsSagemakerDeviceFleet`, `device_fleet_name`:
  `AwsSagemakerDevice.deviceFleetName`.
- `AwsSagemakerDomain`, `id`: `AwsSagemakerApp.domainId`,
  `AwsSagemakerSpace.domainId`, `AwsSagemakerUserProfile.domainId`.
- `AwsSagemakerEndpoint`, `name`:
  `AwsSagemakerInferenceComponent.endpointName`,
  `SagemakerDataQualityJobDefinitionEndpointInput.endpointName`,
  `SagemakerMonitoringScheduleEndpointInput.endpointName`.
- `AwsSagemakerEndpointConfiguration`, `name`:
  `AwsSagemakerEndpoint.endpointConfigName`.
- `AwsSagemakerHub`, `hub_name`: `AwsSagemakerHubContentReference.hubName`,
  `DataAwsSagemakerHubContent.hubName`.
- `AwsSagemakerHubContentReference`, `hub_content_name`:
  `DataAwsSagemakerHubContent.hubContentName`.
- `AwsSagemakerHubContentReference`, `versioned_hub_content_arn`:
  `SagemakerModelHubAccessConfig.hubContentArn`.
- `AwsSagemakerHumanTaskUi`, `arn`:
  `SagemakerFlowDefinitionHumanLoopConfig.humanTaskUiArn`.
- `AwsSagemakerHyperParameterTuningJob`, `name`:
  `SagemakerHyperParameterTuningJobParentHyperParameterTuningJobs.name`.
- `AwsSagemakerImage`, `arn`:
  `SagemakerDomainDefaultResourceSpec.sagemakerImageArn`,
  `SagemakerUserProfileDefaultResourceSpec.sagemakerImageArn`.
- `AwsSagemakerImage`, `image_name`: `SagemakerDomainCustomImage.imageName`.
- `AwsSagemakerImageVersion`, `arn`:
  `SagemakerDomainDefaultResourceSpec.sagemakerImageVersionArn`,
  `SagemakerSpaceDefaultResourceSpec.sagemakerImageVersionArn`,
  `SagemakerUserProfileDefaultResourceSpec.sagemakerImageVersionArn`.
- `AwsSagemakerInferenceComponent`, `name`:
  `SagemakerInferenceComponentSpecification.baseInferenceComponentName`.
- `AwsSagemakerMlflowTrackingServer`, `arn`:
  `SagemakerTrainingJobMlflowConfig.mlflowResourceArn`.
- `AwsSagemakerModel`, `name`:
  `SagemakerEndpointConfigurationProductionVariants.modelName`,
  `SagemakerEndpointConfigurationShadowProductionVariants.modelName`,
  `SagemakerInferenceComponentSpecification.modelName`,
  `SagemakerInferenceComponentSpecifications.modelName`.
- `AwsSagemakerModelCard`, `model_card_name`:
  `AwsSagemakerModelCardExportJob.modelCardName`.
- `AwsSagemakerModelPackageGroup`, `arn`:
  `SagemakerTrainingJobModelPackageConfig.modelPackageGroupArn`.
- `AwsSagemakerModelPackageGroup`, `model_package_group_name`:
  `AwsSagemakerModelPackageGroupPolicy.modelPackageGroupName`.
- `AwsSagemakerNotebookInstanceLifecycleConfiguration`, `name`:
  `AwsSagemakerNotebookInstance.lifecycleConfigName`.
- `AwsSagemakerSpace`, `space_name`: `SagemakerAppOwnerSpaceName.spaceName`.
- `AwsSagemakerStudioLifecycleConfig`, `arn`:
  `SagemakerAppResourceSpec.lifecycleConfigArn`,
  `SagemakerDomainDefaultResourceSpec.lifecycleConfigArn`,
  `SagemakerDomainJupyterLabAppSettings.builtInLifecycleConfigArn`,
  `SagemakerDomainJupyterLabAppSettings.lifecycleConfigArns`,
  `SagemakerDomainKernelGatewayAppSettings.lifecycleConfigArns`,
  `SagemakerSpaceDefaultResourceSpec.lifecycleConfigArn`,
  `SagemakerSpaceKernelGatewayAppSettings.lifecycleConfigArns`,
  `SagemakerUserProfileDefaultResourceSpec.lifecycleConfigArn`,
  `SagemakerUserProfileJupyterServerAppSettings.lifecycleConfigArns`,
  `SagemakerUserProfileKernelGatewayAppSettings.lifecycleConfigArns`.
- `AwsSagemakerUserProfile`, `user_profile_name`:
  `SagemakerAppOwnerUserProfileName.userProfileName`,
  `SagemakerSpaceOwnershipSettings.ownerUserProfileName`.
- `AwsSagemakerWorkforce`, `id`: `AwsSagemakerWorkteam.workforceName`.
- `AwsSagemakerWorkteam`, `arn`:
  `SagemakerFlowDefinitionHumanLoopConfig.workteamArn`,
  `SagemakerLabelingJobHumanTaskConfig.workteamArn`.
- `AwsSecretsmanagerSecret`, `arn`:
  `SagemakerCodeRepositoryGitConfig.secretArn`,
  `SagemakerDomainIdentityProviderOauthSettings.secretArn`.
- `AwsServicecatalogProduct`, `id`:
  `SagemakerProjectServiceCatalogProvisioningDetails.productId`.
- `AwsSnsTopic`, `arn`:
  `SagemakerEndpointConfigurationNotificationConfig.errorTopic`,
  `SagemakerEndpointConfigurationNotificationConfig.successTopic`,
  `SagemakerWorkteamNotificationConfiguration.notificationTopicArn`.

#### `terradart_aws/scheduler.dart`

- `AwsEcsTaskDefinition`, `arn`:
  `SchedulerScheduleEcsParameters.taskDefinitionArn`.
- `AwsSchedulerScheduleGroup`, `name`: `AwsSchedulerSchedule.groupName`.

#### `terradart_aws/schemas.dart`

- `AwsSchemasRegistry`, `name`: `AwsSchemasSchema.registryName`.

#### `terradart_aws/secretsmanager.dart`

- `AwsIamRole`, `arn`:
  `AwsSecretsmanagerSecretRotation.externalSecretRotationRoleArn`.
- `AwsLambdaFunction`, `arn`:
  `AwsSecretsmanagerSecretRotation.rotationLambdaArn`.
- `AwsSecretsmanagerSecret`, `arn`: `AwsSecretsmanagerSecretPolicy.secretArn`.
- `AwsSecretsmanagerSecret`, `id`: `AwsSecretsmanagerSecretVersion.secretId`,
  `AwsSecretsmanagerTag.secretId`,
  `DataAwsSecretsmanagerSecretVersion.secretId`,
  `DataAwsSecretsmanagerSecretVersions.secretId`.

#### `terradart_aws/securityhub.dart`

- `AwsConfigConnector`, `arn`:
  `SecurityhubConnectorV2Azure.awsConfigConnectorArn`.
- `AwsSecurityhubConfigurationPolicy`, `id`:
  `AwsSecurityhubConfigurationPolicyAssociation.policyId`.
- `AwsSecurityhubStandardsSubscription`, `standards_arn`:
  `AwsSecurityhubStandardsControlAssociation.standardsArn`.

#### `terradart_aws/securitylake.dart`

- `AwsIamRole`, `arn`: `AwsSecuritylakeDataLake.metaStoreManagerRoleArn`,
  `SecuritylakeSubscriberNotificationHttpsNotificationConfiguration.targetRoleArn`.
- `AwsSecuritylakeCustomLogSource`, `source_name`:
  `SecuritylakeSubscriberCustomLogSourceResource.sourceName`.
- `AwsSecuritylakeSubscriber`, `id`:
  `AwsSecuritylakeSubscriberNotification.subscriberId`.

#### `terradart_aws/service_discovery.dart`

- `AwsServiceDiscoveryService`, `id`: `AwsServiceDiscoveryInstance.serviceId`.
- `AwsVpc`, `id`: `AwsServiceDiscoveryPrivateDnsNamespace.vpc`.

#### `terradart_aws/servicecatalog.dart`

- `AwsCloudformationStack`, `id`:
  `ServicecatalogProductTemplatePhysicalId.templatePhysicalId`,
  `ServicecatalogProvisioningArtifactTemplatePhysicalId.templatePhysicalId`.
- `AwsIamRole`, `arn`: `ServicecatalogServiceActionDefinition.assumeRole`.
- `AwsServicecatalogConstraint`, `portfolio_id`:
  `DataAwsServicecatalogPortfolioConstraints.portfolioId`.
- `AwsServicecatalogPortfolio`, `id`:
  `AwsServicecatalogPortfolioShare.portfolioId`.
- `AwsServicecatalogProduct`, `id`: `AwsServicecatalogConstraint.productId`,
  `AwsServicecatalogProductPortfolioAssociation.productId`,
  `AwsServicecatalogProvisioningArtifact.productId`,
  `DataAwsServicecatalogLaunchPaths.productId`,
  `DataAwsServicecatalogProvisioningArtifacts.productId`,
  `ServicecatalogProvisionedProductIdentifierProductId.productId`.
- `AwsServicecatalogProduct`, `name`:
  `ServicecatalogProvisionedProductIdentifierProductName.productName`.
- `AwsServicecatalogTagOption`, `id`:
  `AwsServicecatalogTagOptionResourceAssociation.tagOptionId`.

#### `terradart_aws/servicecatalogappregistry.dart`

- `AwsServicecatalogappregistryApplication`, `id`:
  `AwsServicecatalogappregistryAttributeGroupAssociation.applicationId`.
- `AwsServicecatalogappregistryAttributeGroup`, `id`:
  `AwsServicecatalogappregistryAttributeGroupAssociation.attributeGroupId`.

#### `terradart_aws/servicequotas.dart`

- `AwsNotificationsNotificationConfiguration`, `arn`:
  `AwsServicequotasAutoManagement.notificationArn`.

#### `terradart_aws/ses.dart`

- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `SesEventDestinationKinesisDestination.streamArn`.
- `AwsSesConfigurationSet`, `name`:
  `AwsSesEventDestination.configurationSetName`.
- `AwsSesReceiptRuleSet`, `rule_set_name`:
  `AwsSesActiveReceiptRuleSet.ruleSetName`, `AwsSesReceiptRule.ruleSetName`.

#### `terradart_aws/sesv2.dart`

- `AwsCloudwatchEventBus`, `arn`:
  `Sesv2ConfigurationSetEventDestinationEventBridgeDestination.eventBusArn`.
- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `Sesv2ConfigurationSetEventDestinationKinesisFirehoseDestination.deliveryStreamArn`.
- `AwsPinpointApp`, `arn`:
  `Sesv2ConfigurationSetEventDestinationPinpointDestination.applicationArn`.
- `AwsSesv2ConfigurationSet`, `configuration_set_name`:
  `AwsSesv2ConfigurationSetEventDestination.configurationSetName`,
  `AwsSesv2EmailIdentity.configurationSetName`.
- `AwsSesv2DedicatedIpPool`, `pool_name`:
  `AwsSesv2DedicatedIpAssignment.destinationPoolName`.
- `AwsSesv2EmailIdentity`, `email_identity`:
  `AwsSesv2EmailIdentityFeedbackAttributes.emailIdentity`,
  `AwsSesv2EmailIdentityMailFromAttributes.emailIdentity`,
  `AwsSesv2EmailIdentityPolicy.emailIdentity`,
  `DataAwsSesv2EmailIdentityMailFromAttributes.emailIdentity`.
- `AwsSesv2Tenant`, `tenant_name`:
  `AwsSesv2TenantResourceAssociation.tenantName`.

#### `terradart_aws/sfn.dart`

- `AwsSfnStateMachine`, `arn`: `DataAwsSfnAlias.statemachineArn`,
  `DataAwsSfnStateMachineVersions.statemachineArn`.

#### `terradart_aws/shield.dart`

- `AwsRoute53HealthCheck`, `arn`:
  `AwsShieldProtectionHealthCheckAssociation.healthCheckArn`.
- `AwsShieldDrtAccessRoleArnAssociation`, `id`:
  `AwsShieldDrtAccessLogBucketAssociation.roleArnAssociationId`.
- `AwsShieldProtection`, `id`:
  `AwsShieldProtectionHealthCheckAssociation.shieldProtectionId`.

#### `terradart_aws/signer.dart`

- `AwsAcmCertificate`, `arn`:
  `SignerSigningProfileSigningMaterial.certificateArn`.
- `AwsS3Object`, `key`: `SignerSigningJobSourceS3.key`.
- `AwsS3Object`, `version_id`: `SignerSigningJobSourceS3.version`.
- `AwsSignerSigningProfile`, `name`: `AwsSignerSigningJob.profileName`,
  `AwsSignerSigningProfilePermission.profileName`.

#### `terradart_aws/sns.dart`

- `AwsIamRole`, `arn`: `AwsSnsPlatformApplication.failureFeedbackRoleArn`,
  `AwsSnsPlatformApplication.successFeedbackRoleArn`,
  `AwsSnsSmsPreferences.deliveryStatusIamRoleArn`,
  `AwsSnsTopic.applicationFailureFeedbackRoleArn`,
  `AwsSnsTopic.applicationSuccessFeedbackRoleArn`,
  `AwsSnsTopic.firehoseFailureFeedbackRoleArn`,
  `AwsSnsTopic.firehoseSuccessFeedbackRoleArn`,
  `AwsSnsTopic.httpFailureFeedbackRoleArn`,
  `AwsSnsTopic.httpSuccessFeedbackRoleArn`,
  `AwsSnsTopic.lambdaFailureFeedbackRoleArn`,
  `AwsSnsTopic.lambdaSuccessFeedbackRoleArn`,
  `AwsSnsTopic.sqsFailureFeedbackRoleArn`,
  `AwsSnsTopic.sqsSuccessFeedbackRoleArn`,
  `AwsSnsTopicSubscription.subscriptionRoleArn`.
- `AwsSnsTopic`, `arn`:
  `AwsSnsPlatformApplication.eventDeliveryFailureTopicArn`,
  `AwsSnsPlatformApplication.eventEndpointCreatedTopicArn`,
  `AwsSnsPlatformApplication.eventEndpointDeletedTopicArn`,
  `AwsSnsPlatformApplication.eventEndpointUpdatedTopicArn`,
  `AwsSnsTopicDataProtectionPolicy.arn`, `AwsSnsTopicPolicy.arn`.

#### `terradart_aws/sqs.dart`

- `AwsSqsQueue`, `id`: `AwsSqsQueuePolicy.queueUrl`,
  `AwsSqsQueueRedriveAllowPolicy.queueUrl`,
  `AwsSqsQueueRedrivePolicy.queueUrl`.
- `AwsSqsQueue`, `name`: `DataAwsSqsQueues.queueNamePrefix`.

#### `terradart_aws/ssm.dart`

- `AwsS3Bucket`, `id`:
  `SsmMaintenanceWindowTaskRunCommandParameters.outputS3Bucket`.
- `AwsSnsTopic`, `arn`:
  `SsmMaintenanceWindowTaskNotificationConfig.notificationArn`.
- `AwsSsmDocument`, `name`: `AwsSsmAssociation.name`.
- `AwsSsmMaintenanceWindow`, `id`: `AwsSsmMaintenanceWindowTarget.windowId`,
  `AwsSsmMaintenanceWindowTask.windowId`.
- `AwsSsmPatchBaseline`, `id`: `AwsSsmPatchGroup.baselineId`.

#### `terradart_aws/ssmcontacts.dart`

- `AwsSsmcontactsContact`, `arn`: `AwsSsmcontactsContactChannel.contactId`,
  `AwsSsmcontactsPlan.contactId`, `AwsSsmcontactsRotation.contactIds`,
  `DataAwsSsmcontactsPlan.contactId`,
  `SsmcontactsPlanContactTargetInfo.contactId`.
- `AwsSsmcontactsContactChannel`, `arn`:
  `SsmcontactsPlanChannelTargetInfo.contactChannelId`.

#### `terradart_aws/ssmincidents.dart`

- `AwsSsmDocument`, `name`:
  `SsmincidentsResponsePlanSsmAutomation.documentName`.

#### `terradart_aws/ssoadmin.dart`

- `AwsIamPolicy`, `name`:
  `SsoadminCustomerManagedPolicyAttachmentCustomerManagedPolicyReference.name`,
  `SsoadminCustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference.name`,
  `SsoadminPermissionsBoundaryAttachmentCustomerManagedPolicyReference.name`.
- `AwsSsoadminPermissionSet`, `arn`:
  `AwsSsoadminAccountAssignment.permissionSetArn`,
  `AwsSsoadminCustomerManagedPolicyAttachment.permissionSetArn`,
  `AwsSsoadminCustomerManagedPolicyAttachmentsExclusive.permissionSetArn`,
  `AwsSsoadminManagedPolicyAttachment.permissionSetArn`,
  `AwsSsoadminManagedPolicyAttachmentsExclusive.permissionSetArn`,
  `AwsSsoadminPermissionSetInlinePolicy.permissionSetArn`,
  `AwsSsoadminPermissionsBoundaryAttachment.permissionSetArn`.

#### `terradart_aws/storagegateway.dart`

- `AwsCloudwatchLogGroup`, `arn`:
  `AwsStoragegatewaySmbFileShare.auditDestinationArn`.
- `AwsDirectoryServiceDirectory`, `name`:
  `StoragegatewayGatewaySmbActiveDirectorySettings.domainName`.
- `AwsEbsSnapshot`, `id`: `AwsStoragegatewayCachedIscsiVolume.snapshotId`,
  `AwsStoragegatewayStoredIscsiVolume.snapshotId`.
- `AwsFsxWindowsFileSystem`, `arn`:
  `AwsStoragegatewayFileSystemAssociation.locationArn`.
- `AwsStoragegatewayCachedIscsiVolume`, `arn`:
  `AwsStoragegatewayCachedIscsiVolume.sourceVolumeArn`.
- `AwsStoragegatewayGateway`, `arn`: `AwsStoragegatewayCache.gatewayArn`,
  `AwsStoragegatewayCachedIscsiVolume.gatewayArn`,
  `AwsStoragegatewayFileSystemAssociation.gatewayArn`,
  `AwsStoragegatewayNfsFileShare.gatewayArn`,
  `AwsStoragegatewaySmbFileShare.gatewayArn`,
  `AwsStoragegatewayStoredIscsiVolume.gatewayArn`,
  `AwsStoragegatewayUploadBuffer.gatewayArn`,
  `AwsStoragegatewayWorkingStorage.gatewayArn`,
  `DataAwsStoragegatewayLocalDisk.gatewayArn`.

#### `terradart_aws/synthetics.dart`

- `AwsS3Object`, `key`: `AwsSyntheticsCanary.s3Key`.
- `AwsS3Object`, `version_id`: `AwsSyntheticsCanary.s3Version`.
- `AwsSyntheticsCanary`, `arn`: `AwsSyntheticsGroupAssociation.canaryArn`.
- `AwsSyntheticsGroup`, `name`: `AwsSyntheticsGroupAssociation.groupName`.

#### `terradart_aws/timestreaminfluxdb.dart`

- `AwsSubnet`, `id`: `AwsTimestreaminfluxdbDbCluster.vpcSubnetIds`,
  `AwsTimestreaminfluxdbDbInstance.vpcSubnetIds`.
- `AwsTimestreaminfluxdbDbBackup`, `id`:
  `TimestreaminfluxdbDbClusterRestore.sourceDbBackupId`,
  `TimestreaminfluxdbDbInstanceRestore.sourceDbBackupId`.
- `AwsTimestreaminfluxdbDbInstance`, `id`:
  `DataAwsTimestreaminfluxdbDbBackups.dbResourceId`.

#### `terradart_aws/transcribe.dart`

- `AwsIamRole`, `arn`:
  `TranscribeLanguageModelInputDataConfig.dataAccessRoleArn`.

#### `terradart_aws/transfer.dart`

- `AwsAcmCertificate`, `arn`: `AwsTransferServer.certificate`.
- `AwsDirectoryServiceDirectory`, `id`: `AwsTransferServer.directoryId`.
- `AwsEfsFileSystem`, `id`: `TransferWorkflowEfsFileLocation.fileSystemId`.
- `AwsIamRole`, `arn`: `AwsTransferAgreement.accessRole`,
  `AwsTransferConnector.accessRole`, `AwsTransferServer.invocationRole`,
  `AwsTransferServer.loggingRole`,
  `TransferServerOnPartialUpload.executionRole`,
  `TransferServerOnUpload.executionRole`.
- `AwsLambdaFunction`, `arn`: `AwsTransferServer.function`,
  `TransferWorkflowCustomStepDetails.target`.
- `AwsSecretsmanagerSecret`, `id`: `TransferConnectorSftpConfig.userSecretId`.
- `AwsTransferCertificate`, `certificate_id`:
  `AwsTransferProfile.certificateIds`.
- `AwsTransferProfile`, `profile_id`: `AwsTransferAgreement.localProfileId`,
  `AwsTransferAgreement.partnerProfileId`,
  `TransferConnectorAs2Config.localProfileId`,
  `TransferConnectorAs2Config.partnerProfileId`.
- `AwsTransferServer`, `id`: `AwsTransferAccess.serverId`,
  `AwsTransferAgreement.serverId`, `AwsTransferHostKey.serverId`,
  `AwsTransferSshKey.serverId`, `AwsTransferUser.serverId`.
- `AwsTransferUser`, `user_name`: `AwsTransferSshKey.userName`.
- `AwsTransferWebApp`, `web_app_id`: `AwsTransferWebAppCustomization.webAppId`.
- `AwsTransferWorkflow`, `id`: `TransferServerOnPartialUpload.workflowId`,
  `TransferServerOnUpload.workflowId`.
- `AwsVpcEndpoint`, `id`: `TransferServerEndpointDetails.vpcEndpointId`.
- `AwsVpclatticeResourceConfiguration`, `arn`:
  `TransferConnectorVpcLattice.resourceConfigurationArn`.

#### `terradart_aws/verifiedaccess.dart`

- `AwsAcmCertificate`, `arn`: `AwsVerifiedaccessEndpoint.domainCertificateArn`.
- `AwsKinesisFirehoseDeliveryStream`, `name`:
  `VerifiedaccessInstanceLoggingConfigurationKinesisDataFirehose.deliveryStream`.
- `AwsNetworkInterface`, `id`:
  `VerifiedaccessEndpointNetworkInterfaceOptions.networkInterfaceId`.
- `AwsVerifiedaccessGroup`, `id`:
  `AwsVerifiedaccessEndpoint.verifiedAccessGroupId`.
- `AwsVerifiedaccessInstance`, `id`:
  `AwsVerifiedaccessGroup.verifiedaccessInstanceId`,
  `AwsVerifiedaccessInstanceLoggingConfiguration.verifiedaccessInstanceId`,
  `AwsVerifiedaccessInstanceTrustProviderAttachment.verifiedaccessInstanceId`.
- `AwsVerifiedaccessTrustProvider`, `id`:
  `AwsVerifiedaccessInstanceTrustProviderAttachment.verifiedaccessTrustProviderId`.

#### `terradart_aws/verifiedpermissions.dart`

- `AwsCognitoUserPool`, `arn`:
  `VerifiedpermissionsIdentitySourceCognitoUserPoolConfiguration.userPoolArn`.
- `AwsCognitoUserPoolClient`, `id`:
  `VerifiedpermissionsIdentitySourceCognitoUserPoolConfiguration.clientIds`.
- `AwsVerifiedpermissionsPolicyStore`, `id`:
  `AwsVerifiedpermissionsIdentitySource.policyStoreId`,
  `AwsVerifiedpermissionsPolicy.policyStoreId`,
  `AwsVerifiedpermissionsPolicyTemplate.policyStoreId`.
- `AwsVerifiedpermissionsPolicyTemplate`, `policy_template_id`:
  `VerifiedpermissionsPolicyTemplateLinked.policyTemplateId`.

#### `terradart_aws/vpclattice.dart`

- `AwsRdsClusterInstance`, `arn`:
  `VpclatticeResourceConfigurationArnResource.arn`.
- `AwsVpc`, `id`: `AwsVpclatticeServiceNetworkVpcAssociation.vpcIdentifier`,
  `VpclatticeTargetGroupConfig.vpcIdentifier`.
- `AwsVpclatticeDomainVerification`, `id`:
  `AwsVpclatticeResourceConfiguration.domainVerificationId`.
- `AwsVpclatticeResourceConfiguration`, `id`:
  `AwsVpclatticeServiceNetworkResourceAssociation.resourceConfigurationIdentifier`,
  `VpclatticeResourceConfigurationParentResourceConfigurationGroupId.resourceConfigurationGroupId`.
- `AwsVpclatticeResourceGateway`, `id`:
  `VpclatticeResourceConfigurationParentResourceGatewayIdentifier.resourceGatewayIdentifier`.
- `AwsVpclatticeService`, `arn`: `AwsVpclatticeListener.serviceArn`.
- `AwsVpclatticeService`, `id`: `AwsVpclatticeListener.serviceIdentifier`,
  `DataAwsVpclatticeListener.serviceIdentifier`.
- `AwsVpclatticeServiceNetwork`, `id`:
  `AwsVpclatticeServiceNetworkResourceAssociation.serviceNetworkIdentifier`.
- `AwsVpclatticeTargetGroup`, `id`:
  `AwsVpclatticeTargetGroupAttachment.targetGroupIdentifier`,
  `VpclatticeListenerRuleTargetGroups.targetGroupIdentifier`,
  `VpclatticeListenerTargetGroups.targetGroupIdentifier`.

#### `terradart_aws/waf.dart`

- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `WafWebAclLoggingConfiguration.logDestination`.
- `AwsWafRegexPatternSet`, `id`:
  `WafRegexMatchSetRegexMatchTuple.regexPatternSetId`.
- `AwsWafRule`, `id`: `WafRuleGroupActivatedRule.ruleId`.

#### `terradart_aws/wafregional.dart`

- `AwsKinesisFirehoseDeliveryStream`, `arn`:
  `WafregionalWebAclLoggingConfiguration.logDestination`.
- `AwsWafregionalRegexPatternSet`, `id`:
  `WafregionalRegexMatchSetRegexMatchTuple.regexPatternSetId`.
- `AwsWafregionalRule`, `id`: `WafregionalRuleGroupActivatedRule.ruleId`.
- `AwsWafregionalWebAcl`, `id`: `AwsWafregionalWebAclAssociation.webAclId`.

#### `terradart_aws/wafv2.dart`

- `AwsWafv2IpSet`, `arn`: `Wafv2RuleGroupIpSetReferenceStatement.arn`,
  `Wafv2WebAclRuleIpSetReferenceStatement.arn`.
- `AwsWafv2RegexPatternSet`, `arn`:
  `Wafv2RuleGroupRegexPatternSetReferenceStatement.arn`,
  `Wafv2WebAclRuleRegexPatternSetReferenceStatement.arn`.
- `AwsWafv2RuleGroup`, `arn`:
  `Wafv2WebAclRuleGroupAssociationRuleGroupReference.arn`,
  `Wafv2WebAclRuleStatementRuleGroupReferenceStatement.arn`.
- `AwsWafv2WebAcl`, `arn`: `AwsWafv2WebAclAssociation.webAclArn`,
  `AwsWafv2WebAclRule.webAclArn`,
  `AwsWafv2WebAclRuleGroupAssociation.webAclArn`.

#### `terradart_aws/workmail.dart`

- `AwsWorkmailOrganization`, `organization_id`:
  `AwsWorkmailGroup.organizationId`, `AwsWorkmailUser.organizationId`.

#### `terradart_aws/workspaces.dart`

- `AwsDirectoryServiceDirectory`, `id`: `AwsWorkspacesDirectory.directoryId`,
  `AwsWorkspacesPool.directoryId`, `DataAwsWorkspacesDirectory.directoryId`.
- `AwsKmsKey`, `arn`: `AwsWorkspacesWorkspace.volumeEncryptionKey`.
- `AwsSecretsmanagerSecret`, `arn`:
  `WorkspacesDirectoryActiveDirectoryConfig.serviceAccountSecretArn`.
- `AwsSecurityGroup`, `id`:
  `WorkspacesDirectoryWorkspaceCreationProperties.customSecurityGroupId`.
- `AwsVpcEndpoint`, `id`: `WorkspacesDirectoryAccessEndpoints.vpcEndpointId`.
- `AwsWorkspacesDirectory`, `id`: `AwsWorkspacesWorkspace.directoryId`,
  `DataAwsWorkspacesWorkspace.directoryId`.
- `AwsWorkspacesIpGroup`, `id`: `AwsWorkspacesDirectory.ipGroupIds`.

#### `terradart_aws/workspacesweb.dart`

- `AwsKinesisStream`, `arn`:
  `AwsWorkspaceswebUserAccessLoggingSettings.kinesisStreamArn`.
- `AwsKmsKey`, `arn`: `AwsWorkspaceswebBrowserSettings.customerManagedKey`,
  `AwsWorkspaceswebDataProtectionSettings.customerManagedKey`,
  `AwsWorkspaceswebIpAccessSettings.customerManagedKey`,
  `AwsWorkspaceswebPortal.customerManagedKey`,
  `AwsWorkspaceswebSessionLogger.customerManagedKey`,
  `AwsWorkspaceswebUserSettings.customerManagedKey`.
- `AwsWorkspaceswebBrowserSettings`, `browser_settings_arn`:
  `AwsWorkspaceswebBrowserSettingsAssociation.browserSettingsArn`.
- `AwsWorkspaceswebDataProtectionSettings`, `data_protection_settings_arn`:
  `AwsWorkspaceswebDataProtectionSettingsAssociation.dataProtectionSettingsArn`.
- `AwsWorkspaceswebIpAccessSettings`, `ip_access_settings_arn`:
  `AwsWorkspaceswebIpAccessSettingsAssociation.ipAccessSettingsArn`.
- `AwsWorkspaceswebNetworkSettings`, `network_settings_arn`:
  `AwsWorkspaceswebNetworkSettingsAssociation.networkSettingsArn`.
- `AwsWorkspaceswebPortal`, `portal_arn`:
  `AwsWorkspaceswebBrowserSettingsAssociation.portalArn`,
  `AwsWorkspaceswebDataProtectionSettingsAssociation.portalArn`,
  `AwsWorkspaceswebIdentityProvider.portalArn`,
  `AwsWorkspaceswebIpAccessSettingsAssociation.portalArn`,
  `AwsWorkspaceswebNetworkSettingsAssociation.portalArn`,
  `AwsWorkspaceswebSessionLoggerAssociation.portalArn`,
  `AwsWorkspaceswebTrustStoreAssociation.portalArn`,
  `AwsWorkspaceswebUserAccessLoggingSettingsAssociation.portalArn`,
  `AwsWorkspaceswebUserSettingsAssociation.portalArn`.
- `AwsWorkspaceswebSessionLogger`, `session_logger_arn`:
  `AwsWorkspaceswebSessionLoggerAssociation.sessionLoggerArn`.
- `AwsWorkspaceswebTrustStore`, `trust_store_arn`:
  `AwsWorkspaceswebTrustStoreAssociation.trustStoreArn`.
- `AwsWorkspaceswebUserAccessLoggingSettings`,
  `user_access_logging_settings_arn`:
  `AwsWorkspaceswebUserAccessLoggingSettingsAssociation.userAccessLoggingSettingsArn`.
- `AwsWorkspaceswebUserSettings`, `user_settings_arn`:
  `AwsWorkspaceswebUserSettingsAssociation.userSettingsArn`.

### More Azure inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_azure`).** 2,000 more inputs of `terradart_azure` that
took a `TfArg<String>` or a `TfArg<List<String>>` now take the `ref` of the
resource they name, or of the data source that reads it. To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `AzurermSubnet('app', addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])), name: const .literal('app'), resourceGroupName: .literal('rg'), virtualNetworkName: AzurermVirtualNetwork('app', ...).name)` | `AzurermSubnet('app', addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])), name: const .literal('app'), resourceGroupName: .literal('rg'), virtualNetworkName: AzurermVirtualNetwork('app', ...).ref)` |
| `AzurermSubnet('app', addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])), name: const .literal('app'), resourceGroupName: .literal('rg'), virtualNetworkName: TfArg.variable('vnet_name'))` | `AzurermSubnet('app', addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])), name: const .literal('app'), resourceGroupName: .literal('rg'), virtualNetworkName: .variable('vnet_name'))` |
| `AzurermSubnet('app', addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])), name: const .literal('app'), resourceGroupName: .literal('rg'), virtualNetworkName: AzurermVirtualNetwork('app', ...).id)` | `AzurermSubnet('app', addressing: const .addressPrefixes(.literal(['10.0.1.0/24'])), name: const .literal('app'), resourceGroupName: .literal('rg'), virtualNetworkName: .arg(AzurermVirtualNetwork('app', ...).id))` |
| `AzurermLinuxVirtualMachine('vm', location: const .literal('eastus'), name: const .literal('vm'), networkInterfaceIds: .literal([AzurermNetworkInterface('nic', ...).id.interpolation]), osDisk: const .new(caching: .readwrite), osSource: const .image(adminUsername: .literal('azureuser'), sourceImage: .sourceImageId(.literal('img'))), resourceGroupName: .literal('rg'), size: const .literal('Standard_B1s'))` | `AzurermLinuxVirtualMachine('vm', location: const .literal('eastus'), name: const .literal('vm'), networkInterfaceIds: .literal([AzurermNetworkInterface('nic', ...).ref]), osDisk: const .new(caching: .readwrite), osSource: const .image(adminUsername: .literal('azureuser'), sourceImage: .sourceImageId(.literal('img'))), resourceGroupName: .literal('rg'), size: const .literal('Standard_B1s'))` |
| `AzurermLinuxVirtualMachine('vm', location: const .literal('eastus'), name: const .literal('vm'), networkInterfaceIds: const .literal(['/subscriptions/s/networkInterfaces/nic']), osDisk: const .new(caching: .readwrite), osSource: const .image(adminUsername: .literal('azureuser'), sourceImage: .sourceImageId(.literal('img'))), resourceGroupName: .literal('rg'), size: const .literal('Standard_B1s'))` | `AzurermLinuxVirtualMachine('vm', location: const .literal('eastus'), name: const .literal('vm'), networkInterfaceIds: .literal([.literal('/subscriptions/s/networkInterfaces/nic')]), osDisk: const .new(caching: .readwrite), osSource: const .image(adminUsername: .literal('azureuser'), sourceImage: .sourceImageId(.literal('img'))), resourceGroupName: .literal('rg'), size: const .literal('Standard_B1s'))` |
| `const SiteRecoveryVmwareReplicatedVmDiskReplication.defaults(defaultLogStorageAccountId: .literal('logs'), defaultRecoveryDiskType: .premiumLrs)` | `SiteRecoveryVmwareReplicatedVmDiskReplication.defaults(defaultLogStorageAccountId: .literal('logs'), defaultRecoveryDiskType: .premiumLrs)` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_azure/active_directory.dart`

- `AzurermActiveDirectoryDomainService`, `id`:
  `AzurermActiveDirectoryDomainServiceReplicaSet.domainServiceId`,
  `AzurermActiveDirectoryDomainServiceTrust.domainServiceId`.

#### `terradart_azure/advisor.dart`

- `AzurermResourceGroup`, `name`:
  `DataAzurermAdvisorRecommendations.filterByResourceGroups`.

#### `terradart_azure/ai.dart`

- `AzurermAiFoundry`, `id`: `AzurermAiFoundryProject.aiServicesHubId`.
- `AzurermApplicationInsights`, `id`: `AzurermAiFoundry.applicationInsightsId`.
- `AzurermContainerRegistry`, `id`: `AzurermAiFoundry.containerRegistryId`.
- `AzurermKeyVaultKey`, `id`: `AiFoundryEncryption.keyId`.
- `AzurermUserAssignedIdentity`, `id`:
  `AiFoundryEncryption.userAssignedIdentityId`,
  `AiFoundryIdentity.identityIds`, `AiFoundryProjectIdentity.identityIds`,
  `AzurermAiFoundry.primaryUserAssignedIdentity`,
  `AzurermAiFoundryProject.primaryUserAssignedIdentity`.

#### `terradart_azure/api_management.dart`

- `AzurermApiManagement`, `id`:
  `AzurermApiManagementCustomDomain.apiManagementId`,
  `AzurermApiManagementGateway.apiManagementId`,
  `AzurermApiManagementGatewayCertificateAuthority.apiManagementId`,
  `AzurermApiManagementGatewayHostNameConfiguration.apiManagementId`,
  `AzurermApiManagementNotificationRecipientEmail.apiManagementId`,
  `AzurermApiManagementNotificationRecipientUser.apiManagementId`,
  `AzurermApiManagementPolicy.apiManagementId`,
  `AzurermApiManagementPolicyFragment.apiManagementId`,
  `AzurermApiManagementRedisCache.apiManagementId`,
  `AzurermApiManagementTag.apiManagementId`,
  `AzurermApiManagementWorkspace.apiManagementId`,
  `DataAzurermApiManagementGateway.apiManagementId`,
  `DataAzurermApiManagementGatewayHostNameConfiguration.apiManagementId`,
  `DataAzurermApiManagementSubscription.apiManagementId`,
  `DataAzurermApiManagementWorkspace.apiManagementId`.
- `AzurermApiManagement`, `name`: `AzurermApiManagementApi.apiManagementName`,
  `AzurermApiManagementApiDiagnostic.apiManagementName`,
  `AzurermApiManagementApiOperation.apiManagementName`,
  `AzurermApiManagementApiOperationPolicy.apiManagementName`,
  `AzurermApiManagementApiPolicy.apiManagementName`,
  `AzurermApiManagementApiSchema.apiManagementName`,
  `AzurermApiManagementApiVersionSet.apiManagementName`,
  `AzurermApiManagementAuthorizationServer.apiManagementName`,
  `AzurermApiManagementBackend.apiManagementName`,
  `AzurermApiManagementCertificate.apiManagementName`,
  `AzurermApiManagementDiagnostic.apiManagementName`,
  `AzurermApiManagementEmailTemplate.apiManagementName`,
  `AzurermApiManagementGlobalSchema.apiManagementName`,
  `AzurermApiManagementGroup.apiManagementName`,
  `AzurermApiManagementGroupUser.apiManagementName`,
  `AzurermApiManagementIdentityProviderAad.apiManagementName`,
  `AzurermApiManagementIdentityProviderAadb2c.apiManagementName`,
  `AzurermApiManagementIdentityProviderFacebook.apiManagementName`,
  `AzurermApiManagementIdentityProviderGoogle.apiManagementName`,
  `AzurermApiManagementIdentityProviderMicrosoft.apiManagementName`,
  `AzurermApiManagementIdentityProviderTwitter.apiManagementName`,
  `AzurermApiManagementLogger.apiManagementName`,
  `AzurermApiManagementNamedValue.apiManagementName`,
  `AzurermApiManagementOpenidConnectProvider.apiManagementName`,
  `AzurermApiManagementProduct.apiManagementName`,
  `AzurermApiManagementProductApi.apiManagementName`,
  `AzurermApiManagementProductGroup.apiManagementName`,
  `AzurermApiManagementProductPolicy.apiManagementName`,
  `AzurermApiManagementProductTag.apiManagementName`,
  `AzurermApiManagementSubscription.apiManagementName`,
  `AzurermApiManagementUser.apiManagementName`,
  `DataAzurermApiManagementApi.apiManagementName`,
  `DataAzurermApiManagementApiVersionSet.apiManagementName`,
  `DataAzurermApiManagementGroup.apiManagementName`,
  `DataAzurermApiManagementProduct.apiManagementName`,
  `DataAzurermApiManagementUser.apiManagementName`.
- `AzurermApiManagementApi`, `id`: `ApiManagementSubscriptionScopeApiId.apiId`,
  `AzurermApiManagementApi.sourceApiId`,
  `AzurermApiManagementApiRelease.apiId`, `AzurermApiManagementApiTag.apiId`,
  `AzurermApiManagementGatewayApi.apiId`.
- `AzurermApiManagementApi`, `name`:
  `AzurermApiManagementApiDiagnostic.apiName`,
  `AzurermApiManagementApiOperation.apiName`,
  `AzurermApiManagementApiOperationPolicy.apiName`,
  `AzurermApiManagementApiPolicy.apiName`,
  `AzurermApiManagementApiSchema.apiName`,
  `AzurermApiManagementProductApi.apiName`.
- `AzurermApiManagementApiOperation`, `id`:
  `AzurermApiManagementApiOperationTag.apiOperationId`.
- `AzurermApiManagementApiOperation`, `operation_id`:
  `AzurermApiManagementApiOperationPolicy.operationId`.
- `AzurermApiManagementApiSchema`, `schema_id`:
  `ApiManagementApiOperationHeader.schemaId`.
- `AzurermApiManagementApiVersionSet`, `id`:
  `AzurermApiManagementApi.versionSetId`.
- `AzurermApiManagementAuthorizationServer`, `name`:
  `ApiManagementApiOauth2Authorization.authorizationServerName`.
- `AzurermApiManagementCertificate`, `id`:
  `ApiManagementBackendServiceFabricCluster.clientCertificateId`,
  `AzurermApiManagementGatewayHostNameConfiguration.certificateId`.
- `AzurermApiManagementCertificate`, `name`:
  `AzurermApiManagementGatewayCertificateAuthority.certificateName`.
- `AzurermApiManagementGateway`, `id`:
  `AzurermApiManagementGatewayApi.gatewayId`.
- `AzurermApiManagementGateway`, `name`:
  `AzurermApiManagementGatewayCertificateAuthority.gatewayName`,
  `AzurermApiManagementGatewayHostNameConfiguration.gatewayName`,
  `DataAzurermApiManagementGatewayHostNameConfiguration.gatewayName`.
- `AzurermApiManagementGroup`, `name`:
  `AzurermApiManagementGroupUser.groupName`,
  `AzurermApiManagementProductGroup.groupName`.
- `AzurermApiManagementLogger`, `id`:
  `AzurermApiManagementApiDiagnostic.apiManagementLoggerId`,
  `AzurermApiManagementDiagnostic.apiManagementLoggerId`.
- `AzurermApiManagementOpenidConnectProvider`, `name`:
  `ApiManagementApiOpenidAuthentication.openidProviderName`.
- `AzurermApiManagementProduct`, `id`:
  `ApiManagementSubscriptionScopeProductId.productId`.
- `AzurermApiManagementProduct`, `product_id`:
  `AzurermApiManagementProductApi.productId`,
  `AzurermApiManagementProductGroup.productId`,
  `AzurermApiManagementProductPolicy.productId`,
  `AzurermApiManagementProductTag.apiManagementProductId`.
- `AzurermApiManagementUser`, `id`: `AzurermApiManagementSubscription.userId`.
- `AzurermApiManagementUser`, `user_id`:
  `AzurermApiManagementNotificationRecipientUser.userId`.
- `AzurermApiManagementWorkspace`, `id`:
  `AzurermApiManagementWorkspaceApiVersionSet.apiManagementWorkspaceId`,
  `AzurermApiManagementWorkspaceCertificate.apiManagementWorkspaceId`,
  `AzurermApiManagementWorkspaceNamedValue.apiManagementWorkspaceId`,
  `AzurermApiManagementWorkspacePolicy.apiManagementWorkspaceId`,
  `AzurermApiManagementWorkspacePolicyFragment.apiManagementWorkspaceId`.
- `AzurermEventhub`, `name`: `ApiManagementLoggerEventhub.name`.
- `AzurermKeyVaultSecret`, `id`:
  `ApiManagementNamedValueFromKeyVault.secretId`,
  `ApiManagementWorkspaceNamedValueFromKeyVault.secretId`.
- `AzurermPublicIp`, `id`: `ApiManagementAdditionalLocation.publicIpAddressId`,
  `AzurermApiManagement.publicIpAddressId`.
- `AzurermRedisCache`, `id`: `AzurermApiManagementRedisCache.redisCacheId`.
- `AzurermUserAssignedIdentity`, `client_id`:
  `ApiManagementLoggerApplicationInsights.identityClientId`,
  `ApiManagementLoggerEventhub.userAssignedIdentityClientId`,
  `ApiManagementNamedValueFromKeyVault.identityClientId`,
  `ApiManagementProxy.sslKeyvaultIdentityClientId`,
  `ApiManagementWorkspaceNamedValueFromKeyVault.identityClientId`,
  `AzurermApiManagementCertificate.keyVaultIdentityClientId`,
  `AzurermApiManagementWorkspaceCertificate.userAssignedIdentityClientId`.
- `AzurermUserAssignedIdentity`, `id`: `ApiManagementIdentity.identityIds`.

#### `terradart_azure/app_configuration.dart`

- `AzurermAppConfiguration`, `id`:
  `AzurermAppConfigurationFeature.configurationStoreId`,
  `AzurermAppConfigurationKey.configurationStoreId`,
  `DataAzurermAppConfigurationKey.configurationStoreId`,
  `DataAzurermAppConfigurationKeys.configurationStoreId`.
- `AzurermKeyVaultKey`, `id`:
  `AppConfigurationEncryption.keyVaultKeyIdentifier`.
- `AzurermUserAssignedIdentity`, `client_id`:
  `AppConfigurationEncryption.identityClientId`.
- `AzurermUserAssignedIdentity`, `id`: `AppConfigurationIdentity.identityIds`.

#### `terradart_azure/app_service.dart`

- `AzurermAppServiceCustomHostnameBinding`, `id`:
  `AzurermAppServiceCertificateBinding.hostnameBindingId`,
  `AzurermAppServiceManagedCertificate.customHostnameBindingId`.
- `AzurermAppServiceEnvironmentV3`, `id`:
  `AzurermServicePlan.appServiceEnvironmentId`.
- `AzurermLinuxWebApp`, `id`: `AzurermLinuxWebAppSlot.appServiceId`.
- `AzurermRelayHybridConnection`, `id`:
  `AzurermFunctionAppHybridConnection.relayId`.
- `AzurermServicePlan`, `id`: `AzurermAppServiceCertificate.appServicePlanId`,
  `AzurermFunctionAppFlexConsumption.servicePlanId`,
  `AzurermLinuxFunctionApp.servicePlanId`,
  `AzurermLinuxFunctionAppSlot.servicePlanId`,
  `AzurermLinuxWebApp.servicePlanId`, `AzurermLinuxWebAppSlot.servicePlanId`,
  `AzurermWindowsFunctionApp.servicePlanId`,
  `AzurermWindowsFunctionAppSlot.servicePlanId`,
  `AzurermWindowsWebApp.servicePlanId`,
  `AzurermWindowsWebAppSlot.servicePlanId`.
- `AzurermStorageAccount`, `name`:
  `LinuxFunctionAppSlotStorageAccount.accountName`,
  `LinuxFunctionAppStorageAccount.accountName`,
  `LinuxWebAppSlotStorageAccount.accountName`,
  `LinuxWebAppStorageAccount.accountName`,
  `WindowsFunctionAppSlotStorageAccount.accountName`,
  `WindowsFunctionAppStorageAccount.accountName`,
  `WindowsWebAppSlotStorageAccount.accountName`,
  `WindowsWebAppStorageAccount.accountName`.
- `AzurermStorageShare`, `name`:
  `LinuxFunctionAppSlotStorageAccount.shareName`,
  `LinuxFunctionAppStorageAccount.shareName`,
  `LinuxWebAppSlotStorageAccount.shareName`,
  `LinuxWebAppStorageAccount.shareName`,
  `WindowsFunctionAppSlotStorageAccount.shareName`,
  `WindowsFunctionAppStorageAccount.shareName`,
  `WindowsWebAppSlotStorageAccount.shareName`,
  `WindowsWebAppStorageAccount.shareName`.
- `AzurermUserAssignedIdentity`, `client_id`:
  `LinuxFunctionAppSiteConfig.containerRegistryManagedIdentityClientId`,
  `LinuxFunctionAppSlotSiteConfig.containerRegistryManagedIdentityClientId`,
  `LinuxWebAppSiteConfig.containerRegistryManagedIdentityClientId`,
  `LinuxWebAppSlotSiteConfig.containerRegistryManagedIdentityClientId`,
  `WindowsWebAppSiteConfig.containerRegistryManagedIdentityClientId`,
  `WindowsWebAppSlotSiteConfig.containerRegistryManagedIdentityClientId`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermFunctionAppFlexConsumption.storageUserAssignedIdentityId`,
  `AzurermLinuxFunctionApp.keyVaultReferenceIdentityId`,
  `AzurermLinuxFunctionAppSlot.keyVaultReferenceIdentityId`,
  `AzurermLinuxWebApp.keyVaultReferenceIdentityId`,
  `AzurermLinuxWebAppSlot.keyVaultReferenceIdentityId`,
  `AzurermWindowsFunctionApp.keyVaultReferenceIdentityId`,
  `AzurermWindowsFunctionAppSlot.keyVaultReferenceIdentityId`,
  `AzurermWindowsWebApp.keyVaultReferenceIdentityId`,
  `AzurermWindowsWebAppSlot.keyVaultReferenceIdentityId`,
  `LinuxFunctionAppIdentity.identityIds`,
  `LinuxFunctionAppSlotIdentity.identityIds`,
  `LinuxWebAppIdentity.identityIds`, `LinuxWebAppSlotIdentity.identityIds`,
  `WindowsFunctionAppIdentity.identityIds`,
  `WindowsFunctionAppSlotIdentity.identityIds`,
  `WindowsWebAppIdentity.identityIds`, `WindowsWebAppSlotIdentity.identityIds`.
- `AzurermWindowsFunctionApp`, `id`:
  `AzurermWindowsFunctionAppSlot.functionAppId`.

#### `terradart_azure/application_insights.dart`

- `AzurermApplicationInsights`, `id`:
  `AzurermApplicationInsightsAnalyticsItem.applicationInsightsId`,
  `AzurermApplicationInsightsApiKey.applicationInsightsId`,
  `AzurermApplicationInsightsSmartDetectionRule.applicationInsightsId`,
  `AzurermApplicationInsightsStandardWebTest.applicationInsightsId`,
  `AzurermApplicationInsightsWebTest.applicationInsightsId`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermApplicationInsights.workspaceId`.
- `AzurermStorageContainer`, `id`:
  `AzurermApplicationInsightsWorkbook.storageContainerId`.
- `AzurermUserAssignedIdentity`, `id`:
  `ApplicationInsightsWorkbookIdentity.identityIds`.

#### `terradart_azure/arc.dart`

- `AzurermArcKubernetesCluster`, `id`:
  `AzurermArcKubernetesClusterExtension.clusterId`,
  `AzurermArcKubernetesFluxConfiguration.clusterId`.
- `AzurermArcMachine`, `id`:
  `AzurermArcMachineAutomanageConfigurationAssignment.arcMachineId`,
  `AzurermArcMachineExtension.arcMachineId`.
- `AzurermAutomanageConfiguration`, `id`:
  `AzurermArcMachineAutomanageConfigurationAssignment.configurationId`.
- `AzurermStorageContainer`, `url`:
  `ArcKubernetesFluxConfigurationBlobStorage.containerId`.

#### `terradart_azure/automation.dart`

- `AzurermAutomationAccount`, `id`:
  `AzurermAutomationPowershell72Module.automationAccountId`,
  `AzurermAutomationRuntimeEnvironment.automationAccountId`,
  `AzurermAutomationSourceControl.automationAccountId`,
  `AzurermAutomationWatcher.automationAccountId`,
  `DataAzurermAutomationVariables.automationAccountId`.
- `AzurermAutomationAccount`, `name`:
  `AzurermAutomationCertificate.automationAccountName`,
  `AzurermAutomationConnection.automationAccountName`,
  `AzurermAutomationConnectionCertificate.automationAccountName`,
  `AzurermAutomationConnectionClassicCertificate.automationAccountName`,
  `AzurermAutomationConnectionServicePrincipal.automationAccountName`,
  `AzurermAutomationConnectionType.automationAccountName`,
  `AzurermAutomationCredential.automationAccountName`,
  `AzurermAutomationDscConfiguration.automationAccountName`,
  `AzurermAutomationDscNodeconfiguration.automationAccountName`,
  `AzurermAutomationHybridRunbookWorker.automationAccountName`,
  `AzurermAutomationHybridRunbookWorkerGroup.automationAccountName`,
  `AzurermAutomationJobSchedule.automationAccountName`,
  `AzurermAutomationModule.automationAccountName`,
  `AzurermAutomationPython3Package.automationAccountName`,
  `AzurermAutomationRunbook.automationAccountName`,
  `AzurermAutomationSchedule.automationAccountName`,
  `AzurermAutomationVariableBool.automationAccountName`,
  `AzurermAutomationVariableDatetime.automationAccountName`,
  `AzurermAutomationVariableInt.automationAccountName`,
  `AzurermAutomationVariableObject.automationAccountName`,
  `AzurermAutomationVariableString.automationAccountName`,
  `AzurermAutomationWebhook.automationAccountName`,
  `DataAzurermAutomationRunbook.automationAccountName`,
  `DataAzurermAutomationVariableBool.automationAccountName`,
  `DataAzurermAutomationVariableDatetime.automationAccountName`,
  `DataAzurermAutomationVariableInt.automationAccountName`,
  `DataAzurermAutomationVariableObject.automationAccountName`,
  `DataAzurermAutomationVariableString.automationAccountName`.
- `AzurermAutomationCertificate`, `name`:
  `AzurermAutomationConnectionCertificate.automationCertificateName`.
- `AzurermAutomationCredential`, `name`:
  `AzurermAutomationHybridRunbookWorkerGroup.credentialName`.
- `AzurermAutomationHybridRunbookWorkerGroup`, `name`:
  `AzurermAutomationHybridRunbookWorker.workerGroupName`,
  `AzurermAutomationWebhook.runOnWorkerGroup`.
- `AzurermAutomationRunbook`, `name`:
  `AzurermAutomationJobSchedule.runbookName`,
  `AzurermAutomationWatcher.scriptName`,
  `AzurermAutomationWebhook.runbookName`.
- `AzurermAutomationRuntimeEnvironment`, `id`:
  `AzurermAutomationRuntimeEnvironmentPackage.automationRuntimeEnvironmentId`.
- `AzurermAutomationRuntimeEnvironment`, `name`:
  `AzurermAutomationRunbook.runtimeEnvironmentName`.
- `AzurermAutomationSchedule`, `name`:
  `AzurermAutomationJobSchedule.scheduleName`.
- `AzurermKeyVaultKey`, `id`: `AutomationAccountEncryption.keyVaultKeyId`.
- `AzurermUserAssignedIdentity`, `id`:
  `AutomationAccountEncryption.userAssignedIdentityId`,
  `AutomationAccountIdentity.identityIds`.

#### `terradart_azure/backup.dart`

- `AzurermBackupPolicyFileShare`, `id`:
  `AzurermBackupProtectedFileShare.backupPolicyId`.
- `AzurermBackupPolicyVm`, `id`: `AzurermBackupProtectedVm.backupPolicyId`.
- `AzurermRecoveryServicesVault`, `name`:
  `AzurermBackupContainerStorageAccount.recoveryVaultName`,
  `AzurermBackupPolicyFileShare.recoveryVaultName`,
  `AzurermBackupPolicyVm.recoveryVaultName`,
  `AzurermBackupPolicyVmWorkload.recoveryVaultName`,
  `AzurermBackupProtectedFileShare.recoveryVaultName`,
  `AzurermBackupProtectedVm.recoveryVaultName`,
  `DataAzurermBackupPolicyFileShare.recoveryVaultName`,
  `DataAzurermBackupPolicyVm.recoveryVaultName`.
- `AzurermStorageAccount`, `id`:
  `AzurermBackupProtectedFileShare.sourceStorageAccountId`.
- `AzurermStorageShare`, `name`:
  `AzurermBackupProtectedFileShare.sourceFileShareName`.

#### `terradart_azure/bastion.dart`

- `AzurermPublicIp`, `id`: `BastionHostIpConfiguration.publicIpAddressId`.

#### `terradart_azure/batch.dart`

- `AzurermBatchAccount`, `name`: `AzurermBatchApplication.accountName`,
  `AzurermBatchPool.accountName`, `DataAzurermBatchApplication.accountName`,
  `DataAzurermBatchPool.accountName`.
- `AzurermBatchPool`, `id`: `AzurermBatchJob.batchPoolId`.
- `AzurermKeyVault`, `id`: `BatchAccountKeyVaultReference.id`.
- `AzurermKeyVault`, `vault_uri`: `BatchAccountKeyVaultReference.url`.
- `AzurermPublicIp`, `id`: `BatchPoolNetworkConfiguration.publicIps`.
- `AzurermStorageAccount`, `name`: `BatchPoolAzureBlobFileSystem.accountName`,
  `BatchPoolAzureFileShare.accountName`.
- `AzurermStorageContainer`, `name`:
  `BatchPoolAzureBlobFileSystem.containerName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermBatchAccount.storageAccountNodeIdentity`,
  `BatchAccountIdentity.identityIds`,
  `BatchPoolAzureBlobFileSystem.identityId`, `BatchPoolIdentity.identityIds`,
  `BatchPoolResourceFile.userAssignedIdentityId`.

#### `terradart_azure/billing.dart`

- `AzurermStorageContainer`, `id`:
  `BillingAccountCostManagementExportDataStorageLocation.containerId`.

#### `terradart_azure/blueprint.dart`

- `AzurermUserAssignedIdentity`, `id`:
  `BlueprintAssignmentIdentity.identityIds`.

#### `terradart_azure/bot.dart`

- `AzurermApplicationInsights`, `app_id`:
  `AzurermBotChannelsRegistration.developerAppInsightsApplicationId`,
  `AzurermBotServiceAzureBot.developerAppInsightsApplicationId`,
  `AzurermBotWebApp.developerAppInsightsApplicationId`.
- `AzurermCognitiveAccount`, `id`:
  `AzurermBotChannelDirectLineSpeech.cognitiveAccountId`.
- `AzurermKeyVaultKey`, `id`: `AzurermBotChannelsRegistration.cmkKeyVaultUrl`,
  `AzurermBotServiceAzureBot.cmkKeyVaultKeyUrl`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermBotChannelsRegistration.microsoftAppUserAssignedIdentityId`,
  `AzurermBotWebApp.microsoftAppUserAssignedIdentityId`.

#### `terradart_azure/cdn.dart`

- `AzurermCdnEndpoint`, `id`: `AzurermCdnEndpointCustomDomain.cdnEndpointId`.
- `AzurermCdnFrontdoorCustomDomain`, `id`:
  `AzurermCdnFrontdoorCustomDomainAssociation.cdnFrontdoorCustomDomainId`,
  `AzurermCdnFrontdoorRoute.cdnFrontdoorCustomDomainIds`.
- `AzurermCdnFrontdoorEndpoint`, `id`:
  `AzurermCdnFrontdoorRoute.cdnFrontdoorEndpointId`.
- `AzurermCdnFrontdoorFirewallPolicy`, `id`:
  `CdnFrontdoorSecurityPolicyFirewall.cdnFrontdoorFirewallPolicyId`.
- `AzurermCdnFrontdoorOrigin`, `id`:
  `AzurermCdnFrontdoorRoute.cdnFrontdoorOriginIds`.
- `AzurermCdnFrontdoorOriginGroup`, `id`:
  `AzurermCdnFrontdoorOrigin.cdnFrontdoorOriginGroupId`,
  `AzurermCdnFrontdoorRoute.cdnFrontdoorOriginGroupId`,
  `CdnFrontdoorBatchRuleSetOriginGroup.cdnFrontdoorOriginGroupId`,
  `CdnFrontdoorRuleOriginGroup.cdnFrontdoorOriginGroupId`.
- `AzurermCdnFrontdoorProfile`, `id`:
  `AzurermCdnFrontdoorBatchRuleSet.cdnFrontdoorProfileId`,
  `AzurermCdnFrontdoorCustomDomain.cdnFrontdoorProfileId`,
  `AzurermCdnFrontdoorEndpoint.cdnFrontdoorProfileId`,
  `AzurermCdnFrontdoorOriginGroup.cdnFrontdoorProfileId`,
  `AzurermCdnFrontdoorRuleSet.cdnFrontdoorProfileId`,
  `AzurermCdnFrontdoorSecret.cdnFrontdoorProfileId`,
  `AzurermCdnFrontdoorSecurityPolicy.cdnFrontdoorProfileId`.
- `AzurermCdnFrontdoorProfile`, `name`:
  `DataAzurermCdnFrontdoorBatchRuleSet.profileName`,
  `DataAzurermCdnFrontdoorCustomDomain.profileName`,
  `DataAzurermCdnFrontdoorEndpoint.profileName`,
  `DataAzurermCdnFrontdoorOriginGroup.profileName`,
  `DataAzurermCdnFrontdoorRuleSet.profileName`,
  `DataAzurermCdnFrontdoorSecurityPolicy.profileName`.
- `AzurermCdnFrontdoorRoute`, `id`:
  `AzurermCdnFrontdoorCustomDomainAssociation.cdnFrontdoorRouteIds`.
- `AzurermCdnProfile`, `name`: `AzurermCdnEndpoint.profileName`.
- `AzurermDnsZone`, `id`: `AzurermCdnFrontdoorCustomDomain.dnsZoneId`.
- `AzurermUserAssignedIdentity`, `id`:
  `CdnFrontdoorProfileIdentity.identityIds`.

#### `terradart_azure/chaos.dart`

- `AzurermChaosStudioCapability`, `urn`: `ChaosStudioExperimentActions.urn`.
- `AzurermChaosStudioTarget`, `id`:
  `AzurermChaosStudioCapability.chaosStudioTargetId`,
  `ChaosStudioExperimentSelectors.chaosStudioTargetIds`.
- `AzurermUserAssignedIdentity`, `id`:
  `ChaosStudioExperimentIdentity.identityIds`.

#### `terradart_azure/cognitive.dart`

- `AzurermCognitiveAccount`, `id`:
  `AzurermCognitiveAccountConnectionAccountKey.cognitiveAccountId`,
  `AzurermCognitiveAccountConnectionAccountManagedIdentity.cognitiveAccountId`,
  `AzurermCognitiveAccountConnectionApiKey.cognitiveAccountId`,
  `AzurermCognitiveAccountConnectionCustomKeys.cognitiveAccountId`,
  `AzurermCognitiveAccountConnectionEntraId.cognitiveAccountId`,
  `AzurermCognitiveAccountCustomerManagedKey.cognitiveAccountId`,
  `AzurermCognitiveAccountProject.cognitiveAccountId`,
  `AzurermCognitiveAccountRaiBlocklist.cognitiveAccountId`,
  `AzurermCognitiveAccountRaiPolicy.cognitiveAccountId`,
  `AzurermCognitiveDeployment.cognitiveAccountId`.
- `AzurermCognitiveAccount`, `name`:
  `DataAzurermCognitiveAccountProject.cognitiveAccountName`.
- `AzurermCognitiveAccountProject`, `id`:
  `AzurermCognitiveAccountProjectConnectionEntraId.cognitiveAccountProjectId`.
- `AzurermKeyVaultKey`, `id`:
  `AzurermCognitiveAccountCustomerManagedKey.keyVaultKeyId`,
  `CognitiveAccountCustomerManagedKey.keyVaultKeyId`.
- `AzurermSearchService`, `id`:
  `AzurermCognitiveAccount.customQuestionAnsweringSearchServiceId`.
- `AzurermUserAssignedIdentity`, `client_id`:
  `AzurermCognitiveAccountCustomerManagedKey.identityClientId`,
  `CognitiveAccountCustomerManagedKey.identityClientId`,
  `CognitiveAccountStorage.identityClientId`.
- `AzurermUserAssignedIdentity`, `id`: `CognitiveAccountIdentity.identityIds`,
  `CognitiveAccountProjectIdentity.identityIds`.

#### `terradart_azure/communication.dart`

- `AzurermCommunicationService`, `id`:
  `AzurermCommunicationServiceEmailDomainAssociation.communicationServiceId`.
- `AzurermEmailCommunicationServiceDomain`, `id`:
  `AzurermCommunicationServiceEmailDomainAssociation.emailServiceDomainId`.

#### `terradart_azure/compute.dart`

- `AzurermApplicationSecurityGroup`, `id`:
  `LinuxVirtualMachineScaleSetIpConfiguration.applicationSecurityGroupIds`,
  `OrchestratedVirtualMachineScaleSetIpConfiguration.applicationSecurityGroupIds`,
  `VirtualMachineScaleSetIpConfiguration.applicationSecurityGroupIds`,
  `WindowsVirtualMachineScaleSetIpConfiguration.applicationSecurityGroupIds`.
- `AzurermAutomanageConfiguration`, `id`:
  `AzurermVirtualMachineAutomanageConfigurationAssignment.configurationId`.
- `AzurermAvailabilitySet`, `id`:
  `AzurermLinuxVirtualMachine.availabilitySetId`,
  `AzurermWindowsVirtualMachine.availabilitySetId`.
- `AzurermCapacityReservationGroup`, `id`:
  `AzurermCapacityReservation.capacityReservationGroupId`,
  `OrchestratedVirtualMachineScaleSetCapacityReservationGroupId.capacityReservationGroupId`.
- `AzurermDedicatedHost`, `id`:
  `LinuxVirtualMachineDedicatedHostId.dedicatedHostId`,
  `WindowsVirtualMachineDedicatedHostId.dedicatedHostId`.
- `AzurermDedicatedHostGroup`, `id`:
  `AzurermDedicatedHost.dedicatedHostGroupId`,
  `AzurermLinuxVirtualMachineScaleSet.hostGroupId`,
  `AzurermWindowsVirtualMachineScaleSet.hostGroupId`,
  `LinuxVirtualMachineDedicatedHostGroupId.dedicatedHostGroupId`,
  `WindowsVirtualMachineDedicatedHostGroupId.dedicatedHostGroupId`.
- `AzurermDedicatedHostGroup`, `name`:
  `DataAzurermDedicatedHost.dedicatedHostGroupName`.
- `AzurermDiskAccess`, `id`: `AzurermManagedDisk.diskAccessId`,
  `AzurermSnapshot.diskAccessId`.
- `AzurermDiskEncryptionSet`, `id`:
  `LinuxVirtualMachineEncryptionSetDiskEncryptionSetId.diskEncryptionSetId`,
  `LinuxVirtualMachineEncryptionSetSecureVmDiskEncryptionSetId.secureVmDiskEncryptionSetId`,
  `LinuxVirtualMachineScaleSetDataDisk.diskEncryptionSetId`,
  `LinuxVirtualMachineScaleSetEncryptionSetDiskEncryptionSetId.diskEncryptionSetId`,
  `ManagedDiskEncryptionSecureVmDiskEncryptionSetId.secureVmDiskEncryptionSetId`,
  `ManagedDiskEncryptionSetId.diskEncryptionSetId`,
  `SharedImageVersionTargetRegion.diskEncryptionSetId`,
  `WindowsVirtualMachineEncryptionSetDiskEncryptionSetId.diskEncryptionSetId`,
  `WindowsVirtualMachineEncryptionSetSecureVmDiskEncryptionSetId.secureVmDiskEncryptionSetId`,
  `WindowsVirtualMachineScaleSetDataDisk.diskEncryptionSetId`,
  `WindowsVirtualMachineScaleSetEncryptionSetDiskEncryptionSetId.diskEncryptionSetId`.
- `AzurermGalleryApplication`, `id`:
  `AzurermGalleryApplicationVersion.galleryApplicationId`.
- `AzurermGalleryApplicationVersion`, `id`:
  `AzurermVirtualMachineGalleryApplicationAssignment.galleryApplicationVersionId`,
  `LinuxVirtualMachineGalleryApplication.versionId`,
  `LinuxVirtualMachineScaleSetGalleryApplication.versionId`,
  `WindowsVirtualMachineGalleryApplication.versionId`,
  `WindowsVirtualMachineScaleSetGalleryApplication.versionId`.
- `AzurermKeyVault`, `id`: `ManagedDiskEncryptionKey.sourceVaultId`,
  `ManagedDiskKeyEncryptionKey.sourceVaultId`,
  `SnapshotDiskEncryptionKey.sourceVaultId`,
  `SnapshotKeyEncryptionKey.sourceVaultId`,
  `VirtualMachineOsProfileSecrets.sourceVaultId`.
- `AzurermKeyVaultCertificate`, `secret_id`:
  `LinuxVirtualMachineCertificate.url`,
  `LinuxVirtualMachineScaleSetCertificate.url`,
  `VirtualMachineVaultCertificates.certificateUrl`,
  `VirtualMachineWinrm.certificateUrl`, `WindowsVirtualMachineCertificate.url`,
  `WindowsVirtualMachineScaleSetCertificate.url`,
  `WindowsVirtualMachineScaleSetWinrmListener.certificateUrl`,
  `WindowsVirtualMachineWinrmListener.certificateUrl`.
- `AzurermKeyVaultKey`, `id`: `ManagedDiskKeyEncryptionKey.keyUrl`,
  `SnapshotKeyEncryptionKey.keyUrl`.
- `AzurermKeyVaultSecret`, `id`: `ManagedDiskEncryptionKey.secretUrl`,
  `SnapshotDiskEncryptionKey.secretUrl`.
- `AzurermLbBackendAddressPool`, `id`:
  `LinuxVirtualMachineScaleSetIpConfiguration.loadBalancerBackendAddressPoolIds`,
  `OrchestratedVirtualMachineScaleSetIpConfiguration.loadBalancerBackendAddressPoolIds`,
  `VirtualMachineScaleSetIpConfiguration.loadBalancerBackendAddressPoolIds`,
  `WindowsVirtualMachineScaleSetIpConfiguration.loadBalancerBackendAddressPoolIds`.
- `AzurermLbNatPool`, `id`:
  `LinuxVirtualMachineScaleSetIpConfiguration.loadBalancerInboundNatRulesIds`,
  `VirtualMachineScaleSetIpConfiguration.loadBalancerInboundNatRulesIds`,
  `WindowsVirtualMachineScaleSetIpConfiguration.loadBalancerInboundNatRulesIds`.
- `AzurermLbProbe`, `id`: `AzurermLinuxVirtualMachineScaleSet.healthProbeId`,
  `AzurermVirtualMachineScaleSet.healthProbeId`,
  `AzurermWindowsVirtualMachineScaleSet.healthProbeId`.
- `AzurermManagedDisk`, `id`: `AzurermManagedDiskSasToken.managedDiskId`,
  `AzurermVirtualMachineDataDiskAttachment.managedDiskId`,
  `ImageOsDisk.managedDiskId`, `VirtualMachineStorageDataDisk.managedDiskId`.
- `AzurermNetworkInterface`, `id`:
  `AzurermLinuxVirtualMachine.networkInterfaceIds`,
  `AzurermVirtualMachine.networkInterfaceIds`,
  `AzurermVirtualMachine.primaryNetworkInterfaceId`,
  `AzurermWindowsVirtualMachine.networkInterfaceIds`.
- `AzurermNetworkWatcher`, `id`:
  `AzurermVirtualMachinePacketCapture.networkWatcherId`,
  `AzurermVirtualMachineScaleSetPacketCapture.networkWatcherId`.
- `AzurermOrchestratedVirtualMachineScaleSet`, `id`:
  `AzurermLinuxVirtualMachine.virtualMachineScaleSetId`,
  `AzurermWindowsVirtualMachine.virtualMachineScaleSetId`.
- `AzurermProximityPlacementGroup`, `id`:
  `AzurermAvailabilitySet.proximityPlacementGroupId`,
  `AzurermLinuxVirtualMachine.proximityPlacementGroupId`,
  `AzurermVirtualMachine.proximityPlacementGroupId`,
  `AzurermVirtualMachineScaleSet.proximityPlacementGroupId`,
  `AzurermWindowsVirtualMachine.proximityPlacementGroupId`,
  `LinuxVirtualMachineScaleSetProximityPlacementGroupId.proximityPlacementGroupId`,
  `OrchestratedVirtualMachineScaleSetProximityPlacementGroupId.proximityPlacementGroupId`,
  `WindowsVirtualMachineScaleSetProximityPlacementGroupId.proximityPlacementGroupId`.
- `AzurermPublicIpPrefix`, `id`:
  `LinuxVirtualMachineScaleSetPublicIpAddress.publicIpPrefixId`,
  `WindowsVirtualMachineScaleSetPublicIpAddress.publicIpPrefixId`.
- `AzurermSharedImage`, `name`: `AzurermSharedImageVersion.imageName`,
  `DataAzurermSharedImageVersion.imageName`,
  `DataAzurermSharedImageVersions.imageName`.
- `AzurermSharedImageGallery`, `id`: `AzurermGalleryApplication.galleryId`.
- `AzurermSharedImageGallery`, `name`: `AzurermSharedImage.galleryName`,
  `AzurermSharedImageVersion.galleryName`,
  `DataAzurermSharedImage.galleryName`,
  `DataAzurermSharedImageVersion.galleryName`,
  `DataAzurermSharedImageVersions.galleryName`.
- `AzurermSharedImageVersion`, `id`:
  `ManagedDiskImageGalleryImageReferenceId.galleryImageReferenceId`.
- `AzurermSnapshot`, `id`:
  `SharedImageVersionSourceOsDiskSnapshotId.osDiskSnapshotId`.
- `AzurermStorageAccount`, `primary_blob_endpoint`:
  `LinuxVirtualMachineBootDiagnostics.storageAccountUri`,
  `LinuxVirtualMachineScaleSetBootDiagnostics.storageAccountUri`,
  `OrchestratedVirtualMachineScaleSetBootDiagnostics.storageAccountUri`,
  `VirtualMachineBootDiagnostics.storageUri`,
  `VirtualMachineScaleSetBootDiagnostics.storageUri`,
  `WindowsVirtualMachineBootDiagnostics.storageAccountUri`,
  `WindowsVirtualMachineScaleSetBootDiagnostics.storageAccountUri`.
- `AzurermStorageBlob`, `id`:
  `AzurermVirtualMachineGalleryApplicationAssignment.configurationBlobUri`,
  `AzurermVirtualMachineRunCommand.errorBlobUri`,
  `AzurermVirtualMachineRunCommand.outputBlobUri`,
  `GalleryApplicationVersionSource.defaultConfigurationLink`,
  `GalleryApplicationVersionSource.mediaLink`,
  `LinuxVirtualMachineGalleryApplication.configurationBlobUri`,
  `LinuxVirtualMachineScaleSetGalleryApplication.configurationBlobUri`,
  `WindowsVirtualMachineScaleSetGalleryApplication.configurationBlobUri`.
- `AzurermUserAssignedIdentity`, `id`: `DiskEncryptionSetIdentity.identityIds`,
  `LinuxVirtualMachineIdentity.identityIds`,
  `LinuxVirtualMachineScaleSetIdentity.identityIds`,
  `OrchestratedVirtualMachineScaleSetIdentity.identityIds`,
  `VirtualMachineIdentity.identityIds`,
  `VirtualMachineScaleSetIdentity.identityIds`,
  `WindowsVirtualMachineIdentity.identityIds`,
  `WindowsVirtualMachineScaleSetIdentity.identityIds`.
- `AzurermVirtualMachineRestorePointCollection`, `id`:
  `AzurermVirtualMachineRestorePoint.virtualMachineRestorePointCollectionId`.

#### `terradart_azure/consumption.dart`

- `AzurermManagementGroup`, `id`:
  `AzurermConsumptionBudgetManagementGroup.managementGroupId`.
- `AzurermMonitorActionGroup`, `id`:
  `ConsumptionBudgetResourceGroupNotification.contactGroups`,
  `ConsumptionBudgetSubscriptionNotification.contactGroups`.
- `AzurermResourceGroup`, `id`:
  `AzurermConsumptionBudgetResourceGroup.resourceGroupId`,
  `DataAzurermConsumptionBudgetResourceGroup.resourceGroupId`.

#### `terradart_azure/container_app.dart`

- `AzurermContainerApp`, `id`:
  `AzurermContainerAppCustomDomain.containerAppId`.
- `AzurermContainerAppEnvironment`, `id`:
  `AzurermContainerApp.containerAppEnvironmentId`,
  `AzurermContainerAppEnvironmentCertificate.containerAppEnvironmentId`,
  `AzurermContainerAppEnvironmentCustomDomain.containerAppEnvironmentId`,
  `AzurermContainerAppEnvironmentDaprComponent.containerAppEnvironmentId`,
  `AzurermContainerAppEnvironmentManagedCertificate.containerAppEnvironmentId`,
  `AzurermContainerAppEnvironmentStorage.containerAppEnvironmentId`,
  `AzurermContainerAppJob.containerAppEnvironmentId`,
  `DataAzurermContainerAppEnvironmentCertificate.containerAppEnvironmentId`,
  `DataAzurermContainerAppEnvironmentStorage.containerAppEnvironmentId`.
- `AzurermContainerAppEnvironmentCertificate`, `id`:
  `AzurermContainerAppCustomDomain.containerAppEnvironmentCertificateId`.
- `AzurermContainerAppEnvironmentStorage`, `name`:
  `ContainerAppJobVolume.storageName`, `ContainerAppVolume.storageName`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermContainerAppEnvironment.logAnalyticsWorkspaceId`.
- `AzurermStorageAccount`, `name`:
  `ContainerAppEnvironmentStorageBackendAccountName.accountName`.
- `AzurermStorageShare`, `name`:
  `AzurermContainerAppEnvironmentStorage.shareName`.
- `AzurermUserAssignedIdentity`, `id`:
  `ContainerAppCustomScaleRule.identityId`,
  `ContainerAppEnvironmentCertificateKeyVault.identity`,
  `ContainerAppEnvironmentIdentity.identityIds`,
  `ContainerAppIdentity.identityIds`, `ContainerAppJobIdentity.identityIds`,
  `ContainerAppJobRules.identityId`, `ContainerAppJobSecret.identity`,
  `ContainerAppSecret.identity`.

#### `terradart_azure/container_group.dart`

- `AzurermKeyVaultKey`, `id`: `AzurermContainerGroup.keyVaultKeyId`.
- `AzurermLogAnalyticsWorkspace`, `workspace_id`:
  `ContainerGroupLogAnalytics.workspaceId`.
- `AzurermStorageShare`, `name`: `ContainerGroupVolume.shareName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermContainerGroup.keyVaultUserAssignedIdentityId`,
  `ContainerGroupIdentity.identityIds`.

#### `terradart_azure/container_registry.dart`

- `AzurermContainerConnectedRegistry`, `id`:
  `AzurermContainerConnectedRegistry.parentRegistryId`.
- `AzurermContainerRegistry`, `id`:
  `AzurermContainerConnectedRegistry.containerRegistryId`,
  `AzurermContainerRegistryCacheRule.containerRegistryId`,
  `AzurermContainerRegistryCredentialSet.containerRegistryId`,
  `AzurermContainerRegistryTask.containerRegistryId`,
  `DataAzurermContainerRegistryCacheRule.containerRegistryId`.
- `AzurermContainerRegistry`, `name`:
  `AzurermContainerRegistryAgentPool.containerRegistryName`,
  `AzurermContainerRegistryScopeMap.containerRegistryName`,
  `AzurermContainerRegistryToken.containerRegistryName`,
  `AzurermContainerRegistryWebhook.registryName`,
  `DataAzurermContainerRegistryScopeMap.containerRegistryName`,
  `DataAzurermContainerRegistryToken.containerRegistryName`.
- `AzurermContainerRegistryScopeMap`, `id`:
  `AzurermContainerRegistryToken.scopeMapId`.
- `AzurermContainerRegistryTask`, `id`:
  `AzurermContainerRegistryTaskScheduleRunNow.containerRegistryTaskId`.
- `AzurermContainerRegistryToken`, `id`:
  `AzurermContainerConnectedRegistry.clientTokenIds`,
  `AzurermContainerConnectedRegistry.syncTokenId`,
  `AzurermContainerRegistryTokenPassword.containerRegistryTokenId`.
- `AzurermKeyVaultSecret`, `versionless_id`:
  `ContainerRegistryCredentialSetAuthenticationCredentials.passwordSecretId`,
  `ContainerRegistryCredentialSetAuthenticationCredentials.usernameSecretId`.
- `AzurermUserAssignedIdentity`, `id`: `ContainerRegistryIdentity.identityIds`,
  `ContainerRegistryTaskIdentity.identityIds`.

#### `terradart_azure/cosmosdb.dart`

- `AzurermCosmosdbAccount`, `id`:
  `AzurermCosmosdbSqlDedicatedGateway.cosmosdbAccountId`.
- `AzurermCosmosdbAccount`, `name`:
  `AzurermCosmosdbCassandraKeyspace.accountName`,
  `AzurermCosmosdbGremlinDatabase.accountName`,
  `AzurermCosmosdbGremlinGraph.accountName`,
  `AzurermCosmosdbMongoCollection.accountName`,
  `AzurermCosmosdbMongoDatabase.accountName`,
  `AzurermCosmosdbSqlContainer.accountName`,
  `AzurermCosmosdbSqlDatabase.accountName`,
  `AzurermCosmosdbSqlRoleAssignment.accountName`,
  `AzurermCosmosdbSqlRoleDefinition.accountName`,
  `AzurermCosmosdbSqlStoredProcedure.accountName`,
  `AzurermCosmosdbTable.accountName`,
  `DataAzurermCosmosdbMongoDatabase.accountName`,
  `DataAzurermCosmosdbSqlDatabase.accountName`,
  `DataAzurermCosmosdbSqlRoleDefinition.accountName`.
- `AzurermCosmosdbCassandraCluster`, `id`:
  `AzurermCosmosdbCassandraDatacenter.cassandraClusterId`.
- `AzurermCosmosdbCassandraKeyspace`, `id`:
  `AzurermCosmosdbCassandraTable.cassandraKeyspaceId`.
- `AzurermCosmosdbGremlinDatabase`, `name`:
  `AzurermCosmosdbGremlinGraph.databaseName`,
  `CosmosdbAccountGremlinDatabase.name`.
- `AzurermCosmosdbGremlinGraph`, `name`:
  `CosmosdbAccountGremlinDatabase.graphNames`.
- `AzurermCosmosdbMongoCollection`, `name`:
  `CosmosdbAccountDatabase.collectionNames`,
  `CosmosdbMongoRoleDefinitionResource.collectionName`.
- `AzurermCosmosdbMongoDatabase`, `id`:
  `AzurermCosmosdbMongoRoleDefinition.cosmosMongoDatabaseId`,
  `AzurermCosmosdbMongoUserDefinition.cosmosMongoDatabaseId`.
- `AzurermCosmosdbMongoDatabase`, `name`:
  `AzurermCosmosdbMongoCollection.databaseName`.
- `AzurermCosmosdbMongoRoleDefinition`, `role_name`:
  `AzurermCosmosdbMongoUserDefinition.inheritedRoleNames`.
- `AzurermCosmosdbPostgresqlCluster`, `id`:
  `AzurermCosmosdbPostgresqlCoordinatorConfiguration.clusterId`,
  `AzurermCosmosdbPostgresqlFirewallRule.clusterId`,
  `AzurermCosmosdbPostgresqlNodeConfiguration.clusterId`,
  `AzurermCosmosdbPostgresqlRole.clusterId`.
- `AzurermCosmosdbSqlContainer`, `id`:
  `AzurermCosmosdbSqlFunction.containerId`,
  `AzurermCosmosdbSqlTrigger.containerId`.
- `AzurermCosmosdbSqlContainer`, `name`:
  `AzurermCosmosdbSqlStoredProcedure.containerName`.
- `AzurermCosmosdbSqlDatabase`, `name`:
  `AzurermCosmosdbSqlContainer.databaseName`,
  `AzurermCosmosdbSqlStoredProcedure.databaseName`.
- `AzurermCosmosdbSqlRoleDefinition`, `id`:
  `AzurermCosmosdbSqlRoleAssignment.roleDefinitionId`.
- `AzurermCosmosdbTable`, `name`: `CosmosdbAccountRestore.tablesToRestore`.
- `AzurermKeyVaultKey`, `id`:
  `AzurermCosmosdbCassandraDatacenter.backupStorageCustomerKeyUri`,
  `AzurermCosmosdbCassandraDatacenter.managedDiskCustomerKeyUri`.
- `AzurermSubnet`, `id`: `CosmosdbAccountVirtualNetworkRule.id`.
- `AzurermUserAssignedIdentity`, `id`: `CosmosdbAccountIdentity.identityIds`.

#### `terradart_azure/dashboard.dart`

- `AzurermDashboardGrafana`, `id`:
  `AzurermDashboardGrafanaManagedPrivateEndpoint.grafanaId`.
- `AzurermMonitorWorkspace`, `id`:
  `DashboardGrafanaAzureMonitorWorkspaceIntegrations.resourceId`.
- `AzurermUserAssignedIdentity`, `id`: `DashboardGrafanaIdentity.identityIds`,
  `DataDashboardGrafanaIdentity.identityIds`.

#### `terradart_azure/data_factory.dart`

- `AzurermCosmosdbAccount`, `endpoint`:
  `AzurermDataFactoryLinkedServiceCosmosdb.accountEndpoint`.
- `AzurermDataFactory`, `id`:
  `AzurermDataFactoryCredentialServicePrincipal.dataFactoryId`,
  `AzurermDataFactoryCredentialUserManagedIdentity.dataFactoryId`,
  `AzurermDataFactoryCustomDataset.dataFactoryId`,
  `AzurermDataFactoryCustomerManagedKey.dataFactoryId`,
  `AzurermDataFactoryDataFlow.dataFactoryId`,
  `AzurermDataFactoryDatasetAzureBlob.dataFactoryId`,
  `AzurermDataFactoryDatasetAzureSqlTable.dataFactoryId`,
  `AzurermDataFactoryDatasetBinary.dataFactoryId`,
  `AzurermDataFactoryDatasetCosmosdbSqlapi.dataFactoryId`,
  `AzurermDataFactoryDatasetDelimitedText.dataFactoryId`,
  `AzurermDataFactoryDatasetHttp.dataFactoryId`,
  `AzurermDataFactoryDatasetJson.dataFactoryId`,
  `AzurermDataFactoryDatasetMysql.dataFactoryId`,
  `AzurermDataFactoryDatasetParquet.dataFactoryId`,
  `AzurermDataFactoryDatasetPostgresql.dataFactoryId`,
  `AzurermDataFactoryDatasetSnowflake.dataFactoryId`,
  `AzurermDataFactoryDatasetSqlServerTable.dataFactoryId`,
  `AzurermDataFactoryFlowletDataFlow.dataFactoryId`,
  `AzurermDataFactoryIntegrationRuntimeAzure.dataFactoryId`,
  `AzurermDataFactoryIntegrationRuntimeAzureSsis.dataFactoryId`,
  `AzurermDataFactoryIntegrationRuntimeSelfHosted.dataFactoryId`,
  `AzurermDataFactoryLinkedCustomService.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureBlobStorage.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureDatabricks.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureFileStorage.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureFunction.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureSearch.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureSqlDatabase.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceAzureTableStorage.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceCosmosdb.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceCosmosdbMongoapi.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceDataLakeStorageGen2.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceKeyVault.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceKusto.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceMysql.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceOdata.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceOdbc.dataFactoryId`,
  `AzurermDataFactoryLinkedServicePostgresql.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceSftp.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceSnowflake.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceSqlManagedInstance.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceSqlServer.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceSynapse.dataFactoryId`,
  `AzurermDataFactoryLinkedServiceWeb.dataFactoryId`,
  `AzurermDataFactoryManagedPrivateEndpoint.dataFactoryId`,
  `AzurermDataFactoryPipeline.dataFactoryId`,
  `AzurermDataFactoryTriggerBlobEvent.dataFactoryId`,
  `AzurermDataFactoryTriggerCustomEvent.dataFactoryId`,
  `AzurermDataFactoryTriggerSchedule.dataFactoryId`,
  `AzurermDataFactoryTriggerTumblingWindow.dataFactoryId`,
  `DataAzurermDataFactoryTriggerSchedule.dataFactoryId`,
  `DataAzurermDataFactoryTriggerSchedules.dataFactoryId`.
- `AzurermDataFactoryFlowletDataFlow`, `name`:
  `DataFactoryDataFlowFlowlet.name`.
- `AzurermDataFactoryIntegrationRuntimeSelfHosted`, `name`:
  `DataFactoryIntegrationRuntimeAzureSsisProxy.selfHostedIntegrationRuntimeName`.
- `AzurermDataFactoryLinkedServiceAzureBlobStorage`, `name`:
  `AzurermDataFactoryDatasetAzureBlob.linkedServiceName`.
- `AzurermDataFactoryLinkedServiceAzureSqlDatabase`, `id`:
  `AzurermDataFactoryDatasetAzureSqlTable.linkedServiceId`.
- `AzurermDataFactoryLinkedServiceCosmosdb`, `name`:
  `AzurermDataFactoryDatasetCosmosdbSqlapi.linkedServiceName`.
- `AzurermDataFactoryLinkedServiceKeyVault`, `name`:
  `DataFactoryCredentialServicePrincipalKey.linkedServiceName`,
  `DataFactoryIntegrationRuntimeAzureSsisKeyVaultLicense.linkedServiceName`,
  `DataFactoryIntegrationRuntimeAzureSsisKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceAzureBlobStorageSasTokenLinkedKeyVaultKey.linkedServiceName`,
  `DataFactoryLinkedServiceAzureBlobStorageServicePrincipalLinkedKeyVaultKey.linkedServiceName`,
  `DataFactoryLinkedServiceAzureDatabricksKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceAzureFileStorageKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceAzureFunctionKeyVaultKey.linkedServiceName`,
  `DataFactoryLinkedServiceAzureSqlDatabaseKeyVaultConnectionString.linkedServiceName`,
  `DataFactoryLinkedServiceAzureSqlDatabaseKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceSftpKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceSftpKeyVaultPrivateKeyContentBase64.linkedServiceName`,
  `DataFactoryLinkedServiceSftpKeyVaultPrivateKeyPassphrase.linkedServiceName`,
  `DataFactoryLinkedServiceSnowflakeKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceSqlManagedInstanceKeyVaultConnectionString.linkedServiceName`,
  `DataFactoryLinkedServiceSqlManagedInstanceKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceSqlServerKeyVaultConnectionString.linkedServiceName`,
  `DataFactoryLinkedServiceSqlServerKeyVaultPassword.linkedServiceName`,
  `DataFactoryLinkedServiceSynapseKeyVaultPassword.linkedServiceName`.
- `AzurermDataFactoryLinkedServiceMysql`, `name`:
  `AzurermDataFactoryDatasetMysql.linkedServiceName`.
- `AzurermDataFactoryLinkedServicePostgresql`, `name`:
  `AzurermDataFactoryDatasetPostgresql.linkedServiceName`.
- `AzurermDataFactoryLinkedServiceSnowflake`, `name`:
  `AzurermDataFactoryDatasetSnowflake.linkedServiceName`.
- `AzurermDataFactoryLinkedServiceSqlServer`, `name`:
  `AzurermDataFactoryDatasetSqlServerTable.linkedServiceName`.
- `AzurermDataFactoryLinkedServiceWeb`, `name`:
  `AzurermDataFactoryDatasetHttp.linkedServiceName`.
- `AzurermDataFactoryPipeline`, `name`:
  `DataFactoryTriggerBlobEventPipeline.name`,
  `DataFactoryTriggerCustomEventPipeline.name`,
  `DataFactoryTriggerSchedulePipeline.name`,
  `DataFactoryTriggerSchedulePipelineTargetPipelineName.pipelineName`,
  `DataFactoryTriggerTumblingWindowPipeline.name`.
- `AzurermDataFactoryTriggerTumblingWindow`, `name`:
  `DataFactoryTriggerTumblingWindowTriggerDependency.triggerName`.
- `AzurermDatabricksWorkspace`, `id`:
  `DataFactoryLinkedServiceAzureDatabricksCredentialMsiWorkspaceId.msiWorkspaceId`.
- `AzurermEventgridTopic`, `id`:
  `AzurermDataFactoryTriggerCustomEvent.eventgridTopicId`.
- `AzurermKeyVaultKey`, `id`:
  `AzurermDataFactoryCustomerManagedKey.customerManagedKeyId`.
- `AzurermKeyVaultSecret`, `name`:
  `DataFactoryCredentialServicePrincipalKey.secretName`,
  `DataFactoryIntegrationRuntimeAzureSsisKeyVaultLicense.secretName`,
  `DataFactoryIntegrationRuntimeAzureSsisKeyVaultPassword.secretName`.
- `AzurermKustoCluster`, `uri`:
  `AzurermDataFactoryLinkedServiceKusto.kustoEndpoint`.
- `AzurermKustoDatabase`, `name`:
  `AzurermDataFactoryLinkedServiceKusto.kustoDatabaseName`.
- `AzurermPublicIp`, `id`:
  `DataFactoryIntegrationRuntimeAzureSsisVnetIntegration.publicIps`.
- `AzurermPurviewAccount`, `id`: `AzurermDataFactory.purviewId`.
- `AzurermStorageAccount`, `primary_dfs_endpoint`:
  `AzurermDataFactoryLinkedServiceDataLakeStorageGen2.url`.
- `AzurermStorageContainer`, `name`:
  `DataFactoryDatasetBinaryAzureBlobStorageLocation.container`,
  `DataFactoryDatasetDelimitedTextAzureBlobStorageLocation.container`,
  `DataFactoryDatasetJsonAzureBlobStorageLocation.container`,
  `DataFactoryDatasetParquetAzureBlobStorageLocation.container`.
- `AzurermSubnet`, `name`:
  `DataFactoryIntegrationRuntimeAzureSsisVnetIntegration.subnetName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermDataFactory.customerManagedKeyIdentityId`,
  `AzurermDataFactoryCredentialUserManagedIdentity.identityId`,
  `AzurermDataFactoryCustomerManagedKey.userAssignedIdentityId`,
  `DataFactoryIdentity.identityIds`.
- `AzurermVirtualNetwork`, `id`:
  `DataFactoryIntegrationRuntimeAzureSsisNetworkVnetId.vnetId`.

#### `terradart_azure/data_protection.dart`

- `AzurermCosmosdbAccount`, `id`:
  `AzurermDataProtectionBackupInstanceCosmosdbAccount.cosmosdbAccountId`.
- `AzurermDataProtectionBackupPolicyBlobStorage`, `id`:
  `AzurermDataProtectionBackupInstanceBlobStorage.backupPolicyId`.
- `AzurermDataProtectionBackupPolicyCosmosdbAccount`, `id`:
  `AzurermDataProtectionBackupInstanceCosmosdbAccount.dataProtectionBackupPolicyCosmosdbAccountId`.
- `AzurermDataProtectionBackupPolicyDataLakeStorage`, `id`:
  `AzurermDataProtectionBackupInstanceDataLakeStorage.backupPolicyDataLakeStorageId`.
- `AzurermDataProtectionBackupPolicyDisk`, `id`:
  `AzurermDataProtectionBackupInstanceDisk.backupPolicyId`.
- `AzurermDataProtectionBackupPolicyKubernetesCluster`, `id`:
  `AzurermDataProtectionBackupInstanceKubernetesCluster.backupPolicyId`.
- `AzurermDataProtectionBackupPolicyMysqlFlexibleServer`, `id`:
  `AzurermDataProtectionBackupInstanceMysqlFlexibleServer.backupPolicyId`.
- `AzurermDataProtectionBackupPolicyPostgresqlFlexibleServer`, `id`:
  `AzurermDataProtectionBackupInstancePostgresqlFlexibleServer.backupPolicyId`.
- `AzurermDataProtectionBackupVault`, `id`:
  `AzurermDataProtectionBackupInstanceBlobStorage.vaultId`,
  `AzurermDataProtectionBackupInstanceCosmosdbAccount.dataProtectionBackupVaultId`,
  `AzurermDataProtectionBackupInstanceDataLakeStorage.dataProtectionBackupVaultId`,
  `AzurermDataProtectionBackupInstanceDisk.vaultId`,
  `AzurermDataProtectionBackupInstanceKubernetesCluster.vaultId`,
  `AzurermDataProtectionBackupInstanceMysqlFlexibleServer.vaultId`,
  `AzurermDataProtectionBackupInstancePostgresqlFlexibleServer.vaultId`,
  `AzurermDataProtectionBackupPolicyBlobStorage.vaultId`,
  `AzurermDataProtectionBackupPolicyCosmosdbAccount.dataProtectionBackupVaultId`,
  `AzurermDataProtectionBackupPolicyDataLakeStorage.dataProtectionBackupVaultId`,
  `AzurermDataProtectionBackupPolicyDisk.vaultId`,
  `AzurermDataProtectionBackupPolicyMysqlFlexibleServer.vaultId`,
  `AzurermDataProtectionBackupPolicyPostgresqlFlexibleServer.vaultId`,
  `AzurermDataProtectionBackupVaultCustomerManagedKey.dataProtectionBackupVaultId`,
  `AzurermDataProtectionBackupVaultResourceGuardAssociation.dataProtectionBackupVaultId`.
- `AzurermDataProtectionBackupVault`, `name`:
  `AzurermDataProtectionBackupPolicyKubernetesCluster.vaultName`.
- `AzurermDataProtectionResourceGuard`, `id`:
  `AzurermDataProtectionBackupVaultResourceGuardAssociation.dataProtectionResourceGuardId`.
- `AzurermKubernetesCluster`, `id`:
  `AzurermDataProtectionBackupInstanceKubernetesCluster.kubernetesClusterId`.
- `AzurermManagedDisk`, `id`: `AzurermDataProtectionBackupInstanceDisk.diskId`.
- `AzurermMysqlFlexibleServer`, `id`:
  `AzurermDataProtectionBackupInstanceMysqlFlexibleServer.serverId`.
- `AzurermPostgresqlFlexibleServer`, `id`:
  `AzurermDataProtectionBackupInstancePostgresqlFlexibleServer.serverId`.
- `AzurermResourceGroup`, `name`:
  `AzurermDataProtectionBackupInstanceDisk.snapshotResourceGroupName`,
  `AzurermDataProtectionBackupInstanceKubernetesCluster.snapshotResourceGroupName`.
- `AzurermStorageContainer`, `name`:
  `AzurermDataProtectionBackupInstanceBlobStorage.storageAccountContainerNames`,
  `AzurermDataProtectionBackupInstanceDataLakeStorage.storageContainerNames`.
- `AzurermUserAssignedIdentity`, `id`:
  `DataProtectionBackupVaultIdentity.identityIds`.

#### `terradart_azure/data_share.dart`

- `AzurermDataShare`, `id`: `AzurermDataShareDatasetBlobStorage.dataShareId`,
  `AzurermDataShareDatasetDataLakeGen2.shareId`,
  `AzurermDataShareDatasetKustoCluster.shareId`,
  `AzurermDataShareDatasetKustoDatabase.shareId`,
  `DataAzurermDataShareDatasetBlobStorage.dataShareId`,
  `DataAzurermDataShareDatasetDataLakeGen2.shareId`,
  `DataAzurermDataShareDatasetKustoCluster.shareId`,
  `DataAzurermDataShareDatasetKustoDatabase.shareId`.
- `AzurermDataShareAccount`, `id`: `AzurermDataShare.accountId`,
  `DataAzurermDataShare.accountId`.
- `AzurermKustoCluster`, `id`:
  `AzurermDataShareDatasetKustoCluster.kustoClusterId`.
- `AzurermKustoDatabase`, `id`:
  `AzurermDataShareDatasetKustoDatabase.kustoDatabaseId`.
- `AzurermStorageAccount`, `name`: `DataShareDatasetBlobStorageAccount.name`.
- `AzurermStorageContainer`, `name`:
  `AzurermDataShareDatasetBlobStorage.containerName`.

#### `terradart_azure/database.dart`

- `AzurermDatabaseMigrationService`, `name`:
  `AzurermDatabaseMigrationProject.serviceName`,
  `DataAzurermDatabaseMigrationProject.serviceName`.

#### `terradart_azure/databricks.dart`

- `AzurermDatabricksAccessConnector`, `id`:
  `AzurermDatabricksWorkspace.accessConnectorId`.
- `AzurermDatabricksWorkspace`, `id`:
  `AzurermDatabricksVirtualNetworkPeering.workspaceId`,
  `AzurermDatabricksWorkspaceRootDbfsCustomerManagedKey.workspaceId`,
  `DataAzurermDatabricksWorkspacePrivateEndpointConnection.workspaceId`.
- `AzurermKeyVault`, `id`:
  `AzurermDatabricksWorkspace.managedDiskCmkKeyVaultId`,
  `AzurermDatabricksWorkspace.managedServicesCmkKeyVaultId`.
- `AzurermLbBackendAddressPool`, `id`:
  `AzurermDatabricksWorkspace.loadBalancerBackendAddressPoolId`.
- `AzurermMachineLearningWorkspace`, `id`:
  `DatabricksWorkspaceCustomParameters.machineLearningWorkspaceId`.
- `AzurermPrivateEndpoint`, `id`:
  `DataAzurermDatabricksWorkspacePrivateEndpointConnection.privateEndpointId`.
- `AzurermSubnet`, `name`:
  `DatabricksWorkspaceCustomParameters.privateSubnetName`,
  `DatabricksWorkspaceCustomParameters.publicSubnetName`.
- `AzurermSubnetNetworkSecurityGroupAssociation`, `id`:
  `DatabricksWorkspaceCustomParameters.privateSubnetNetworkSecurityGroupAssociationId`,
  `DatabricksWorkspaceCustomParameters.publicSubnetNetworkSecurityGroupAssociationId`.
- `AzurermUserAssignedIdentity`, `id`:
  `DatabricksAccessConnectorIdentity.identityIds`.
- `AzurermVirtualNetwork`, `id`:
  `AzurermDatabricksVirtualNetworkPeering.remoteVirtualNetworkId`.

#### `terradart_azure/datadog.dart`

- `AzurermDatadogMonitor`, `id`:
  `AzurermDatadogMonitorSsoConfiguration.datadogMonitorId`,
  `AzurermDatadogMonitorTagRule.datadogMonitorId`.

#### `terradart_azure/dev_center.dart`

- `AzurermDevCenter`, `id`: `AzurermDevCenterAttachedNetwork.devCenterId`,
  `AzurermDevCenterCatalog.devCenterId`,
  `AzurermDevCenterDevBoxDefinition.devCenterId`,
  `AzurermDevCenterEnvironmentType.devCenterId`,
  `AzurermDevCenterGallery.devCenterId`, `AzurermDevCenterProject.devCenterId`,
  `DataAzurermDevCenterAttachedNetwork.devCenterId`,
  `DataAzurermDevCenterCatalog.devCenterId`,
  `DataAzurermDevCenterDevBoxDefinition.devCenterId`,
  `DataAzurermDevCenterEnvironmentType.devCenterId`,
  `DataAzurermDevCenterGallery.devCenterId`.
- `AzurermDevCenterAttachedNetwork`, `name`:
  `AzurermDevCenterProjectPool.devCenterAttachedNetworkName`.
- `AzurermDevCenterDevBoxDefinition`, `name`:
  `AzurermDevCenterProjectPool.devBoxDefinitionName`.
- `AzurermDevCenterNetworkConnection`, `id`:
  `AzurermDevCenterAttachedNetwork.networkConnectionId`.
- `AzurermDevCenterProject`, `id`:
  `AzurermDevCenterProjectEnvironmentType.devCenterProjectId`,
  `AzurermDevCenterProjectPool.devCenterProjectId`,
  `DataAzurermDevCenterProjectEnvironmentType.devCenterProjectId`,
  `DataAzurermDevCenterProjectPool.devCenterProjectId`.
- `AzurermSharedImageGallery`, `id`: `AzurermDevCenterGallery.sharedGalleryId`.
- `AzurermUserAssignedIdentity`, `id`: `DevCenterIdentity.identityIds`,
  `DevCenterProjectEnvironmentTypeIdentity.identityIds`.

#### `terradart_azure/dev_test.dart`

- `AzurermDevTestLab`, `name`: `AzurermDevTestLinuxVirtualMachine.labName`,
  `AzurermDevTestPolicy.labName`, `AzurermDevTestSchedule.labName`,
  `AzurermDevTestVirtualNetwork.labName`,
  `AzurermDevTestWindowsVirtualMachine.labName`,
  `DataAzurermDevTestVirtualNetwork.labName`.
- `AzurermDevTestVirtualNetwork`, `id`:
  `AzurermDevTestLinuxVirtualMachine.labVirtualNetworkId`,
  `AzurermDevTestWindowsVirtualMachine.labVirtualNetworkId`.

#### `terradart_azure/digital.dart`

- `AzurermDigitalTwinsInstance`, `id`:
  `AzurermDigitalTwinsEndpointEventgrid.digitalTwinsId`,
  `AzurermDigitalTwinsEndpointEventhub.digitalTwinsId`,
  `AzurermDigitalTwinsEndpointServicebus.digitalTwinsId`,
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.digitalTwinsId`.
- `AzurermEventgridTopic`, `endpoint`:
  `AzurermDigitalTwinsEndpointEventgrid.eventgridTopicEndpoint`.
- `AzurermEventhub`, `name`:
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.eventhubName`.
- `AzurermEventhubConsumerGroup`, `name`:
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.eventhubConsumerGroupName`.
- `AzurermEventhubNamespace`, `id`:
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.eventhubNamespaceId`.
- `AzurermKustoCluster`, `id`:
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.kustoClusterId`.
- `AzurermKustoCluster`, `uri`:
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.kustoClusterUri`.
- `AzurermKustoDatabase`, `name`:
  `AzurermDigitalTwinsTimeSeriesDatabaseConnection.kustoDatabaseName`.
- `AzurermUserAssignedIdentity`, `id`:
  `DigitalTwinsInstanceIdentity.identityIds`.

#### `terradart_azure/dns.dart`

- `AzurermDnsZone`, `name`: `AzurermDnsARecord.zoneName`,
  `AzurermDnsAaaaRecord.zoneName`, `AzurermDnsCaaRecord.zoneName`,
  `AzurermDnsCnameRecord.zoneName`, `AzurermDnsMxRecord.zoneName`,
  `AzurermDnsNsRecord.zoneName`, `AzurermDnsPtrRecord.zoneName`,
  `AzurermDnsSrvRecord.zoneName`, `AzurermDnsTxtRecord.zoneName`,
  `DataAzurermDnsARecord.zoneName`, `DataAzurermDnsAaaaRecord.zoneName`,
  `DataAzurermDnsCaaRecord.zoneName`, `DataAzurermDnsCnameRecord.zoneName`,
  `DataAzurermDnsMxRecord.zoneName`, `DataAzurermDnsNsRecord.zoneName`,
  `DataAzurermDnsPtrRecord.zoneName`, `DataAzurermDnsSoaRecord.zoneName`,
  `DataAzurermDnsSrvRecord.zoneName`, `DataAzurermDnsTxtRecord.zoneName`.

#### `terradart_azure/dynatrace.dart`

- `AzurermDynatraceMonitor`, `id`: `AzurermDynatraceTagRules.monitorId`.

#### `terradart_azure/elastic.dart`

- `AzurermElasticSan`, `id`: `AzurermElasticSanVolumeGroup.elasticSanId`,
  `DataAzurermElasticSanVolumeGroup.elasticSanId`.
- `AzurermElasticSanVolumeGroup`, `id`:
  `AzurermElasticSanVolume.volumeGroupId`,
  `DataAzurermElasticSanVolumeSnapshot.volumeGroupId`.
- `AzurermUserAssignedIdentity`, `id`:
  `ElasticSanVolumeGroupEncryption.userAssignedIdentityId`,
  `ElasticSanVolumeGroupIdentity.identityIds`.

#### `terradart_azure/email.dart`

- `AzurermEmailCommunicationService`, `id`:
  `AzurermEmailCommunicationServiceDomain.emailServiceId`.
- `AzurermEmailCommunicationServiceDomain`, `id`:
  `AzurermEmailCommunicationServiceDomainSenderUsername.emailServiceDomainId`.

#### `terradart_azure/eventgrid.dart`

- `AzurermEventgridDomain`, `name`: `AzurermEventgridDomainTopic.domainName`,
  `DataAzurermEventgridDomainTopic.domainName`.
- `AzurermEventgridNamespace`, `id`:
  `AzurermEventgridNamespaceTopic.eventgridNamespaceId`.
- `AzurermEventgridPartnerRegistration`, `id`:
  `AzurermEventgridPartnerNamespace.partnerRegistrationId`.
- `AzurermEventgridPartnerRegistration`, `partner_registration_id`:
  `EventgridPartnerConfigurationPartnerAuthorization.partnerRegistrationId`.
- `AzurermEventgridSystemTopic`, `name`:
  `AzurermEventgridSystemTopicEventSubscription.systemTopic`.
- `AzurermEventgridTopic`, `id`:
  `EventgridNamespaceTopicSpacesConfiguration.routeTopicId`.
- `AzurermEventhub`, `id`: `AzurermEventgridEventSubscription.eventhubId`,
  `AzurermEventgridSystemTopicEventSubscription.eventhubId`.
- `AzurermFunctionAppFunction`, `id`:
  `EventgridEventSubscriptionAzureFunctionEndpoint.functionId`,
  `EventgridSystemTopicEventSubscriptionAzureFunctionEndpoint.functionId`.
- `AzurermRelayHybridConnection`, `id`:
  `AzurermEventgridEventSubscription.hybridConnectionId`,
  `AzurermEventgridSystemTopicEventSubscription.hybridConnectionId`.
- `AzurermServicebusQueue`, `id`:
  `AzurermEventgridEventSubscription.serviceBusQueueId`,
  `AzurermEventgridSystemTopicEventSubscription.serviceBusQueueId`.
- `AzurermServicebusTopic`, `id`:
  `AzurermEventgridEventSubscription.serviceBusTopicId`,
  `AzurermEventgridSystemTopicEventSubscription.serviceBusTopicId`.
- `AzurermStorageContainer`, `name`:
  `EventgridEventSubscriptionStorageBlobDeadLetterDestination.storageBlobContainerName`,
  `EventgridSystemTopicEventSubscriptionStorageBlobDeadLetterDestination.storageBlobContainerName`.
- `AzurermStorageQueue`, `name`:
  `EventgridEventSubscriptionStorageQueueEndpoint.queueName`,
  `EventgridSystemTopicEventSubscriptionStorageQueueEndpoint.queueName`.
- `AzurermUserAssignedIdentity`, `id`: `EventgridDomainIdentity.identityIds`,
  `EventgridEventSubscriptionDeadLetterIdentity.userAssignedIdentity`,
  `EventgridEventSubscriptionDeliveryIdentity.userAssignedIdentity`,
  `EventgridNamespaceIdentity.identityIds`,
  `EventgridSystemTopicEventSubscriptionDeadLetterIdentity.userAssignedIdentity`,
  `EventgridSystemTopicEventSubscriptionDeliveryIdentity.userAssignedIdentity`,
  `EventgridSystemTopicIdentity.identityIds`,
  `EventgridTopicIdentity.identityIds`.

#### `terradart_azure/eventhub.dart`

- `AzurermEventhub`, `name`: `AzurermEventhubAuthorizationRule.eventhubName`,
  `AzurermEventhubConsumerGroup.eventhubName`,
  `DataAzurermEventhubAuthorizationRule.eventhubName`,
  `DataAzurermEventhubConsumerGroup.eventhubName`.
- `AzurermEventhubCluster`, `id`:
  `AzurermEventhubNamespace.dedicatedClusterId`.
- `AzurermEventhubNamespace`, `id`: `AzurermEventhub.namespaceId`,
  `AzurermEventhubNamespaceCustomerManagedKey.eventhubNamespaceId`,
  `AzurermEventhubNamespaceDisasterRecoveryConfig.partnerNamespaceId`,
  `AzurermEventhubNamespaceSchemaGroup.namespaceId`.
- `AzurermEventhubNamespace`, `name`:
  `AzurermEventhubAuthorizationRule.namespaceName`,
  `AzurermEventhubConsumerGroup.namespaceName`,
  `AzurermEventhubNamespaceAuthorizationRule.namespaceName`,
  `AzurermEventhubNamespaceDisasterRecoveryConfig.namespaceName`,
  `DataAzurermEventhub.namespaceName`,
  `DataAzurermEventhubAuthorizationRule.namespaceName`,
  `DataAzurermEventhubConsumerGroup.namespaceName`,
  `DataAzurermEventhubNamespaceAuthorizationRule.namespaceName`.
- `AzurermKeyVaultKey`, `id`:
  `AzurermEventhubNamespaceCustomerManagedKey.keyVaultKeyIds`.
- `AzurermStorageContainer`, `name`: `EventhubDestination.blobContainerName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermEventhubNamespaceCustomerManagedKey.userAssignedIdentityId`,
  `EventhubDestination.storageAuthenticationId`,
  `EventhubNamespaceIdentity.identityIds`.

#### `terradart_azure/express.dart`

- `AzurermExpressRouteCircuit`, `name`:
  `AzurermExpressRouteCircuitAuthorization.expressRouteCircuitName`,
  `AzurermExpressRouteCircuitPeering.expressRouteCircuitName`,
  `DataAzurermExpressRouteCircuitPeering.expressRouteCircuitName`.
- `AzurermExpressRouteCircuitPeering`, `id`:
  `AzurermExpressRouteCircuitConnection.peerPeeringId`,
  `AzurermExpressRouteCircuitConnection.peeringId`,
  `AzurermExpressRouteConnection.expressRouteCircuitPeeringId`.
- `AzurermExpressRouteGateway`, `id`:
  `AzurermExpressRouteConnection.expressRouteGatewayId`.
- `AzurermExpressRoutePort`, `id`:
  `AzurermExpressRouteCircuit.expressRoutePortId`.
- `AzurermExpressRoutePort`, `name`:
  `AzurermExpressRoutePortAuthorization.expressRoutePortName`.
- `AzurermKeyVaultSecret`, `id`:
  `ExpressRoutePortLink1.macsecCakKeyvaultSecretId`,
  `ExpressRoutePortLink1.macsecCknKeyvaultSecretId`,
  `ExpressRoutePortLink2.macsecCakKeyvaultSecretId`,
  `ExpressRoutePortLink2.macsecCknKeyvaultSecretId`.
- `AzurermRouteFilter`, `id`:
  `AzurermExpressRouteCircuitPeering.routeFilterId`,
  `ExpressRouteCircuitPeeringIpv6.routeFilterId`.
- `AzurermRouteMap`, `id`: `ExpressRouteConnectionRouting.inboundRouteMapId`,
  `ExpressRouteConnectionRouting.outboundRouteMapId`.
- `AzurermUserAssignedIdentity`, `id`: `ExpressRoutePortIdentity.identityIds`.
- `AzurermVirtualHub`, `id`: `AzurermExpressRouteGateway.virtualHubId`.

#### `terradart_azure/extended.dart`

- `AzurermArcKubernetesClusterExtension`, `id`:
  `AzurermExtendedLocationCustomLocation.clusterExtensionIds`.

#### `terradart_azure/federated.dart`

- `AzurermUserAssignedIdentity`, `id`:
  `AzurermFederatedIdentityCredential.userAssignedIdentityId`.

#### `terradart_azure/firewall.dart`

- `AzurermFirewall`, `name`:
  `AzurermFirewallApplicationRuleCollection.azureFirewallName`,
  `AzurermFirewallNatRuleCollection.azureFirewallName`,
  `AzurermFirewallNetworkRuleCollection.azureFirewallName`.
- `AzurermFirewallPolicy`, `id`: `AzurermFirewall.firewallPolicyId`,
  `AzurermFirewallPolicyRuleCollectionGroup.firewallPolicyId`.
- `AzurermIpGroup`, `id`:
  `FirewallApplicationRuleCollectionRule.sourceIpGroups`,
  `FirewallNatRuleCollectionRule.sourceIpGroups`,
  `FirewallNetworkRuleCollectionRule.destinationIpGroups`,
  `FirewallNetworkRuleCollectionRule.sourceIpGroups`,
  `FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule.sourceIpGroups`,
  `FirewallPolicyRuleCollectionGroupNatRuleCollectionRule.sourceIpGroups`,
  `FirewallPolicyRuleCollectionGroupNetworkRuleCollectionRule.destinationIpGroups`,
  `FirewallPolicyRuleCollectionGroupNetworkRuleCollectionRule.sourceIpGroups`,
  `FirewallPolicyTrafficBypass.destinationIpGroups`,
  `FirewallPolicyTrafficBypass.sourceIpGroups`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `FirewallPolicyInsights.defaultLogAnalyticsWorkspaceId`,
  `FirewallPolicyLogAnalyticsWorkspace.id`.
- `AzurermPublicIp`, `id`: `FirewallIpConfiguration.publicIpAddressId`,
  `FirewallManagementIpConfiguration.publicIpAddressId`.
- `AzurermUserAssignedIdentity`, `id`: `FirewallPolicyIdentity.identityIds`.
- `AzurermVirtualHub`, `id`: `FirewallVirtualHub.virtualHubId`.

#### `terradart_azure/fluid.dart`

- `AzurermUserAssignedIdentity`, `id`:
  `FluidRelayServerCustomerManagedKey.userAssignedIdentityId`,
  `FluidRelayServerIdentity.identityIds`.

#### `terradart_azure/frontdoor.dart`

- `AzurermFrontdoor`, `name`: `AzurermFrontdoorRulesEngine.frontdoorName`.
- `AzurermKeyVault`, `id`:
  `FrontdoorCustomHttpsConfiguration.azureKeyVaultCertificateVaultId`.

#### `terradart_azure/hdinsight.dart`

- `AzurermActiveDirectoryDomainService`, `domain_name`:
  `HdinsightHadoopClusterSecurityProfile.domainName`,
  `HdinsightHbaseClusterSecurityProfile.domainName`,
  `HdinsightInteractiveQueryClusterSecurityProfile.domainName`,
  `HdinsightKafkaClusterSecurityProfile.domainName`,
  `HdinsightSparkClusterSecurityProfile.domainName`.
- `AzurermActiveDirectoryDomainService`, `resource_id`:
  `HdinsightHadoopClusterSecurityProfile.aaddsResourceId`,
  `HdinsightHbaseClusterSecurityProfile.aaddsResourceId`,
  `HdinsightInteractiveQueryClusterSecurityProfile.aaddsResourceId`,
  `HdinsightKafkaClusterSecurityProfile.aaddsResourceId`,
  `HdinsightSparkClusterSecurityProfile.aaddsResourceId`.
- `AzurermLogAnalyticsWorkspace`, `workspace_id`:
  `HdinsightHadoopClusterExtension.logAnalyticsWorkspaceId`,
  `HdinsightHadoopClusterMonitor.logAnalyticsWorkspaceId`,
  `HdinsightHbaseClusterExtension.logAnalyticsWorkspaceId`,
  `HdinsightHbaseClusterMonitor.logAnalyticsWorkspaceId`,
  `HdinsightInteractiveQueryClusterExtension.logAnalyticsWorkspaceId`,
  `HdinsightInteractiveQueryClusterMonitor.logAnalyticsWorkspaceId`,
  `HdinsightKafkaClusterExtension.logAnalyticsWorkspaceId`,
  `HdinsightKafkaClusterMonitor.logAnalyticsWorkspaceId`,
  `HdinsightSparkClusterExtension.logAnalyticsWorkspaceId`,
  `HdinsightSparkClusterMonitor.logAnalyticsWorkspaceId`.
- `AzurermMssqlDatabase`, `name`: `HdinsightHadoopClusterAmbari.databaseName`,
  `HdinsightHadoopClusterHive.databaseName`,
  `HdinsightHadoopClusterOozie.databaseName`,
  `HdinsightHbaseClusterAmbari.databaseName`,
  `HdinsightHbaseClusterHive.databaseName`,
  `HdinsightHbaseClusterOozie.databaseName`,
  `HdinsightInteractiveQueryClusterAmbari.databaseName`,
  `HdinsightInteractiveQueryClusterHive.databaseName`,
  `HdinsightInteractiveQueryClusterOozie.databaseName`,
  `HdinsightKafkaClusterAmbari.databaseName`,
  `HdinsightKafkaClusterHive.databaseName`,
  `HdinsightKafkaClusterOozie.databaseName`,
  `HdinsightSparkClusterAmbari.databaseName`,
  `HdinsightSparkClusterHive.databaseName`,
  `HdinsightSparkClusterOozie.databaseName`.
- `AzurermStorageContainer`, `url`:
  `HdinsightHadoopClusterStorageAccount.storageContainerUrl`,
  `HdinsightHbaseClusterStorageAccount.storageContainerUrl`,
  `HdinsightInteractiveQueryClusterStorageAccount.storageContainerUrl`,
  `HdinsightKafkaClusterStorageAccount.storageContainerUrl`,
  `HdinsightSparkClusterStorageAccount.storageContainerUrl`.
- `AzurermStorageDataLakeGen2Filesystem`, `id`:
  `HdinsightHadoopClusterStorageAccountGen2.filesystemId`,
  `HdinsightHbaseClusterStorageAccountGen2.filesystemId`,
  `HdinsightInteractiveQueryClusterStorageAccountGen2.filesystemId`,
  `HdinsightKafkaClusterStorageAccountGen2.filesystemId`,
  `HdinsightSparkClusterStorageAccountGen2.filesystemId`.
- `AzurermUserAssignedIdentity`, `id`:
  `HdinsightHadoopClusterSecurityProfile.msiResourceId`,
  `HdinsightHadoopClusterStorageAccountGen2.userAssignedIdentityId`,
  `HdinsightHbaseClusterSecurityProfile.msiResourceId`,
  `HdinsightHbaseClusterStorageAccountGen2.userAssignedIdentityId`,
  `HdinsightInteractiveQueryClusterSecurityProfile.msiResourceId`,
  `HdinsightInteractiveQueryClusterStorageAccountGen2.userAssignedIdentityId`,
  `HdinsightKafkaClusterSecurityProfile.msiResourceId`,
  `HdinsightKafkaClusterStorageAccountGen2.userAssignedIdentityId`,
  `HdinsightSparkClusterSecurityProfile.msiResourceId`,
  `HdinsightSparkClusterStorageAccountGen2.userAssignedIdentityId`.

#### `terradart_azure/healthcare.dart`

- `AzurermEventhub`, `name`: `AzurermHealthcareMedtechService.eventhubName`.
- `AzurermEventhubConsumerGroup`, `name`:
  `AzurermHealthcareMedtechService.eventhubConsumerGroupName`.
- `AzurermEventhubNamespace`, `name`:
  `AzurermHealthcareMedtechService.eventhubNamespaceName`.
- `AzurermHealthcareFhirService`, `id`:
  `AzurermHealthcareMedtechServiceFhirDestination.destinationFhirServiceId`.
- `AzurermHealthcareMedtechService`, `id`:
  `AzurermHealthcareMedtechServiceFhirDestination.medtechServiceId`.
- `AzurermHealthcareWorkspace`, `id`:
  `AzurermHealthcareDicomService.workspaceId`,
  `AzurermHealthcareFhirService.workspaceId`,
  `AzurermHealthcareMedtechService.workspaceId`,
  `DataAzurermHealthcareDicomService.workspaceId`,
  `DataAzurermHealthcareFhirService.workspaceId`,
  `DataAzurermHealthcareMedtechService.workspaceId`.
- `AzurermKeyVaultKey`, `id`: `AzurermHealthcareDicomService.encryptionKeyUrl`.
- `AzurermKeyVaultKey`, `versionless_id`:
  `AzurermHealthcareService.cosmosdbKeyVaultKeyVersionlessId`.
- `AzurermStorageAccount`, `name`:
  `AzurermHealthcareFhirService.configurationExportStorageAccountName`,
  `AzurermHealthcareService.configurationExportStorageAccountName`.
- `AzurermStorageDataLakeGen2Filesystem`, `name`:
  `HealthcareDicomServiceStorage.fileSystemName`.
- `AzurermUserAssignedIdentity`, `id`:
  `HealthcareDicomServiceIdentity.identityIds`,
  `HealthcareFhirServiceIdentity.identityIds`.

#### `terradart_azure/horizondb.dart`

- `AzurermHorizondbCluster`, `id`:
  `HorizondbClusterPointInTimeRestore.sourceHorizondbClusterId`.
- `AzurermUserAssignedIdentity`, `id`: `HorizondbClusterIdentity.identityIds`.

#### `terradart_azure/iot.dart`

- `AzurermIothub`, `id`: `AzurermIotSecurityDeviceGroup.iothubId`,
  `AzurermIotSecuritySolution.iothubIds`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermIotSecuritySolution.logAnalyticsWorkspaceId`,
  `IotSecuritySolutionAdditionalWorkspace.workspaceId`.

#### `terradart_azure/iotcentral.dart`

- `AzurermIotcentralApplication`, `id`:
  `AzurermIotcentralApplicationNetworkRuleSet.iotcentralApplicationId`,
  `AzurermIotcentralOrganization.iotcentralApplicationId`.
- `AzurermIotcentralOrganization`, `organization_id`:
  `AzurermIotcentralOrganization.parentOrganizationId`.

#### `terradart_azure/iothub.dart`

- `AzurermCosmosdbSqlContainer`, `name`:
  `AzurermIothubEndpointCosmosdbAccount.containerName`.
- `AzurermCosmosdbSqlDatabase`, `name`:
  `AzurermIothubEndpointCosmosdbAccount.databaseName`.
- `AzurermIothub`, `id`: `AzurermIothubDeviceUpdateInstance.iothubId`,
  `AzurermIothubEndpointCosmosdbAccount.iothubId`,
  `AzurermIothubEndpointEventhub.iothubId`,
  `AzurermIothubEndpointServicebusQueue.iothubId`,
  `AzurermIothubEndpointServicebusTopic.iothubId`,
  `AzurermIothubEndpointStorageContainer.iothubId`,
  `AzurermIothubFileUpload.iothubId`.
- `AzurermIothub`, `name`: `AzurermIothubCertificate.iothubName`,
  `AzurermIothubConsumerGroup.iothubName`,
  `AzurermIothubEnrichment.iothubName`,
  `AzurermIothubFallbackRoute.iothubName`, `AzurermIothubRoute.iothubName`,
  `AzurermIothubSharedAccessPolicy.iothubName`,
  `DataAzurermIothubSharedAccessPolicy.iothubName`.
- `AzurermIothubDeviceUpdateAccount`, `id`:
  `AzurermIothubDeviceUpdateInstance.deviceUpdateAccountId`.
- `AzurermIothubDps`, `name`: `AzurermIothubDpsCertificate.iotDpsName`,
  `AzurermIothubDpsSharedAccessPolicy.iothubDpsName`,
  `DataAzurermIothubDpsSharedAccessPolicy.iothubDpsName`.
- `AzurermStorageAccount`, `id`:
  `IothubDeviceUpdateInstanceDiagnosticStorageAccount.id`.
- `AzurermStorageAccount`, `primary_blob_endpoint`:
  `IothubEndpointStorageContainerConnectionEndpointUri.endpointUri`.
- `AzurermStorageContainer`, `name`:
  `AzurermIothubEndpointStorageContainer.containerName`,
  `AzurermIothubFileUpload.containerName`, `IothubFileUpload.containerName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermIothubEndpointCosmosdbAccount.identityId`,
  `AzurermIothubEndpointEventhub.identityId`,
  `AzurermIothubEndpointServicebusQueue.identityId`,
  `AzurermIothubEndpointServicebusTopic.identityId`,
  `AzurermIothubEndpointStorageContainer.identityId`,
  `AzurermIothubFileUpload.identityId`,
  `IothubDeviceUpdateAccountIdentity.identityIds`,
  `IothubFileUpload.identityId`, `IothubIdentity.identityIds`.

#### `terradart_azure/ip.dart`

- `AzurermIpGroup`, `id`: `AzurermIpGroupCidr.ipGroupId`.

#### `terradart_azure/key_vault.dart`

- `AzurermKeyVaultCertificate`, `id`:
  `AzurermKeyVaultManagedHardwareSecurityModule.securityDomainKeyVaultCertificateIds`.
- `AzurermKeyVaultKey`, `id`:
  `DataAzurermKeyVaultEncryptedValue.keyVaultKeyId`.
- `AzurermKeyVaultManagedHardwareSecurityModule`, `id`:
  `AzurermKeyVaultManagedHardwareSecurityModuleKey.managedHsmId`,
  `AzurermKeyVaultManagedHardwareSecurityModuleRoleAssignment.managedHsmId`,
  `AzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition.managedHsmId`,
  `DataAzurermKeyVaultManagedHardwareSecurityModuleKey.managedHsmId`,
  `DataAzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition.managedHsmId`.
- `AzurermKeyVaultManagedHardwareSecurityModuleKey`, `id`:
  `AzurermKeyVaultManagedHardwareSecurityModuleKeyRotationPolicy.managedHsmKeyId`.
- `AzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition`,
  `resource_manager_id`:
  `AzurermKeyVaultManagedHardwareSecurityModuleRoleAssignment.roleDefinitionId`.
- `AzurermKeyVaultManagedStorageAccount`, `id`:
  `AzurermKeyVaultManagedStorageAccountSasTokenDefinition.managedStorageAccountId`.

#### `terradart_azure/kubernetes.dart`

- `AzurermApplicationGateway`, `id`:
  `KubernetesClusterIngressApplicationGateway.gatewayId`.
- `AzurermApplicationSecurityGroup`, `id`:
  `KubernetesClusterNodeNetworkProfile.applicationSecurityGroupIds`,
  `KubernetesClusterNodePoolNodeNetworkProfile.applicationSecurityGroupIds`.
- `AzurermCapacityReservationGroup`, `id`:
  `AzurermKubernetesClusterNodePool.capacityReservationGroupId`,
  `KubernetesClusterDefaultNodePool.capacityReservationGroupId`.
- `AzurermContainerRegistry`, `id`:
  `KubernetesClusterBootstrapProfile.containerRegistryId`.
- `AzurermDedicatedHostGroup`, `id`:
  `AzurermKubernetesClusterNodePool.hostGroupId`,
  `KubernetesClusterDefaultNodePool.hostGroupId`.
- `AzurermDiskEncryptionSet`, `id`:
  `AzurermKubernetesCluster.diskEncryptionSetId`.
- `AzurermDnsZone`, `id`:
  `KubernetesAutomaticClusterWebAppRoutingIngress.dnsZoneIds`,
  `KubernetesClusterWebAppRouting.dnsZoneIds`.
- `AzurermKeyVaultCertificate`, `name`:
  `KubernetesClusterCertificateAuthority.certChainObjectName`,
  `KubernetesClusterCertificateAuthority.certObjectName`,
  `KubernetesClusterCertificateAuthority.rootCertObjectName`.
- `AzurermKeyVaultKey`, `name`:
  `KubernetesClusterCertificateAuthority.keyObjectName`.
- `AzurermKubernetesCluster`, `id`:
  `AzurermKubernetesClusterDeploymentSafeguard.kubernetesClusterId`,
  `AzurermKubernetesClusterExtension.clusterId`,
  `AzurermKubernetesClusterNodePool.kubernetesClusterId`,
  `AzurermKubernetesClusterTrustedAccessRoleBinding.kubernetesClusterId`,
  `AzurermKubernetesFleetMember.kubernetesClusterId`,
  `AzurermKubernetesFluxConfiguration.clusterId`.
- `AzurermKubernetesCluster`, `name`:
  `DataAzurermKubernetesClusterNodePool.kubernetesClusterName`.
- `AzurermKubernetesFleetManager`, `id`:
  `AzurermKubernetesFleetMember.kubernetesFleetId`,
  `AzurermKubernetesFleetUpdateRun.kubernetesFleetManagerId`,
  `AzurermKubernetesFleetUpdateStrategy.kubernetesFleetManagerId`.
- `AzurermKubernetesFleetUpdateStrategy`, `id`:
  `KubernetesFleetUpdateRunStrategyFleetUpdateStrategyId.fleetUpdateStrategyId`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `KubernetesClusterMicrosoftDefender.logAnalyticsWorkspaceId`,
  `KubernetesClusterOmsAgent.logAnalyticsWorkspaceId`.
- `AzurermPrivateDnsZone`, `id`: `AzurermKubernetesCluster.privateDnsZoneId`,
  `KubernetesAutomaticClusterPrivateCluster.privateDnsZoneId`.
- `AzurermProximityPlacementGroup`, `id`:
  `AzurermKubernetesClusterNodePool.proximityPlacementGroupId`.
- `AzurermPublicIp`, `id`:
  `KubernetesClusterLoadBalancerProfile.outboundIpAddressIds`.
- `AzurermPublicIpPrefix`, `id`:
  `AzurermKubernetesClusterNodePool.nodePublicIpPrefixId`,
  `KubernetesClusterDefaultNodePool.nodePublicIpPrefixId`,
  `KubernetesClusterLoadBalancerProfile.outboundIpPrefixIds`.
- `AzurermStorageContainer`, `url`:
  `KubernetesFluxConfigurationBlobStorage.containerId`.
- `AzurermSubnet`, `name`: `KubernetesClusterAciConnectorLinux.subnetName`.
- `AzurermUserAssignedIdentity`, `client_id`:
  `KubernetesClusterKubeletIdentity.clientId`.
- `AzurermUserAssignedIdentity`, `id`:
  `KubernetesAutomaticClusterIdentity.identityIds`,
  `KubernetesClusterIdentity.identityIds`,
  `KubernetesClusterKubeletIdentity.userAssignedIdentityId`.
- `AzurermUserAssignedIdentity`, `principal_id`:
  `KubernetesClusterKubeletIdentity.objectId`.

#### `terradart_azure/kusto.dart`

- `AzurermCosmosdbSqlContainer`, `id`:
  `AzurermKustoCosmosdbDataConnection.cosmosdbContainerId`.
- `AzurermEventgridEventSubscription`, `id`:
  `AzurermKustoEventgridDataConnection.eventgridEventSubscriptionId`.
- `AzurermEventhub`, `id`: `AzurermKustoEventgridDataConnection.eventhubId`,
  `AzurermKustoEventhubDataConnection.eventhubId`.
- `AzurermEventhubConsumerGroup`, `name`:
  `AzurermKustoEventgridDataConnection.eventhubConsumerGroupName`,
  `AzurermKustoEventhubDataConnection.consumerGroup`.
- `AzurermIothub`, `id`: `AzurermKustoIothubDataConnection.iothubId`.
- `AzurermIothubConsumerGroup`, `name`:
  `AzurermKustoIothubDataConnection.consumerGroup`.
- `AzurermIothubSharedAccessPolicy`, `name`:
  `AzurermKustoIothubDataConnection.sharedAccessPolicyName`.
- `AzurermKeyVaultKey`, `name`:
  `AzurermKustoClusterCustomerManagedKey.keyName`.
- `AzurermKeyVaultManagedHardwareSecurityModuleKey`, `id`:
  `KustoClusterCustomerManagedKeyIdentifierManagedHsmKeyId.managedHsmKeyId`.
- `AzurermKustoCluster`, `id`:
  `AzurermKustoAttachedDatabaseConfiguration.clusterId`,
  `AzurermKustoClusterCustomerManagedKey.clusterId`.
- `AzurermKustoCluster`, `name`:
  `AzurermKustoAttachedDatabaseConfiguration.clusterName`,
  `AzurermKustoClusterManagedPrivateEndpoint.clusterName`,
  `AzurermKustoClusterPrincipalAssignment.clusterName`,
  `AzurermKustoDatabase.clusterName`,
  `AzurermKustoDatabasePrincipalAssignment.clusterName`,
  `AzurermKustoEventgridDataConnection.clusterName`,
  `AzurermKustoEventhubDataConnection.clusterName`,
  `AzurermKustoIothubDataConnection.clusterName`,
  `DataAzurermKustoDatabase.clusterName`.
- `AzurermKustoDatabase`, `id`:
  `AzurermKustoCosmosdbDataConnection.kustoDatabaseId`,
  `AzurermKustoScript.databaseId`.
- `AzurermKustoDatabase`, `name`:
  `AzurermKustoAttachedDatabaseConfiguration.databaseName`,
  `AzurermKustoDatabasePrincipalAssignment.databaseName`,
  `AzurermKustoEventgridDataConnection.databaseName`,
  `AzurermKustoEventhubDataConnection.databaseName`,
  `AzurermKustoIothubDataConnection.databaseName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermKustoClusterCustomerManagedKey.userIdentity`,
  `KustoClusterIdentity.identityIds`.

#### `terradart_azure/lb.dart`

- `AzurermLb`, `id`: `AzurermLbBackendAddressPool.loadbalancerId`,
  `AzurermLbNatPool.loadbalancerId`, `AzurermLbNatRule.loadbalancerId`,
  `AzurermLbOutboundRule.loadbalancerId`, `AzurermLbProbe.loadbalancerId`,
  `AzurermLbRule.loadbalancerId`,
  `DataAzurermLbBackendAddressPool.loadbalancerId`,
  `DataAzurermLbOutboundRule.loadbalancerId`,
  `DataAzurermLbRule.loadbalancerId`.
- `AzurermLbBackendAddressPool`, `id`:
  `AzurermLbBackendAddressPoolAddress.backendAddressPoolId`,
  `AzurermLbNatRule.backendAddressPoolId`,
  `AzurermLbOutboundRule.backendAddressPoolId`,
  `AzurermLbRule.backendAddressPoolIds`.
- `AzurermLbProbe`, `id`: `AzurermLbRule.probeId`.
- `AzurermPublicIp`, `id`: `LbFrontendIpConfiguration.publicIpAddressId`.
- `AzurermPublicIpPrefix`, `id`: `LbFrontendIpConfiguration.publicIpPrefixId`.

#### `terradart_azure/lighthouse.dart`

- `AzurermLighthouseDefinition`, `id`:
  `AzurermLighthouseAssignment.lighthouseDefinitionId`.
- `AzurermRoleDefinition`, `role_definition_id`:
  `LighthouseDefinitionAuthorization.delegatedRoleDefinitionIds`,
  `LighthouseDefinitionAuthorization.roleDefinitionId`,
  `LighthouseDefinitionEligibleAuthorization.roleDefinitionId`.

#### `terradart_azure/load_test.dart`

- `AzurermKeyVaultKey`, `id`: `LoadTestEncryption.keyUrl`.
- `AzurermUserAssignedIdentity`, `id`: `LoadTestEncryptionIdentity.identityId`,
  `LoadTestIdentity.identityIds`.

#### `terradart_azure/log_analytics.dart`

- `AzurermAutomationAccount`, `id`:
  `LogAnalyticsLinkedServiceReadAccessId.readAccessId`.
- `AzurermLogAnalyticsCluster`, `id`:
  `AzurermLogAnalyticsClusterCustomerManagedKey.logAnalyticsClusterId`,
  `LogAnalyticsLinkedServiceWriteAccessId.writeAccessId`.
- `AzurermLogAnalyticsQueryPack`, `id`:
  `AzurermLogAnalyticsQueryPackQuery.queryPackId`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermLogAnalyticsDataExportRule.workspaceResourceId`,
  `AzurermLogAnalyticsLinkedService.workspaceId`,
  `AzurermLogAnalyticsLinkedStorageAccount.workspaceId`,
  `AzurermLogAnalyticsSavedSearch.logAnalyticsWorkspaceId`,
  `AzurermLogAnalyticsSolution.workspaceResourceId`,
  `AzurermLogAnalyticsStorageInsights.workspaceId`,
  `AzurermLogAnalyticsWorkspaceTable.workspaceId`,
  `AzurermLogAnalyticsWorkspaceTableCustomLog.workspaceId`,
  `AzurermLogAnalyticsWorkspaceTableMicrosoft.workspaceId`,
  `DataAzurermLogAnalyticsWorkspaceTable.workspaceId`.
- `AzurermLogAnalyticsWorkspace`, `name`:
  `AzurermLogAnalyticsDatasourceWindowsEvent.workspaceName`,
  `AzurermLogAnalyticsDatasourceWindowsPerformanceCounter.workspaceName`,
  `AzurermLogAnalyticsSolution.workspaceName`.
- `AzurermStorageAccount`, `id`:
  `AzurermLogAnalyticsLinkedStorageAccount.storageAccountIds`.
- `AzurermUserAssignedIdentity`, `id`:
  `LogAnalyticsClusterIdentity.identityIds`,
  `LogAnalyticsWorkspaceIdentity.identityIds`.

#### `terradart_azure/logic.dart`

- `AzurermKeyVaultKey`, `name`:
  `LogicAppIntegrationAccountCertificateKeyVaultKey.keyName`.
- `AzurermKeyVaultSecret`, `versionless_id`:
  `LogicAppStandardStorageKeyVaultSecretId.storageKeyVaultSecretId`.
- `AzurermLogicAppActionHttp`, `name`: `LogicAppActionHttpRunAfter.actionName`.
- `AzurermLogicAppIntegrationAccount`, `id`:
  `AzurermLogicAppWorkflow.logicAppIntegrationAccountId`.
- `AzurermLogicAppIntegrationAccount`, `name`:
  `AzurermLogicAppIntegrationAccountAgreement.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountAssembly.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountBatchConfiguration.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountCertificate.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountMap.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountPartner.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountSchema.integrationAccountName`,
  `AzurermLogicAppIntegrationAccountSession.integrationAccountName`.
- `AzurermLogicAppIntegrationAccountPartner`, `name`:
  `AzurermLogicAppIntegrationAccountAgreement.guestPartnerName`,
  `AzurermLogicAppIntegrationAccountAgreement.hostPartnerName`.
- `AzurermLogicAppWorkflow`, `id`: `AzurermLogicAppActionCustom.logicAppId`,
  `AzurermLogicAppActionHttp.logicAppId`,
  `AzurermLogicAppTriggerCustom.logicAppId`,
  `AzurermLogicAppTriggerHttpRequest.logicAppId`,
  `AzurermLogicAppTriggerRecurrence.logicAppId`.
- `AzurermServicePlan`, `id`: `AzurermLogicAppStandard.appServicePlanId`.
- `AzurermStorageShare`, `name`:
  `AzurermLogicAppStandard.storageAccountShareName`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermLogicAppStandard.keyVaultReferenceIdentityId`,
  `LogicAppStandardIdentity.identityIds`,
  `LogicAppWorkflowIdentity.identityIds`.

#### `terradart_azure/machine_learning.dart`

- `AzurermApplicationInsights`, `id`:
  `AzurermMachineLearningWorkspace.applicationInsightsId`.
- `AzurermContainerRegistry`, `id`:
  `AzurermMachineLearningWorkspace.containerRegistryId`.
- `AzurermKeyVaultKey`, `id`: `MachineLearningWorkspaceEncryption.keyId`.
- `AzurermKubernetesCluster`, `id`:
  `AzurermMachineLearningInferenceCluster.kubernetesClusterId`.
- `AzurermMachineLearningWorkspace`, `id`:
  `AzurermMachineLearningComputeCluster.machineLearningWorkspaceId`,
  `AzurermMachineLearningComputeInstance.machineLearningWorkspaceId`,
  `AzurermMachineLearningDatastoreBlobstorage.workspaceId`,
  `AzurermMachineLearningDatastoreDatalakeGen2.workspaceId`,
  `AzurermMachineLearningDatastoreFileshare.workspaceId`,
  `AzurermMachineLearningInferenceCluster.machineLearningWorkspaceId`,
  `AzurermMachineLearningSynapseSpark.machineLearningWorkspaceId`,
  `AzurermMachineLearningWorkspaceNetworkOutboundRuleFqdn.workspaceId`,
  `AzurermMachineLearningWorkspaceNetworkOutboundRulePrivateEndpoint.workspaceId`,
  `AzurermMachineLearningWorkspaceNetworkOutboundRuleServiceTag.workspaceId`.
- `AzurermStorageContainer`, `id`:
  `AzurermMachineLearningDatastoreBlobstorage.storageContainerId`,
  `AzurermMachineLearningDatastoreDatalakeGen2.storageContainerId`.
- `AzurermSynapseSparkPool`, `id`:
  `AzurermMachineLearningSynapseSpark.synapseSparkPoolId`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermMachineLearningWorkspace.primaryUserAssignedIdentity`,
  `MachineLearningComputeClusterIdentity.identityIds`,
  `MachineLearningComputeInstanceIdentity.identityIds`,
  `MachineLearningInferenceClusterIdentity.identityIds`,
  `MachineLearningRegistryIdentity.identityIds`,
  `MachineLearningSynapseSparkIdentity.identityIds`,
  `MachineLearningWorkspaceEncryption.userAssignedIdentityId`,
  `MachineLearningWorkspaceIdentity.identityIds`.

#### `terradart_azure/maintenance.dart`

- `AzurermDedicatedHost`, `id`:
  `AzurermMaintenanceAssignmentDedicatedHost.dedicatedHostId`.
- `AzurermMaintenanceConfiguration`, `id`:
  `AzurermMaintenanceAssignmentDedicatedHost.maintenanceConfigurationId`,
  `AzurermMaintenanceAssignmentDynamicScope.maintenanceConfigurationId`,
  `AzurermMaintenanceAssignmentVirtualMachine.maintenanceConfigurationId`,
  `AzurermMaintenanceAssignmentVirtualMachineScaleSet.maintenanceConfigurationId`.
- `AzurermResourceGroup`, `name`:
  `MaintenanceAssignmentDynamicScopeFilter.resourceGroups`.

#### `terradart_azure/managed_application.dart`

- `AzurermManagedApplicationDefinition`, `id`:
  `AzurermManagedApplication.applicationDefinitionId`.

#### `terradart_azure/managed_devops.dart`

- `AzurermDevCenterProject`, `id`:
  `AzurermManagedDevopsPool.devCenterProjectId`.
- `AzurermKeyVaultCertificate`, `versionless_secret_id`:
  `ManagedDevopsPoolKeyVaultManagement.keyVaultCertificateIds`.
- `AzurermUserAssignedIdentity`, `id`: `ManagedDevopsPoolIdentity.identityIds`.

#### `terradart_azure/managed_lustre.dart`

- `AzurermKeyVault`, `id`:
  `ManagedLustreFileSystemEncryptionKey.sourceVaultId`.
- `AzurermKeyVaultKey`, `id`: `ManagedLustreFileSystemEncryptionKey.keyUrl`.
- `AzurermStorageContainer`, `id`:
  `ManagedLustreFileSystemHsmSetting.containerId`,
  `ManagedLustreFileSystemHsmSetting.loggingContainerId`.
- `AzurermUserAssignedIdentity`, `id`:
  `ManagedLustreFileSystemIdentity.identityIds`.

#### `terradart_azure/managed_redis.dart`

- `AzurermKeyVaultKey`, `id`: `ManagedRedisCustomerManagedKey.keyVaultKeyId`.
- `AzurermManagedRedis`, `id`:
  `AzurermManagedRedisAccessPolicyAssignment.managedRedisId`,
  `AzurermManagedRedisGeoReplication.linkedManagedRedisIds`,
  `AzurermManagedRedisGeoReplication.managedRedisId`.
- `AzurermManagedRedis`, `name`:
  `DataAzurermManagedRedisAccessPolicyAssignment.managedRedisName`.
- `AzurermUserAssignedIdentity`, `id`:
  `ManagedRedisCustomerManagedKey.userAssignedIdentityId`,
  `ManagedRedisIdentity.identityIds`.

#### `terradart_azure/management.dart`

- `AzurermManagementGroup`, `id`:
  `AzurermManagementGroup.parentManagementGroupId`,
  `AzurermManagementGroupPolicyAssignment.managementGroupId`,
  `AzurermManagementGroupPolicyExemption.managementGroupId`,
  `AzurermManagementGroupPolicyRemediation.managementGroupId`,
  `AzurermManagementGroupPolicySetDefinition.managementGroupId`,
  `AzurermManagementGroupSubscriptionAssociation.managementGroupId`,
  `AzurermManagementGroupTemplateDeployment.managementGroupId`,
  `DataAzurermManagementGroupTemplateDeployment.managementGroupId`.
- `AzurermManagementGroupPolicyAssignment`, `id`:
  `AzurermManagementGroupPolicyExemption.policyAssignmentId`,
  `AzurermManagementGroupPolicyRemediation.policyAssignmentId`.
- `AzurermPolicyDefinition`, `id`:
  `ManagementGroupPolicySetDefinitionPolicyDefinitionReference.policyDefinitionId`.
- `AzurermUserAssignedIdentity`, `id`:
  `ManagementGroupPolicyAssignmentIdentity.identityIds`.

#### `terradart_azure/maps.dart`

- `AzurermUserAssignedIdentity`, `id`: `MapsAccountIdentity.identityIds`.

#### `terradart_azure/marketplace.dart`

- `AzurermRoleDefinition`, `id`:
  `MarketplaceRoleAssignmentRoleDefinitionId.roleDefinitionId`.

#### `terradart_azure/mongo.dart`

- `AzurermKeyVaultKey`, `versionless_id`:
  `MongoClusterCustomerManagedKey.keyVaultKeyId`.
- `AzurermMongoCluster`, `id`:
  `AzurermMongoClusterFirewallRule.mongoClusterId`,
  `AzurermMongoClusterUser.mongoClusterId`.
- `AzurermUserAssignedIdentity`, `id`:
  `MongoClusterCustomerManagedKey.userAssignedIdentityId`,
  `MongoClusterIdentity.identityIds`.

#### `terradart_azure/monitor.dart`

- `AzurermApplicationInsights`, `id`:
  `MonitorMetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria.componentId`.
- `AzurermApplicationInsightsWebTest`, `id`:
  `MonitorMetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria.webTestId`.
- `AzurermAutomationAccount`, `id`:
  `MonitorActionGroupAutomationRunbookReceiver.automationAccountId`.
- `AzurermAutomationRunbook`, `name`:
  `MonitorActionGroupAutomationRunbookReceiver.runbookName`.
- `AzurermEventhub`, `name`: `AzurermMonitorAadDiagnosticSetting.eventhubName`,
  `AzurermMonitorDiagnosticSetting.eventhubName`.
- `AzurermEventhubNamespace`, `name`:
  `MonitorActionGroupEventHubReceiver.eventHubNamespace`.
- `AzurermEventhubNamespaceAuthorizationRule`, `id`:
  `AzurermMonitorAadDiagnosticSetting.eventhubAuthorizationRuleId`,
  `AzurermMonitorDiagnosticSetting.eventhubAuthorizationRuleId`.
- `AzurermKubernetesCluster`, `name`:
  `AzurermMonitorAlertPrometheusRuleGroup.clusterName`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermMonitorAadDiagnosticSetting.logAnalyticsWorkspaceId`,
  `AzurermMonitorDiagnosticSetting.logAnalyticsWorkspaceId`,
  `MonitorDataCollectionRuleLogAnalytics.workspaceResourceId`.
- `AzurermLogicAppWorkflow`, `id`:
  `MonitorActionGroupLogicAppReceiver.resourceId`.
- `AzurermMonitorActionGroup`, `id`:
  `AzurermMonitorAlertProcessingRuleActionGroup.addActionGroupIds`,
  `MonitorActivityLogAlertAction.actionGroupId`,
  `MonitorAlertPrometheusRuleGroupAction.actionGroupId`,
  `MonitorMetricAlertAction.actionGroupId`,
  `MonitorScheduledQueryRulesAlertAction.actionGroup`,
  `MonitorScheduledQueryRulesAlertV2Action.actionGroups`,
  `MonitorSmartDetectorAlertRuleActionGroup.ids`.
- `AzurermMonitorDataCollectionEndpoint`, `id`:
  `AzurermMonitorDataCollectionRule.dataCollectionEndpointId`,
  `MonitorDataCollectionRuleAssociationDataCollectionEndpointId.dataCollectionEndpointId`.
- `AzurermMonitorDataCollectionRule`, `id`:
  `MonitorDataCollectionRuleAssociationDataCollectionRuleId.dataCollectionRuleId`.
- `AzurermMonitorPrivateLinkScope`, `name`:
  `AzurermMonitorPrivateLinkScopedService.scopeName`.
- `AzurermResourceGroup`, `name`:
  `MonitorActivityLogAlertResourceGroupChoice.resourceGroup`,
  `MonitorActivityLogAlertResourceGroupResourceGroups.resourceGroups`.
- `AzurermStorageContainer`, `name`:
  `MonitorDataCollectionRuleStorageBlob.containerName`,
  `MonitorDataCollectionRuleStorageBlobDirect.containerName`.
- `AzurermStorageTable`, `name`:
  `MonitorDataCollectionRuleStorageTableDirect.tableName`.
- `AzurermUserAssignedIdentity`, `id`:
  `MonitorDataCollectionRuleIdentity.identityIds`,
  `MonitorScheduledQueryRulesAlertV2Identity.identityIds`.

#### `terradart_azure/mssql.dart`

- `AzurermKeyVaultKey`, `id`:
  `AzurermMssqlServer.transparentDataEncryptionKeyVaultKeyId`,
  `AzurermMssqlServerTransparentDataEncryption.keyVaultKeyId`.
- `AzurermLb`, `id`:
  `MssqlVirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration.loadBalancerId`.
- `AzurermMssqlDatabase`, `id`:
  `AzurermMssqlDatabase.creationSourceDatabaseId`,
  `AzurermMssqlDatabaseExtendedAuditingPolicy.databaseId`,
  `AzurermMssqlFailoverGroup.databases`, `AzurermMssqlJobAgent.databaseId`,
  `MssqlJobStepOutputTarget.mssqlDatabaseId`.
- `AzurermMssqlDatabase`, `name`:
  `AzurermMssqlDatabaseVulnerabilityAssessmentRuleBaseline.databaseName`,
  `MssqlJobTargetGroupJobTarget.databaseName`.
- `AzurermMssqlJob`, `id`: `AzurermMssqlJobSchedule.jobId`,
  `AzurermMssqlJobStep.jobId`.
- `AzurermMssqlJobAgent`, `id`: `AzurermMssqlJob.jobAgentId`,
  `AzurermMssqlJobCredential.jobAgentId`,
  `AzurermMssqlJobTargetGroup.jobAgentId`.
- `AzurermMssqlJobCredential`, `id`: `AzurermMssqlJobStep.jobCredentialId`,
  `MssqlJobStepOutputTarget.jobCredentialId`,
  `MssqlJobTargetGroupJobTarget.jobCredentialId`.
- `AzurermMssqlJobTargetGroup`, `id`: `AzurermMssqlJobStep.jobTargetGroupId`.
- `AzurermMssqlManagedDatabase`, `id`:
  `MssqlManagedDatabasePointInTimeRestore.sourceDatabaseId`.
- `AzurermMssqlManagedInstance`, `id`:
  `AzurermMssqlManagedDatabase.managedInstanceId`,
  `AzurermMssqlManagedInstanceActiveDirectoryAdministrator.managedInstanceId`,
  `AzurermMssqlManagedInstanceFailoverGroup.managedInstanceId`,
  `AzurermMssqlManagedInstanceFailoverGroup.partnerManagedInstanceId`,
  `AzurermMssqlManagedInstanceStartStopSchedule.managedInstanceId`,
  `AzurermMssqlManagedInstanceTransparentDataEncryption.managedInstanceId`,
  `AzurermMssqlManagedInstanceVulnerabilityAssessment.managedInstanceId`,
  `DataAzurermMssqlManagedDatabase.managedInstanceId`.
- `AzurermMssqlManagedInstance`, `name`:
  `AzurermMssqlManagedInstanceSecurityAlertPolicy.managedInstanceName`.
- `AzurermMssqlServer`, `id`: `AzurermMssqlDatabase.serverId`,
  `AzurermMssqlFailoverGroup.serverId`, `AzurermMssqlFirewallRule.serverId`,
  `AzurermMssqlOutboundFirewallRule.serverId`,
  `AzurermMssqlServerDnsAlias.mssqlServerId`,
  `AzurermMssqlServerExtendedAuditingPolicy.serverId`,
  `AzurermMssqlServerMicrosoftSupportAuditingPolicy.serverId`,
  `AzurermMssqlServerTransparentDataEncryption.serverId`,
  `AzurermMssqlVirtualNetworkRule.serverId`,
  `DataAzurermMssqlDatabase.serverId`,
  `DataAzurermMssqlFailoverGroup.serverId`,
  `MssqlFailoverGroupPartnerServer.id`.
- `AzurermMssqlServer`, `name`: `AzurermMssqlElasticpool.serverName`,
  `AzurermMssqlServerSecurityAlertPolicy.serverName`,
  `DataAzurermMssqlElasticpool.serverName`,
  `MssqlJobTargetGroupJobTarget.serverName`.
- `AzurermMssqlServerSecurityAlertPolicy`, `id`:
  `AzurermMssqlServerVulnerabilityAssessment.serverSecurityAlertPolicyId`.
- `AzurermMssqlServerVulnerabilityAssessment`, `id`:
  `AzurermMssqlDatabaseVulnerabilityAssessmentRuleBaseline.serverVulnerabilityAssessmentId`.
- `AzurermMssqlVirtualMachine`, `id`:
  `MssqlVirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration.sqlVirtualMachineIds`,
  `MssqlVirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration.sqlVirtualMachineId`,
  `MssqlVirtualMachineAvailabilityGroupListenerReplica.sqlVirtualMachineId`.
- `AzurermMssqlVirtualMachineGroup`, `id`:
  `AzurermMssqlVirtualMachine.sqlVirtualMachineGroupId`,
  `AzurermMssqlVirtualMachineAvailabilityGroupListener.sqlVirtualMachineGroupId`.
- `AzurermStorageAccount`, `primary_blob_endpoint`:
  `AzurermMssqlDatabaseExtendedAuditingPolicy.blobStorageEndpoint`,
  `AzurermMssqlManagedInstanceSecurityAlertPolicy.storageEndpoint`,
  `AzurermMssqlServerExtendedAuditingPolicy.blobStorageEndpoint`,
  `AzurermMssqlServerMicrosoftSupportAuditingPolicy.blobStorageEndpoint`,
  `AzurermMssqlServerSecurityAlertPolicy.storageEndpoint`,
  `MssqlDatabaseThreatDetectionPolicy.storageEndpoint`,
  `MssqlVirtualMachineAutoBackup.storageBlobEndpoint`,
  `MssqlVirtualMachineGroupWsfcDomainProfile.storageAccountUrl`.
- `AzurermStorageBlob`, `url`: `MssqlDatabaseImport.storageUri`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermMssqlServer.primaryUserAssignedIdentityId`,
  `MssqlDatabaseIdentity.identityIds`, `MssqlJobAgentIdentity.identityIds`,
  `MssqlManagedInstanceIdentity.identityIds`,
  `MssqlServerIdentity.identityIds`.

#### `terradart_azure/mysql.dart`

- `AzurermKeyVaultKey`, `id`:
  `MysqlFlexibleServerCustomerManagedKey.geoBackupKeyVaultKeyId`.
- `AzurermMysqlFlexibleServer`, `id`:
  `AzurermMysqlFlexibleServer.sourceServerId`,
  `AzurermMysqlFlexibleServerActiveDirectoryAdministrator.serverId`.
- `AzurermMysqlFlexibleServer`, `name`:
  `AzurermMysqlFlexibleDatabase.serverName`,
  `AzurermMysqlFlexibleServerConfiguration.serverName`,
  `AzurermMysqlFlexibleServerFirewallRule.serverName`.
- `AzurermPrivateDnsZone`, `id`: `AzurermMysqlFlexibleServer.privateDnsZoneId`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermMysqlFlexibleServerActiveDirectoryAdministrator.identityId`,
  `MysqlFlexibleServerCustomerManagedKey.geoBackupUserAssignedIdentityId`,
  `MysqlFlexibleServerCustomerManagedKey.primaryUserAssignedIdentityId`,
  `MysqlFlexibleServerIdentity.identityIds`.

#### `terradart_azure/nat.dart`

- `AzurermNatGateway`, `id`:
  `AzurermNatGatewayPublicIpAssociation.natGatewayId`,
  `AzurermNatGatewayPublicIpPrefixAssociation.natGatewayId`.
- `AzurermPublicIp`, `id`:
  `AzurermNatGatewayPublicIpAssociation.publicIpAddressId`.
- `AzurermPublicIpPrefix`, `id`:
  `AzurermNatGatewayPublicIpPrefixAssociation.publicIpPrefixId`.

#### `terradart_azure/netapp.dart`

- `AzurermKeyVault`, `vault_uri`:
  `NetappVolumeBucketWithServerKeyVault.certificateKeyVaultUri`,
  `NetappVolumeBucketWithServerKeyVault.credentialsKeyVaultUri`.
- `AzurermKeyVaultCertificate`, `name`:
  `NetappVolumeBucketWithServerKeyVault.certificateName`.
- `AzurermKeyVaultKey`, `versionless_id`:
  `AzurermNetappAccountEncryption.encryptionKey`.
- `AzurermNetappAccount`, `id`:
  `AzurermNetappAccountEncryption.netappAccountId`,
  `DataAzurermNetappAccountEncryption.netappAccountId`.
- `AzurermNetappAccount`, `name`: `AzurermNetappBackupPolicy.accountName`,
  `AzurermNetappBackupVault.accountName`, `AzurermNetappPool.accountName`,
  `AzurermNetappSnapshot.accountName`,
  `AzurermNetappSnapshotPolicy.accountName`, `AzurermNetappVolume.accountName`,
  `AzurermNetappVolumeGroupOracle.accountName`,
  `AzurermNetappVolumeGroupSapHana.accountName`,
  `DataAzurermNetappBackupPolicy.accountName`,
  `DataAzurermNetappBackupVault.accountName`,
  `DataAzurermNetappPool.accountName`, `DataAzurermNetappSnapshot.accountName`,
  `DataAzurermNetappSnapshotPolicy.accountName`,
  `DataAzurermNetappVolume.accountName`,
  `DataAzurermNetappVolumeGroupOracle.accountName`,
  `DataAzurermNetappVolumeGroupSapHana.accountName`.
- `AzurermNetappBackupPolicy`, `id`:
  `NetappVolumeDataProtectionBackupPolicy.backupPolicyId`.
- `AzurermNetappBackupVault`, `id`:
  `NetappVolumeDataProtectionBackupPolicy.backupVaultId`.
- `AzurermNetappPool`, `id`: `NetappVolumeGroupOracleVolume.capacityPoolId`,
  `NetappVolumeGroupSapHanaVolume.capacityPoolId`.
- `AzurermNetappPool`, `name`: `AzurermNetappSnapshot.poolName`,
  `AzurermNetappVolume.poolName`, `DataAzurermNetappSnapshot.poolName`,
  `DataAzurermNetappVolume.poolName`.
- `AzurermNetappSnapshot`, `id`:
  `AzurermNetappVolume.createFromSnapshotResourceId`.
- `AzurermNetappSnapshotPolicy`, `id`:
  `NetappVolumeDataProtectionSnapshotPolicy.snapshotPolicyId`,
  `NetappVolumeGroupOracleDataProtectionSnapshotPolicy.snapshotPolicyId`,
  `NetappVolumeGroupSapHanaDataProtectionSnapshotPolicy.snapshotPolicyId`.
- `AzurermNetappVolume`, `id`: `AzurermNetappVolumeBucket.volumeId`,
  `AzurermNetappVolumeBucketWithServer.volumeId`,
  `AzurermNetappVolumeQuotaRule.volumeId`,
  `DataAzurermNetappVolumeBucket.netappVolumeId`,
  `DataAzurermNetappVolumeBucketWithServer.netappVolumeId`,
  `DataAzurermNetappVolumeQuotaRule.volumeId`,
  `NetappVolumeDataProtectionReplication.remoteVolumeResourceId`.
- `AzurermNetappVolume`, `name`: `AzurermNetappSnapshot.volumeName`,
  `DataAzurermNetappSnapshot.volumeName`.
- `AzurermPrivateEndpoint`, `id`:
  `AzurermNetappVolume.keyVaultPrivateEndpointId`,
  `NetappVolumeGroupOracleVolume.keyVaultPrivateEndpointId`,
  `NetappVolumeGroupSapHanaVolume.keyVaultPrivateEndpointId`.
- `AzurermProximityPlacementGroup`, `id`:
  `NetappVolumeGroupOracleVolume.proximityPlacementGroupId`,
  `NetappVolumeGroupSapHanaVolume.proximityPlacementGroupId`.
- `AzurermUserAssignedIdentity`, `id`: `DataNetappAccountIdentity.identityIds`,
  `NetappAccountEncryptionIdentityUserAssignedIdentityId.userAssignedIdentityId`,
  `NetappAccountIdentity.identityIds`.

#### `terradart_azure/network.dart`

- `AzurermApplicationLoadBalancer`, `id`:
  `AzurermApplicationLoadBalancerFrontend.applicationLoadBalancerId`,
  `AzurermApplicationLoadBalancerSecurityPolicy.applicationLoadBalancerId`,
  `AzurermApplicationLoadBalancerSubnetAssociation.applicationLoadBalancerId`.
- `AzurermApplicationSecurityGroup`, `id`:
  `AzurermNetworkInterfaceApplicationSecurityGroupAssociation.applicationSecurityGroupId`,
  `AzurermPrivateEndpointApplicationSecurityGroupAssociation.applicationSecurityGroupId`,
  `NetworkSecurityRuleDestinationApplicationSecurityGroupIds.destinationApplicationSecurityGroupIds`,
  `NetworkSecurityRuleSourceApplicationSecurityGroupIds.sourceApplicationSecurityGroupIds`.
- `AzurermCustomIpPrefix`, `id`:
  `AzurermCustomIpPrefix.parentCustomIpPrefixId`.
- `AzurermLbBackendAddressPool`, `id`:
  `AzurermNetworkInterfaceBackendAddressPoolAssociation.backendAddressPoolId`.
- `AzurermLbNatRule`, `id`:
  `AzurermNetworkInterfaceNatRuleAssociation.natRuleId`.
- `AzurermLocalNetworkGateway`, `id`:
  `AzurermVirtualNetworkGatewayConnection.localNetworkGatewayId`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermNetworkConnectionMonitor.outputWorkspaceResourceIds`,
  `NetworkWatcherFlowLogTrafficAnalytics.workspaceResourceId`.
- `AzurermLogAnalyticsWorkspace`, `workspace_id`:
  `NetworkWatcherFlowLogTrafficAnalytics.workspaceId`.
- `AzurermManagementGroup`, `id`:
  `AzurermNetworkManagerManagementGroupConnection.managementGroupId`.
- `AzurermNetworkDdosProtectionPlan`, `id`:
  `AzurermPublicIp.ddosProtectionPlanId`,
  `VirtualNetworkDdosProtectionPlan.id`.
- `AzurermNetworkFunctionAzureTrafficCollector`, `id`:
  `AzurermNetworkFunctionCollectorPolicy.trafficCollectorId`.
- `AzurermNetworkInterface`, `id`:
  `AzurermNetworkInterfaceApplicationGatewayBackendAddressPoolAssociation.networkInterfaceId`,
  `AzurermNetworkInterfaceApplicationSecurityGroupAssociation.networkInterfaceId`,
  `AzurermNetworkInterfaceBackendAddressPoolAssociation.networkInterfaceId`,
  `AzurermNetworkInterfaceNatRuleAssociation.networkInterfaceId`,
  `AzurermNetworkInterfaceSecurityGroupAssociation.networkInterfaceId`.
- `AzurermNetworkManager`, `id`:
  `AzurermNetworkManagerConnectivityConfiguration.networkManagerId`,
  `AzurermNetworkManagerDeployment.networkManagerId`,
  `AzurermNetworkManagerIpamPool.networkManagerId`,
  `AzurermNetworkManagerManagementGroupConnection.networkManagerId`,
  `AzurermNetworkManagerNetworkGroup.networkManagerId`,
  `AzurermNetworkManagerRoutingConfiguration.networkManagerId`,
  `AzurermNetworkManagerScopeConnection.networkManagerId`,
  `AzurermNetworkManagerSecurityAdminConfiguration.networkManagerId`,
  `AzurermNetworkManagerSubscriptionConnection.networkManagerId`,
  `AzurermNetworkManagerVerifierWorkspace.networkManagerId`,
  `DataAzurermNetworkManagerConnectivityConfiguration.networkManagerId`,
  `DataAzurermNetworkManagerIpamPool.networkManagerId`,
  `DataAzurermNetworkManagerNetworkGroup.networkManagerId`.
- `AzurermNetworkManagerAdminRuleCollection`, `id`:
  `AzurermNetworkManagerAdminRule.adminRuleCollectionId`.
- `AzurermNetworkManagerIpamPool`, `id`:
  `AzurermNetworkManagerIpamPoolStaticCidr.ipamPoolId`,
  `VirtualNetworkIpAddressPool.id`.
- `AzurermNetworkManagerIpamPool`, `name`:
  `AzurermNetworkManagerIpamPool.parentPoolName`.
- `AzurermNetworkManagerNetworkGroup`, `id`:
  `AzurermNetworkManagerAdminRuleCollection.networkGroupIds`,
  `AzurermNetworkManagerRoutingRuleCollection.networkGroupIds`,
  `AzurermNetworkManagerStaticMember.networkGroupId`,
  `NetworkManagerConnectivityConfigurationAppliesToGroup.networkGroupId`.
- `AzurermNetworkManagerRoutingConfiguration`, `id`:
  `AzurermNetworkManagerRoutingRuleCollection.routingConfigurationId`.
- `AzurermNetworkManagerRoutingRuleCollection`, `id`:
  `AzurermNetworkManagerRoutingRule.ruleCollectionId`.
- `AzurermNetworkManagerSecurityAdminConfiguration`, `id`:
  `AzurermNetworkManagerAdminRuleCollection.securityAdminConfigurationId`.
- `AzurermNetworkManagerVerifierWorkspace`, `id`:
  `AzurermNetworkManagerVerifierWorkspaceReachabilityAnalysisIntent.verifierWorkspaceId`.
- `AzurermNetworkSecurityGroup`, `name`:
  `AzurermNetworkSecurityRule.networkSecurityGroupName`.
- `AzurermNetworkSecurityPerimeter`, `id`:
  `AzurermNetworkSecurityPerimeterProfile.networkSecurityPerimeterId`,
  `DataAzurermNetworkSecurityPerimeterProfile.networkSecurityPerimeterId`.
- `AzurermNetworkSecurityPerimeterProfile`, `id`:
  `AzurermNetworkSecurityPerimeterAccessRule.networkSecurityPerimeterProfileId`,
  `AzurermNetworkSecurityPerimeterAssociation.networkSecurityPerimeterProfileId`.
- `AzurermNetworkWatcher`, `id`:
  `AzurermNetworkConnectionMonitor.networkWatcherId`.
- `AzurermNetworkWatcher`, `name`:
  `AzurermNetworkWatcherFlowLog.networkWatcherName`.
- `AzurermPrivateDnsZone`, `id`:
  `PrivateEndpointPrivateDnsZoneGroup.privateDnsZoneIds`.
- `AzurermPrivateEndpoint`, `id`:
  `AzurermPrivateEndpointApplicationSecurityGroupAssociation.privateEndpointId`.
- `AzurermPublicIp`, `id`:
  `ApplicationGatewayFrontendIpConfiguration.publicIpAddressId`,
  `NetworkInterfaceIpConfiguration.publicIpAddressId`,
  `VirtualNetworkGatewayIpConfiguration.publicIpAddressId`.
- `AzurermPublicIpPrefix`, `id`: `AzurermPublicIp.publicIpPrefixId`.
- `AzurermRouteMap`, `id`: `PointToSiteVpnGatewayRoute.inboundRouteMapId`,
  `PointToSiteVpnGatewayRoute.outboundRouteMapId`.
- `AzurermSubnet`, `name`: `AzurermVirtualNetworkPeering.localSubnetNames`,
  `AzurermVirtualNetworkPeering.remoteSubnetNames`.
- `AzurermUserAssignedIdentity`, `id`:
  `ApplicationGatewayIdentity.identityIds`.
- `AzurermVirtualHub`, `id`: `AzurermPointToSiteVpnGateway.virtualHubId`.
- `AzurermVirtualNetwork`, `name`:
  `AzurermVirtualNetworkPeering.virtualNetworkName`.
- `AzurermVirtualNetworkGateway`, `id`:
  `AzurermVirtualNetworkGatewayConnection.peerVirtualNetworkGatewayId`,
  `AzurermVirtualNetworkGatewayConnection.virtualNetworkGatewayId`,
  `AzurermVirtualNetworkGatewayNatRule.virtualNetworkGatewayId`.
- `AzurermVirtualNetworkGatewayNatRule`, `id`:
  `AzurermVirtualNetworkGatewayConnection.egressNatRuleIds`,
  `AzurermVirtualNetworkGatewayConnection.ingressNatRuleIds`.
- `AzurermVpnServerConfiguration`, `id`:
  `AzurermPointToSiteVpnGateway.vpnServerConfigurationId`.
- `AzurermWebApplicationFirewallPolicy`, `id`:
  `ApplicationGatewayHttpListener.firewallPolicyId`,
  `ApplicationGatewayPathRule.firewallPolicyId`,
  `AzurermApplicationGateway.firewallPolicyId`,
  `AzurermApplicationLoadBalancerSecurityPolicy.webApplicationFirewallPolicyId`.

#### `terradart_azure/new_relic.dart`

- `AzurermNewRelicMonitor`, `id`: `AzurermNewRelicTagRule.monitorId`.

#### `terradart_azure/nginx.dart`

- `AzurermNginxDeployment`, `id`: `AzurermNginxApiKey.nginxDeploymentId`,
  `AzurermNginxCertificate.nginxDeploymentId`,
  `AzurermNginxConfiguration.nginxDeploymentId`,
  `DataAzurermNginxApiKey.nginxDeploymentId`,
  `DataAzurermNginxCertificate.nginxDeploymentId`,
  `DataAzurermNginxConfiguration.nginxDeploymentId`.
- `AzurermUserAssignedIdentity`, `id`: `NginxDeploymentIdentity.identityIds`.

#### `terradart_azure/notification.dart`

- `AzurermNotificationHub`, `name`:
  `AzurermNotificationHubAuthorizationRule.notificationHubName`.
- `AzurermNotificationHubNamespace`, `name`:
  `AzurermNotificationHub.namespaceName`,
  `AzurermNotificationHubAuthorizationRule.namespaceName`,
  `DataAzurermNotificationHub.namespaceName`.

#### `terradart_azure/oracle.dart`

- `AzurermOracleAutonomousDatabase`, `id`:
  `AzurermOracleAutonomousDatabaseBackup.autonomousDatabaseId`,
  `AzurermOracleAutonomousDatabaseCloneFromBackup.sourceAutonomousDatabaseId`,
  `AzurermOracleAutonomousDatabaseCloneFromDatabase.sourceAutonomousDatabaseId`,
  `AzurermOracleAutonomousDatabaseCrossRegionDisasterRecovery.sourceAutonomousDatabaseId`,
  `DataAzurermOracleAutonomousDatabaseBackup.autonomousDatabaseId`,
  `DataAzurermOracleAutonomousDatabaseBackups.autonomousDatabaseId`.
- `AzurermOracleCloudVmCluster`, `id`:
  `DataAzurermOracleDbNodes.cloudVmClusterId`.
- `AzurermOracleExadataInfrastructure`, `id`:
  `AzurermOracleCloudVmCluster.cloudExadataInfrastructureId`.
- `AzurermOracleExadataInfrastructure`, `name`:
  `DataAzurermOracleDbServers.cloudExadataInfrastructureName`.

#### `terradart_azure/palo_alto.dart`

- `AzurermKeyVaultCertificate`, `versionless_id`:
  `PaloAltoLocalRulestackCertificateSourceKeyVaultCertificateId.keyVaultCertificateId`.
- `AzurermPaloAltoLocalRulestack`, `id`:
  `AzurermPaloAltoLocalRulestackCertificate.rulestackId`,
  `AzurermPaloAltoLocalRulestackFqdnList.rulestackId`,
  `AzurermPaloAltoLocalRulestackPrefixList.rulestackId`,
  `AzurermPaloAltoLocalRulestackRule.rulestackId`,
  `AzurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestack.rulestackId`,
  `AzurermPaloAltoNextGenerationFirewallVirtualNetworkLocalRulestack.rulestackId`.
- `AzurermPaloAltoLocalRulestackCertificate`, `id`:
  `AzurermPaloAltoLocalRulestackOutboundTrustCertificateAssociation.certificateId`,
  `AzurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociation.certificateId`,
  `AzurermPaloAltoLocalRulestackRule.inspectionCertificateId`.
- `AzurermPaloAltoLocalRulestackFqdnList`, `id`:
  `PaloAltoLocalRulestackRuleDestination.localRulestackFqdnListIds`.
- `AzurermPaloAltoLocalRulestackPrefixList`, `id`:
  `PaloAltoLocalRulestackRuleDestination.localRulestackPrefixListIds`,
  `PaloAltoLocalRulestackRuleSource.localRulestackPrefixListIds`.
- `AzurermPaloAltoVirtualNetworkAppliance`, `id`:
  `PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile.networkVirtualApplianceId`,
  `PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile.networkVirtualApplianceId`,
  `PaloAltoNextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile.networkVirtualApplianceId`.
- `AzurermPublicIp`, `id`:
  `PaloAltoNextGenerationFirewallVirtualHubLocalRulestackFrontendConfig.publicIpAddressId`,
  `PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile.egressNatIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile.publicIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualHubPanoramaFrontendConfig.publicIpAddressId`,
  `PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile.egressNatIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile.publicIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualHubStrataCloudManagerFrontendConfig.publicIpAddressId`,
  `PaloAltoNextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile.egressNatIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile.publicIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkLocalRulestackFrontendConfig.publicIpAddressId`,
  `PaloAltoNextGenerationFirewallVirtualNetworkLocalRulestackNetworkProfile.egressNatIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkLocalRulestackNetworkProfile.publicIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkPanoramaFrontendConfig.publicIpAddressId`,
  `PaloAltoNextGenerationFirewallVirtualNetworkPanoramaNetworkProfile.egressNatIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkPanoramaNetworkProfile.publicIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerFrontendConfig.publicIpAddressId`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfile.egressNatIpAddressIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfile.publicIpAddressIds`.
- `AzurermUserAssignedIdentity`, `id`:
  `PaloAltoNextGenerationFirewallVirtualHubStrataCloudManagerIdentity.identityIds`,
  `PaloAltoNextGenerationFirewallVirtualNetworkStrataCloudManagerIdentity.identityIds`.
- `AzurermVirtualHub`, `id`:
  `AzurermPaloAltoVirtualNetworkAppliance.virtualHubId`,
  `PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile.virtualHubId`,
  `PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile.virtualHubId`,
  `PaloAltoNextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile.virtualHubId`.

#### `terradart_azure/pim.dart`

- `AzurermRoleDefinition`, `id`:
  `AzurermPimActiveRoleAssignment.roleDefinitionId`,
  `AzurermPimEligibleRoleAssignment.roleDefinitionId`.

#### `terradart_azure/policy.dart`

- `AzurermManagementGroup`, `id`: `AzurermPolicyDefinition.managementGroupId`.
- `AzurermPolicyDefinition`, `id`:
  `PolicySetDefinitionPolicyDefinitionReference.policyDefinitionId`.

#### `terradart_azure/postgresql.dart`

- `AzurermPostgresqlFlexibleServer`, `id`:
  `AzurermPostgresqlFlexibleServer.sourceServerId`,
  `AzurermPostgresqlFlexibleServerBackup.serverId`,
  `AzurermPostgresqlFlexibleServerConfiguration.serverId`,
  `AzurermPostgresqlFlexibleServerDatabase.serverId`,
  `AzurermPostgresqlFlexibleServerFirewallRule.serverId`,
  `AzurermPostgresqlFlexibleServerVirtualEndpoint.replicaServerId`,
  `AzurermPostgresqlFlexibleServerVirtualEndpoint.sourceServerId`.
- `AzurermPostgresqlFlexibleServer`, `name`:
  `AzurermPostgresqlFlexibleServerActiveDirectoryAdministrator.serverName`.
- `AzurermPrivateDnsZone`, `id`:
  `AzurermPostgresqlFlexibleServer.privateDnsZoneId`.
- `AzurermUserAssignedIdentity`, `id`:
  `PostgresqlFlexibleServerCustomerManagedKey.geoBackupUserAssignedIdentityId`,
  `PostgresqlFlexibleServerCustomerManagedKey.primaryUserAssignedIdentityId`,
  `PostgresqlFlexibleServerIdentity.identityIds`.

#### `terradart_azure/private_dns.dart`

- `AzurermPrivateDnsResolver`, `id`:
  `AzurermPrivateDnsResolverInboundEndpoint.privateDnsResolverId`,
  `AzurermPrivateDnsResolverOutboundEndpoint.privateDnsResolverId`,
  `DataAzurermPrivateDnsResolverInboundEndpoint.privateDnsResolverId`,
  `DataAzurermPrivateDnsResolverOutboundEndpoint.privateDnsResolverId`.
- `AzurermPrivateDnsResolverDnsForwardingRuleset`, `id`:
  `AzurermPrivateDnsResolverForwardingRule.dnsForwardingRulesetId`,
  `AzurermPrivateDnsResolverVirtualNetworkLink.dnsForwardingRulesetId`,
  `DataAzurermPrivateDnsResolverForwardingRule.dnsForwardingRulesetId`,
  `DataAzurermPrivateDnsResolverVirtualNetworkLink.dnsForwardingRulesetId`.
- `AzurermPrivateDnsResolverOutboundEndpoint`, `id`:
  `AzurermPrivateDnsResolverDnsForwardingRuleset.privateDnsResolverOutboundEndpointIds`.
- `AzurermPrivateDnsZone`, `id`: `AzurermPrivateDnsARecord.privateDnsZoneId`,
  `AzurermPrivateDnsAaaaRecord.privateDnsZoneId`,
  `AzurermPrivateDnsCnameRecord.privateDnsZoneId`,
  `AzurermPrivateDnsMxRecord.privateDnsZoneId`,
  `AzurermPrivateDnsPtrRecord.privateDnsZoneId`,
  `AzurermPrivateDnsSrvRecord.privateDnsZoneId`,
  `AzurermPrivateDnsTxtRecord.privateDnsZoneId`,
  `AzurermPrivateDnsZoneVirtualNetworkLink.privateDnsZoneId`.
- `AzurermPrivateDnsZone`, `name`: `DataAzurermPrivateDnsARecord.zoneName`,
  `DataAzurermPrivateDnsAaaaRecord.zoneName`,
  `DataAzurermPrivateDnsCnameRecord.zoneName`,
  `DataAzurermPrivateDnsMxRecord.zoneName`,
  `DataAzurermPrivateDnsPtrRecord.zoneName`,
  `DataAzurermPrivateDnsSoaRecord.zoneName`,
  `DataAzurermPrivateDnsSrvRecord.zoneName`,
  `DataAzurermPrivateDnsTxtRecord.zoneName`,
  `DataAzurermPrivateDnsZoneVirtualNetworkLink.privateDnsZoneName`.

#### `terradart_azure/purview.dart`

- `AzurermUserAssignedIdentity`, `id`: `PurviewAccountIdentity.identityIds`.

#### `terradart_azure/recovery.dart`

- `AzurermDataProtectionResourceGuard`, `id`:
  `AzurermRecoveryServicesVaultResourceGuardAssociation.resourceGuardId`.
- `AzurermKeyVaultKey`, `id`: `RecoveryServicesVaultEncryption.keyId`.
- `AzurermRecoveryServicesVault`, `id`:
  `AzurermRecoveryServicesVaultResourceGuardAssociation.vaultId`.
- `AzurermUserAssignedIdentity`, `id`:
  `RecoveryServicesVaultEncryption.userAssignedIdentityId`,
  `RecoveryServicesVaultIdentity.identityIds`.

#### `terradart_azure/redhat.dart`

- `AzurermDiskEncryptionSet`, `id`:
  `RedhatOpenshiftClusterMainProfile.diskEncryptionSetId`,
  `RedhatOpenshiftClusterWorkerProfile.diskEncryptionSetId`.
- `AzurermUserAssignedIdentity`, `id`:
  `RedhatOpenshiftClusterIdentity.identityIds`,
  `RedhatOpenshiftClusterPlatformWorkloadIdentity.identityId`.

#### `terradart_azure/redis.dart`

- `AzurermRedisCache`, `id`: `AzurermRedisCacheAccessPolicy.redisCacheId`,
  `AzurermRedisCacheAccessPolicyAssignment.redisCacheId`,
  `AzurermRedisLinkedServer.linkedRedisCacheId`.
- `AzurermRedisCache`, `name`: `AzurermRedisFirewallRule.redisCacheName`,
  `AzurermRedisLinkedServer.targetRedisCacheName`.
- `AzurermRedisCacheAccessPolicy`, `name`:
  `AzurermRedisCacheAccessPolicyAssignment.accessPolicyName`.
- `AzurermUserAssignedIdentity`, `id`: `RedisCacheIdentity.identityIds`.

#### `terradart_azure/relay.dart`

- `AzurermRelayHybridConnection`, `name`:
  `AzurermRelayHybridConnectionAuthorizationRule.hybridConnectionName`.
- `AzurermRelayNamespace`, `name`:
  `AzurermRelayHybridConnection.relayNamespaceName`,
  `AzurermRelayHybridConnectionAuthorizationRule.namespaceName`,
  `AzurermRelayNamespaceAuthorizationRule.namespaceName`.

#### `terradart_azure/resource.dart`

- `AzurermManagementGroup`, `id`:
  `AzurermResourceManagementPrivateLinkAssociation.managementGroupId`.
- `AzurermResourceGroup`, `id`:
  `AzurermResourceGroupCostManagementExport.resourceGroupId`,
  `AzurermResourceGroupCostManagementView.resourceGroupId`,
  `AzurermResourceGroupPolicyAssignment.resourceGroupId`,
  `AzurermResourceGroupPolicyExemption.resourceGroupId`,
  `AzurermResourceGroupPolicyRemediation.resourceGroupId`.
- `AzurermResourceGroupPolicyAssignment`, `id`:
  `AzurermResourceGroupPolicyExemption.policyAssignmentId`,
  `AzurermResourceGroupPolicyRemediation.policyAssignmentId`.
- `AzurermResourceManagementPrivateLink`, `id`:
  `AzurermResourceManagementPrivateLinkAssociation.resourceManagementPrivateLinkId`.
- `AzurermResourcePolicyAssignment`, `id`:
  `AzurermResourcePolicyExemption.policyAssignmentId`.
- `AzurermStorageAccount`, `name`:
  `ResourceDeploymentScriptAzureCliStorageAccount.name`,
  `ResourceDeploymentScriptAzurePowerShellStorageAccount.name`.
- `AzurermStorageContainer`, `id`:
  `ResourceGroupCostManagementExportDataStorageLocation.containerId`.
- `AzurermUserAssignedIdentity`, `id`:
  `ResourceDeploymentScriptAzureCliIdentity.identityIds`,
  `ResourceDeploymentScriptAzurePowerShellIdentity.identityIds`,
  `ResourceGroupPolicyAssignmentIdentity.identityIds`,
  `ResourcePolicyAssignmentIdentity.identityIds`.

#### `terradart_azure/role.dart`

- `AzurermRoleDefinition`, `id`:
  `AzurermRoleManagementPolicy.roleDefinitionId`,
  `DataAzurermRoleManagementPolicy.roleDefinitionId`.
- `AzurermRoleDefinition`, `name`:
  `RoleAssignmentRoleDefinitionName.roleDefinitionName`.

#### `terradart_azure/route.dart`

- `AzurermPublicIp`, `id`: `AzurermRouteServer.publicIpAddressId`.
- `AzurermRouteServer`, `id`: `AzurermRouteServerBgpConnection.routeServerId`.
- `AzurermRouteTable`, `name`: `AzurermRoute.routeTableName`.
- `AzurermVirtualHub`, `id`: `AzurermRouteMap.virtualHubId`.

#### `terradart_azure/search.dart`

- `AzurermKeyVaultKey`, `id`:
  `SearchServiceDatasourceBlobEncryptionKey.keyVaultKeyId`.
- `AzurermSearchService`, `endpoint`:
  `AzurermSearchServiceDatasourceBlob.searchServiceEndpoint`.
- `AzurermSearchService`, `id`:
  `AzurermSearchSharedPrivateLinkService.searchServiceId`.
- `AzurermStorageContainer`, `name`:
  `AzurermSearchServiceDatasourceBlob.containerName`.
- `AzurermUserAssignedIdentity`, `id`: `SearchServiceIdentity.identityIds`.

#### `terradart_azure/security.dart`

- `AzurermEventgridTopic`, `id`:
  `AzurermSecurityCenterStorageDefender.scanResultsEventGridTopicId`.
- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermSecurityCenterWorkspace.workspaceId`.
- `AzurermSecurityCenterAssessmentPolicy`, `id`:
  `AzurermSecurityCenterAssessment.assessmentPolicyId`.

#### `terradart_azure/sentinel.dart`

- `AzurermLogAnalyticsWorkspace`, `id`:
  `AzurermSentinelAlertRuleAnomalyBuiltIn.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleAnomalyDuplicate.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleFusion.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleMachineLearningBehaviorAnalytics.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleMsSecurityIncident.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleNrt.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleScheduled.logAnalyticsWorkspaceId`,
  `AzurermSentinelAlertRuleThreatIntelligence.logAnalyticsWorkspaceId`,
  `AzurermSentinelAutomationRule.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorAwsCloudTrail.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorAwsS3.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorAzureActiveDirectory.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorAzureAdvancedThreatProtection.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorAzureSecurityCenter.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorDynamics365.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorIot.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorMicrosoftCloudAppSecurity.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorMicrosoftDefenderAdvancedThreatProtection.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorMicrosoftThreatIntelligence.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorMicrosoftThreatProtection.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorOffice365.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorOffice365Project.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorOfficeAtp.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorOfficeIrm.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorOfficePowerBi.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorThreatIntelligence.logAnalyticsWorkspaceId`,
  `AzurermSentinelDataConnectorThreatIntelligenceTaxii.logAnalyticsWorkspaceId`,
  `AzurermSentinelLogAnalyticsWorkspaceOnboarding.workspaceId`,
  `AzurermSentinelMetadata.workspaceId`,
  `AzurermSentinelThreatIntelligenceIndicator.workspaceId`,
  `AzurermSentinelWatchlist.logAnalyticsWorkspaceId`,
  `DataAzurermSentinelAlertRule.logAnalyticsWorkspaceId`,
  `DataAzurermSentinelAlertRuleAnomaly.logAnalyticsWorkspaceId`,
  `DataAzurermSentinelAlertRuleTemplate.logAnalyticsWorkspaceId`.
- `AzurermLogicAppWorkflow`, `id`:
  `SentinelAutomationRuleActionPlaybook.logicAppId`.
- `AzurermSentinelWatchlist`, `id`: `AzurermSentinelWatchlistItem.watchlistId`.

#### `terradart_azure/service_fabric.dart`

- `AzurermStorageAccount`, `primary_blob_endpoint`:
  `ServiceFabricClusterDiagnosticsConfig.blobEndpoint`.
- `AzurermStorageAccount`, `primary_queue_endpoint`:
  `ServiceFabricClusterDiagnosticsConfig.queueEndpoint`.
- `AzurermStorageAccount`, `primary_table_endpoint`:
  `ServiceFabricClusterDiagnosticsConfig.tableEndpoint`.

#### `terradart_azure/servicebus.dart`

- `AzurermKeyVaultKey`, `id`:
  `AzurermServicebusNamespaceCustomerManagedKey.keyVaultKeyId`,
  `ServicebusNamespaceCustomerManagedKey.keyVaultKeyId`.
- `AzurermServicebusNamespace`, `id`:
  `AzurermServicebusNamespaceAuthorizationRule.namespaceId`,
  `AzurermServicebusNamespaceCustomerManagedKey.namespaceId`,
  `AzurermServicebusNamespaceDisasterRecoveryConfig.partnerNamespaceId`,
  `AzurermServicebusNamespaceDisasterRecoveryConfig.primaryNamespaceId`,
  `AzurermServicebusQueue.namespaceId`, `AzurermServicebusTopic.namespaceId`,
  `DataAzurermServicebusNamespaceAuthorizationRule.namespaceId`,
  `DataAzurermServicebusNamespaceDisasterRecoveryConfig.namespaceId`,
  `DataAzurermServicebusQueue.namespaceId`,
  `DataAzurermServicebusTopic.namespaceId`.
- `AzurermServicebusNamespace`, `name`:
  `DataAzurermServicebusQueueAuthorizationRule.namespaceName`.
- `AzurermServicebusNamespaceAuthorizationRule`, `id`:
  `AzurermServicebusNamespaceDisasterRecoveryConfig.aliasAuthorizationRuleId`,
  `DataAzurermServicebusNamespaceDisasterRecoveryConfig.aliasAuthorizationRuleId`.
- `AzurermServicebusQueue`, `id`:
  `AzurermServicebusQueueAuthorizationRule.queueId`,
  `DataAzurermServicebusQueueAuthorizationRule.queueId`.
- `AzurermServicebusQueue`, `name`:
  `DataAzurermServicebusQueueAuthorizationRule.queueName`.
- `AzurermServicebusSubscription`, `id`:
  `AzurermServicebusSubscriptionRule.subscriptionId`.
- `AzurermServicebusTopic`, `id`: `AzurermServicebusSubscription.topicId`,
  `AzurermServicebusTopicAuthorizationRule.topicId`,
  `DataAzurermServicebusSubscription.topicId`,
  `DataAzurermServicebusTopicAuthorizationRule.topicId`.
- `AzurermUserAssignedIdentity`, `id`:
  `ServicebusNamespaceCustomerManagedKey.identityId`,
  `ServicebusNamespaceIdentity.identityIds`.

#### `terradart_azure/signalr.dart`

- `AzurermKeyVaultCertificate`, `id`:
  `AzurermSignalrServiceCustomCertificate.customCertificateId`.
- `AzurermPrivateEndpoint`, `id`: `SignalrServiceNetworkAclPrivateEndpoint.id`.
- `AzurermSignalrService`, `id`:
  `AzurermSignalrServiceCustomCertificate.signalrServiceId`,
  `AzurermSignalrServiceCustomDomain.signalrServiceId`,
  `AzurermSignalrServiceNetworkAcl.signalrServiceId`,
  `AzurermSignalrSharedPrivateLinkResource.signalrServiceId`.
- `AzurermSignalrServiceCustomCertificate`, `id`:
  `AzurermSignalrServiceCustomDomain.signalrCustomCertificateId`.
- `AzurermUserAssignedIdentity`, `client_id`:
  `SignalrServiceUpstreamEndpoint.userAssignedIdentityId`.
- `AzurermUserAssignedIdentity`, `id`: `SignalrServiceIdentity.identityIds`.

#### `terradart_azure/site_recovery.dart`

- `AzurermAutomationAccount`, `id`:
  `SiteRecoveryProtectionContainerMappingAutomaticUpdate.automationAccountId`.
- `AzurermAvailabilitySet`, `id`:
  `SiteRecoveryReplicatedVmTargetAvailabilitySetId.targetAvailabilitySetId`.
- `AzurermCapacityReservationGroup`, `id`:
  `AzurermSiteRecoveryReplicatedVm.targetCapacityReservationGroupId`.
- `AzurermProximityPlacementGroup`, `id`:
  `AzurermSiteRecoveryReplicatedVm.targetProximityPlacementGroupId`.
- `AzurermRecoveryServicesVault`, `id`:
  `AzurermSiteRecoveryHypervNetworkMapping.recoveryVaultId`,
  `AzurermSiteRecoveryHypervReplicationPolicy.recoveryVaultId`,
  `AzurermSiteRecoveryReplicationRecoveryPlan.recoveryVaultId`,
  `AzurermSiteRecoveryServicesVaultHypervSite.recoveryVaultId`,
  `AzurermSiteRecoveryVmwareReplicatedVm.recoveryVaultId`,
  `AzurermSiteRecoveryVmwareReplicationPolicy.recoveryVaultId`,
  `AzurermSiteRecoveryVmwareReplicationPolicyAssociation.recoveryVaultId`,
  `DataAzurermSiteRecoveryReplicationRecoveryPlan.recoveryVaultId`.
- `AzurermRecoveryServicesVault`, `name`:
  `AzurermSiteRecoveryFabric.recoveryVaultName`,
  `AzurermSiteRecoveryNetworkMapping.recoveryVaultName`,
  `AzurermSiteRecoveryProtectionContainer.recoveryVaultName`,
  `AzurermSiteRecoveryProtectionContainerMapping.recoveryVaultName`,
  `AzurermSiteRecoveryReplicatedVm.recoveryVaultName`,
  `AzurermSiteRecoveryReplicationPolicy.recoveryVaultName`,
  `DataAzurermSiteRecoveryFabric.recoveryVaultName`,
  `DataAzurermSiteRecoveryProtectionContainer.recoveryVaultName`,
  `DataAzurermSiteRecoveryReplicationPolicy.recoveryVaultName`.
- `AzurermResourceGroup`, `id`:
  `AzurermSiteRecoveryReplicatedVm.targetResourceGroupId`,
  `AzurermSiteRecoveryVmwareReplicatedVm.targetResourceGroupId`.
- `AzurermSiteRecoveryFabric`, `id`:
  `AzurermSiteRecoveryReplicatedVm.targetRecoveryFabricId`,
  `AzurermSiteRecoveryReplicationRecoveryPlan.sourceRecoveryFabricId`,
  `AzurermSiteRecoveryReplicationRecoveryPlan.targetRecoveryFabricId`.
- `AzurermSiteRecoveryFabric`, `name`:
  `AzurermSiteRecoveryNetworkMapping.sourceRecoveryFabricName`,
  `AzurermSiteRecoveryNetworkMapping.targetRecoveryFabricName`,
  `AzurermSiteRecoveryProtectionContainer.recoveryFabricName`,
  `AzurermSiteRecoveryProtectionContainerMapping.recoveryFabricName`,
  `AzurermSiteRecoveryReplicatedVm.sourceRecoveryFabricName`,
  `DataAzurermSiteRecoveryProtectionContainer.recoveryFabricName`.
- `AzurermSiteRecoveryHypervReplicationPolicy`, `id`:
  `AzurermSiteRecoveryHypervReplicationPolicyAssociation.policyId`.
- `AzurermSiteRecoveryProtectionContainer`, `id`:
  `AzurermSiteRecoveryProtectionContainerMapping.recoveryTargetProtectionContainerId`,
  `AzurermSiteRecoveryReplicatedVm.targetRecoveryProtectionContainerId`.
- `AzurermSiteRecoveryProtectionContainer`, `name`:
  `AzurermSiteRecoveryProtectionContainerMapping.recoverySourceProtectionContainerName`,
  `AzurermSiteRecoveryReplicatedVm.sourceRecoveryProtectionContainerName`.
- `AzurermSiteRecoveryReplicatedVm`, `id`:
  `SiteRecoveryReplicationRecoveryPlanBootRecoveryGroup.replicatedProtectedItems`.
- `AzurermSiteRecoveryReplicationPolicy`, `id`:
  `AzurermSiteRecoveryProtectionContainerMapping.recoveryReplicationPolicyId`,
  `AzurermSiteRecoveryReplicatedVm.recoveryReplicationPolicyId`.
- `AzurermSiteRecoveryServicesVaultHypervSite`, `id`:
  `AzurermSiteRecoveryHypervReplicationPolicyAssociation.hypervSiteId`.
- `AzurermSiteRecoveryVmwareReplicationPolicy`, `id`:
  `AzurermSiteRecoveryVmwareReplicatedVm.recoveryReplicationPolicyId`,
  `AzurermSiteRecoveryVmwareReplicationPolicyAssociation.policyId`.
- `AzurermStorageAccount`, `id`:
  `AzurermSiteRecoveryReplicatedVm.targetBootDiagnosticStorageAccountId`,
  `AzurermSiteRecoveryVmwareReplicatedVm.targetBootDiagnosticsStorageAccountId`,
  `SiteRecoveryVmwareReplicatedVmDiskReplicationDefaults.defaultLogStorageAccountId`.
- `AzurermSubnet`, `name`:
  `SiteRecoveryVmwareReplicatedVmNetworkInterface.targetSubnetName`,
  `SiteRecoveryVmwareReplicatedVmNetworkInterface.testSubnetName`.
- `AzurermVirtualNetwork`, `id`:
  `AzurermSiteRecoveryHypervNetworkMapping.targetNetworkId`,
  `AzurermSiteRecoveryNetworkMapping.sourceNetworkId`,
  `AzurermSiteRecoveryNetworkMapping.targetNetworkId`,
  `AzurermSiteRecoveryReplicatedVm.targetNetworkId`,
  `AzurermSiteRecoveryReplicatedVm.testNetworkId`,
  `AzurermSiteRecoveryVmwareReplicatedVm.targetNetworkId`.

#### `terradart_azure/spring_cloud.dart`

- `AzurermCosmosdbAccount`, `id`:
  `AzurermSpringCloudAppCosmosdbAssociation.cosmosdbAccountId`.
- `AzurermCosmosdbCassandraKeyspace`, `name`:
  `AzurermSpringCloudAppCosmosdbAssociation.cosmosdbCassandraKeyspaceName`.
- `AzurermCosmosdbGremlinDatabase`, `name`:
  `AzurermSpringCloudAppCosmosdbAssociation.cosmosdbGremlinDatabaseName`.
- `AzurermCosmosdbGremlinGraph`, `name`:
  `AzurermSpringCloudAppCosmosdbAssociation.cosmosdbGremlinGraphName`.
- `AzurermCosmosdbMongoDatabase`, `name`:
  `AzurermSpringCloudAppCosmosdbAssociation.cosmosdbMongoDatabaseName`.
- `AzurermCosmosdbSqlDatabase`, `name`:
  `AzurermSpringCloudAppCosmosdbAssociation.cosmosdbSqlDatabaseName`.
- `AzurermKeyVaultCertificate`, `id`:
  `AzurermSpringCloudCertificate.keyVaultCertificateId`.
- `AzurermMysqlFlexibleDatabase`, `name`:
  `AzurermSpringCloudAppMysqlAssociation.databaseName`.
- `AzurermMysqlFlexibleServer`, `id`:
  `AzurermSpringCloudAppMysqlAssociation.mysqlServerId`.
- `AzurermRedisCache`, `id`:
  `AzurermSpringCloudAppRedisAssociation.redisCacheId`.
- `AzurermSpringCloudAccelerator`, `id`:
  `AzurermSpringCloudCustomizedAccelerator.springCloudAcceleratorId`.
- `AzurermSpringCloudApiPortal`, `id`:
  `AzurermSpringCloudApiPortalCustomDomain.springCloudApiPortalId`.
- `AzurermSpringCloudApp`, `id`:
  `AzurermSpringCloudActiveDeployment.springCloudAppId`,
  `AzurermSpringCloudAppCosmosdbAssociation.springCloudAppId`,
  `AzurermSpringCloudAppMysqlAssociation.springCloudAppId`,
  `AzurermSpringCloudAppRedisAssociation.springCloudAppId`,
  `AzurermSpringCloudBuildDeployment.springCloudAppId`,
  `AzurermSpringCloudContainerDeployment.springCloudAppId`,
  `AzurermSpringCloudCustomDomain.springCloudAppId`,
  `AzurermSpringCloudGatewayRouteConfig.springCloudAppId`,
  `AzurermSpringCloudJavaDeployment.springCloudAppId`.
- `AzurermSpringCloudBuilder`, `id`:
  `AzurermSpringCloudBuildPackBinding.springCloudBuilderId`.
- `AzurermSpringCloudCertificate`, `id`:
  `SpringCloudConfigurationServiceRepository.caCertificateId`,
  `SpringCloudCustomizedAcceleratorGitRepository.caCertificateId`,
  `SpringCloudGatewayClientAuthorization.certificateIds`.
- `AzurermSpringCloudCertificate`, `name`:
  `AzurermSpringCloudCustomDomain.certificateName`.
- `AzurermSpringCloudGateway`, `id`: `AzurermSpringCloudApiPortal.gatewayIds`,
  `AzurermSpringCloudGatewayCustomDomain.springCloudGatewayId`,
  `AzurermSpringCloudGatewayRouteConfig.springCloudGatewayId`.
- `AzurermSpringCloudService`, `id`:
  `AzurermSpringCloudAccelerator.springCloudServiceId`,
  `AzurermSpringCloudApiPortal.springCloudServiceId`,
  `AzurermSpringCloudAppDynamicsApplicationPerformanceMonitoring.springCloudServiceId`,
  `AzurermSpringCloudApplicationInsightsApplicationPerformanceMonitoring.springCloudServiceId`,
  `AzurermSpringCloudApplicationLiveView.springCloudServiceId`,
  `AzurermSpringCloudBuilder.springCloudServiceId`,
  `AzurermSpringCloudConfigurationService.springCloudServiceId`,
  `AzurermSpringCloudDevToolPortal.springCloudServiceId`,
  `AzurermSpringCloudDynatraceApplicationPerformanceMonitoring.springCloudServiceId`,
  `AzurermSpringCloudElasticApplicationPerformanceMonitoring.springCloudServiceId`,
  `AzurermSpringCloudGateway.springCloudServiceId`,
  `AzurermSpringCloudNewRelicApplicationPerformanceMonitoring.springCloudServiceId`,
  `AzurermSpringCloudStorage.springCloudServiceId`.
- `AzurermSpringCloudService`, `name`: `AzurermSpringCloudApp.serviceName`,
  `AzurermSpringCloudCertificate.serviceName`,
  `DataAzurermSpringCloudApp.serviceName`.
- `AzurermUserAssignedIdentity`, `id`: `SpringCloudAppIdentity.identityIds`.

#### `terradart_azure/stack_hci.dart`

- `AzurermAutomanageConfiguration`, `id`:
  `AzurermStackHciCluster.automanageConfigurationId`.
- `AzurermKeyVault`, `vault_uri`:
  `StackHciDeploymentSettingScaleUnit.secretsLocation`.
- `AzurermStackHciCluster`, `id`:
  `AzurermStackHciDeploymentSetting.stackHciClusterId`.
- `AzurermStackHciCluster`, `name`: `StackHciDeploymentSettingCluster.name`.
- `AzurermStackHciLogicalNetwork`, `id`:
  `StackHciNetworkInterfaceIpConfiguration.subnetId`.
- `AzurermStackHciStoragePath`, `id`:
  `AzurermStackHciMarketplaceGalleryImage.storagePathId`,
  `AzurermStackHciVirtualHardDisk.storagePathId`.
- `AzurermStorageAccount`, `name`:
  `StackHciDeploymentSettingCluster.cloudAccountName`.

#### `terradart_azure/static_web_app.dart`

- `AzurermStaticWebApp`, `id`:
  `AzurermStaticWebAppCustomDomain.staticWebAppId`,
  `AzurermStaticWebAppFunctionAppRegistration.staticWebAppId`.
- `AzurermUserAssignedIdentity`, `id`: `StaticWebAppIdentity.identityIds`.

#### `terradart_azure/storage.dart`

- `AzurermArcMachine`, `id`: `AzurermStorageMoverAgent.arcVirtualMachineId`.
- `AzurermResourceGroup`, `id`:
  `AzurermStorageDiscoveryWorkspace.workspaceRoots`.
- `AzurermStorageAccount`, `id`:
  `AzurermStorageObjectReplication.destinationStorageAccountId`,
  `AzurermStorageObjectReplication.sourceStorageAccountId`.
- `AzurermStorageContainer`, `id`: `AzurermStorageBlob.storageContainerId`,
  `AzurermStorageContainerImmutabilityPolicy.storageContainerResourceManagerId`,
  `DataAzurermStorageBlob.storageContainerId`.
- `AzurermStorageContainer`, `name`:
  `AzurermStorageMoverTargetEndpoint.storageContainerName`,
  `DataAzurermStorageAccountBlobContainerSas.containerName`,
  `StorageBlobInventoryPolicyRules.storageContainerName`,
  `StorageObjectReplicationRules.destinationContainerName`,
  `StorageObjectReplicationRules.sourceContainerName`.
- `AzurermStorageDataLakeGen2Filesystem`, `name`:
  `AzurermStorageDataLakeGen2Path.filesystemName`.
- `AzurermStorageEncryptionScope`, `name`:
  `AzurermStorageBlob.encryptionScope`,
  `AzurermStorageContainer.defaultEncryptionScope`,
  `AzurermStorageDataLakeGen2Filesystem.defaultEncryptionScope`.
- `AzurermStorageMover`, `id`: `AzurermStorageMoverAgent.storageMoverId`,
  `AzurermStorageMoverProject.storageMoverId`,
  `AzurermStorageMoverSourceEndpoint.storageMoverId`,
  `AzurermStorageMoverTargetEndpoint.storageMoverId`.
- `AzurermStorageMoverAgent`, `name`:
  `AzurermStorageMoverJobDefinition.agentName`.
- `AzurermStorageMoverProject`, `id`:
  `AzurermStorageMoverJobDefinition.storageMoverProjectId`.
- `AzurermStorageMoverSourceEndpoint`, `name`:
  `AzurermStorageMoverJobDefinition.sourceName`.
- `AzurermStorageMoverTargetEndpoint`, `name`:
  `AzurermStorageMoverJobDefinition.targetName`.
- `AzurermStorageShare`, `name`:
  `AzurermStorageSyncCloudEndpoint.fileShareName`.
- `AzurermStorageShareDirectory`, `name`: `AzurermStorageShareFile.path`.
- `AzurermStorageSync`, `id`: `AzurermStorageSyncGroup.storageSyncId`,
  `DataAzurermStorageSyncGroup.storageSyncId`.
- `AzurermStorageSyncGroup`, `id`:
  `AzurermStorageSyncCloudEndpoint.storageSyncGroupId`,
  `AzurermStorageSyncServerEndpoint.storageSyncGroupId`.
- `AzurermStorageTable`, `id`: `AzurermStorageTableEntity.storageTableId`,
  `DataAzurermStorageTableEntities.storageTableId`,
  `DataAzurermStorageTableEntity.storageTableId`.
- `AzurermUserAssignedIdentity`, `id`:
  `AzurermStorageAccountCustomerManagedKey.userAssignedIdentityId`,
  `StorageAccountCustomerManagedKey.userAssignedIdentityId`,
  `StorageAccountIdentity.identityIds`.

#### `terradart_azure/stream_analytics.dart`

- `AzurermCosmosdbSqlContainer`, `name`:
  `AzurermStreamAnalyticsOutputCosmosdb.containerName`.
- `AzurermCosmosdbSqlDatabase`, `id`:
  `AzurermStreamAnalyticsOutputCosmosdb.cosmosdbSqlDatabaseId`.
- `AzurermEventhub`, `name`:
  `AzurermStreamAnalyticsOutputEventhub.eventhubName`,
  `AzurermStreamAnalyticsStreamInputEventhub.eventhubName`,
  `AzurermStreamAnalyticsStreamInputEventhubV2.eventhubName`.
- `AzurermEventhubConsumerGroup`, `name`:
  `AzurermStreamAnalyticsStreamInputEventhub.eventhubConsumerGroupName`,
  `AzurermStreamAnalyticsStreamInputEventhubV2.eventhubConsumerGroupName`.
- `AzurermEventhubNamespace`, `name`:
  `AzurermStreamAnalyticsOutputEventhub.servicebusNamespace`,
  `AzurermStreamAnalyticsStreamInputEventhub.servicebusNamespace`,
  `AzurermStreamAnalyticsStreamInputEventhubV2.servicebusNamespace`.
- `AzurermIothub`, `name`:
  `AzurermStreamAnalyticsStreamInputIothub.iothubNamespace`.
- `AzurermMssqlDatabase`, `name`: `AzurermStreamAnalyticsOutputMssql.database`,
  `AzurermStreamAnalyticsReferenceInputMssql.database`.
- `AzurermServicebusNamespace`, `name`:
  `AzurermStreamAnalyticsOutputServicebusQueue.servicebusNamespace`,
  `AzurermStreamAnalyticsOutputServicebusTopic.servicebusNamespace`.
- `AzurermServicebusQueue`, `name`:
  `AzurermStreamAnalyticsOutputServicebusQueue.queueName`.
- `AzurermServicebusTopic`, `name`:
  `AzurermStreamAnalyticsOutputServicebusTopic.topicName`.
- `AzurermStorageAccount`, `name`:
  `StreamAnalyticsJobStorageAccount.accountName`.
- `AzurermStorageContainer`, `name`:
  `AzurermStreamAnalyticsOutputBlob.storageContainerName`,
  `AzurermStreamAnalyticsReferenceInputBlob.storageContainerName`,
  `AzurermStreamAnalyticsStreamInputBlob.storageContainerName`.
- `AzurermStorageTable`, `name`: `AzurermStreamAnalyticsOutputTable.table`.
- `AzurermStreamAnalyticsCluster`, `id`:
  `AzurermStreamAnalyticsJob.streamAnalyticsClusterId`.
- `AzurermStreamAnalyticsCluster`, `name`:
  `AzurermStreamAnalyticsManagedPrivateEndpoint.streamAnalyticsClusterName`.
- `AzurermStreamAnalyticsJob`, `id`:
  `AzurermStreamAnalyticsFunctionJavascriptUda.streamAnalyticsJobId`,
  `AzurermStreamAnalyticsJobSchedule.streamAnalyticsJobId`,
  `AzurermStreamAnalyticsJobStorageAccount.streamAnalyticsJobId`,
  `AzurermStreamAnalyticsOutputCosmosdb.streamAnalyticsJobId`,
  `AzurermStreamAnalyticsOutputPowerbi.streamAnalyticsJobId`,
  `AzurermStreamAnalyticsStreamInputEventhubV2.streamAnalyticsJobId`.
- `AzurermStreamAnalyticsJob`, `name`:
  `AzurermStreamAnalyticsFunctionJavascriptUdf.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputBlob.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputEventhub.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputFunction.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputMssql.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputServicebusQueue.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputServicebusTopic.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputSynapse.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsOutputTable.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsReferenceInputBlob.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsReferenceInputMssql.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsStreamInputBlob.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsStreamInputEventhub.streamAnalyticsJobName`,
  `AzurermStreamAnalyticsStreamInputIothub.streamAnalyticsJobName`.
- `AzurermUserAssignedIdentity`, `id`:
  `StreamAnalyticsJobIdentity.identityIds`.

#### `terradart_azure/subnet.dart`

- `AzurermNatGateway`, `id`: `AzurermSubnetNatGatewayAssociation.natGatewayId`.
- `AzurermNetworkManagerIpamPool`, `id`: `SubnetIpAddressPool.id`.
- `AzurermNetworkSecurityGroup`, `id`:
  `AzurermSubnet.networkSecurityGroupIdWo`.
- `AzurermRouteTable`, `id`: `AzurermSubnet.routeTableIdWo`,
  `AzurermSubnetRouteTableAssociation.routeTableId`.
- `AzurermSubnetServiceEndpointStoragePolicy`, `id`:
  `AzurermSubnet.serviceEndpointPolicyIds`.
- `AzurermVirtualNetwork`, `name`: `AzurermSubnet.virtualNetworkName`,
  `DataAzurermSubnet.virtualNetworkName`.

#### `terradart_azure/subscription.dart`

- `AzurermStorageContainer`, `id`:
  `SubscriptionCostManagementExportDataStorageLocation.containerId`.
- `AzurermSubscriptionPolicyAssignment`, `id`:
  `AzurermSubscriptionPolicyExemption.policyAssignmentId`,
  `AzurermSubscriptionPolicyRemediation.policyAssignmentId`.
- `AzurermUserAssignedIdentity`, `id`:
  `SubscriptionPolicyAssignmentIdentity.identityIds`.

#### `terradart_azure/synapse.dart`

- `AzurermKeyVaultKey`, `versionless_id`:
  `AzurermSynapseWorkspaceKey.customerManagedKeyVersionlessId`,
  `SynapseWorkspaceCustomerManagedKey.keyVersionlessId`.
- `AzurermPurviewAccount`, `id`: `AzurermSynapseWorkspace.purviewId`.
- `AzurermStorageAccount`, `primary_blob_endpoint`:
  `AzurermSynapseSqlPoolExtendedAuditingPolicy.storageEndpoint`,
  `AzurermSynapseSqlPoolSecurityAlertPolicy.storageEndpoint`,
  `AzurermSynapseWorkspaceExtendedAuditingPolicy.storageEndpoint`,
  `AzurermSynapseWorkspaceSecurityAlertPolicy.storageEndpoint`.
- `AzurermStorageDataLakeGen2Filesystem`, `id`:
  `AzurermSynapseWorkspace.storageDataLakeGen2FilesystemId`.
- `AzurermSynapseSparkPool`, `id`:
  `SynapseRoleAssignmentSynapseSparkPoolId.synapseSparkPoolId`.
- `AzurermSynapseSqlPool`, `id`:
  `AzurermSynapseSqlPoolExtendedAuditingPolicy.sqlPoolId`,
  `AzurermSynapseSqlPoolSecurityAlertPolicy.sqlPoolId`,
  `AzurermSynapseSqlPoolWorkloadGroup.sqlPoolId`.
- `AzurermSynapseSqlPoolSecurityAlertPolicy`, `id`:
  `AzurermSynapseSqlPoolVulnerabilityAssessment.sqlPoolSecurityAlertPolicyId`.
- `AzurermSynapseSqlPoolVulnerabilityAssessment`, `id`:
  `AzurermSynapseSqlPoolVulnerabilityAssessmentBaseline.sqlPoolVulnerabilityAssessmentId`.
- `AzurermSynapseSqlPoolWorkloadGroup`, `id`:
  `AzurermSynapseSqlPoolWorkloadClassifier.workloadGroupId`.
- `AzurermSynapseWorkspace`, `id`:
  `AzurermSynapseFirewallRule.synapseWorkspaceId`,
  `AzurermSynapseIntegrationRuntimeAzure.synapseWorkspaceId`,
  `AzurermSynapseIntegrationRuntimeSelfHosted.synapseWorkspaceId`,
  `AzurermSynapseLinkedService.synapseWorkspaceId`,
  `AzurermSynapseManagedPrivateEndpoint.synapseWorkspaceId`,
  `AzurermSynapseSparkPool.synapseWorkspaceId`,
  `AzurermSynapseSqlPool.synapseWorkspaceId`,
  `AzurermSynapseWorkspaceAadAdmin.synapseWorkspaceId`,
  `AzurermSynapseWorkspaceExtendedAuditingPolicy.synapseWorkspaceId`,
  `AzurermSynapseWorkspaceKey.synapseWorkspaceId`,
  `AzurermSynapseWorkspaceSecurityAlertPolicy.synapseWorkspaceId`,
  `AzurermSynapseWorkspaceSqlAadAdmin.synapseWorkspaceId`,
  `SynapseRoleAssignmentSynapseWorkspaceId.synapseWorkspaceId`.
- `AzurermSynapseWorkspaceSecurityAlertPolicy`, `id`:
  `AzurermSynapseWorkspaceVulnerabilityAssessment.workspaceSecurityAlertPolicyId`.
- `AzurermUserAssignedIdentity`, `id`:
  `SynapseWorkspaceCustomerManagedKey.userAssignedIdentityId`,
  `SynapseWorkspaceIdentity.identityIds`.

#### `terradart_azure/system_center.dart`

- `AzurermSystemCenterVirtualMachineManagerAvailabilitySet`, `id`:
  `AzurermSystemCenterVirtualMachineManagerVirtualMachineInstance.systemCenterVirtualMachineManagerAvailabilitySetIds`.
- `AzurermSystemCenterVirtualMachineManagerCloud`, `id`:
  `SystemCenterVirtualMachineManagerVirtualMachineInstanceInfrastructure.systemCenterVirtualMachineManagerCloudId`.
- `AzurermSystemCenterVirtualMachineManagerServer`, `id`:
  `AzurermSystemCenterVirtualMachineManagerAvailabilitySet.systemCenterVirtualMachineManagerServerId`,
  `DataAzurermSystemCenterVirtualMachineManagerInventoryItems.systemCenterVirtualMachineManagerServerId`,
  `SystemCenterVirtualMachineManagerVirtualMachineInstanceInfrastructure.systemCenterVirtualMachineManagerVirtualMachineServerId`.
- `AzurermSystemCenterVirtualMachineManagerVirtualMachineTemplate`, `id`:
  `SystemCenterVirtualMachineManagerVirtualMachineInstanceInfrastructure.systemCenterVirtualMachineManagerTemplateId`.
- `AzurermSystemCenterVirtualMachineManagerVirtualNetwork`, `id`:
  `SystemCenterVirtualMachineManagerVirtualMachineInstanceNetworkInterface.virtualNetworkId`.

#### `terradart_azure/traffic.dart`

- `AzurermTrafficManagerProfile`, `id`:
  `AzurermTrafficManagerAzureEndpoint.profileId`,
  `AzurermTrafficManagerExternalEndpoint.profileId`,
  `AzurermTrafficManagerNestedEndpoint.profileId`.

#### `terradart_azure/video.dart`

- `AzurermUserAssignedIdentity`, `id`:
  `VideoIndexerAccountIdentity.identityIds`,
  `VideoIndexerAccountStorage.userAssignedIdentityId`.

#### `terradart_azure/virtual_desktop.dart`

- `AzurermVirtualDesktopApplicationGroup`, `id`:
  `AzurermVirtualDesktopApplication.applicationGroupId`,
  `AzurermVirtualDesktopWorkspaceApplicationGroupAssociation.applicationGroupId`.
- `AzurermVirtualDesktopHostPool`, `id`:
  `AzurermVirtualDesktopApplicationGroup.hostPoolId`,
  `AzurermVirtualDesktopHostPoolRegistrationInfo.hostpoolId`,
  `AzurermVirtualDesktopScalingPlanHostPoolAssociation.hostPoolId`,
  `VirtualDesktopScalingPlanHostPool.hostpoolId`.
- `AzurermVirtualDesktopScalingPlan`, `id`:
  `AzurermVirtualDesktopScalingPlanHostPoolAssociation.scalingPlanId`.
- `AzurermVirtualDesktopWorkspace`, `id`:
  `AzurermVirtualDesktopWorkspaceApplicationGroupAssociation.workspaceId`.

#### `terradart_azure/virtual_wan.dart`

- `AzurermPublicIp`, `id`: `AzurermVirtualHubIp.publicIpAddressId`.
- `AzurermRouteMap`, `id`: `VirtualHubConnectionRouting.inboundRouteMapId`,
  `VirtualHubConnectionRouting.outboundRouteMapId`.
- `AzurermVirtualHub`, `id`: `AzurermVirtualHubBgpConnection.virtualHubId`,
  `AzurermVirtualHubConnection.virtualHubId`,
  `AzurermVirtualHubIp.virtualHubId`,
  `AzurermVirtualHubRouteTable.virtualHubId`,
  `AzurermVirtualHubRoutingIntent.virtualHubId`,
  `AzurermVirtualHubSecurityPartnerProvider.virtualHubId`.
- `AzurermVirtualHub`, `name`:
  `DataAzurermVirtualHubConnection.virtualHubName`,
  `DataAzurermVirtualHubRouteTable.virtualHubName`.
- `AzurermVirtualHubConnection`, `id`:
  `AzurermVirtualHubBgpConnection.virtualNetworkConnectionId`.
- `AzurermVirtualNetwork`, `id`:
  `AzurermVirtualHubConnection.remoteVirtualNetworkId`.
- `AzurermVirtualWan`, `id`: `AzurermVirtualHub.virtualWanId`.

#### `terradart_azure/vmware.dart`

- `AzurermNetappVolume`, `id`:
  `AzurermVmwareNetappVolumeAttachment.netappVolumeId`.
- `AzurermVmwareCluster`, `id`:
  `AzurermVmwareNetappVolumeAttachment.vmwareClusterId`.
- `AzurermVmwarePrivateCloud`, `id`: `AzurermVmwareCluster.vmwareCloudId`,
  `AzurermVmwareExpressRouteAuthorization.privateCloudId`.

#### `terradart_azure/vpn.dart`

- `AzurermRouteMap`, `id`: `VpnGatewayConnectionRouting.inboundRouteMapId`,
  `VpnGatewayConnectionRouting.outboundRouteMapId`.
- `AzurermVirtualHub`, `id`: `AzurermVpnGateway.virtualHubId`.
- `AzurermVirtualWan`, `id`: `AzurermVpnSite.virtualWanId`.
- `AzurermVpnGateway`, `id`: `AzurermVpnGatewayConnection.vpnGatewayId`,
  `AzurermVpnGatewayNatRule.vpnGatewayId`.
- `AzurermVpnGatewayNatRule`, `id`:
  `VpnGatewayConnectionVpnLink.egressNatRuleIds`,
  `VpnGatewayConnectionVpnLink.ingressNatRuleIds`.
- `AzurermVpnServerConfiguration`, `id`:
  `AzurermVpnServerConfigurationPolicyGroup.vpnServerConfigurationId`.
- `AzurermVpnSite`, `id`: `AzurermVpnGatewayConnection.remoteVpnSiteId`.

#### `terradart_azure/web.dart`

- `AzurermRelayHybridConnection`, `id`:
  `AzurermWebAppHybridConnection.relayId`.

#### `terradart_azure/web_pubsub.dart`

- `AzurermEventhub`, `name`: `WebPubsubHubEventListener.eventhubName`.
- `AzurermEventhubNamespace`, `name`:
  `WebPubsubHubEventListener.eventhubNamespaceName`.
- `AzurermKeyVaultCertificate`, `id`:
  `AzurermWebPubsubCustomCertificate.customCertificateId`.
- `AzurermPrivateEndpoint`, `id`: `WebPubsubNetworkAclPrivateEndpoint.id`.
- `AzurermUserAssignedIdentity`, `id`: `WebPubsubHubAuth.managedIdentityId`,
  `WebPubsubIdentity.identityIds`, `WebPubsubSocketioIdentity.identityIds`.
- `AzurermWebPubsub`, `id`: `AzurermWebPubsubCustomCertificate.webPubsubId`,
  `AzurermWebPubsubCustomDomain.webPubsubId`,
  `AzurermWebPubsubHub.webPubsubId`, `AzurermWebPubsubNetworkAcl.webPubsubId`,
  `AzurermWebPubsubSharedPrivateLinkResource.webPubsubId`,
  `DataAzurermWebPubsubPrivateLinkResource.webPubsubId`.
- `AzurermWebPubsubCustomCertificate`, `id`:
  `AzurermWebPubsubCustomDomain.webPubsubCustomCertificateId`.

#### `terradart_azure/workloads.dart`

- `AzurermResourceGroup`, `id`:
  `WorkloadsSapThreeTierVirtualInstanceTransportCreateAndMount.resourceGroupId`.
- `AzurermResourceGroup`, `name`:
  `WorkloadsSapSingleNodeVirtualInstanceSingleServerConfiguration.appResourceGroupName`,
  `WorkloadsSapThreeTierVirtualInstanceThreeTierConfiguration.appResourceGroupName`.
- `AzurermUserAssignedIdentity`, `id`:
  `WorkloadsSapSingleNodeVirtualInstanceIdentity.identityIds`,
  `WorkloadsSapThreeTierVirtualInstanceIdentity.identityIds`.

### More AWS inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_aws`).** 162 more inputs of `terradart_aws` (171 schema
paths) that took a `TfArg<String>` or a `TfArg<List<String>>` now take the
`ref` of the resource they name, or of the data source that reads it. To
rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `AwsCloudwatchEventTarget('t', arn: ..., rule: AwsCloudwatchEventRule('r', ...).name)` | `AwsCloudwatchEventTarget('t', arn: ..., rule: AwsCloudwatchEventRule('r', ...).ref)` |
| `AwsDbInstance('db', dbSubnetGroupName: TfArg.variable('subnet_group'), ...)` | `AwsDbInstance('db', dbSubnetGroupName: .variable('subnet_group'), ...)` |
| `AwsInstance('web', ami: AwsAmi('img', ...).id, ...)` | `AwsInstance('web', ami: AwsAmi('img', ...).ref, ...)` |
| `AwsCloudwatchQueryDefinition('q', logGroupNames: .literal(['/aws/app']), ...)` | `AwsCloudwatchQueryDefinition('q', logGroupNames: .literal([.literal('/aws/app')]), ...)` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_aws/api_gateway.dart`

- `AwsApiGatewayClientCertificate`, `id`:
  `AwsApiGatewayStage.clientCertificateId`.
- `AwsApiGatewayDocumentationVersion`, `version`:
  `AwsApiGatewayStage.documentationVersion`.

#### `terradart_aws/appflow.dart`

- `AwsAppflowConnectorProfile`, `name`:
  `AppflowFlowDestinationFlowConfig.connectorProfileName`,
  `AppflowFlowSourceFlowConfig.connectorProfileName`.

#### `terradart_aws/appmesh.dart`

- `AwsAppmeshMesh`, `name`: `AwsAppmeshVirtualGateway.meshName`,
  `AwsAppmeshVirtualNode.meshName`, `AwsAppmeshVirtualService.meshName`.
- `AwsAppmeshVirtualService`, `name`:
  `AppmeshVirtualNodeVirtualService.virtualServiceName`.
- `AwsServiceDiscoveryService`, `name`:
  `AppmeshVirtualNodeAwsCloudMap.serviceName`.

#### `terradart_aws/autoscaling.dart`

- `AwsPlacementGroup`, `name`: `AwsAutoscalingGroup.placementGroup`.

#### `terradart_aws/autoscalingplans.dart`

- `AwsCloudformationStack`, `id`:
  `AutoscalingplansScalingPlanApplicationSourceSelectorCloudformationStackArn.cloudformationStackArn`.

#### `terradart_aws/backup.dart`

- `AwsBackupFramework`, `arn`: `BackupReportPlanReportSetting.frameworkArns`.

#### `terradart_aws/bedrock.dart`

- `AwsBedrockGuardrailVersion`, `version`:
  `AwsBedrockEnforcedGuardrailConfiguration.guardrailVersion`.

#### `terradart_aws/bedrockagent.dart`

- `AwsBedrockagentAgentAlias`, `agent_alias_arn`:
  `BedrockagentFlowAgent.agentAliasArn`.
- `AwsBedrockagentKnowledgeBase`, `id`:
  `BedrockagentFlowKnowledgeBase.knowledgeBaseId`.
- `AwsKendraIndex`, `arn`:
  `BedrockagentKnowledgeBaseKendraKnowledgeBaseConfiguration.kendraIndexArn`.

#### `terradart_aws/bedrockagentcore.dart`

- `AwsBedrockagentcoreBrowser`, `browser_arn`:
  `BedrockagentcoreHarnessAgentcoreBrowser.browserArn`.
- `AwsBedrockagentcoreCodeInterpreter`, `code_interpreter_arn`:
  `BedrockagentcoreHarnessAgentcoreCodeInterpreter.codeInterpreterArn`.
- `AwsBedrockagentcoreEvaluator`, `evaluator_id`:
  `BedrockagentcoreOnlineEvaluationConfigEvaluator.evaluatorId`.
- `AwsBedrockagentcoreGateway`, `gateway_arn`:
  `BedrockagentcoreHarnessAgentcoreGateway.gatewayArn`.
- `AwsBedrockagentcoreWorkloadIdentity`, `name`:
  `BedrockagentcoreAgentRuntimeAllowedWorkloadConfiguration.workloadIdentities`,
  `BedrockagentcoreGatewayAllowedWorkloadConfiguration.workloadIdentities`,
  `BedrockagentcoreHarnessAllowedWorkloadConfiguration.workloadIdentities`,
  `BedrockagentcoreRegistryAllowedWorkloadConfiguration.workloadIdentities`.

#### `terradart_aws/bedrockdataautomation.dart`

- `AwsBedrockdataautomationBlueprint`, `arn`:
  `BedrockdataautomationProjectFallbackBlueprint.blueprintArn`.

#### `terradart_aws/budgets.dart`

- `AwsBillingView`, `arn`: `AwsBudgetsBudget.billingViewArn`.

#### `terradart_aws/cleanrooms.dart`

- `AwsGlueCatalogTable`, `name`: `CleanroomsConfiguredTableReference.tableName`.

#### `terradart_aws/cloudfront.dart`

- `AwsCloudfrontAnycastIpList`, `id`:
  `AwsCloudfrontConnectionGroup.anycastIpListId`,
  `AwsCloudfrontDistribution.anycastIpListId`.
- `AwsCloudfrontConnectionGroup`, `id`:
  `AwsCloudfrontDistributionTenant.connectionGroupId`.
- `AwsCloudfrontOriginAccessIdentity`, `cloudfront_access_identity_path`:
  `CloudfrontDistributionS3OriginConfig.originAccessIdentity`.
- `AwsCloudfrontOriginRequestPolicy`, `id`:
  `CloudfrontMultitenantDistributionCacheBehavior.originRequestPolicyId`,
  `CloudfrontMultitenantDistributionDefaultCacheBehavior.originRequestPolicyId`.
- `AwsCloudfrontRealtimeLogConfig`, `arn`:
  `CloudfrontMultitenantDistributionCacheBehavior.realtimeLogConfigArn`,
  `CloudfrontMultitenantDistributionDefaultCacheBehavior.realtimeLogConfigArn`.
- `AwsCloudfrontResponseHeadersPolicy`, `id`:
  `CloudfrontMultitenantDistributionCacheBehavior.responseHeadersPolicyId`,
  `CloudfrontMultitenantDistributionDefaultCacheBehavior.responseHeadersPolicyId`.
- `AwsCloudfrontVpcOrigin`, `id`:
  `CloudfrontMultitenantDistributionVpcOriginConfig.vpcOriginId`.

#### `terradart_aws/cloudwatch.dart`

- `AwsCloudwatchEventBus`, `name`: `AwsCloudwatchEventRule.eventBusName`.
- `AwsCloudwatchEventRule`, `name`: `AwsCloudwatchEventTarget.rule`.
- `AwsCloudwatchLogGroup`, `name`: `AwsCloudwatchQueryDefinition.logGroupNames`.

#### `terradart_aws/codecatalyst.dart`

- `AwsCodecatalystProject`, `name`: `AwsCodecatalystDevEnvironment.projectName`,
  `AwsCodecatalystSourceRepository.projectName`.

#### `terradart_aws/codecommit.dart`

- `AwsCodecommitRepository`, `repository_name`:
  `AwsCodecommitTrigger.repositoryName`.

#### `terradart_aws/connect.dart`

- `AwsConnectContactFlow`, `contact_flow_id`:
  `ConnectQuickConnectQueueConfig.contactFlowId`,
  `ConnectQuickConnectUserConfig.contactFlowId`.
- `AwsConnectQueue`, `queue_id`: `ConnectQuickConnectQueueConfig.queueId`.
- `AwsConnectUser`, `user_id`: `ConnectQuickConnectUserConfig.userId`.

#### `terradart_aws/data.dart`

- `AwsCodecatalystProject`, `name`:
  `DataAwsCodecatalystDevEnvironment.projectName`.
- `AwsEc2LocalGatewayRouteTable`, `local_gateway_route_table_id`:
  `DataAwsEc2CoipPool.localGatewayRouteTableId`.
- `AwsEcsCapacityProvider`, `name`:
  `DataEcsTaskExecutionCapacityProviderStrategy.capacityProvider`.
- `AwsNetworkmanagerDevice`, `id`: `DataAwsNetworkmanagerConnections.deviceId`.
- `AwsNetworkmanagerSite`, `id`: `DataAwsNetworkmanagerDevices.siteId`,
  `DataAwsNetworkmanagerLinks.siteId`.
- `AwsOdbCloudExadataInfrastructure`, `id`:
  `DataAwsOdbDbServers.cloudExadataInfrastructureId`.
- `AwsOdbNetwork`, `arn`: `DataAwsRoute.odbNetworkArn`.
- `AwsRoute53HealthCheck`, `id`:
  `DataRoute53TrafficPolicyDocumentGeoProximityLocation.healthCheck`,
  `DataRoute53TrafficPolicyDocumentItems.healthCheck`,
  `DataRoute53TrafficPolicyDocumentLocation.healthCheck`,
  `DataRoute53TrafficPolicyDocumentPrimary.healthCheck`,
  `DataRoute53TrafficPolicyDocumentRegion.healthCheck`,
  `DataRoute53TrafficPolicyDocumentSecondary.healthCheck`.
- `AwsServicecatalogProduct`, `id`:
  `DataAwsServicecatalogPortfolioConstraints.productId`.

#### `terradart_aws/datazone.dart`

- `AwsDatazoneGlossaryTerm`, `id`: `AwsDatazoneProject.glossaryTerms`.

#### `terradart_aws/dax.dart`

- `AwsDaxParameterGroup`, `name`: `AwsDaxCluster.parameterGroupName`.
- `AwsDaxSubnetGroup`, `name`: `AwsDaxCluster.subnetGroupName`.

#### `terradart_aws/db.dart`

- `AwsDbOptionGroup`, `name`: `AwsDbSnapshotCopy.optionGroupName`.
- `AwsDbSubnetGroup`, `name`: `AwsDbInstance.dbSubnetGroupName`.

#### `terradart_aws/dms.dart`

- `AwsDmsCertificate`, `certificate_arn`: `AwsDmsS3Endpoint.certificateArn`,
  `DmsDataProviderDocDbSettings.certificateArn`,
  `DmsDataProviderIbmDb2LuwSettings.certificateArn`,
  `DmsDataProviderIbmDb2ZosSettings.certificateArn`,
  `DmsDataProviderMariaDbSettings.certificateArn`,
  `DmsDataProviderMicrosoftSqlServerSettings.certificateArn`,
  `DmsDataProviderMongoDbSettings.certificateArn`,
  `DmsDataProviderMysqlSettings.certificateArn`,
  `DmsDataProviderOracleSettings.certificateArn`,
  `DmsDataProviderPostgresqlSettings.certificateArn`,
  `DmsDataProviderSybaseAseSettings.certificateArn`.
- `AwsDmsReplicationSubnetGroup`, `replication_subnet_group_id`:
  `AwsDmsReplicationInstance.replicationSubnetGroupId`.

#### `terradart_aws/dsql.dart`

- `AwsDsqlCluster`, `arn`: `DsqlClusterMultiRegionProperties.clusters`.

#### `terradart_aws/dx.dart`

- `AwsDxGateway`, `id`:
  `DxHostedPrivateVirtualInterfaceAccepterDxGatewayId.dxGatewayId`.

#### `terradart_aws/ec2.dart`

- `AwsAmi`, `id`: `AwsInstance.ami`.
- `AwsEc2TransitGateway`, `id`:
  `Ec2ClientVpnEndpointTransitGatewayConfiguration.transitGatewayId`.
- `AwsIamInstanceProfile`, `name`:
  `SpotFleetRequestLaunchSpecification.iamInstanceProfile`.
- `AwsLaunchTemplate`, `name`:
  `Ec2FleetLaunchTemplateSpecification.launchTemplateName`.
- `AwsOdbNetwork`, `arn`: `AwsRoute.odbNetworkArn`.
- `AwsPlacementGroup`, `arn`: `AwsEc2CapacityReservation.placementGroupArn`.
- `AwsPlacementGroup`, `name`:
  `SpotInstanceRequestPlacementGroup.placementGroup`.
- `AwsPlacementGroup`, `placement_group_id`:
  `SpotInstanceRequestPlacementGroupId.placementGroupId`.
- `AwsSecurityGroup`, `name`:
  `LaunchTemplateSecurityGroupsSecurityGroupNames.securityGroupNames`.
- `AwsVpcEndpoint`, `id`:
  `VpcEndpointConnectionNotificationVpcEndpointId.vpcEndpointId`.

#### `terradart_aws/ecs.dart`

- `AwsIamRole`, `arn`: `AwsEcsService.iamRole`.

#### `terradart_aws/elastic_beanstalk.dart`

- `AwsElasticBeanstalkEnvironment`, `id`:
  `AwsElasticBeanstalkConfigurationTemplate.environmentId`.

#### `terradart_aws/elasticache.dart`

- `AwsElasticacheGlobalReplicationGroup`, `global_replication_group_id`:
  `AwsElasticacheReplicationGroup.globalReplicationGroupId`.
- `AwsElasticacheParameterGroup`, `name`:
  `AwsElasticacheCluster.parameterGroupName`.

#### `terradart_aws/elb.dart`

- `AwsAlbListener`, `arn`: `AwsAlbListenerCertificate.listenerArn`.
- `AwsAlbTargetGroup`, `arn`: `AlbListenerDefaultAction.targetGroupArn`.
- `AwsLbTargetGroup`, `arn`: `LbListenerDefaultAction.targetGroupArn`.

#### `terradart_aws/fsx.dart`

- `AwsFsxBackup`, `id`: `AwsFsxOpenzfsFileSystem.backupId`.
- `AwsFsxOpenzfsSnapshot`, `arn`: `FsxOpenzfsVolumeOriginSnapshot.snapshotArn`.

#### `terradart_aws/glue.dart`

- `AwsGlueConnection`, `name`:
  `GlueCatalogDatabaseFederatedDatabase.connectionName`,
  `GlueCrawlerCatalogTarget.connectionName`,
  `GlueMlTransformInputRecordTables.connectionName`.
- `AwsGlueSecurityConfiguration`, `name`: `AwsGlueJob.securityConfiguration`.

#### `terradart_aws/ivs.dart`

- `AwsIvsRecordingConfiguration`, `arn`:
  `AwsIvsChannel.recordingConfigurationArn`.

#### `terradart_aws/kendra.dart`

- `AwsKendraDataSource`, `data_source_id`:
  `KendraExperienceContentSourceConfiguration.dataSourceIds`.

#### `terradart_aws/kms.dart`

- `AwsKmsCustomKeyStore`, `id`: `AwsKmsKey.customKeyStoreId`.

#### `terradart_aws/lexv2models.dart`

- `AwsKendraIndex`, `arn`: `Lexv2modelsIntentKendraConfiguration.kendraIndex`.
- `AwsLexv2modelsIntent`, `intent_id`: `AwsLexv2modelsSlot.intentId`.
- `AwsLexv2modelsSlotType`, `slot_type_id`: `AwsLexv2modelsSlot.slotTypeId`,
  `Lexv2modelsSlotTypeSubSlots.slotTypeId`.

#### `terradart_aws/licensemanager.dart`

- `AwsLicensemanagerLicenseConfiguration`, `arn`:
  `AwsLicensemanagerAssociation.licenseConfigurationArn`.

#### `terradart_aws/lightsail.dart`

- `AwsLightsailCertificate`, `name`: `AwsLightsailDistribution.certificateName`,
  `LightsailContainerServiceCertificate.certificateName`.
- `AwsLightsailDomain`, `domain_name`: `AwsLightsailDomainEntry.domainName`.

#### `terradart_aws/mailmanager.dart`

- `AwsMailmanagerRelay`, `id`: `MailmanagerRuleSetRelay.relay`.

#### `terradart_aws/medialive.dart`

- `AwsMediaPackageChannel`, `channel_id`:
  `MedialiveChannelMediaPackageSettings.channelId`.
- `AwsMedialiveMultiplex`, `id`:
  `MedialiveChannelMultiplexSettings.multiplexId`.

#### `terradart_aws/memorydb.dart`

- `AwsMemorydbParameterGroup`, `name`: `AwsMemorydbCluster.parameterGroupName`.

#### `terradart_aws/neptune.dart`

- `AwsNeptuneSubnetGroup`, `name`:
  `AwsNeptuneClusterInstance.neptuneSubnetGroupName`.

#### `terradart_aws/networkfirewall.dart`

- `AwsNetworkfirewallTlsInspectionConfiguration`, `arn`:
  `NetworkfirewallFirewallPolicy.tlsInspectionConfigurationArn`.

#### `terradart_aws/networkmanager.dart`

- `AwsNetworkmanagerLink`, `id`:
  `AwsNetworkmanagerCustomerGatewayAssociation.linkId`,
  `AwsNetworkmanagerTransitGatewayConnectPeerAssociation.linkId`.

#### `terradart_aws/odb.dart`

- `AwsOdbNetwork`, `arn`: `AwsOdbNetworkPeeringConnection.odbNetworkArn`.
- `AwsOdbNetwork`, `id`: `AwsOdbNetworkPeeringConnection.odbNetworkId`.

#### `terradart_aws/outposts.dart`

- `AwsInstance`, `id`: `OutpostsCapacityTaskInstancesToExclude.instances`.

#### `terradart_aws/pinpointsmsvoicev2.dart`

- `AwsPinpointsmsvoicev2ConfigurationSet`, `name`:
  `AwsPinpointsmsvoicev2EventDestination.configurationSetName`.

#### `terradart_aws/quicksight.dart`

- `AwsQuicksightDataSet`, `arn`:
  `QuicksightTemplateDataSetReferences.dataSetArn`.
- `AwsQuicksightDataSource`, `arn`: `QuicksightDataSetCustomSql.dataSourceArn`.
- `AwsQuicksightGroup`, `group_name`:
  `QuicksightIamPolicyAssignmentIdentities.group`.
- `AwsQuicksightNamespace`, `namespace`:
  `AwsQuicksightIamPolicyAssignment.namespace`,
  `AwsQuicksightRoleCustomPermission.namespace`,
  `AwsQuicksightRoleMembership.namespace`,
  `AwsQuicksightUserCustomPermission.namespace`,
  `QuicksightDataSetRowLevelPermissionDataSet.namespace`.
- `AwsQuicksightTheme`, `arn`: `AwsQuicksightAnalysis.themeArn`,
  `AwsQuicksightDashboard.themeArn`.

#### `terradart_aws/ram.dart`

- `AwsRamPermission`, `arn`: `AwsRamResourceShare.permissionArns`.

#### `terradart_aws/rds.dart`

- `AwsDbSubnetGroup`, `name`: `AwsRdsCluster.dbSubnetGroupName`.

#### `terradart_aws/redshift.dart`

- `AwsRedshiftSnapshotCopyGrant`, `snapshot_copy_grant_name`:
  `AwsRedshiftSnapshotCopy.snapshotCopyGrantName`.

#### `terradart_aws/resiliencehubv2.dart`

- `AwsResiliencehubv2UserJourney`, `user_journey_id`:
  `Resiliencehubv2ServiceAssociatedSystem.userJourneyIds`.

#### `terradart_aws/route53.dart`

- `AwsRoute53TrafficPolicyInstance`, `id`:
  `Route53RecordsExclusiveResourceRecordSet.trafficPolicyInstanceId`.

#### `terradart_aws/s3tables.dart`

- `AwsS3tablesNamespace`, `namespace`: `AwsS3tablesTablePolicy.namespace`.

#### `terradart_aws/s3vectors.dart`

- `AwsS3vectorsVectorBucket`, `vector_bucket_arn`:
  `AwsS3vectorsVectorBucketPolicy.vectorBucketArn`.

#### `terradart_aws/sagemaker.dart`

- `AwsIotThing`, `name`: `SagemakerDevice.iotThingName`.
- `AwsSagemakerAlgorithm`, `arn`:
  `SagemakerTrainingJobAlgorithmSpecification.algorithmName`.
- `AwsSagemakerAppImageConfig`, `app_image_config_name`:
  `SagemakerSpaceCustomImage.appImageConfigName`,
  `SagemakerUserProfileCustomImage.appImageConfigName`.
- `AwsSagemakerHumanTaskUi`, `arn`:
  `SagemakerLabelingJobUiConfig.humanTaskUiArn`.
- `AwsSagemakerImage`, `arn`: `SagemakerAppResourceSpec.sagemakerImageArn`,
  `SagemakerSpaceDefaultResourceSpec.sagemakerImageArn`.
- `AwsSagemakerImage`, `image_name`: `AwsSagemakerImageVersion.imageName`,
  `SagemakerSpaceCustomImage.imageName`,
  `SagemakerUserProfileCustomImage.imageName`.
- `AwsSagemakerImageVersion`, `arn`:
  `SagemakerAppResourceSpec.sagemakerImageVersionArn`.

#### `terradart_aws/schemas.dart`

- `AwsSchemasRegistry`, `name`: `AwsSchemasRegistryPolicy.registryName`.

#### `terradart_aws/servicecatalog.dart`

- `AwsServicecatalogProvisioningArtifact`, `provisioning_artifact_id`:
  `ServicecatalogProvisionedProductProvisioningArtifactId.provisioningArtifactId`.

#### `terradart_aws/ssm.dart`

- `AwsIamRole`, `name`: `AwsSsmActivation.iamRole`.

#### `terradart_aws/workmail.dart`

- `AwsWorkmailOrganization`, `organization_id`:
  `AwsWorkmailDefaultDomain.organizationId`, `AwsWorkmailDomain.organizationId`.

#### `terradart_aws/workspacesweb.dart`

- `AwsWorkspaceswebBrowserSettings`, `browser_settings_arn`:
  `AwsWorkspaceswebPortal.browserSettingsArn`.

### More AWS inputs are enums or sealed choices

**Breaking (`terradart_aws`).** The AWS provider-hint extractor now follows
validators and custom enum types held in local variables or no-argument
closures, and reads `tfobjectvalidator` child-relation validators
(`ExactlyOneOfChildren`, `AtLeastOneOfChildren`, `AtMostOneOfChildren`). Across
45 AWS resources, fixed-value inputs now take generated enums (or `EnumList`
for `CodepipelinePullRequest.events`), exclusive blocks become sealed choices,
and `SagemakerHyperParameterTuningJobAlgorithmSpecification.algorithm` is now
required.

Pass an enum member or sealed variant with a dot shorthand. A value an enum
does not list goes through `.arg(.literal(...))`. For
`CodepipelinePullRequest.events`, wrap enum members in `.literal([...])`. The
Terraform JSON is unchanged.

| Before | After |
|---|---|
| `AwsS3DirectoryBucket('b', bucket: .literal('app--use1-az4--x-s3'), dataRedundancy: .literal('SingleAvailabilityZone'), type: .literal('Directory'))` | `AwsS3DirectoryBucket('b', bucket: .literal('app--use1-az4--x-s3'), dataRedundancy: .singleavailabilityzone, type: .directory)` |
| `CodepipelinePullRequest(events: .literal(['OPEN', 'UPDATED']))` | `CodepipelinePullRequest(events: .literal([.open, .updated]))` |
| `AwsContinuumIntegration('gh', name: .literal('gh'), providerConfiguration: [ContinuumIntegrationProviderConfiguration(github: [ContinuumIntegrationGithub(organizationName: .literal('acme'))])])` | `AwsContinuumIntegration('gh', name: .literal('gh'), providerConfiguration: [.github([ContinuumIntegrationGithub(organizationName: .literal('acme'))])])` |
| `SagemakerTrainingJobAlgorithmSpecification(trainingImage: .literal('123456789012.dkr.ecr.us-east-1.amazonaws.com/train:latest'))` | `SagemakerTrainingJobAlgorithmSpecification(algorithm: .trainingImage(.literal('123456789012.dkr.ecr.us-east-1.amazonaws.com/train:latest')))` |

Inputs that now take a generated enum:

- `AwsCloudwatchContributorManagedInsightRule.state` → `CloudwatchContributorManagedInsightRuleState`
- `AwsCodeguruprofilerProfilingGroup.computePlatform` → `CodeguruprofilerProfilingGroupComputePlatform`
- `AwsDirectoryServiceTrust.trustType` → `DirectoryServiceTrustType`
- `AwsEc2InstanceMetadataDefaults.httpEndpoint` → `Ec2InstanceMetadataDefaultsHttpEndpoint`, `AwsEc2InstanceMetadataDefaults.httpTokens` → `Ec2InstanceMetadataDefaultsHttpTokens`, `AwsEc2InstanceMetadataDefaults.instanceMetadataTags` → `Ec2InstanceMetadataDefaultsInstanceMetadataTags`
- `AwsImagebuilderLifecyclePolicy.status` → `ImagebuilderLifecyclePolicyStatus`
- `AwsOdbAutonomousDatabase.autonomousMaintenanceScheduleType` → `OdbAutonomousDatabaseAutonomousMaintenanceScheduleType`, `AwsOdbAutonomousDatabase.databaseEdition` → `OdbAutonomousDatabaseEdition`, `AwsOdbAutonomousDatabase.dbWorkload` → `OdbAutonomousDatabaseDbWorkload`, `AwsOdbAutonomousDatabase.licenseModel` → `OdbAutonomousDatabaseLicenseModel`, `AwsOdbAutonomousDatabase.openMode` → `OdbAutonomousDatabaseOpenMode`, `AwsOdbAutonomousDatabase.permissionLevel` → `OdbAutonomousDatabasePermissionLevel`, `AwsOdbAutonomousDatabase.refreshableMode` → `OdbAutonomousDatabaseRefreshableMode`, `AwsOdbAutonomousDatabase.source` → `OdbAutonomousDatabaseSource`, `AwsOdbAutonomousDatabase.standbyAllowlistedIpsSource` → `OdbAutonomousDatabaseStandbyAllowlistedIpsSource`
- `AwsOdbCloudVmCluster.licenseModel` → `OdbCloudVmClusterLicenseModel`
- `AwsS3DirectoryBucket.dataRedundancy` → `S3DirectoryBucketDataRedundancy`, `AwsS3DirectoryBucket.type` → `S3DirectoryBucketType`, `S3DirectoryBucketLocation.type` → `S3DirectoryBucketLocationType`
- `AwsUxcAccountCustomizations.accountColor` → `UxcAccountCustomizationsAccountColor`
- `AwsVpclatticeResourceConfiguration.type` → `VpclatticeResourceConfigurationType`
- `CodepipelineCondition.result` → `CodepipelineResult`, `CodepipelinePullRequest.events` → `EnumList<CodepipelineEvents>`, `CodepipelineRuleTypeId.category` → `CodepipelineRuleTypeIdCategory`, `CodepipelineRuleTypeId.owner` → `CodepipelineRuleTypeIdOwner`, `CodepipelineTrigger.providerType` → `CodepipelineProviderType`
- `DatazoneDomainSingleSignOn.type` → `DatazoneDomainType`
- `EmrClusterOnDemandSpecification.allocationStrategy` → `EmrClusterOnDemandSpecificationAllocationStrategy`, `EmrClusterSpotSpecification.allocationStrategy` → `EmrClusterSpotSpecificationAllocationStrategy`, `EmrClusterSpotSpecification.timeoutAction` → `EmrClusterTimeoutAction`
- `FmsPolicyFirstEntry.ruleAction` and `FmsPolicyLastEntry.ruleAction` → `FmsPolicyRuleAction`
- `KinesisFirehoseDeliveryStreamParameters.parameterName` → `KinesisFirehoseDeliveryStreamParameterName`, `KinesisFirehoseDeliveryStreamProcessors.type` → `KinesisFirehoseDeliveryStreamType`, `KinesisFirehoseDeliveryStreamRequestConfiguration.contentEncoding` → `KinesisFirehoseDeliveryStreamContentEncoding`, `KinesisFirehoseDeliveryStreamS3BackupConfiguration.compressionFormat` and `KinesisFirehoseDeliveryStreamS3Configuration.compressionFormat` → `KinesisFirehoseDeliveryStreamCompressionFormat`
- `Route53domainsRegisteredDomainAdminContact`, `Route53domainsRegisteredDomainBillingContact`, `Route53domainsRegisteredDomainRegistrantContact`, `Route53domainsRegisteredDomainTechContact`: `contactType` → `Route53domainsRegisteredDomainContactType`, `countryCode` → `Route53domainsRegisteredDomainCountryCode`
- `S3controlStorageLensConfigurationS3BucketDestination.format` → `S3controlStorageLensConfigurationFormat`, `S3controlStorageLensConfigurationS3BucketDestination.outputSchemaVersion` → `S3controlStorageLensConfigurationOutputSchemaVersion`
- `SecurityhubConfigurationPolicyParameter.valueType` → `SecurityhubConfigurationPolicyValueType`

Blocks and arguments that are now sealed (or newly required):

- `AccountaccessEntitlementPrincipal.identityCenter`: `AccountaccessEntitlementIdentityCenter` is now a sealed choice.
- `AgentregistryRegistryCustomJwtAuthorizer.privateEndpoint` and `AgentregistryRegistryPrivateEndpointOverride.privateEndpoint`: `AgentregistryRegistryPrivateEndpoint` is now a sealed choice.
- `AwsApigatewayv2RoutingRule.condition`: `Apigatewayv2RoutingRuleCondition` is now a sealed choice.
- `AwsBedrockagentcoreAgentRuntime.agentRuntimeArtifact` (`BedrockagentcoreAgentRuntimeArtifact`), `AwsBedrockagentcoreAgentRuntime.filesystemConfiguration` (`BedrockagentcoreAgentRuntimeFilesystemConfiguration`), `BedrockagentcoreAgentRuntimeCustomJwtAuthorizer.privateEndpoint` and `BedrockagentcoreAgentRuntimePrivateEndpointOverrides.privateEndpoint` (`BedrockagentcoreAgentRuntimePrivateEndpoint`) are now sealed choices.
- `BedrockagentcoreGatewayCustomJwtAuthorizer.privateEndpoint` and `BedrockagentcoreGatewayPrivateEndpointOverrides.privateEndpoint`: `BedrockagentcoreGatewayPrivateEndpoint` is now a sealed choice.
- `AwsBedrockagentcoreGatewayTarget.credentialProviderConfiguration` (`BedrockagentcoreGatewayTargetCredentialProviderConfiguration`), `AwsBedrockagentcoreGatewayTarget.privateEndpoint` (`BedrockagentcoreGatewayTargetPrivateEndpoint`), `AwsBedrockagentcoreGatewayTarget.targetConfiguration` (`BedrockagentcoreGatewayTargetConfiguration`), `BedrockagentcoreGatewayTargetLambda.toolSchema` (`BedrockagentcoreGatewayTargetToolSchema`), `BedrockagentcoreGatewayTargetMcpServer.mcpToolSchema` (`BedrockagentcoreGatewayTargetMcpToolSchema`), and `BedrockagentcoreGatewayTargetSchema.source` (`BedrockagentcoreGatewayTargetSchemaSource`) are now sealed choices.
- `BedrockagentcoreGatewayTargetInputSchema`, `BedrockagentcoreGatewayTargetItems`, `BedrockagentcoreGatewayTargetOutputSchema`, and `BedrockagentcoreGatewayTargetProperty`: `items` and `property` are replaced by sealed `nestedSchema`.
- `BedrockagentcoreGatewayTargetItemsItems` and `BedrockagentcoreGatewayTargetItemsProperty`: `itemsJson` and `propertiesJson` are replaced by a sealed choice.
- `AwsBedrockagentcoreHarness.memory` (`BedrockagentcoreHarnessMemory`), `AwsBedrockagentcoreHarness.model` (`BedrockagentcoreHarnessModel`), `AwsBedrockagentcoreHarness.skill` (`BedrockagentcoreHarnessSkill`), `BedrockagentcoreHarnessAgentcoreGateway.outboundAuth` (`BedrockagentcoreHarnessOutboundAuth`), `BedrockagentcoreHarnessAgentcoreRuntimeEnvironment.filesystemConfiguration` (`BedrockagentcoreHarnessFilesystemConfiguration`), `BedrockagentcoreHarnessCustomJwtAuthorizer.privateEndpoint` and `BedrockagentcoreHarnessPrivateEndpointOverrides.privateEndpoint` (`BedrockagentcoreHarnessPrivateEndpoint`), and `BedrockagentcoreHarnessTool.config` (`BedrockagentcoreHarnessConfig`) are now sealed choices.
- `BedrockagentcoreMemoryStrategyLlmExtractionConfig.validation`: `BedrockagentcoreMemoryStrategyValidation` is now a sealed choice.
- `BedrockagentcoreOauth2CredentialProviderCustomOauth2ProviderConfig.oauthDiscovery` (`BedrockagentcoreOauth2CredentialProviderOauthDiscovery`), `BedrockagentcoreOauth2CredentialProviderCustomOauth2ProviderConfig.privateEndpoint`, and `BedrockagentcoreOauth2CredentialProviderPrivateEndpointOverride.privateEndpoint` (`BedrockagentcoreOauth2CredentialProviderPrivateEndpoint`) are now sealed choices.
- `BedrockagentcoreRegistryCustomJwtAuthorizer.privateEndpoint` and `BedrockagentcoreRegistryPrivateEndpointOverrides.privateEndpoint`: `BedrockagentcoreRegistryPrivateEndpoint` is now a sealed choice.
- `BedrockagentDataSourceConfiguration`: `confluenceConfiguration`, `managedKnowledgeBaseConnectorConfiguration`, `s3Configuration`, `salesforceConfiguration`, `sharePointConfiguration`, and `webConfiguration` are replaced by sealed `connector`.
- `BedrockagentDataSourceManagedKnowledgeBaseConnectorConfiguration.syncSchedule` (`BedrockagentDataSourceSyncSchedule`) and `BedrockagentDataSourceMonthly.dayOfMonth` (`BedrockagentDataSourceDayOfMonth`) are now sealed choices.
- `BedrockagentDataSourceParsingConfiguration`: `bedrockDataAutomationConfiguration` and `bedrockFoundationModelConfiguration` are replaced by a sealed choice.
- `BedrockagentKnowledgeBaseConfiguration`: `kendraKnowledgeBaseConfiguration`, `managedKnowledgeBaseConfiguration`, `sqlKnowledgeBaseConfiguration`, and `vectorKnowledgeBaseConfiguration` are replaced by required sealed `knowledgeBaseConfiguration`.
- `BedrockagentKnowledgeBaseQueryEngineConfiguration`: `provisionedConfiguration` and `serverlessConfiguration` are replaced by required sealed `engine`.
- `BedrockagentKnowledgeBaseRedshiftConfigurationStorageConfiguration`: `awsDataCatalogConfiguration` and `redshiftConfiguration` are replaced by required sealed `storage`.
- `BedrockagentKnowledgeBaseStorageConfiguration`: `mongoDbAtlasConfiguration`, `neptuneAnalyticsConfiguration`, `opensearchManagedClusterConfiguration`, `opensearchServerlessConfiguration`, `pineconeConfiguration`, `rdsConfiguration`, `redisEnterpriseCloudConfiguration`, and `s3VectorsConfiguration` are replaced by required sealed `vectorStore`.
- `AwsContinuumIntegration.providerConfiguration`: `ContinuumIntegrationProviderConfiguration` is now a sealed choice.
- `AwsDatazonePolicyGrant.detail` (`DatazonePolicyGrantDetail`) and `AwsDatazonePolicyGrant.principal` (`DatazonePolicyGrantPrincipal`) are now sealed choices.
- `AwsLambdamicrovmsMicrovm.logging`: `LambdamicrovmsMicrovmLogging` is now a sealed choice.
- `NetworksecuritymanagerScopeConfiguration.accountFilter` (`NetworksecuritymanagerScopeAccountFilter`), `NetworksecuritymanagerScopeResourceScopeExclude.expression`, and `NetworksecuritymanagerScopeResourceScopeInclude.expression` (`NetworksecuritymanagerScopeExpression`) are now sealed choices; `NetworksecuritymanagerScopeResourceScope` replaces `exclude`, `include`, and `includeAll` with required sealed `excludeOrIncludeOrIncludeAll`.
- `ObservabilityadminTelemetryRuleFilters.conditions` (`ObservabilityadminTelemetryRuleConditions`) and `ObservabilityadminTelemetryRuleForOrganizationFilters.conditions` (`ObservabilityadminTelemetryRuleForOrganizationConditions`) are now sealed choices.
- `AwsOdbAutonomousDatabase.sourceConfiguration`: `OdbAutonomousDatabaseSourceConfiguration` is now a sealed choice.
- `AwsPrometheusScraper.destination` (`PrometheusScraperDestination`) and `AwsPrometheusScraper.source` (`PrometheusScraperSource`) are now sealed choices.
- `AwsRedshiftIdcApplication.serviceIntegration`: `RedshiftIdcApplicationServiceIntegration` is now a sealed choice.
- `AwsResiliencehubv2InputSource.resourceConfiguration`: `Resiliencehubv2InputSourceResourceConfiguration` is now a sealed choice.
- `SagemakerHyperParameterTuningJobAlgorithmSpecification.algorithm` is now required.
- `SagemakerTrainingJobAlgorithmSpecification`: `algorithmName` and `trainingImage` are replaced by required sealed `algorithm`.
- `AwsSecurityhubConnectorV2.connectorProvider`: `SecurityhubConnectorV2ConnectorProvider` is now a sealed choice.

### More Cloudflare and Appwrite inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_cloudflare`, `terradart_appwrite`).** 91 more inputs of
`terradart_cloudflare` and 27 more inputs of `terradart_appwrite` that took a
`TfArg<String>` or a `TfArg<List<String>>` now take the `ref` of the resource
they name, or of the data source that reads it. To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `CloudflareR2BucketCors('cors', accountId: .literal('acc'), bucketName: CloudflareR2Bucket('assets', ...).name)` | `CloudflareR2BucketCors('cors', accountId: .literal('acc'), bucketName: CloudflareR2Bucket('assets', ...).ref)` |
| `CloudflareR2BucketCors('cors', accountId: .literal('acc'), bucketName: TfArg.variable('bucket_name'))` | `CloudflareR2BucketCors('cors', accountId: .literal('acc'), bucketName: .variable('bucket_name'))` |
| `CloudflareR2BucketCors('cors', accountId: .literal('acc'), bucketName: CloudflareR2Bucket('assets', ...).id)` | `CloudflareR2BucketCors('cors', accountId: .literal('acc'), bucketName: .arg(CloudflareR2Bucket('assets', ...).id))` |
| `CloudflareDnsZoneTransfersIncoming('in', name: .literal('primary'), peers: .literal(['peer-1']), zoneId: .literal('z'))` | `CloudflareDnsZoneTransfersIncoming('in', name: .literal('primary'), peers: .literal([.literal('peer-1')]), zoneId: .literal('z'))` |
| `AppwriteDomainRecord('www', domainId: AppwriteDomain('main', ...).id, name: .literal('www'), type: .literal('A'), value: .literal('203.0.113.10'))` | `AppwriteDomainRecord('www', domainId: AppwriteDomain('main', ...).ref, name: .literal('www'), type: .a, value: .literal('203.0.113.10'))` |
| `AppwriteTablesdbIndex('idx', columns: .literal(['email']), databaseId: .literal('db'), tableId: .literal('users'), type: .literal('unique'))` | `AppwriteTablesdbIndex('idx', columns: .literal([.literal('email')]), databaseId: .literal('db'), tableId: .literal('users'), type: .literal('unique'))` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_cloudflare/ai.dart`

- `CloudflareAiSearchNamespace`, `name`:
  `CloudflareAiSearchInstance.namespace`,
  `DataCloudflareAiSearchInstance.namespace`.
- `CloudflareAiSearchToken`, `id`: `CloudflareAiSearchInstance.tokenId`.
- `CloudflareApiToken`, `id`: `CloudflareAiSearchToken.cfApiId`.

#### `terradart_cloudflare/api_shield.dart`

- `CloudflareApiShieldOperation`, `id`:
  `CloudflareApiShieldOperationSchemaValidationSettings.operationId`,
  `DataCloudflareApiShieldOperationSchemaValidationSettings.operationId`,
  `TokenValidationRulesExclude.operationIds`.
- `CloudflareApiShieldOperation`, `operation_id`:
  `CloudflareSchemaValidationOperationSettings.operationId`,
  `DataCloudflareSchemaValidationOperationSettings.operationId`.

#### `terradart_cloudflare/connectivity.dart`

- `CloudflareZeroTrustTunnelCloudflared`, `id`:
  `ConnectivityDirectoryServiceResolverNetwork.tunnelId`.

#### `terradart_cloudflare/data.dart`

- `CloudflareQueue`, `id`: `DataCloudflareQueueConsumers.queueId`.

#### `terradart_cloudflare/dns.dart`

- `CloudflareDnsZoneTransfersPeer`, `id`:
  `CloudflareDnsZoneTransfersIncoming.peers`,
  `CloudflareDnsZoneTransfersOutgoing.peers`.

#### `terradart_cloudflare/load_balancer.dart`

- `CloudflareLoadBalancerMonitor`, `id`:
  `LoadBalancerMonitorGroupMembers.monitorId`.
- `CloudflareLoadBalancerPool`, `id`: `CloudflareLoadBalancer.defaultPools`,
  `CloudflareLoadBalancer.fallbackPool`.
- `CloudflareZeroTrustTunnelCloudflaredVirtualNetwork`, `id`:
  `LoadBalancerPoolOrigins.virtualNetworkId`.

#### `terradart_cloudflare/notifications.dart`

- `CloudflareNotificationPolicyWebhooks`, `id`:
  `NotificationPolicyWebhooks.id`.

#### `terradart_cloudflare/pages.dart`

- `CloudflarePagesProject`, `name`: `CloudflarePagesDomain.projectName`,
  `DataCloudflarePagesDomain.projectName`.
- `CloudflareWorkersKvNamespace`, `id`: `PagesProjectKvNamespaces.namespaceId`.

#### `terradart_cloudflare/pipeline.dart`

- `CloudflareR2Bucket`, `name`: `PipelineSinkConfig.bucket`.

#### `terradart_cloudflare/queues.dart`

- `CloudflareQueue`, `id`: `CloudflareQueueConsumer.queueId`,
  `DataCloudflareQueueConsumer.queueId`.
- `CloudflareQueue`, `queue_name`: `CloudflareQueueConsumer.deadLetterQueue`.

#### `terradart_cloudflare/r2.dart`

- `CloudflareR2Bucket`, `name`: `CloudflareR2BucketCors.bucketName`,
  `CloudflareR2BucketLifecycle.bucketName`,
  `CloudflareR2BucketLock.bucketName`, `CloudflareR2CustomDomain.bucketName`,
  `CloudflareR2DataCatalog.bucketName`, `CloudflareR2ManagedDomain.bucketName`,
  `DataCloudflareR2BucketCors.bucketName`,
  `DataCloudflareR2BucketLifecycle.bucketName`,
  `DataCloudflareR2BucketLock.bucketName`,
  `DataCloudflareR2CustomDomain.bucketName`,
  `DataCloudflareR2DataCatalog.bucketName`.

#### `terradart_cloudflare/rules.dart`

- `CloudflareList`, `id`: `CloudflareListItem.listId`,
  `DataCloudflareListItem.listId`.
- `CloudflareList`, `name`: `RulesetFromList.name`.
- `CloudflareRuleset`, `id`: `RulesetActionParameters.id`.

#### `terradart_cloudflare/security.dart`

- `CloudflareVulnerabilityScannerCredentialSet`, `id`:
  `CloudflareVulnerabilityScannerCredential.credentialSetId`,
  `DataCloudflareVulnerabilityScannerCredential.credentialSetId`.

#### `terradart_cloudflare/ssl.dart`

- `CloudflareAuthenticatedOriginPullsHostnameCertificate`, `id`:
  `AuthenticatedOriginPullsConfig.certId`.

#### `terradart_cloudflare/waiting_room.dart`

- `CloudflareWaitingRoom`, `id`: `CloudflareWaitingRoomEvent.waitingRoomId`,
  `CloudflareWaitingRoomRules.waitingRoomId`,
  `DataCloudflareWaitingRoomEvent.waitingRoomId`,
  `DataCloudflareWaitingRoomRules.waitingRoomId`.

#### `terradart_cloudflare/workers.dart`

- `CloudflareQueue`, `queue_name`: `WorkersScriptBindings.queueName`.
- `CloudflareWorker`, `id`: `CloudflareWorkerVersion.workerId`,
  `DataCloudflareWorkerVersion.workerId`.
- `CloudflareWorker`, `name`: `CloudflareWorkersDeployment.scriptName`,
  `DataCloudflareWorkersDeployment.scriptName`.
- `CloudflareWorkerVersion`, `id`: `WorkersDeploymentVersions.versionId`.
- `CloudflareWorkersKvNamespace`, `id`: `CloudflareWorkersKv.namespaceId`,
  `DataCloudflareWorkersKv.namespaceId`.

#### `terradart_cloudflare/zero_trust.dart`

- `CloudflareAccountDnsSettingsInternalView`, `id`:
  `ZeroTrustGatewayPolicyResolveDnsInternally.viewId`.
- `CloudflareWorker`, `id`: `ZeroTrustAccessApplicationDestinations.workerId`.
- `CloudflareZeroTrustAccessAiControlsMcpServer`, `id`:
  `ZeroTrustAccessAiControlsMcpPortalServers.serverId`.
- `CloudflareZeroTrustAccessApplication`, `id`:
  `CloudflareZeroTrustAccessShortLivedCertificate.appId`,
  `DataCloudflareZeroTrustAccessShortLivedCertificate.appId`.
- `CloudflareZeroTrustAccessGroup`, `id`: `ZeroTrustAccessPolicyGroup.id`.
- `CloudflareZeroTrustAccessIdentityProvider`, `id`:
  `CloudflareZeroTrustAccessApplication.allowedIdps`,
  `ZeroTrustAccessApplicationScimConfig.idpUid`,
  `ZeroTrustAccessGroupAuthContext.identityProviderId`,
  `ZeroTrustAccessGroupGithubOrganization.identityProviderId`.
- `CloudflareZeroTrustAccessPolicy`, `id`:
  `ZeroTrustAccessApplicationPolicyId.id`.
- `CloudflareZeroTrustAccessServiceToken`, `id`:
  `ZeroTrustAccessPolicyServiceToken.tokenId`.
- `CloudflareZeroTrustDeviceCustomProfile`, `id`:
  `CloudflareZeroTrustDeviceCustomProfileLocalDomainFallback.policyId`,
  `DataCloudflareZeroTrustDeviceCustomProfileLocalDomainFallback.policyId`.
- `CloudflareZeroTrustDexRule`, `id`: `ZeroTrustDexTestTargetPolicies.id`.
- `CloudflareZeroTrustDlpCustomProfile`, `id`:
  `CloudflareZeroTrustDlpCustomEntry.profileId`.
- `CloudflareZeroTrustDlpDataTag`, `id`:
  `CloudflareZeroTrustDlpDataClass.dataTags`.
- `CloudflareZeroTrustDlpDataTagCategory`, `id`:
  `CloudflareZeroTrustDlpDataTag.categoryId`,
  `DataCloudflareZeroTrustDlpDataTag.categoryId`.
- `CloudflareZeroTrustDlpSensitivityGroup`, `id`:
  `CloudflareZeroTrustDlpSensitivityLevel.sensitivityGroupId`,
  `CloudflareZeroTrustDlpSensitivityLevelOrder.sensitivityGroupId`,
  `DataCloudflareZeroTrustDlpSensitivityLevel.sensitivityGroupId`,
  `DataCloudflareZeroTrustDlpSensitivityLevelOrder.sensitivityGroupId`,
  `ZeroTrustDlpDataClassSensitivityLevels.groupId`.
- `CloudflareZeroTrustDlpSensitivityLevel`, `id`:
  `CloudflareZeroTrustDlpSensitivityLevelOrder.levelIds`,
  `ZeroTrustDlpDataClassSensitivityLevels.levelId`.
- `CloudflareZeroTrustList`, `id`: `ZeroTrustAccessGroupEmailList.id`.
- `CloudflareZeroTrustTunnelCloudflared`, `id`:
  `CloudflareZeroTrustTunnelCloudflaredConfig.tunnelId`,
  `CloudflareZeroTrustTunnelCloudflaredRoute.tunnelId`,
  `DataCloudflareZeroTrustTunnelCloudflaredConfig.tunnelId`,
  `DataCloudflareZeroTrustTunnelCloudflaredToken.tunnelId`.
- `CloudflareZeroTrustTunnelCloudflaredVirtualNetwork`, `id`:
  `CloudflareZeroTrustTunnelCloudflaredRoute.virtualNetworkId`,
  `ZeroTrustAccessInfrastructureTargetIpv4.virtualNetworkId`,
  `ZeroTrustDeviceCustomProfileVirtualNetworks.allowed`,
  `ZeroTrustDeviceCustomProfileVirtualNetworks.defaultCase`.
- `CloudflareZeroTrustTunnelWarpConnector`, `id`:
  `DataCloudflareZeroTrustTunnelWarpConnectorToken.tunnelId`.

#### `terradart_appwrite/analytics.dart`

- `AppwriteAnalyticsProperty`, `id`: `AppwriteAnalyticsAnnotation.propertyId`.

#### `terradart_appwrite/app.dart`

- `AppwriteApp`, `id`: `AppwriteAppKey.appId`, `AppwriteAppSecret.appId`.
- `AppwriteAuthTeam`, `id`: `AppwriteApp.teamId`.

#### `terradart_appwrite/auth.dart`

- `AppwriteApp`, `id`: `AppwriteAuthTeamInstallation.appId`.
- `AppwriteAuthTeam`, `id`: `AppwriteAuthTeamInstallation.teamId`,
  `AppwriteAuthTeamMembership.teamId`.
- `AppwriteAuthUser`, `id`: `AppwriteAuthUserTarget.userId`,
  `AuthTeamMembershipMemberUserId.userId`.
- `AppwriteMessagingProvider`, `id`: `AppwriteAuthUserTarget.providerId`.

#### `terradart_appwrite/documentsdb.dart`

- `AppwriteDocumentsdb`, `id`: `AppwriteDocumentsdbCollection.databaseId`,
  `AppwriteDocumentsdbDocument.databaseId`,
  `AppwriteDocumentsdbIndex.databaseId`.
- `AppwriteDocumentsdbCollection`, `id`:
  `AppwriteDocumentsdbDocument.collectionId`,
  `AppwriteDocumentsdbIndex.collectionId`.

#### `terradart_appwrite/domain.dart`

- `AppwriteDomain`, `id`: `AppwriteDomainNameservers.domainId`,
  `AppwriteDomainNameserversVerification.domainId`,
  `AppwriteDomainRecord.domainId`.

#### `terradart_appwrite/messaging.dart`

- `AppwriteAuthUserTarget`, `id`: `AppwriteMessagingSubscriber.targetId`.

#### `terradart_appwrite/monitor.dart`

- `AppwriteEscalation`, `id`: `AppwriteMonitor.escalationId`.

#### `terradart_appwrite/storage.dart`

- `AppwriteStorageFile`, `id`: `AppwriteStorageFileToken.fileId`.

#### `terradart_appwrite/tablesdb.dart`

- `AppwriteTablesdbColumn`, `key`: `AppwriteTablesdbIndex.columns`.

#### `terradart_appwrite/vectorsdb.dart`

- `AppwriteVectorsdb`, `id`: `AppwriteVectorsdbCollection.databaseId`,
  `AppwriteVectorsdbDocument.databaseId`, `AppwriteVectorsdbIndex.databaseId`.
- `AppwriteVectorsdbCollection`, `id`:
  `AppwriteVectorsdbDocument.collectionId`,
  `AppwriteVectorsdbIndex.collectionId`.

### More Appwrite inputs with a fixed value set are enums

**Breaking (`terradart_appwrite`).** 22 inputs across 13 resources now take a
generated enum instead of a raw `String` (or `EnumList` instead of
`TfArg<List<String>>` on `AppwriteProjectEnvironment.resources`), after the
provider-hint extractor was taught to read non-literal `stringvalidator.OneOf`
value sets and stop computed type names from overwriting literal ones.

Pass a member with a dot shorthand (`.site`, `.a`, `.deny`). A value the enum
does not list goes through `.arg(.literal(...))`. Single values still take
`.variable(...)` and `.expression(...)`. For `AppwriteProjectEnvironment.resources`,
wrap enum members in `.literal([...])`; whole-list `.variable(...)` and
`.expression(...)` compile unchanged. The Terraform JSON is unchanged.

| Before | After |
|---|---|
| `AppwriteProxyRule('r', domain: .literal('app.example.com'), type: .literal('site'))` | `AppwriteProxyRule('r', domain: .literal('app.example.com'), type: .site)` |
| `AppwriteProjectEnvironment('staging', name: .literal('staging'), resources: .literal(['user', 'database']))` | `AppwriteProjectEnvironment('staging', name: .literal('staging'), resources: .literal([.user, .database]))` |
| `AppwriteProjectEnvironment('staging', name: .literal('staging'), resources: .variable('env_resources'))` | `AppwriteProjectEnvironment('staging', name: .literal('staging'), resources: .variable('env_resources'))` |
| `AppwriteWafRule('block', name: .literal('block'), type: .literal('deny'))` | `AppwriteWafRule('block', name: .literal('block'), type: .deny)` |
| `AppwriteProjectOauthProvider('gh', providerId: .literal('github'))` | `AppwriteProjectOauthProvider('gh', providerId: .github)` |

The inputs and their enum types:

- `AppwriteAnalyticsProperty.type` → `AnalyticsPropertyType`
- `AppwriteApp.type` → `AppType`
- `AppwriteAuthUserTarget.providerType` → `AuthUserTargetProviderType`
- `AppwriteDomainRecord.type` → `DomainRecordType`
- `AppwriteMonitor.method` → `MonitorMethod`
- `AppwriteMonitor.record` → `MonitorRecord`
- `AppwriteMonitor.severity` → `MonitorSeverity`
- `AppwriteMonitor.tlsMode` → `MonitorTlsMode`
- `AppwriteMonitor.type` → `MonitorType`
- `AppwriteProjectEmailTemplate.locale` → `ProjectEmailTemplateLocale`
- `AppwriteProjectEmailTemplate.type` → `ProjectEmailTemplateType`
- `AppwriteProjectEnvironment.resources` → `EnumList<ProjectEnvironmentResources>`
- `AppwriteProjectLdap.encryption` → `ProjectLdapEncryption`
- `AppwriteProjectOauthProvider.providerId` → `ProjectOauthProviderName`
- `AppwriteProjectPlatform.type` → `ProjectPlatformType`
- `AppwriteProjectSmtp.secure` → `ProjectSmtpSecure`
- `AppwriteProxyRule.redirectResourceType` → `ProxyRuleRedirectResourceType`
- `AppwriteProxyRule.type` → `ProxyRuleType`
- `AppwriteWafRule.challengeType` → `WafRuleChallengeType`
- `AppwriteWafRule.resourceType` → `WafRuleResourceType`
- `AppwriteWafRule.strategy` → `WafRuleStrategy`
- `AppwriteWafRule.type` → `WafRuleAction`

### Remaining Cloudflare inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_cloudflare`).** 127 more arguments (165 schema inputs)
of `terradart_cloudflare` that took a `TfArg<String>` or a
`TfArg<List<String>>` now take the `ref` of the resource they name, or of the
data source that reads it. To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `ZeroTrustAccessPolicyOidc(claimName: .literal('groups'), claimValue: .literal('eng'), identityProviderId: CloudflareZeroTrustAccessIdentityProvider('oidc', ...).id)` | `ZeroTrustAccessPolicyOidc(claimName: .literal('groups'), claimValue: .literal('eng'), identityProviderId: CloudflareZeroTrustAccessIdentityProvider('oidc', ...).ref)` |
| `CloudflareMagicTransitSiteAcl('acl', accountId: .literal('acc'), name: .literal('allow'), siteId: TfArg.variable('site_id'), ...)` | `CloudflareMagicTransitSiteAcl('acl', accountId: .literal('acc'), name: .literal('allow'), siteId: .variable('site_id'), ...)` |
| `CloudflareAccountDnsSettingsInternalView('v', accountId: .literal('acc'), name: .literal('corp'), zones: .literal(['z1']))` | `CloudflareAccountDnsSettingsInternalView('v', accountId: .literal('acc'), name: .literal('corp'), zones: .literal([.literal('z1')]))` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_cloudflare/account.dart`

- `CloudflareOrganization`, `id`:
  `CloudflareOrganizationProfile.organizationId`,
  `DataCloudflareOrganizationProfile.organizationId`.
- `CloudflareZone`, `id`: `CloudflareAccountDnsSettingsInternalView.zones`.
- `CloudflareZone`, `name`: `DataAccountDnsSettingsInternalViewFilter.zoneName`,
  `DataCloudflareAccountDnsSettingsInternalViews.zoneName`.

#### `terradart_cloudflare/ai.dart`

- `CloudflareAiGateway`, `id`: `CloudflareAiGatewayDynamicRouting.gatewayId`,
  `CloudflareAiSearchInstance.aiGatewayId`,
  `DataCloudflareAiGatewayDynamicRouting.gatewayId`.
- `CloudflareAiSearchNamespace`, `name`:
  `DataCloudflareAiSearchInstances.namespace`.

#### `terradart_cloudflare/cloudforce_one.dart`

- `CloudflareCloudforceOneRequest`, `id`:
  `CloudflareCloudforceOneRequestAsset.requestId`,
  `CloudflareCloudforceOneRequestMessage.requestId`,
  `DataCloudflareCloudforceOneRequestAsset.requestId`,
  `DataCloudflareCloudforceOneRequestMessage.requestId`.

#### `terradart_cloudflare/connectivity.dart`

- `CloudflareMtlsCertificate`, `id`:
  `ConnectivityDirectoryServiceTlsSettings.clientCertificate`.

#### `terradart_cloudflare/custom_hostname.dart`

- `CloudflareCustomCsr`, `id`: `CustomHostnameSsl.customCsrId`.

#### `terradart_cloudflare/data.dart`

- `CloudflareList`, `id`: `DataCloudflareListItems.listId`.
- `CloudflareWorker`, `id`: `DataCloudflareWorkerVersions.workerId`.

#### `terradart_cloudflare/dns.dart`

- `CloudflareDnsZoneTransfersTsig`, `id`:
  `CloudflareDnsZoneTransfersPeer.tsigId`.

#### `terradart_cloudflare/flagship.dart`

- `CloudflareFlagshipApp`, `id`: `CloudflareFlagshipFlag.appId`,
  `DataCloudflareFlagshipFlag.appId`, `DataCloudflareFlagshipFlags.appId`.

#### `terradart_cloudflare/hyperdrive.dart`

- `CloudflareMtlsCertificate`, `id`: `HyperdriveConfigMtls.mtlsCertificateId`.

#### `terradart_cloudflare/load_balancer.dart`

- `CloudflareLoadBalancerMonitor`, `id`: `CloudflareLoadBalancerPool.monitor`,
  `DataCloudflareLoadBalancerPools.monitor`,
  `DataLoadBalancerPoolFilter.monitor`.
- `CloudflareLoadBalancerMonitorGroup`, `id`:
  `CloudflareLoadBalancerPool.monitorGroup`.

#### `terradart_cloudflare/magic.dart`

- `CloudflareMagicTransitConnector`, `id`:
  `CloudflareMagicTransitSite.connectorId`.
- `CloudflareMagicTransitSite`, `id`: `CloudflareMagicTransitSiteAcl.siteId`,
  `CloudflareMagicTransitSiteLan.siteId`,
  `CloudflareMagicTransitSiteWan.siteId`,
  `DataCloudflareMagicTransitSiteAcl.siteId`,
  `DataCloudflareMagicTransitSiteAcls.siteId`,
  `DataCloudflareMagicTransitSiteLan.siteId`,
  `DataCloudflareMagicTransitSiteLans.siteId`,
  `DataCloudflareMagicTransitSiteWan.siteId`,
  `DataCloudflareMagicTransitSiteWans.siteId`.
- `CloudflareMagicTransitSiteLan`, `id`: `MagicTransitSiteAclLan1.lanId`,
  `MagicTransitSiteAclLan2.lanId`.
- `CloudflareMagicTransitSiteLan`, `name`: `MagicTransitSiteAclLan1.lanName`,
  `MagicTransitSiteAclLan2.lanName`.

#### `terradart_cloudflare/pages.dart`

- `CloudflarePagesProject`, `name`: `DataCloudflarePagesDomains.projectName`.

#### `terradart_cloudflare/pipeline.dart`

- `CloudflarePipeline`, `id`: `DataCloudflarePipelineSinks.pipelineId`,
  `DataCloudflarePipelineStreams.pipelineId`,
  `DataPipelineSinkFilter.pipelineId`, `DataPipelineStreamFilter.pipelineId`.

#### `terradart_cloudflare/r2.dart`

- `CloudflareQueue`, `id`: `CloudflareR2BucketEventNotification.queueId`,
  `DataCloudflareR2BucketEventNotification.queueId`.
- `CloudflareR2Bucket`, `name`:
  `CloudflareR2BucketEventNotification.bucketName`,
  `CloudflareR2BucketSippy.bucketName`,
  `DataCloudflareR2BucketEventNotification.bucketName`,
  `DataCloudflareR2BucketSippy.bucketName`.

#### `terradart_cloudflare/rules.dart`

- `CloudflareRuleset`, `id`: `RulesetActionParameters.rulesets`.

#### `terradart_cloudflare/secrets.dart`

- `CloudflareSecretsStore`, `id`: `CloudflareSecretsStoreSecret.storeId`,
  `DataCloudflareSecretsStoreSecret.storeId`,
  `DataCloudflareSecretsStoreSecrets.storeId`.

#### `terradart_cloudflare/security.dart`

- `CloudflareVulnerabilityScannerCredentialSet`, `id`:
  `DataCloudflareVulnerabilityScannerCredentials.credentialSetId`.

#### `terradart_cloudflare/share.dart`

- `CloudflareOrganization`, `id`: `ShareRecipients.organizationId`.
- `CloudflareShare`, `id`: `CloudflareShareRecipient.shareId`,
  `CloudflareShareResource.shareId`, `DataCloudflareShareRecipient.shareId`,
  `DataCloudflareShareRecipients.shareId`,
  `DataCloudflareShareResource.shareId`, `DataCloudflareShareResources.shareId`.

#### `terradart_cloudflare/snippet.dart`

- `CloudflareSnippet`, `snippet_name`: `SnippetRules.snippetName`.

#### `terradart_cloudflare/ssl.dart`

- `CloudflareCustomCsr`, `id`: `CloudflareCustomSsl.customCsrId`.
- `CloudflareMtlsCertificate`, `id`:
  `CloudflareCertificateAuthoritiesHostnameAssociations.mtlsCertificateId`,
  `DataCloudflareCertificateAuthoritiesHostnameAssociations.mtlsCertificateId`,
  `DataCloudflareMtlsCertificateAssociations.mtlsCertificateId`.

#### `terradart_cloudflare/waiting_room.dart`

- `CloudflareWaitingRoom`, `id`:
  `DataCloudflareWaitingRoomEvents.waitingRoomId`.

#### `terradart_cloudflare/workers.dart`

- `CloudflareQueue`, `queue_name`: `WorkerVersionBindings.queueName`.
- `CloudflareWorker`, `name`: `DataCloudflareWorkersDeployments.scriptName`.
- `CloudflareWorkflow`, `name`: `WorkerVersionBindings.workflowName`,
  `WorkersScriptBindings.workflowName`.
- `CloudflareZone`, `name`: `CloudflareWorkersCustomDomain.zoneName`,
  `DataCloudflareWorkersCustomDomains.zoneName`,
  `DataWorkersCustomDomainFilter.zoneName`.

#### `terradart_cloudflare/zero_trust.dart`

- `CloudflareWorker`, `id`: `ZeroTrustGatewayPolicyForward.workerId`.
- `CloudflareZeroTrustAccessCustomPage`, `id`:
  `CloudflareZeroTrustAccessApplication.customPages`.
- `CloudflareZeroTrustAccessIdentityProvider`, `id`:
  `ZeroTrustAccessApplicationAuthContext.identityProviderId`,
  `ZeroTrustAccessApplicationAzureAd.identityProviderId`,
  `ZeroTrustAccessApplicationGithubOrganization.identityProviderId`,
  `ZeroTrustAccessApplicationGsuite.identityProviderId`,
  `ZeroTrustAccessApplicationOidc.identityProviderId`,
  `ZeroTrustAccessApplicationOkta.identityProviderId`,
  `ZeroTrustAccessApplicationSaml.identityProviderId`,
  `ZeroTrustAccessGroupAzureAd.identityProviderId`,
  `ZeroTrustAccessGroupGsuite.identityProviderId`,
  `ZeroTrustAccessGroupOidc.identityProviderId`,
  `ZeroTrustAccessGroupOkta.identityProviderId`,
  `ZeroTrustAccessGroupSaml.identityProviderId`,
  `ZeroTrustAccessPolicyAuthContext.identityProviderId`,
  `ZeroTrustAccessPolicyAzureAd.identityProviderId`,
  `ZeroTrustAccessPolicyGithubOrganization.identityProviderId`,
  `ZeroTrustAccessPolicyGsuite.identityProviderId`,
  `ZeroTrustAccessPolicyOidc.identityProviderId`,
  `ZeroTrustAccessPolicyOkta.identityProviderId`,
  `ZeroTrustAccessPolicySaml.identityProviderId`.
- `CloudflareZeroTrustAccessTag`, `name`:
  `CloudflareZeroTrustAccessApplication.tags`.
- `CloudflareZeroTrustCasbFindingType`, `id`:
  `CloudflareZeroTrustCasbPolicy.findingTypeId`.
- `CloudflareZeroTrustCasbIntegration`, `id`:
  `CloudflareZeroTrustCasbFindingType.integrationIds`,
  `CloudflareZeroTrustCasbPolicy.integrationIds`.
- `CloudflareZeroTrustCwsBasicAuthCredential`, `id`:
  `CloudflareZeroTrustCwsBasicAuthSecret.credentialId`,
  `CloudflareZeroTrustCwsDeployment.basicAuthCredentialIds`,
  `DataCloudflareZeroTrustCwsBasicAuthSecret.credentialId`,
  `DataCloudflareZeroTrustCwsBasicAuthSecrets.credentialId`.
- `CloudflareZeroTrustCwsDeployment`, `id`:
  `DataCloudflareZeroTrustCwsBasicAuthCredentials.deploymentId`,
  `DataCloudflareZeroTrustCwsDomainAcls.deploymentId`,
  `DataCloudflareZeroTrustCwsPolicySets.deploymentId`,
  `DataZeroTrustCwsBasicAuthCredentialFilter.deploymentId`,
  `DataZeroTrustCwsDomainAclFilter.deploymentId`,
  `DataZeroTrustCwsPolicySetFilter.deploymentId`.
- `CloudflareZeroTrustCwsDomainAcl`, `id`:
  `CloudflareZeroTrustCwsDeployment.domainAclId`.
- `CloudflareZeroTrustCwsPolicy`, `id`:
  `ZeroTrustCwsPolicySetPolicies.policyId`.
- `CloudflareZeroTrustCwsPolicySet`, `id`:
  `CloudflareZeroTrustCwsDeployment.policySetIds`,
  `DataCloudflareZeroTrustCwsPolicies.policySetId`,
  `DataCloudflareZeroTrustCwsWorkloads.policySetId`,
  `DataZeroTrustCwsPolicyFindOneBy.policySetId`,
  `DataZeroTrustCwsWorkloadFindOneBy.policySetId`.
- `CloudflareZeroTrustCwsTenantStructure`, `id`:
  `CloudflareZeroTrustCwsTenantStructureNode.structureId`,
  `DataCloudflareZeroTrustCwsTenantStructureNode.structureId`,
  `DataCloudflareZeroTrustCwsTenantStructureNodes.structureId`.
- `CloudflareZeroTrustDeviceSubnet`, `id`:
  `CloudflareZeroTrustDeviceIpProfile.subnetId`.
- `CloudflareZeroTrustDlpDataClass`, `id`:
  `CloudflareZeroTrustDlpCustomProfile.dataClasses`.
- `CloudflareZeroTrustDlpDataTag`, `id`:
  `CloudflareZeroTrustDlpCustomProfile.dataTags`.
- `CloudflareZeroTrustDlpSensitivityGroup`, `id`:
  `DataCloudflareZeroTrustDlpSensitivityLevels.sensitivityGroupId`.
- `CloudflareZeroTrustTunnelCloudflaredVirtualNetwork`, `id`:
  `DataCloudflareZeroTrustTunnelCloudflaredRoutes.virtualNetworkId`,
  `DataZeroTrustTunnelCloudflaredRouteFilter.virtualNetworkId`.

### More Azure inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_azure`).** 52 more schema inputs (50 Dart arguments) of
`terradart_azure` that took a `TfArg<String>` or a `TfArg<List<String>>` now
take the `ref` of the resource they name, or of the data source that reads it.
To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `AzurermLinuxFunctionAppSlot('staging', functionAppId: AzurermLinuxFunctionApp('app', ...).id, ...)` | `AzurermLinuxFunctionAppSlot('staging', functionAppId: AzurermLinuxFunctionApp('app', ...).ref, ...)` |
| `AzurermLinuxFunctionAppSlot('staging', functionAppId: TfArg.variable('function_app_id'), ...)` | `AzurermLinuxFunctionAppSlot('staging', functionAppId: .variable('function_app_id'), ...)` |
| `AzurermRoleAssignment('assign', principalId: ..., roleDefinition: .roleDefinitionId(AzurermRoleDefinition('custom', ...).roleDefinitionResourceId), scope: ...)` | `AzurermRoleAssignment('assign', principalId: ..., roleDefinition: .roleDefinitionId(AzurermRoleDefinition('custom', ...).ref), scope: ...)` |
| `NetworkManagerScope(managementGroupIds: .literal(['/providers/Microsoft.Management/managementGroups/prod']))` | `NetworkManagerScope(managementGroupIds: .literal([.literal('/providers/Microsoft.Management/managementGroups/prod')]))` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_azure/api_management.dart`

- `AzurermApiManagementApiSchema`, `schema_id`:
  `ApiManagementApiOperationFormParameter.schemaId`,
  `ApiManagementApiOperationQueryParameter.schemaId`,
  `ApiManagementApiOperationRepresentation.schemaId`,
  `ApiManagementApiOperationTemplateParameter.schemaId`.
- `AzurermApiManagementCertificate`, `thumbprint`:
  `ApiManagementBackendCredentials.certificate`.

#### `terradart_azure/app_service.dart`

- `AzurermApiManagementApi`, `id`:
  `FunctionAppFlexConsumptionSiteConfig.apiManagementApiId`,
  `LinuxFunctionAppSiteConfig.apiManagementApiId`,
  `LinuxFunctionAppSlotSiteConfig.apiManagementApiId`,
  `LinuxWebAppSiteConfig.apiManagementApiId`,
  `LinuxWebAppSlotSiteConfig.apiManagementApiId`,
  `WindowsFunctionAppSiteConfig.apiManagementApiId`,
  `WindowsFunctionAppSlotSiteConfig.apiManagementApiId`,
  `WindowsWebAppSiteConfig.apiManagementApiId`,
  `WindowsWebAppSlotSiteConfig.apiManagementApiId`.
- `AzurermLinuxFunctionApp`, `id`: `AzurermLinuxFunctionAppSlot.functionAppId`.

#### `terradart_azure/batch.dart`

- `AzurermUserAssignedIdentity`, `id`:
  `BatchPoolRegistry.userAssignedIdentityId`.

#### `terradart_azure/cdn.dart`

- `AzurermCdnFrontdoorSecret`, `id`:
  `CdnFrontdoorCustomDomainTls.cdnFrontdoorSecretId`.

#### `terradart_azure/compute.dart`

- `AzurermAvailabilitySet`, `id`:
  `VirtualMachinePlacementAvailabilitySetId.availabilitySetId`.
- `AzurermCapacityReservationGroup`, `id`:
  `AzurermLinuxVirtualMachine.capacityReservationGroupId`,
  `AzurermWindowsVirtualMachine.capacityReservationGroupId`,
  `LinuxVirtualMachineScaleSetCapacityReservationGroupId.capacityReservationGroupId`,
  `WindowsVirtualMachineScaleSetCapacityReservationGroupId.capacityReservationGroupId`.
- `AzurermDiskEncryptionSet`, `id`: `ImageDataDisk.diskEncryptionSetId`,
  `ImageOsDisk.diskEncryptionSetId`,
  `OrchestratedVirtualMachineScaleSetDataDisk.diskEncryptionSetId`,
  `OrchestratedVirtualMachineScaleSetOsDisk.diskEncryptionSetId`.
- `AzurermManagedDisk`, `id`: `ImageDataDisk.managedDiskId`,
  `VirtualMachineStorageOsDisk.managedDiskId`.
- `AzurermPublicIpPrefix`, `id`:
  `OrchestratedVirtualMachineScaleSetPublicIpAddress.publicIpPrefixId`.

#### `terradart_azure/container_group.dart`

- `AzurermUserAssignedIdentity`, `id`:
  `ContainerGroupImageRegistryCredential.userAssignedIdentityId`.

#### `terradart_azure/container_registry.dart`

- `AzurermContainerRegistryAgentPool`, `name`:
  `ContainerRegistryTaskAgentPoolName.agentPoolName`.
- `AzurermContainerRegistryCredentialSet`, `id`:
  `AzurermContainerRegistryCacheRule.credentialSetId`.

#### `terradart_azure/data.dart`

- `AzurermCdnFrontdoorProfile`, `name`:
  `DataAzurermCdnFrontdoorSecret.profileName`.
- `AzurermManagementGroup`, `name`:
  `DataAzurermPolicyDefinition.managementGroupName`,
  `DataAzurermPolicyDefinitionBuiltIn.managementGroupName`,
  `DataAzurermPolicySetDefinition.managementGroupName`.
- `AzurermServicebusNamespace`, `name`:
  `DataAzurermServicebusTopicAuthorizationRule.namespaceName`.
- `AzurermServicebusTopic`, `name`:
  `DataAzurermServicebusTopicAuthorizationRule.topicName`.

#### `terradart_azure/hdinsight.dart`

- `AzurermKeyVaultKey`, `id`:
  `HdinsightHadoopClusterDiskEncryption.keyVaultKeyId`,
  `HdinsightHbaseClusterDiskEncryption.keyVaultKeyId`,
  `HdinsightInteractiveQueryClusterDiskEncryption.keyVaultKeyId`,
  `HdinsightKafkaClusterDiskEncryption.keyVaultKeyId`,
  `HdinsightSparkClusterDiskEncryption.keyVaultKeyId`.

#### `terradart_azure/kubernetes.dart`

- `AzurermProximityPlacementGroup`, `id`:
  `KubernetesClusterDefaultNodePool.proximityPlacementGroupId`.

#### `terradart_azure/managed_application.dart`

- `AzurermRoleDefinition`, `role_definition_id`:
  `ManagedApplicationDefinitionAuthorization.roleDefinitionId`.

#### `terradart_azure/marketplace.dart`

- `AzurermRoleDefinition`, `name`:
  `MarketplaceRoleAssignmentRoleDefinitionName.roleDefinitionName`.

#### `terradart_azure/network.dart`

- `AzurermCustomIpPrefix`, `id`: `AzurermPublicIpPrefix.customIpPrefixId`.
- `AzurermManagementGroup`, `id`: `NetworkManagerScope.managementGroupIds`.

#### `terradart_azure/role.dart`

- `AzurermRoleDefinition`, `role_definition_resource_id`:
  `RoleAssignmentRoleDefinitionId.roleDefinitionId`.

#### `terradart_azure/spring_cloud.dart`

- `AzurermSpringCloudStorage`, `name`:
  `SpringCloudAppCustomPersistentDisk.storageName`.

### More Google inputs that name another resource take `RefTo<R>`

**Breaking (`terradart_google`, `terradart_google_beta`).** 33 more inputs of
`terradart_google` and 2 more inputs of `terradart_google_beta` that took a
`TfArg<String>` or a `TfArg<List<String>>` now take the `ref` of the resource
they name, or of the data source that reads it. To rewrite a call:

1. Pass the `ref` where you passed an attribute of the resource. It emits the
   attribute listed below. For the same Terraform JSON with another attribute,
   wrap the attribute in `.arg(...)`.
2. Leave `.literal(...)`, `.variable(...)` and `.expression(...)` as they are.
   Drop an explicit `TfArg` from them, and drop a `const` around them, because
   `RefTo.literal` is not `const`.
3. Wrap any other `TfArg<String>`, such as a module output, in `.arg(...)`.
4. In a list, give each string its own `.literal(...)`.

| Before | After |
|---|---|
| `GoogleActiveDirectoryDomainTrust('trust', domain: GoogleActiveDirectoryDomain('ad', ...).domainName, ...)` | `GoogleActiveDirectoryDomainTrust('trust', domain: GoogleActiveDirectoryDomain('ad', ...).ref, ...)` |
| `GoogleComputeRouterInterface('iface', interconnectAttachment: GoogleComputeInterconnectAttachment('vlan', ...).selfLink, ...)` | `GoogleComputeRouterInterface('iface', interconnectAttachment: GoogleComputeInterconnectAttachment('vlan', ...).ref, ...)` |
| `GoogleNetworkServicesGrpcRoute('grpc', meshes: .literal([GoogleNetworkServicesMesh('app', ...).id.interpolation]), ...)` | `GoogleNetworkServicesGrpcRoute('grpc', meshes: .literal([GoogleNetworkServicesMesh('app', ...).ref]), ...)` |
| `GoogleNetworkServicesGrpcRoute('grpc', meshes: .literal(['projects/p/locations/global/meshes/app']), ...)` | `GoogleNetworkServicesGrpcRoute('grpc', meshes: .literal([.literal('projects/p/locations/global/meshes/app')]), ...)` |
| `ComputeInstanceFromMachineImageNetworkInterface(securityPolicy: GoogleComputeRegionSecurityPolicy('edge', ...).selfLink)` | `ComputeInstanceFromMachineImageNetworkInterface(securityPolicy: GoogleComputeRegionSecurityPolicy('edge', ...).ref)` |

The inputs follow by library. Each line gives the resource to pass, the
attribute its `ref` emits, and the inputs that take it.

#### `terradart_google/active_directory.dart`

- `GoogleActiveDirectoryDomain`, `domain_name`:
  `GoogleActiveDirectoryDomainTrust.domain`.

#### `terradart_google/apigee.dart`

- `GoogleApigeeEnvironment`, `name`:
  `GoogleApigeeApiProduct.environments`.

#### `terradart_google/backup_dr.dart`

- `GoogleBackupDrBackupVault`, `backup_vault_id`:
  `DataGoogleBackupDrDataSources.backupVaultId`.

#### `terradart_google/ces.dart`

- `GoogleCesGuardrail`, `id`:
  `GoogleCesApp.guardrails`.

#### `terradart_google/chronicle.dart`

- `GoogleChronicleDashboardChart`, `name`:
  `ChronicleNativeDashboardCharts.dashboardChart`.

#### `terradart_google/cloud_run.dart`

- `GoogleSqlDatabaseInstance`, `connection_name`:
  `CloudRunV2InstanceCloudSqlInstance.instances`.

#### `terradart_google/cloud_sql.dart`

- `GoogleSqlDatabase`, `name`:
  `SqlDatabaseInstanceClone.databaseNames`.

#### `terradart_google/clouddeploy.dart`

- `GoogleClouddeployTarget`, `name`:
  `ClouddeployTargetMultiTarget.targetIds`.

#### `terradart_google/compute.dart`

- `GoogleComputeInterconnect`, `id`:
  `ComputeInterconnectGroupInterconnects.interconnect`,
  `ComputeWireGroupInterconnects.interconnect`.
- `GoogleComputeInterconnectAttachment`, `self_link`:
  `ComputeInterconnectAttachmentGroupAttachments.attachment`,
  `GoogleComputeRouterInterface.interconnectAttachment`.
- `GoogleComputeInterconnectGroup`, `id`:
  `GoogleComputeInterconnectAttachmentGroup.interconnectGroup`.
- `GoogleComputeResourcePolicy`, `id`:
  `ComputeInstanceFromTemplateInitializeParams.resourcePolicies`.
- `GoogleComputeResourcePolicy`, `self_link`:
  `GoogleComputeInstanceFromTemplate.resourcePolicies`.
- `GoogleComputeSnapshot`, `name`:
  `ComputeInstanceFromTemplateInitializeParams.snapshot`.
- `GoogleComputeStoragePool`, `id`:
  `ComputeInstanceFromTemplateInitializeParams.storagePool`.

#### `terradart_google/database_migration.dart`

- `GoogleAlloydbCluster`, `cluster_id`:
  `DatabaseMigrationServiceConnectionProfilePostgresql.alloydbClusterId`.

#### `terradart_google/dataproc.dart`

- `GoogleDataprocCluster`, `id`:
  `DataprocClusterSparkHistoryServerConfig.dataprocCluster`.

#### `terradart_google/design.dart`

- `GoogleDesignCenterSpace`, `space_id`:
  `GoogleDesignCenterApplication.space`.

#### `terradart_google/dialogflow.dart`

- `GoogleDialogflowCxSecuritySettings`, `id`:
  `GoogleDialogflowCxWebhook.securitySettings`.

#### `terradart_google/discovery_engine.dart`

- `GoogleDiscoveryEngineDataStore`, `name`:
  `DiscoveryEngineControlBoostAction.dataStore`,
  `DiscoveryEngineControlFilterAction.dataStore`,
  `DiscoveryEngineControlPromoteAction.dataStore`.

#### `terradart_google/dlp.dart`

- `GoogleDataLossPreventionDeidentifyTemplate`, `id`:
  `DataLossPreventionJobTriggerTransformationConfig.deidentifyTemplate`.

#### `terradart_google/network.dart`

- `GoogleNetworkConnectivityGroup`, `id`:
  `GoogleNetworkConnectivitySpoke.group`.
- `GoogleNetworkConnectivityHub`, `id`:
  `GoogleNetworkConnectivityTransport.hub`.
- `GoogleNetworkSecurityTlsInspectionPolicy`, `id`:
  `GoogleNetworkSecurityFirewallEndpointAssociation.tlsInspectionPolicy`.
- `GoogleNetworkServicesGateway`, `id`:
  `GoogleNetworkServicesGrpcRoute.gateways`.
- `GoogleNetworkServicesMesh`, `id`:
  `GoogleNetworkServicesGrpcRoute.meshes`.

#### `terradart_google/oracle.dart`

- `GoogleOracleDatabaseAutonomousDatabase`, `name`:
  `OracleDatabaseAutonomousDatabaseSourceConfig.autonomousDatabase`.
- `GoogleOracleDatabaseCloudVmCluster`, `cloud_vm_cluster_id`:
  `DataGoogleOracleDatabaseDbNodes.cloudVmCluster`.

#### `terradart_google/vertex_ai.dart`

- `GoogleVertexAiPersistentResource`, `name`:
  `VertexAiCustomJobSpec.persistentResourceId`.

#### `terradart_google_beta/compute.dart`

- `GoogleComputeRegionSecurityPolicy`, `self_link`:
  `ComputeInstanceFromMachineImageNetworkInterface.securityPolicy`.
- `GoogleComputeResourcePolicy`, `self_link`:
  `GoogleComputeInstanceFromMachineImage.resourcePolicies`.

## 0.38.x → 0.39.0

### Cloudflare provider 5.30.0

**Breaking (`terradart_cloudflare`).** Provider 5.30.0 updates schemas,
validators, and output types across ten Cloudflare resources and data sources:

- **`CloudflareAccountSubscription` (`AccountSubscriptionRatePlan`)** —
  `AccountSubscriptionRatePlan.id` now takes `TfArg<String>?` instead of
  `AccountSubscriptionRatePlanId?`, and `AccountSubscriptionRatePlanId` is
  removed along with its ten values (`.free`, `.lite`, `.pro`, `.proPlus`,
  `.business`, `.enterprise`, `.partnersFree`, `.partnersPro`,
  `.partnersBusiness`, `.partnersEnterprise`) because upstream dropped the enum
  validator on `rate_plan.id`. Pass a string literal (using snake_case values
  such as `'pro_plus'` or `'partners_enterprise'`); the Terraform JSON is
  unchanged.
- **`CloudflareFlagshipFlag`** — `CloudflareFlagshipFlag.variations` now takes
  `TfArg<Object?>` instead of `TfArg<Map<String, String>>`, and its output
  getter `CloudflareFlagshipFlag.variations` now returns `TfRef<Object?>`
  instead of `TfRef<Map<String, String>>`. Existing `.literal({...})` map
  arguments keep compiling; update explicit `TfArg<Map<String, String>>`
  annotations and call sites reading the getter as `TfRef<Map<String, String>>`.
- **`CloudflareSecretsStoreSecret`** — `CloudflareSecretsStoreSecret.scopes`
  now takes `EnumList<SecretsStoreSecretScopes>?` instead of
  `TfArg<List<String>>?`, restoring the `SecretsStoreSecretScopes` enum
  (`.workers`, `.aiGateway`, `.dex`, `.access`, `.containers`, `.websearch`,
  `.agents`). Pass enum members instead of string literals; the Terraform JSON
  for the same values is unchanged.
- **`CloudflareTurnstileWidget`** — removes five list/pagination attributes
  dropped from `cloudflare_turnstile_widget`: constructor parameters and output
  getters `direction`, `filter`, `order`, `page`, and `perPage`, along with the
  `TurnstileWidgetDirection` (`.asc`, `.desc`) and `TurnstileWidgetOrder`
  (`.id`, `.sitekey`, `.name`, `.createdOn`, `.modifiedOn`) enums. Drop those
  arguments and remove any references to their getters or enums. (The data
  source enums `DataTurnstileWidgetDirection` and `DataTurnstileWidgetOrder`
  are unchanged.)
- **`CloudflareWorker` (`WorkerPreviewsBaseConfig`)** —
  `WorkerPreviewsBaseConfig.observability` now takes `WorkerObservability?`
  instead of `WorkerPreviewsBaseConfigObservability?`, and
  `WorkerPreviewsBaseConfigObservability` (with its separate `enabled`,
  `headSamplingRate`, `issues`, `logs`, `redactQueryString`, and `traces`
  fields) is removed because provider 5.30.0 aligned the top-level and preview
  `observability` block shapes. Replace explicit
  `WorkerPreviewsBaseConfigObservability` references with
  `WorkerObservability`; all six existing fields keep their names and types,
  `.new(...)` dot shorthands keep compiling, and the Terraform JSON is
  unchanged.
- **`CloudflareWorkersScript` (`WorkersScriptOutbound`)** —
  `WorkersScriptOutbound.params` now takes `List<WorkersScriptParams>?` instead
  of `TfArg<List<String>>?`. Wrap each parameter name in a
  `WorkersScriptParams` helper; Terraform JSON changes from a list of strings to
  a list of `{"name": "..."}` objects to match provider 5.30.0.
- **`DataCloudflareQueueConsumer`** — adds a new required `consumerId`
  (`TfArg<String>`) parameter. Pass the consumer ID on every call.
- **`DataCloudflareZeroTrustRiskBehavior`** — `accountId`
  (`RefTo<CloudflareAccount>`) is now required instead of optional. Pass
  `accountId` on every call.
- **`DataCloudflareZoneHold`** — the `DataCloudflareZoneHold.includeSubdomains`
  output getter now returns `TfRef<bool>` instead of `TfRef<String>`. Update
  call sites typed as `TfRef<String>` to accept `TfRef<bool>`.
- **`DataCloudflareZoneSetting`** — the `DataCloudflareZoneSetting.value`
  output getter now returns `TfRef<Object?>` instead of `TfRef<String>`. Update
  call sites typed as `TfRef<String>` to accept `TfRef<Object?>`.

| Before | After |
|---|---|
| `AccountSubscriptionRatePlan(id: AccountSubscriptionRatePlanId.proPlus)` | `AccountSubscriptionRatePlan(id: .literal('pro_plus'))` |
| `CloudflareFlagshipFlag('f', variations: TfArg<Map<String, String>>.literal({'on': 'true'}), ...)` | `CloudflareFlagshipFlag('f', variations: TfArg<Object?>.literal({'on': true}), ...)` |
| `CloudflareSecretsStoreSecret('s', scopes: .literal(['workers']), ...)` | `CloudflareSecretsStoreSecret('s', scopes: .literal([.workers]), ...)` |
| `CloudflareTurnstileWidget('w', direction: .asc, filter: .literal('app'), order: .name, page: .literal(1), perPage: .literal(25), ...)` | `CloudflareTurnstileWidget('w', ...)` |
| `WorkerPreviewsBaseConfig(observability: WorkerPreviewsBaseConfigObservability(enabled: .literal(true), redactQueryString: .literal(true)))` | `WorkerPreviewsBaseConfig(observability: WorkerObservability(enabled: .literal(true), redactQueryString: .literal(true)))` |
| `WorkersScriptOutbound(params: .literal(['user_id']))` | `WorkersScriptOutbound(params: [WorkersScriptParams(name: .literal('user_id'))])` |
| `DataCloudflareQueueConsumer('c', accountId: .literal('00000000000000000000000000000001'), queueId: .literal('00000000000000000000000000000001'))` | `DataCloudflareQueueConsumer('c', accountId: .literal('00000000000000000000000000000001'), consumerId: .literal('00000000000000000000000000000001'), queueId: .literal('00000000000000000000000000000001'))` |
| `DataCloudflareZeroTrustRiskBehavior('rb')` | `DataCloudflareZeroTrustRiskBehavior('rb', accountId: .literal('00000000000000000000000000000001'))` |

| Getter | Before | After |
|---|---|---|
| `CloudflareFlagshipFlag.variations` | `TfRef<Map<String, String>>` | `TfRef<Object?>` |
| `DataCloudflareZoneHold.includeSubdomains` | `TfRef<String>` | `TfRef<bool>` |
| `DataCloudflareZoneSetting.value` | `TfRef<String>` | `TfRef<Object?>` |

### Azure provider 5.16.0

**Breaking (`terradart_azure`).** Provider 5.16.0 documents the allowed string
values on two Oracle inputs (`azurerm_oracle_cloud_vm_cluster.license_model` and
`azurerm_oracle_exadata_infrastructure.maintenance_window.patching_mode`), so
codegen now types both as generated enums instead of `TfArg<String>`. The
Terraform JSON for the same values is unchanged.

- `AzurermOracleCloudVmCluster.licenseModel` now takes
  `OracleCloudVmClusterLicenseModel` (`.bringyourownlicense`,
  `.licenseincluded`).
- `OracleExadataInfrastructureMaintenanceWindow.patchingMode` now takes
  `OracleExadataInfrastructurePatchingMode` (`.rolling`, `.nonrolling`).

| Before | After |
|---|---|
| `AzurermOracleCloudVmCluster('vm', licenseModel: .literal('BringYourOwnLicense'), ...)` | `AzurermOracleCloudVmCluster('vm', licenseModel: .bringyourownlicense, ...)` |
| `OracleExadataInfrastructureMaintenanceWindow(patchingMode: .literal('ROLLING'))` | `OracleExadataInfrastructureMaintenanceWindow(patchingMode: .rolling)` |

## 0.37.x → 0.38.0

### Provider packages export each public name once

**Breaking (`terradart_google`, `terradart_google_beta`, `terradart_aws`,
`terradart_azure`, `terradart_cloudflare`, `terradart_appwrite`).** A Stack or
a tool can import any libraries of the provider packages together without an
`ambiguous_import` error:

- `package:terradart_google/google_beta.dart` is removed. Its
  `GoogleBetaProvider` and `GoogleProjectServiceIdentity` duplicated the ones
  `terradart_google_beta` generates. Add `terradart_google_beta` to your
  `dependencies` at the same caret as `terradart_google`, and import its
  `provider.dart` and `project.dart`. The Terraform JSON is unchanged.
- `terradart_google` no longer exports `kBetaProviderSource`. Import it from
  `package:terradart_google_beta/provider.dart`.
- Each `catalog.dart` names its list after its package: `terradartCatalog`
  becomes `terradartGoogleCatalog`, `terradartGoogleBetaCatalog`,
  `terradartAwsCatalog`, `terradartAzureCatalog`, `terradartCloudflareCatalog`
  or `terradartAppwriteCatalog`. `CatalogEntry` and `CatalogKind` are declared
  once, in `package:terradart_core/catalog.dart`, and every `catalog.dart`
  re-exports them, so their uses compile unchanged.

| Before | After |
|---|---|
| `import 'package:terradart_google/google_beta.dart'; GoogleProjectServiceIdentity('cloudasset', service: .literal('cloudasset.googleapis.com'))` | `import 'package:terradart_google_beta/project.dart'; GoogleProjectServiceIdentity('cloudasset', service: .literal('cloudasset.googleapis.com'))` |
| `import 'package:terradart_google/google_beta.dart'; GoogleBetaProvider(project: 'my-project')` | `import 'package:terradart_google_beta/provider.dart'; GoogleBetaProvider(project: 'my-project')` |
| `import 'package:terradart_google/provider.dart'; kBetaProviderSource` | `import 'package:terradart_google_beta/provider.dart'; kBetaProviderSource` |
| `import 'package:terradart_google/catalog.dart'; terradartCatalog.where((e) => e.kind == CatalogKind.dataSource)` | `import 'package:terradart_google/catalog.dart'; terradartGoogleCatalog.where((e) => e.kind == CatalogKind.dataSource)` |
| `import 'package:terradart_google_beta/catalog.dart'; terradartCatalog` | `import 'package:terradart_google_beta/catalog.dart'; terradartGoogleBetaCatalog` |
| `import 'package:terradart_aws/catalog.dart'; terradartCatalog` | `import 'package:terradart_aws/catalog.dart'; terradartAwsCatalog` |
| `import 'package:terradart_azure/catalog.dart'; terradartCatalog` | `import 'package:terradart_azure/catalog.dart'; terradartAzureCatalog` |
| `import 'package:terradart_cloudflare/catalog.dart'; terradartCatalog` | `import 'package:terradart_cloudflare/catalog.dart'; terradartCloudflareCatalog` |
| `import 'package:terradart_appwrite/catalog.dart'; terradartCatalog` | `import 'package:terradart_appwrite/catalog.dart'; terradartAppwriteCatalog` |

### Google provider constants are prefixed

**Breaking (`terradart_google`).** `kProviderSource` and
`kProviderVersionConstraint` are renamed `kGoogleProviderSource` and
`kGoogleProviderVersionConstraint`, like the prefixed constants of the other
provider packages (`kAwsProviderVersionConstraint`, `kTimeProviderSource`). The
values are unchanged, and the old names are removed.

| Before | After |
|---|---|
| `kProviderSource` | `kGoogleProviderSource` |
| `kProviderVersionConstraint` | `kGoogleProviderVersionConstraint` |

### `AwsProvider.retryMode` takes `AwsRetryMode`

**Breaking (`terradart_aws`).** `AwsProvider.retryMode` takes the
`AwsRetryMode` enum instead of a `String`. Its members `.standard` and
`.adaptive` are the two values the provider accepts. The Terraform JSON is
unchanged.

| Before | After |
|---|---|
| `AwsProvider(retryMode: 'adaptive')` | `AwsProvider(retryMode: .adaptive)` |

### Azure provider enums and `AzureProvider.unconfigured`

**Breaking (`terradart_azure`).** `AzureProvider.environment` takes
`AzureEnvironment` (`.public`, `.usgovernment`, `.china`), and
`AzureProvider.resourceProviderRegistrations` takes
`AzureResourceProviderRegistrations` (`.core`, `.extended`, `.all`, `.none`,
`.legacy`), instead of a `String`. The Terraform JSON is unchanged.

The `features` argument of `AzureProvider` no longer takes `null`. azurerm
requires a `features` block in a root module, so the unnamed constructor always
emits one, and an omitted argument still emits an empty block. A child module
or a configuration alias must not carry provider configuration, so the new
`AzureProvider.unconfigured` constructor emits no provider block. Register it
in a child-module Stack, or pass it with an alias to `addConfigurationAlias`,
which threw for every `AzureProvider` before. `terradart migrate` now
registers `AzureProvider.unconfigured` in child-module mode and for
`configuration_aliases`, so a migrated child module that the root calls with
`count` or `for_each` validates.

| Before | After |
|---|---|
| `AzureProvider(environment: 'usgovernment', resourceProviderRegistrations: 'none')` | `AzureProvider(environment: .usgovernment, resourceProviderRegistrations: .none)` |
| `AzureProvider(features: null)` | `AzureProvider()` |

### `terradart_cli` exports `runTerradart` and `kOpenTofuVersion` only

**Breaking (`terradart_cli`).** `package:terradart_cli/terradart_cli.dart` no
longer exports `Console`, `ProcessRunner`, `IoProcessRunner` or
`CapturedProcess`, and `runTerradart` no longer takes `runner` or `console`.
They were the CLI's test seams, and `Console.result` named a type the package
never exported. Call `runTerradart` with the arguments alone, or run the
command as a process to read its output.

| Before | After |
|---|---|
| `runTerradart(['plan'], runner: const IoProcessRunner())` | `runTerradart(['plan'])` |
| `runTerradart(['plan', '--json'], console: Console(out: print, err: print))` | `Process.run('dart', ['run', 'terradart_cli:terradart', 'plan', '--json'])` |

### `--define-file` writes to the path you give

**Breaking (`terradart_cli`).** When a command ran an environment or a
workspace, `--define-file <path>` got its name before the extension, like the
default file, so `--env stg --define-file app.stg.json` wrote
`app.stg.stg.json`. The flag now writes to `<path>` exactly. The default
`.terradart/<output>.json` and `terradart.dart_defines.file` in `pubspec.yaml`
still take the environment's or workspace's name. Point the client build at the
path the command gets:

| Command | Wrote | Writes |
|---|---|---|
| `terradart outputs --env stg --define-file ../app/dart_defines.json` | `../app/dart_defines.stg.json` | `../app/dart_defines.json` |
| `terradart apply --env stg --define-file app.stg.json` | `app.stg.stg.json` | `app.stg.json` |

### Secrets take Sensitive

**Breaking (`terradart_google`, `terradart_aws`).** Every input a provider
marks sensitive takes `Sensitive<T>`, which has no `.literal`. Synth already
rejected a literal there with a `SensitiveLiteral` issue; now it does not
compile. The inputs that still took a `TfArg<T>` were `metadataStartupScript`
on `GoogleComputeInstance` and `GoogleComputeInstanceTemplate`, which the
override marks sensitive, and the hand-written Google helpers in the table.
`AwsS3ObjectCopy.kmsKeyId` took a `RefTo<AwsKmsKey>`; pass the key's `arn`
getter. Pass a variable, an expression or an attribute getter.
`TfArg.variable(...)` returns a `TfArg<T>`, so write `.variable(...)` or pass
the handle `variable<T>()` returns. Synth output does not change.

| Before | After |
|---|---|
| `GoogleComputeInstance('vm', metadataStartupScript: .literal('echo hi'), ...)` | `GoogleComputeInstance('vm', metadataStartupScript: .expression(r'${file("startup.sh")}'), ...)` |
| `GoogleSecretManagerSecretVersion('v1', secret: ..., payload: .plaintext(.literal('s3cret')))` | `GoogleSecretManagerSecretVersion('v1', secret: ..., payload: .plaintext(.variable('secret_value')))` |
| `GoogleStorageBucketObject('o', bucket: ..., name: ..., body: .content(.literal('hello')))` | `GoogleStorageBucketObject('o', bucket: ..., name: ..., body: .content(.variable('object_content')))` |
| `StorageBucketObjectCustomerEncryption(encryptionKey: .literal('a2V5'))` | `StorageBucketObjectCustomerEncryption(encryptionKey: .variable('csek_key'))` |
| `BigqueryConnectionCloudSqlCredential(username: ..., password: .password(.literal('pw')))` | `BigqueryConnectionCloudSqlCredential(username: ..., password: .password(.variable('db_password')))` |
| `BigqueryConnectionConfigurationAuthenticationPassword(plaintext: .literal('pw'))` | `BigqueryConnectionConfigurationAuthenticationPassword(plaintext: .variable('db_password'))` |
| `CertificateManagerTrustConfigTrustAnchor(pemCertificate: TfArg.variable('anchor_pem'))` | `CertificateManagerTrustConfigTrustAnchor(pemCertificate: .variable('anchor_pem'))` |
| `AwsS3ObjectCopy('copy', kmsKeyId: AwsKmsKey('key').ref, ...)` | `AwsS3ObjectCopy('copy', kmsKeyId: AwsKmsKey('key').arn, ...)` |

### Hand-written Google helpers take TfArg and RefTo

**Breaking (`terradart_google`).** The hand-written Google helpers now take
their arguments the way generated ones do.

- The 25 list and map fields that took a bare `List<String>` or
  `Map<String, String>` take `TfArg<List<String>>` or
  `TfArg<Map<String, String>>`: wrap the value in `.literal(...)`, or pass a
  variable or an expression. They are the security policy source ranges, rule
  ids, header and content type lists, the managed SSL certificate's domains,
  the DNS response policy's local data records, the BigQuery routine's Spark
  options, the backend bucket's cache key lists, and the instance group
  manager's instance labels, metadata and machine types.
- The image and snapshot sources, the route's instance and VPN tunnel next
  hops, and the internal load balancer network of a DNS routing policy take a
  `RefTo` of the resource they name: pass its `ref`, or `RefTo.literal(...)`
  for one outside the Stack. The route and the image emit the `self_link`
  they emitted when you passed `selfLink`. A snapshot emits the disk's or the
  instant snapshot's `name`, so set the snapshot's `zone` when the provider
  has no default zone. The DNS routing policy emits the network's `id`.
- `GoogleApigeeSecurityMonitoringCondition` no longer writes
  `include_all_resources {}` for you: pass
  `const ApigeeSecurityMonitoringConditionIncludeAllResources()`. Synth output
  does not change.

| Before | After |
|---|---|
| `ComputeSecurityPolicyRuleMatchConfig(srcIpRanges: ['203.0.113.0/24'])` | `ComputeSecurityPolicyRuleMatchConfig(srcIpRanges: .literal(['203.0.113.0/24']))` |
| `ComputeManagedSslCertificateConfig(domains: ['app.example.com'])` | `ComputeManagedSslCertificateConfig(domains: .literal(['app.example.com']))` |
| `DnsResponsePolicyRuleLocalDataEntry(name: ..., type: ..., ttl: ..., rrdatas: ['10.0.0.20'])` | `DnsResponsePolicyRuleLocalDataEntry(name: ..., type: ..., ttl: ..., rrdatas: .literal(['10.0.0.20']))` |
| `BigqueryRoutineSparkOptions(properties: {'spark.executor.instances': '2'})` | `BigqueryRoutineSparkOptions(properties: .literal({'spark.executor.instances': '2'}))` |
| `GoogleComputeRoute('via_vm', nextHop: .instance(GoogleComputeInstance('vm', ...).selfLink), ...)` | `GoogleComputeRoute('via_vm', nextHop: .instance(GoogleComputeInstance('vm', ...).ref), ...)` |
| `GoogleComputeImage('image', source: .snapshot(GoogleComputeSnapshot('snap', ...).selfLink), ...)` | `GoogleComputeImage('image', source: .snapshot(GoogleComputeSnapshot('snap', ...).ref), ...)` |
| `GoogleComputeSnapshot('snap', source: .disk(GoogleComputeDisk('data', ...).selfLink), ...)` | `GoogleComputeSnapshot('snap', source: .disk(GoogleComputeDisk('data', ...).ref), zone: .literal('asia-northeast1-a'), ...)` |
| `DnsRecordSetRoutingPolicyInternalLoadBalancer(ipAddress: ..., networkUrl: GoogleComputeNetwork('vpc', ...).selfLink)` | `DnsRecordSetRoutingPolicyInternalLoadBalancer(ipAddress: ..., networkUrl: GoogleComputeNetwork('vpc', ...).ref)` |
| `GoogleComputeRoute('via_tunnel', nextHop: .vpnTunnel(TfArg.literal('projects/p/regions/r/vpnTunnels/t')), ...)` | `GoogleComputeRoute('via_tunnel', nextHop: .vpnTunnel(RefTo.literal('projects/p/regions/r/vpnTunnels/t')), ...)` |
| `GoogleApigeeSecurityMonitoringCondition('smc', conditionId: ..., orgId: ..., profile: ..., scope: ...)` | `GoogleApigeeSecurityMonitoringCondition('smc', conditionId: ..., orgId: ..., profile: ..., scope: ..., includeAllResources: const ApigeeSecurityMonitoringConditionIncludeAllResources())` |

### `terradart_core`: no hidden synth behavior

**Breaking (`terradart_core`, every provider package).** Synth now writes
what the Stack says and nothing else, and it reports at synth the outputs,
references and triggers Terraform would reject at plan.

- `Stack.devMode` and `Resource.supportsDeletionProtection` are removed.
  Synth writes `deletion_protection` only on a resource that sets it, so a
  disposable Stack sets it to `false` on each such resource.
- `DataRef` and `TfRef.data` are removed. An attribute of a data source is
  an `AttributeRef`, like one of a resource or a module call.
- `defaultValue` of `Stack.variable` takes `null` as a value: it writes
  `"default": null` and makes the variable optional, where it used to write
  nothing. A `null` default needs a nullable type, and a default that is not
  a `T` throws `ArgumentError`. `TfVariable.hasDefault` tells the two
  apart, and `TfType.optional` writes `optional(string, null)` for a `null`
  default. `terradart migrate` declares a `default = null` variable with a
  nullable type.
- `TfType.optional` writes its default in HCL syntax, so a `${` or `%{` in a
  default string is text Terraform keeps, where it used to be a template
  Terraform rejected or evaluated.
- `Resource.argMap` is a copy taken when the resource is built; writing to
  it throws `UnsupportedError`.
- A literal string is a Terraform template, so a `${var.<name>}` in it is
  an `UndeclaredVariable` when the Stack does not declare the variable.
  Escape text that holds `${` as `$${`.
- `SynthIssue` is no longer sealed, so a later release can add an issue
  without breaking a build: a `switch` over issues needs a default case.
- `Stack.requiredVersion` is a `String?`, because a `null`
  `requiredVersion` writes no `required_version`. The default stays
  `'>= 1.11.0'`. Code that reads it as a `String` handles `null`.
- An output that is not marked sensitive and reads a sensitive variable or
  field, directly or inside an expression, is a `SensitiveOutput` at synth.
  `addOutput` no longer throws `ArgumentError` for it.
- Synth also reports a sensitive input of a data source set to a literal
  (`SensitiveLiteral`), a reference to a block of any provider that was
  never added (`UnregisteredReference`), and a module output in
  `replaceTriggeredBy` (`InvalidLifecycle`).

New, not breaking: every generated data source takes `dependsOn`, which
synth now writes as `depends_on`.

| Before | After |
|---|---|
| `Stack.devMode` | `GoogleSecretManagerSecret('db_password', secretId: .literal('db-password'), replication: const .auto(.new()), deletionProtection: .literal(false))` |
| `DataRef<String>` | `AttributeRef<String>` |
| `TfRef.data<String>(project, 'number')` | `TfRef.attribute<String>(project, 'number')` |
| `stack.variable<String>('suffix', defaultValue: null)`, a required variable | `stack.variable<String>('suffix')` |
| a variable that defaults to `null` | `stack.variable<String?>('suffix', defaultValue: null)` |
| `topic.argMap['labels'] = TfArg.literal({'env': 'prod'})` | `GooglePubsubTopic('orders', name: .literal('orders'), labels: .literal({'env': 'prod'}))` |
| `TfArg.literal(r'arn:aws:iam::*:user/${var.user}')`, the text itself | `TfArg.literal(r'arn:aws:iam::*:user/$${var.user}')` |
| a `switch` that lists every `SynthIssue` subtype | `switch (issue as SynthIssue) { UndeclaredVariable(:final name) => name, _ => issue.message }` |
| `ArgumentError` from `stack.addOutput('db_password', dbPassword)` | `stack.addOutput('db_password', dbPassword, sensitive: true)` |

### Azure provider 5.15.0

**Breaking (`terradart_azure`).** Provider 5.15.0 adds `managed_rules.exception`
to `azurerm_web_application_firewall_policy` in upstream azurerm #33581. Because
the new block defines its own `rule_group` block, `match_variable` enum, and
`selector_match_operator` enum with different shapes and value sets, codegen
splits three existing types under `managed_rules.exclusion`:

- `WebApplicationFirewallPolicyExcludedRuleSet.ruleGroup` now takes
  `WebApplicationFirewallPolicyExcludedRuleSetRuleGroup` instead of
  `WebApplicationFirewallPolicyRuleGroup`. Its `ruleGroupName` and
  `excludedRules` fields are unchanged.
- `WebApplicationFirewallPolicyExclusion.matchVariable` now takes
  `WebApplicationFirewallPolicyExclusionMatchVariable` instead of
  `WebApplicationFirewallPolicyMatchVariable`. All nine exclusion values are
  unchanged: `.requestargkeys`, `.requestargnames`, `.requestargvalues`,
  `.requestcookiekeys`, `.requestcookienames`, `.requestcookievalues`,
  `.requestheaderkeys`, `.requestheadernames`, and `.requestheadervalues`.
- `WebApplicationFirewallPolicyExclusion.selectorMatchOperator` now takes
  `WebApplicationFirewallPolicyExclusionSelectorMatchOperator` instead of
  `WebApplicationFirewallPolicySelectorMatchOperator`. All five values are
  unchanged: `.contains`, `.endswith`, `.equals`, `.equalsany`, and
  `.startswith`.

Dot shorthands such as `.new(...)`, `.requestheadervalues`, and `.equals` keep
compiling, and Terraform JSON output is unchanged. Only explicit references to
the old type names break.

| Before | After |
|---|---|
| `WebApplicationFirewallPolicyExcludedRuleSet(ruleGroup: [WebApplicationFirewallPolicyRuleGroup(ruleGroupName: .literal('REQUEST-942-APPLICATION-ATTACK-SQLI'))])` | `WebApplicationFirewallPolicyExcludedRuleSet(ruleGroup: [WebApplicationFirewallPolicyExcludedRuleSetRuleGroup(ruleGroupName: .literal('REQUEST-942-APPLICATION-ATTACK-SQLI'))])` |
| `WebApplicationFirewallPolicyExclusion(matchVariable: WebApplicationFirewallPolicyMatchVariable.requestheadervalues, selector: .literal('User-Agent'), selectorMatchOperator: WebApplicationFirewallPolicySelectorMatchOperator.equals)` | `WebApplicationFirewallPolicyExclusion(matchVariable: WebApplicationFirewallPolicyExclusionMatchVariable.requestheadervalues, selector: .literal('User-Agent'), selectorMatchOperator: WebApplicationFirewallPolicyExclusionSelectorMatchOperator.equals)` |

### `TfJsonEncoder.defaultRequiredVersion` removed

**Breaking (`terradart_core`, internal library).**
`TfJsonEncoder.defaultRequiredVersion` (exported from
`package:terradart_core/internal.dart`) was unused after
`Stack.requiredVersion` took over the `'>= 1.11.0'` default in `0.32.0`, and is
now removed. Read `Stack.requiredVersion` instead.
`TfJsonEncoder.resourceBlock` no longer takes
`devModeInjectDeletionProtection`, which went with `Stack.devMode`.

### AWS provider 6.74.0

**Breaking (`terradart_aws`).** Provider 6.74.0 adds `ontap_configuration` to
`aws_fsx_s3_access_point_attachment` and requires exactly one of
`ontap_configuration` and `openzfs_configuration`.
`AwsFsxS3AccessPointAttachment.openzfsConfiguration` moves onto the required
sealed argument `volume` (`FsxS3AccessPointAttachmentVolume`, with
`.ontapConfiguration(...)` and `.openzfsConfiguration(...)`).

Because `ontap_configuration` and `openzfs_configuration` have different
`file_system_identity` block shapes, the OpenZFS identity helper and its `type`
enum are disambiguated:
`FsxS3AccessPointAttachmentOpenzfsConfiguration.fileSystemIdentity` takes
`FsxS3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity` (previously
`FsxS3AccessPointAttachmentFileSystemIdentity`), and its `type` field takes
`FsxS3AccessPointAttachmentOpenzfsConfigurationType` (previously
`FsxS3AccessPointAttachmentFileSystemIdentityType`). The helper fields (`type`
and `posixUser`) and the `.posix` value are unchanged, so `.new(...)` and
`.posix` dot shorthands compile unchanged. The Terraform JSON for existing
OpenZFS attachments is unchanged.

| Before | After |
|---|---|
| `AwsFsxS3AccessPointAttachment('a', name: .literal('a'), type: .openzfs, openzfsConfiguration: [FsxS3AccessPointAttachmentOpenzfsConfiguration(volumeId: .literal('fsvol-12345678'))])` | `AwsFsxS3AccessPointAttachment('a', name: .literal('a'), type: .openzfs, volume: .openzfsConfiguration([FsxS3AccessPointAttachmentOpenzfsConfiguration(volumeId: .literal('fsvol-12345678'))]))` |
| `FsxS3AccessPointAttachmentOpenzfsConfiguration(volumeId: .literal('fsvol-12345678'), fileSystemIdentity: [FsxS3AccessPointAttachmentFileSystemIdentity(type: FsxS3AccessPointAttachmentFileSystemIdentityType.posix)])` | `FsxS3AccessPointAttachmentOpenzfsConfiguration(volumeId: .literal('fsvol-12345678'), fileSystemIdentity: [FsxS3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity(type: FsxS3AccessPointAttachmentOpenzfsConfigurationType.posix)])` |

### API enablement is explicit

**Breaking (`terradart_google`).** `enableApis`, `Apis.required` and `Barrels`
are removed, so no call adds `google_project_service` or `time_sleep`
resources the Stack does not declare. Add one `GoogleProjectService` per API
and, where the Stack waited for propagation, a `TimeSleep` that the API-gated
resources depend on ([Enabling APIs](https://terradart.dev/docs/providers/google/#enabling-apis)).

The plan stays empty when the new resources match what the Stack synthesized
before. Read the APIs from the `google_project_service` resources in your
current `tf-out/main.tf.json`, keep their local names (`api_` and the API
without `.googleapis.com`) and `disable_on_destroy = false`, and keep the
`api_propagation` sleep with its `create_duration` and its `triggers` map from
each service's local name to its `id`. A barrel enabled the API of every
factory in it, so that list can be longer than the resources the Stack uses.

`terradart_google` no longer depends on `terradart_time`. A Stack that waits
already has `TimeProvider` from `terradart_time`; keep that dependency in its
`pubspec.yaml`.

To work out an API in code, `package:terradart_google/project.dart` now
exports `requiredApiForTerraformType`, the `GoogleApi` a wrapped resource type
needs. It follows the Google API Discovery documents, so a few answers differ
from what `Apis.required` derived: a BigQuery connection, for example, needs
`GoogleApi.bigqueryconnection`, not `GoogleApi.bigquery`.

| Before | After |
|---|---|
| `StackApis(stack).enableApis([.pubsub])` | `GoogleProjectService('api_pubsub', service: .pubsub, disableOnDestroy: .literal(false))`, then `TimeSleep('api_propagation', createDuration: .duration(const Duration(seconds: 60)), triggers: ..., dependsOn: [...])` |
| `StackApis(stack).enableApis([.apigee], propagationDelay: Duration.zero)` | `GoogleProjectService('api_apigee', service: .apigee, disableOnDestroy: .literal(false))` and no `TimeSleep` |
| `Apis.required(barrels: [Barrels.redis])` | `[GoogleProjectService('api_redis', service: .redis, disableOnDestroy: .literal(false))]` |

### Google API names are typed

**Breaking (`terradart_google`).** `GoogleProjectService` and
`DataGoogleProjectService` take the API as a `GoogleApi`, so a misspelled API
no longer compiles. Every API a wrapped resource type needs is a member, named
after the part before `.googleapis.com` (`.pubsub`, `.networkconnectivity`).
Name another Google API with `.custom('servicemanagement.googleapis.com')`,
which throws unless the name ends in `.googleapis.com`. A Terraform variable,
another block's attribute, or a service that is not a Google API (a Cloud
Endpoints `*.cloud.goog` service) goes in `.arg(...)`. The Terraform JSON is
unchanged.

A loop over API names iterates the members, with the name each local name
needs beside it.

| Before | After |
|---|---|
| `GoogleProjectService('api_pubsub', service: .literal('pubsub.googleapis.com'))` | `GoogleProjectService('api_pubsub', service: .pubsub)` |
| `GoogleProjectService('api_endpoints', service: .literal('endpoints.googleapis.com'))` | `GoogleProjectService('api_endpoints', service: .custom('endpoints.googleapis.com'))` |
| `GoogleProjectService('api', service: TfArg.variable('api'))` | `GoogleProjectService('api', service: .arg(TfArg.variable('api')))` |
| `DataGoogleProjectService('compute', service: .literal('compute.googleapis.com'))` | `DataGoogleProjectService('compute', service: .compute)` |
| `[for (final api in ['run', 'iam']) GoogleProjectService('api_$api', service: .literal('$api.googleapis.com'))]` | `[for (final (name, api) in [('run', GoogleApi.run), ('iam', GoogleApi.iam)]) GoogleProjectService('api_$name', service: api)]` |

## 0.36.x → 0.37.0

### Dart 3.12 is the minimum SDK

**Breaking (every package).** All `terradart_*` packages declare
`sdk: ^3.12.0` (was `^3.10.0`; `terradart_codegen` was `^3.11.0`). Upgrade the
Dart SDK to 3.12 or later (`dart --version`), raise the lower bound in your
stack's `pubspec.yaml`:

```yaml
environment:
  sdk: ^3.12.0
```

and run `dart pub upgrade`. Install or update the CLI with
`dart install terradart_cli` ([PATH setup](https://terradart.dev/docs/cli/#install)),
or run one-off commands without installing via
`dart run terradart_cli:terradart@ <command>`.

### Azure provider 5.14.0

**Breaking (`terradart_azure`).** Extracting hints from local schema maps in
provider 5.14.0 types the validated enums and `ConflictsWith` pair that
`azurerm_consumption_budget_management_group`, `azurerm_sentinel_automation_rule`,
`azurerm_storage_share_file`, and the five `azurerm_hdinsight_*_cluster`
resources enforce. `AzurermStorageShareFile.source` and `sourceContent` merge
into the sealed `StorageShareFileSource` choice (`.source(...)`,
`.sourceContent(...)`), and the validated string inputs take their generated
enum types. The Terraform JSON for the same values is unchanged.

| Before | After |
|---|---|
| `AzurermSentinelAutomationRule('r', triggersOn: .literal('Incidents'), triggersWhen: .literal('Created'), ...)` | `AzurermSentinelAutomationRule('r', triggersOn: .incidents, triggersWhen: .created, ...)` |
| `SentinelAutomationRuleActionIncident(classification: .literal('Undetermined'), severity: .literal('High'), status: .literal('Active'), ...)` | `SentinelAutomationRuleActionIncident(classification: .undetermined, severity: .high, status: .active, ...)` |
| `AzurermStorageShareFile('f', source: .literal('a.txt'), ...)` | `AzurermStorageShareFile('f', source: .source(.literal('a.txt')), ...)` |
| `AzurermStorageShareFile('f', sourceContent: .literal('hi'), ...)` | `AzurermStorageShareFile('f', source: .sourceContent(.literal('hi')), ...)` |
| `ConsumptionBudgetManagementGroupNotification(operator: .literal('EqualTo'), thresholdType: .literal('Actual'), ...)` | `ConsumptionBudgetManagementGroupNotification(operator: .equalto, thresholdType: .actual, ...)` |
| `HdinsightHadoopClusterHeadNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightHadoopClusterHeadNode(vmSize: .standardD3V2, ...)` |
| `HdinsightHadoopClusterWorkerNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightHadoopClusterWorkerNode(vmSize: .standardD3V2, ...)` |
| `HdinsightHadoopClusterZookeeperNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightHadoopClusterZookeeperNode(vmSize: .standardD3V2, ...)` |
| `HdinsightHbaseClusterHeadNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightHbaseClusterHeadNode(vmSize: .standardD3V2, ...)` |
| `HdinsightHbaseClusterWorkerNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightHbaseClusterWorkerNode(vmSize: .standardD3V2, ...)` |
| `HdinsightHbaseClusterZookeeperNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightHbaseClusterZookeeperNode(vmSize: .standardD3V2, ...)` |
| `HdinsightInteractiveQueryClusterHeadNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightInteractiveQueryClusterHeadNode(vmSize: .standardD3V2, ...)` |
| `HdinsightInteractiveQueryClusterWorkerNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightInteractiveQueryClusterWorkerNode(vmSize: .standardD3V2, ...)` |
| `HdinsightInteractiveQueryClusterZookeeperNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightInteractiveQueryClusterZookeeperNode(vmSize: .standardD3V2, ...)` |
| `HdinsightKafkaClusterHeadNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightKafkaClusterHeadNode(vmSize: .standardD3V2, ...)` |
| `HdinsightKafkaClusterKafkaManagementNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightKafkaClusterKafkaManagementNode(vmSize: .standardD3V2, ...)` |
| `HdinsightKafkaClusterWorkerNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightKafkaClusterWorkerNode(vmSize: .standardD3V2, ...)` |
| `HdinsightKafkaClusterZookeeperNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightKafkaClusterZookeeperNode(vmSize: .standardD3V2, ...)` |
| `HdinsightSparkClusterHeadNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightSparkClusterHeadNode(vmSize: .standardD3V2, ...)` |
| `HdinsightSparkClusterWorkerNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightSparkClusterWorkerNode(vmSize: .standardD3V2, ...)` |
| `HdinsightSparkClusterZookeeperNode(vmSize: .literal('Standard_D3_V2'), ...)` | `HdinsightSparkClusterZookeeperNode(vmSize: .standardD3V2, ...)` |

### Cloudflare provider 5.29.0

**Breaking (`terradart_cloudflare`).** Provider 5.29.0 introduces several schema
changes and removes two upstream enum/conflict constraints:

- `CloudflareSecretsStoreSecret.scopes` is now optional `TfArg<List<String>>?`
  instead of required `EnumList<SecretsStoreSecretScopes>`, and
  `SecretsStoreSecretScopes` is removed.
- `LoadBalancerRules.overrides` now takes `LoadBalancerRulesOverrides` instead
  of `LoadBalancerOverrides` (disambiguated from `LoadBalancerPoolSetsOverrides`).
- `WorkersScriptPlacement.mode` now takes `WorkersScriptPlacementMode` instead
  of `WorkersScriptMode` (disambiguated from `WorkersScriptCodeUpdateStrategyMode`).
- `ZeroTrustAccessApplicationPolicies.mfaConfig` now shares
  `ZeroTrustAccessApplicationMfaConfig` (removing
  `ZeroTrustAccessApplicationPoliciesMfaConfig` and
  `ZeroTrustAccessApplicationMfaConfigAllowedAuthenticators`; `allowedAuthenticators`
  replaces `sshPivKey` with `pivKey` and `sshFido2Key` on
  `ZeroTrustAccessApplicationAllowedAuthenticators`).
- `ListItems` replaces its sealed `value` (`ListValue`) with plain `asn`,
  `hostname`, `ip`, and `redirect` fields because the provider dropped the
  mutual-exclusion constraint.
- `CloudflarePrecursor` replaces `defaultMode` (`PrecursorDefaultMode`) and
  `enforcementRules` (`PrecursorEnforcementRules`) with `mode` (`PrecursorMode`
  values `off`, `monitor`, `arm`), `showInterstitial`, and `rules`
  (`PrecursorRules`). `DataCloudflarePrecursor.defaultMode` is also removed.
- `DataCloudflareWorkersCustomDomain` and `DataCloudflareWorkersCustomDomains`
  now require `accountId`.
- `FlagshipFlagClausesClausesClauses` now requires `attribute`, `operator`, and
  `value`, and removes `clauses` and `logicalOperator`.
- Upstream also removed `WorkerVersionBindings.retry` (`WorkerVersionRetry`),
  `ZeroTrustGatewayPolicyRuleSettings.auditSsh`
  (`ZeroTrustGatewayPolicyAuditSsh`), `foundationDns` on
  `AccountDnsSettingsZoneDefaults`, `CloudflareZoneDnsSettings`, and
  `DataCloudflareZoneDnsSettings`, `organizationId` on
  `CloudflareShareRecipient`, `appCount` on `CloudflareZeroTrustAccessPolicy`,
  `limit` and `offset` on `DataCloudflareOriginCaCertificates` and
  `DataOriginCaCertificateFilter`, and `namespace` on
  `DataAiSearchInstanceFilter`.

| Before | After |
|---|---|
| `CloudflareSecretsStoreSecret('s', scopes: .literal([.workers]), ...)` | `CloudflareSecretsStoreSecret('s', scopes: .literal(['workers']), ...)` |
| `LoadBalancerRules(overrides: LoadBalancerOverrides(ttl: .literal(30)))` | `LoadBalancerRules(overrides: LoadBalancerRulesOverrides(ttl: .literal(30)))` |
| `WorkersScriptPlacement(mode: WorkersScriptMode.smart)` | `WorkersScriptPlacement(mode: WorkersScriptPlacementMode.smart)` |
| `ZeroTrustAccessApplicationPolicies(mfaConfig: ZeroTrustAccessApplicationPoliciesMfaConfig(allowedAuthenticators: .literal([.totp])), ...)` | `ZeroTrustAccessApplicationPolicies(mfaConfig: ZeroTrustAccessApplicationMfaConfig(allowedAuthenticators: .literal([.totp])), ...)` |
| `ListItems(value: .ip(.literal('192.0.2.1')))` | `ListItems(ip: .literal('192.0.2.1'))` |
| `CloudflarePrecursor('p', defaultMode: .minFriction, enforcementRules: [PrecursorEnforcementRules(expression: .literal('true'), mode: .maxSecurity)], ...)` | `CloudflarePrecursor('p', mode: .monitor, rules: [PrecursorRules(expression: .literal('true'), showInterstitial: .literal(false))], ...)` |
| `DataCloudflareWorkersCustomDomain('d')` | `DataCloudflareWorkersCustomDomain('d', accountId: .literal('00000000000000000000000000000001'))` |
| `DataCloudflareWorkersCustomDomains('d')` | `DataCloudflareWorkersCustomDomains('d', accountId: .literal('00000000000000000000000000000001'))` |

### Google provider 8.12.0

**Breaking (`terradart_google`).** Provider 8.12.0 exposes `backend_service`
in GA on `google_compute_global_forwarding_rule`, where it is mutually
exclusive with `target`. `GoogleComputeGlobalForwardingRule.target` now takes
the required sealed `ComputeGlobalForwardingRuleTarget` choice (`.target(...)`
or `.backendService(...)`). The Terraform JSON for existing rules is unchanged.

| Before | After |
|---|---|
| `GoogleComputeGlobalForwardingRule('fe', name: .literal('fe'), target: .literal('proxy'))` | `GoogleComputeGlobalForwardingRule('fe', name: .literal('fe'), target: .target(.literal('proxy')))` |

#### Beta-only types now in `terradart_google`

**Breaking (`terradart_google_beta`).** Provider 8.12.0 promoted
`google_cloud_identity_policy` and the seven `google_saas_runtime_*` resources
(`google_saas_runtime_release`, `google_saas_runtime_rollout_kind`,
`google_saas_runtime_saas`, `google_saas_runtime_tenant`,
`google_saas_runtime_unit`, `google_saas_runtime_unit_kind`, and
`google_saas_runtime_unit_operation`) to GA, so `GoogleCloudIdentityPolicy`,
`GoogleSaasRuntimeRelease`, `GoogleSaasRuntimeRolloutKind`,
`GoogleSaasRuntimeSaas`, `GoogleSaasRuntimeTenant`, `GoogleSaasRuntimeUnit`,
`GoogleSaasRuntimeUnitKind`, and `GoogleSaasRuntimeUnitOperation` (with their
helper and enum types) move from `terradart_google_beta` to `terradart_google`
(`package:terradart_google/identity.dart` and
`package:terradart_google/saas_runtime.dart`).
`package:terradart_google_beta/identity.dart` and
`package:terradart_google_beta/saas_runtime.dart` are gone. Change the import;
the compiler finds every use. The constructors, fields, helpers, and enums are
unchanged. The factories no longer pin `provider = google-beta`, so the
resources move to the `google` provider (`GoogleProvider` must be in the
Stack). Confirm that `terraform plan` shows no replacement before you apply.
Pass a registered `GoogleBetaProvider` as `provider` to keep a resource on the
beta provider.

### Google provider 8.11.0

**Breaking (`terradart_google`).** Provider 8.11.0 promotes `vpc_access`
(Direct VPC Access) to GA on `google_app_engine_standard_app_version`, where it
conflicts with `vpc_access_connector`. `GoogleAppEngineStandardAppVersion.vpcAccessConnector`
moves onto the nullable sealed argument `connectivity`
(`.vpcAccessConnector(...)` or `.vpcAccess(...)`).

The same release adds a top-level `modality` input to `google_ces_deployment`,
which takes `CesDeploymentModality`. `CesDeploymentWebWidgetConfig.modality`
moves from `CesDeploymentModality` to `CesDeploymentWebWidgetConfigModality`
(the same members; dot-shorthand calls do not change).

Magic Modules 8.11.0 also changes computed-only (`output: true`) fields from
`Enum` to `String`, removing 46 unused output-only enum types from
`terradart_google` (including `CloudfunctionsFunctionStatus`,
`DataFusionInstanceState`, `IntegrationsAuthConfigCredentialType`,
`RedisClusterState`, and `SpannerInstanceState`) and 6 from
`terradart_google_beta` (`FirebaseDatabaseInstanceState`,
`FirebaseExtensionsInstanceState`, `FirebaseHostingCustomDomainOwnershipState`,
`NetworkSecuritySacAttachmentState`, `NetworkSecuritySacRealmState`, and
`VertexAiModelGardenEnableModelEnablementState`). None were accepted by any
constructor; the output getters already returned `TfRef<String>`. The Terraform
JSON for existing resources is unchanged.

| Before | After |
|---|---|
| `GoogleAppEngineStandardAppVersion('v', vpcAccessConnector: AppEngineStandardAppVersionVpcAccessConnector(name: .literal('c')), ...)` | `GoogleAppEngineStandardAppVersion('v', connectivity: .vpcAccessConnector(AppEngineStandardAppVersionVpcAccessConnector(name: .literal('c'))), ...)` |
| `CesDeploymentWebWidgetConfig(modality: CesDeploymentModality.chatOnly)` | `CesDeploymentWebWidgetConfig(modality: CesDeploymentWebWidgetConfigModality.chatOnly)` |

#### Beta-only types now in `terradart_google`

**Breaking (`terradart_google_beta`).** Provider 8.11.0 promoted
`google_dataform_config`, `google_dataform_repository_release_config`, and
`google_dataform_repository_workflow_config` to GA, so `GoogleDataformConfig`,
`GoogleDataformRepositoryReleaseConfig`, and
`GoogleDataformRepositoryWorkflowConfig` (with their helper types
`DataformRepositoryReleaseConfigCodeCompilationConfig`,
`DataformRepositoryWorkflowConfigInvocationConfig`, and
`DataformRepositoryWorkflowConfigIncludedTargets`) move from
`terradart_google_beta` to `terradart_google`
(`package:terradart_google/dataform.dart`).
`package:terradart_google_beta/dataform.dart` is gone. Change the import; the
compiler finds every use. The constructors, fields, and helpers are unchanged.
The factories no longer pin `provider = google-beta`, so the resources move to
the `google` provider (`GoogleProvider` must be in the Stack). Confirm that
`terraform plan` shows no replacement before you apply. Pass a registered
`GoogleBetaProvider` as `provider` to keep a resource on the beta provider.

### AWS provider 6.73.0

**Breaking (`terradart_aws`).** Provider 6.73.0 adds `azure` (with
`scope_configuration`) to `connector_provider` on
`aws_securityhub_connector_v2` and removes the `ExactlyOneOf` validator between
`jira_cloud` and `service_now`. `SecurityhubConnectorV2ConnectorProvider` is
now a plain helper class with optional `azure`, `jiraCloud`, and `serviceNow`
fields instead of a sealed class, and
`SecurityhubConnectorV2ConnectorProviderJiraCloud` and
`SecurityhubConnectorV2ConnectorProviderServiceNow` are removed.

The same release narrows the nested statement blocks of
`aws_wafv2_web_acl_rule` to the shapes AWS WAFv2 accepts. Nested
`and_statement`, `or_statement`, and `not_statement` blocks no longer accept
`managed_rule_group_statement`, `rate_based_statement`, or
`rule_group_reference_statement`, which remain only on the top-level
`Wafv2WebAclRuleStatement`. `and_statement` no longer directly nests
`and_statement` (`Wafv2WebAclRuleAndStatementStatement.andStatement` is
removed) and `or_statement` no longer directly nests `or_statement`
(`Wafv2WebAclRuleStatementStatement.orStatement` is removed). Because the
three combinators now have distinct child shapes, they take separate helper
types instead of sharing `Wafv2WebAclRuleAndStatement`,
`Wafv2WebAclRuleStatementAndStatement`, and
`Wafv2WebAclRuleAndStatementAndStatement` (removed):

- `Wafv2WebAclRuleStatement.notStatement` takes `Wafv2WebAclRuleNotStatement`
  and `.orStatement` takes `Wafv2WebAclRuleOrStatement` (both previously
  `Wafv2WebAclRuleAndStatement`).
- `Wafv2WebAclRuleAndStatementStatement.notStatement` takes
  `Wafv2WebAclRuleStatementNotStatement` and `.orStatement` takes
  `Wafv2WebAclRuleStatementOrStatement` (both previously
  `Wafv2WebAclRuleStatementAndStatement`).
- `Wafv2WebAclRuleStatementAndStatement.statement` takes
  `Wafv2WebAclRuleStatementAndStatementStatement` (previously
  `Wafv2WebAclRuleStatementStatement`).
- `Wafv2WebAclRuleStatementStatement.andStatement` and `.notStatement` take
  `Wafv2WebAclRuleStatementAndStatement` (previously
  `Wafv2WebAclRuleAndStatementAndStatement`).

A `.new(...)` shorthand compiles unchanged wherever the child fields remain.
The Terraform JSON for the same values is unchanged.

| Before | After |
|---|---|
| `AwsSecurityhubConnectorV2('c', name: .literal('c'), connectorProvider: [.jiraCloud([.new(projectKey: .literal('PROJ'))])])` | `AwsSecurityhubConnectorV2('c', name: .literal('c'), connectorProvider: [SecurityhubConnectorV2ConnectorProvider(jiraCloud: [.new(projectKey: .literal('PROJ'))])])` |
| `AwsSecurityhubConnectorV2('c', name: .literal('c'), connectorProvider: [.serviceNow([.new(instanceName: .literal('i'), secretArn: .literal('a'))])])` | `AwsSecurityhubConnectorV2('c', name: .literal('c'), connectorProvider: [SecurityhubConnectorV2ConnectorProvider(serviceNow: [.new(instanceName: .literal('i'), secretArn: .literal('a'))])])` |
| `Wafv2WebAclRuleStatement(notStatement: [Wafv2WebAclRuleAndStatement(...)])` | `Wafv2WebAclRuleStatement(notStatement: [Wafv2WebAclRuleNotStatement(...)])` |
| `Wafv2WebAclRuleStatement(orStatement: [Wafv2WebAclRuleAndStatement(...)])` | `Wafv2WebAclRuleStatement(orStatement: [Wafv2WebAclRuleOrStatement(...)])` |
| `Wafv2WebAclRuleAndStatementStatement(notStatement: [Wafv2WebAclRuleStatementAndStatement(...)])` | `Wafv2WebAclRuleAndStatementStatement(notStatement: [Wafv2WebAclRuleStatementNotStatement(...)])` |
| `Wafv2WebAclRuleAndStatementStatement(orStatement: [Wafv2WebAclRuleStatementAndStatement(...)])` | `Wafv2WebAclRuleAndStatementStatement(orStatement: [Wafv2WebAclRuleStatementOrStatement(...)])` |
| `Wafv2WebAclRuleStatementAndStatement(statement: [Wafv2WebAclRuleStatementStatement(...)])` | `Wafv2WebAclRuleStatementAndStatement(statement: [Wafv2WebAclRuleStatementAndStatementStatement(...)])` |
| `Wafv2WebAclRuleStatementStatement(andStatement: [Wafv2WebAclRuleAndStatementAndStatement(...)])` | `Wafv2WebAclRuleStatementStatement(andStatement: [Wafv2WebAclRuleStatementAndStatement(...)])` |
| `Wafv2WebAclRuleStatementStatement(notStatement: [Wafv2WebAclRuleAndStatementAndStatement(...)])` | `Wafv2WebAclRuleStatementStatement(notStatement: [Wafv2WebAclRuleStatementAndStatement(...)])` |
| `Wafv2WebAclRuleAndStatementStatement(managedRuleGroupStatement: [Wafv2WebAclRuleManagedRuleGroupStatement(...)])` | `Wafv2WebAclRuleStatement(managedRuleGroupStatement: [Wafv2WebAclRuleManagedRuleGroupStatement(...)])` |
| `Wafv2WebAclRuleAndStatementStatement(rateBasedStatement: [Wafv2WebAclRuleRateBasedStatement(...)])` | `Wafv2WebAclRuleStatement(rateBasedStatement: [Wafv2WebAclRuleRateBasedStatement(...)])` |

### Appwrite provider 2.7.0

**Breaking (`terradart_appwrite`).** Provider 2.7.0 removes the
`stringvalidator.OneOf` validator from `appwrite_proxy_rule.type` and adds
redirect and API rule fields, so `AppwriteProxyRule.type` takes a
`TfArg<String>` instead of `ProxyRuleType`, and `ProxyRuleType`
(`ProxyRuleType.site`, `ProxyRuleType.function`) is removed. The Terraform JSON
for the same value is unchanged.

| Before | After |
|---|---|
| `AppwriteProxyRule('r', domain: .literal('example.com'), resourceId: .literal('site'), type: .site)` | `AppwriteProxyRule('r', domain: .literal('example.com'), resourceId: .literal('site'), type: .literal('site'))` |
| `AppwriteProxyRule('r', domain: .literal('example.com'), resourceId: .literal('fn'), type: .function)` | `AppwriteProxyRule('r', domain: .literal('example.com'), resourceId: .literal('fn'), type: .literal('function'))` |

### Google provider 8.10.0

**Breaking (`terradart_google`).** Magic Modules 8.10.0 removed `exactly_one_of`
from 23 resource definitions where the provider schema did not enforce the
constraint. Those sealed arguments and blocks are now plain fields and helper
classes again, and `SpannerInstanceOverrides.autoscalingLimits` shares
`SpannerInstanceAutoscalingLimits` with the top-level autoscaling config.

Provider 8.10.0 also adds `transformation_error_handling` to the
`deidentify_config` block of `google_data_loss_prevention_deidentify_template`
and changes `settings.ip_configuration.psc_config` on
`google_sql_database_instance` to a single block.
`DataLossPreventionDeidentifyTemplateDeidentifyConfig` is now a helper class
whose `transformation` field takes the
`DataLossPreventionDeidentifyTemplateTransformation` choice
(`.infoTypeTransformations(...)`, `.recordTransformations(...)`,
`.imageTransformations(...)`), and `SqlDatabaseInstanceIpConfiguration.pscConfig`
takes one `SqlDatabaseInstancePscConfig` instead of a list. The Terraform JSON
for the same values is unchanged.

| Before | After |
|---|---|
| `BigqueryAnalyticsHubListingBigqueryDataset(selectedResources: [.table(.literal('t'))], ...)` | `BigqueryAnalyticsHubListingBigqueryDataset(selectedResources: [BigqueryAnalyticsHubListingSelectedResources(table: .literal('t'))], ...)` |
| `CloudRunServiceLivenessProbe(check: .httpGet(.new()))` | `CloudRunServiceLivenessProbe(httpGet: .new())` |
| `CloudRunServiceReadinessProbe(check: .httpGet(.new()))` | `CloudRunServiceReadinessProbe(httpGet: .new())` |
| `CloudRunServiceStartupProbe(check: .tcpSocket(.new()))` | `CloudRunServiceStartupProbe(tcpSocket: .new())` |
| `CloudbuildTriggerDeveloperConnectEventConfig(event: .push(.new(revision: .branch(.literal('main')))), ...)` | `CloudbuildTriggerDeveloperConnectEventConfig(push: .new(branch: .literal('main')), ...)` |
| `CloudbuildTriggerRepositoryEventConfig(event: .push(.new(revision: .branch(.literal('main')))))` | `CloudbuildTriggerRepositoryEventConfig(push: .new(branch: .literal('main')))` |
| `ClouddeployAutomationRepairRolloutRule(repairPhases: [.retry(.new())], ...)` | `ClouddeployAutomationRepairRolloutRule(repairPhases: [ClouddeployAutomationRepairPhases(retry: .new())], ...)` |
| `ClouddeployCustomTargetTypeIncludeSkaffoldModules(source: .git(.new(repo: .literal('r'))))` | `ClouddeployCustomTargetTypeIncludeSkaffoldModules(git: .new(repo: .literal('r')))` |
| `Cloudfunctions2FunctionBuildConfig(source: .storageSource(.new()), updatePolicy: .automaticUpdatePolicy())` | `Cloudfunctions2FunctionBuildConfig(source: .new(storageSource: .new()), automaticUpdatePolicy: .new())` |
| `Cloudfunctions2FunctionRepoSource(revision: .branchName(.literal('main')))` | `Cloudfunctions2FunctionRepoSource(branchName: .literal('main'))` |
| `ComputeBackendServiceTlsSettings(subjectAltNames: [.dnsName(.literal('a'))])` | `ComputeBackendServiceTlsSettings(subjectAltNames: [ComputeBackendServiceSubjectAltNames(dnsName: .literal('a'))])` |
| `ComputeRegionBackendServiceTlsSettings(subjectAltNames: [.dnsName(.literal('a'))])` | `ComputeRegionBackendServiceTlsSettings(subjectAltNames: [ComputeRegionBackendServiceSubjectAltNames(dnsName: .literal('a'))])` |
| `ConfigDeploymentTerraformBlueprint(source: .gcsSource(.literal('gs://b/p')))` | `ConfigDeploymentTerraformBlueprint(gcsSource: .literal('gs://b/p'))` |
| `DatabaseMigrationServiceConnectionProfileAuthorizedNetworks(expiration: .ttl(.literal('60s')), ...)` | `DatabaseMigrationServiceConnectionProfileAuthorizedNetworks(ttl: .literal('60s'), ...)` |
| `DataplexTaskSpark(driver: .sqlScript(.literal('SELECT 1')))` | `DataplexTaskSpark(sqlScript: .literal('SELECT 1'))` |
| `DataplexTaskVpcNetwork(target: .network(.literal('n')))` | `DataplexTaskVpcNetwork(network: .literal('n'))` |
| `DatastreamConnectionProfilePostgresqlProfile(sslConfig: .serverVerification(.new(caCertificate: ...)), ...)` | `DatastreamConnectionProfilePostgresqlProfile(sslConfig: .new(serverVerification: .new(caCertificate: ...)), ...)` |
| `DiscoveryEngineDataStoreDocumentProcessingConfig(defaultParsingConfig: .digitalParsingConfig(.new()))` | `DiscoveryEngineDataStoreDocumentProcessingConfig(defaultParsingConfig: .new(digitalParsingConfig: .new()))` |
| `DiscoveryEngineRecommendationEngineMediaRecommendationEngineConfig(engineFeaturesConfig: .mostPopularConfig(.new()))` | `DiscoveryEngineRecommendationEngineMediaRecommendationEngineConfig(engineFeaturesConfig: .new(mostPopularConfig: .new()))` |
| `FirestoreFieldIndexes(mode: .order(.ascending))` | `FirestoreFieldIndexes(order: .ascending)` |
| `GoogleClouddeployAutomation('a', rules: [.promoteReleaseRule(.new(id: .literal('r')))], ...)` | `GoogleClouddeployAutomation('a', rules: [ClouddeployAutomationRules(promoteReleaseRule: .new(id: .literal('r')))], ...)` |
| `GoogleComputeBackendService('b', localityLbPolicies: [.policy(.new(name: .roundRobin))], ...)` | `GoogleComputeBackendService('b', localityLbPolicies: [ComputeBackendServiceLocalityLbPolicies(policy: .new(name: .roundRobin))], ...)` |
| `GoogleDataLossPreventionDeidentifyTemplate('t', deidentifyConfig: .infoTypeTransformations(.new(transformations: [])), ...)` | `GoogleDataLossPreventionDeidentifyTemplate('t', deidentifyConfig: DataLossPreventionDeidentifyTemplateDeidentifyConfig(transformation: .infoTypeTransformations(.new(transformations: []))), ...)` |
| `GoogleNetworkSecurityClientTlsPolicy('p', clientCertificate: .grpcEndpoint(.new(targetUri: .literal('u'))), serverValidationCa: [.grpcEndpoint(.new(targetUri: .literal('u')))], ...)` | `GoogleNetworkSecurityClientTlsPolicy('p', clientCertificate: NetworkSecurityClientTlsPolicyClientCertificate(grpcEndpoint: .new(targetUri: .literal('u'))), serverValidationCa: [NetworkSecurityClientTlsPolicyServerValidationCa(grpcEndpoint: .new(targetUri: .literal('u')))], ...)` |
| `GoogleNetworkSecurityServerTlsPolicy('p', serverCertificate: .grpcEndpoint(.new(targetUri: .literal('u'))), ...)` | `GoogleNetworkSecurityServerTlsPolicy('p', serverCertificate: NetworkSecurityServerTlsPolicyServerCertificate(grpcEndpoint: .new(targetUri: .literal('u'))), ...)` |
| `MonitoringAlertPolicyConditionSql(schedule: .minutes(.new(periodicity: .literal(5))), test: .booleanTest(.new(column: .literal('c'))), ...)` | `MonitoringAlertPolicyConditionSql(minutes: .new(periodicity: .literal(5)), booleanTest: .new(column: .literal('c')), ...)` |
| `NetworkSecurityServerTlsPolicyMtlsPolicy(clientValidationCa: [.grpcEndpoint(.new(targetUri: .literal('u')))])` | `NetworkSecurityServerTlsPolicyMtlsPolicy(clientValidationCa: [NetworkSecurityServerTlsPolicyClientValidationCa(grpcEndpoint: .new(targetUri: .literal('u')))])` |
| `NetworkServicesHttpRouteHeaders(match: .exactMatch(.literal('v')), ...)` | `NetworkServicesHttpRouteHeaders(exactMatch: .literal('v'), ...)` |
| `NetworkServicesHttpRouteMatches(match: .fullPathMatch(.literal('/p')))` | `NetworkServicesHttpRouteMatches(fullPathMatch: .literal('/p'))` |
| `NetworkServicesHttpRouteQueryParameters(match: .exactMatch(.literal('v')), ...)` | `NetworkServicesHttpRouteQueryParameters(exactMatch: .literal('v'), ...)` |
| `PubsubTopicCloudStorage(format: .avroFormat(), ...)` | `PubsubTopicCloudStorage(avroFormat: .new(), ...)` |
| `SpannerInstanceAutoscalingLimits(min: .minNodes(.literal(1)), max: .maxNodes(.literal(2)))` | `SpannerInstanceAutoscalingLimits(minNodes: .literal(1), maxNodes: .literal(2))` |
| `SpannerInstanceOverrides(autoscalingLimits: SpannerInstanceOverridesAutoscalingLimits(min: .minNodes(.literal(1)), max: .maxNodes(.literal(2))), ...)` | `SpannerInstanceOverrides(autoscalingLimits: SpannerInstanceAutoscalingLimits(minNodes: .literal(1), maxNodes: .literal(2)), ...)` |
| `SpannerInstancePartitionAutoscalingLimits(minCapacity: .minNodes(.literal(1)), maxCapacity: .maxNodes(.literal(2)))` | `SpannerInstancePartitionAutoscalingLimits(minNodes: .literal(1), maxNodes: .literal(2))` |
| `SqlDatabaseInstanceIpConfiguration(pscConfig: [SqlDatabaseInstancePscConfig(pscEnabled: .literal(true))])` | `SqlDatabaseInstanceIpConfiguration(pscConfig: SqlDatabaseInstancePscConfig(pscEnabled: .literal(true)))` |
| `VertexAiIndexConfig(algorithmConfig: .treeAhConfig(.new()), ...)` | `VertexAiIndexConfig(algorithmConfig: .new(treeAhConfig: .new()), ...)` |
| `VertexAiReasoningEngineCustomizationConfigs(memoryTopics: [.customMemoryTopic(.new(label: .literal('l'), description: .literal('d')))])` | `VertexAiReasoningEngineCustomizationConfigs(memoryTopics: [VertexAiReasoningEngineMemoryTopics(customMemoryTopic: .new(label: .literal('l'), description: .literal('d')))])` |
| `VertexAiReasoningEngineTtlConfig(policy: .defaultTtl(.literal('3600s')))` | `VertexAiReasoningEngineTtlConfig(defaultTtl: .literal('3600s'))` |

### Google provider 8.9.0

**Breaking (`terradart_google`).** Provider 8.9.0 adds `scheduling_policy`
to `google_bigquery_reservation_assignment`, and an assignment sets exactly
one of it and `job_type`. `GoogleBigqueryReservationAssignment.jobType` is
replaced by the required `workload`, whose `.jobType(...)` variant takes the
same enum and whose `.schedulingPolicy(...)` variant takes a
`BigqueryReservationAssignmentSchedulingPolicy`.

The same release adds `custom_container_image` to the `workbench_runtime`
block of `google_colab_notebook_execution`, which sets exactly one of it and
`vm_image`. `ColabNotebookExecutionWorkbenchRuntime` is sealed. Its
`.vmImage(...)` variant takes the `ColabNotebookExecutionVmImage` the
`vmImage` field took. The Terraform JSON for the same value is unchanged.

| Before | After |
|---|---|
| `GoogleBigqueryReservationAssignment('a', jobType: .query, ...)` | `GoogleBigqueryReservationAssignment('a', workload: .jobType(.query), ...)` |
| `ColabNotebookExecutionWorkbenchRuntime(vmImage: ...)` | `ColabNotebookExecutionWorkbenchRuntime.vmImage(...)` |

#### Beta-only types now in `terradart_google`

**Breaking (`terradart_google_beta`).** Provider 8.9.0 promoted
`google_dataflow_flex_template_job` and
`google_network_services_service_lb_policies` to GA, so
`GoogleDataflowFlexTemplateJob` and `GoogleNetworkServicesServiceLbPolicies`
move from `terradart_google_beta` to `terradart_google`
(`package:terradart_google/dataflow.dart` and
`package:terradart_google/network.dart`). `package:terradart_google_beta/dataflow.dart`
is gone. Change the import; the compiler finds every use. The fields are the
same, except that `isolationConfig` and its
`NetworkServicesServiceLbPoliciesIsolationConfig` helper are removed. The
provider keeps `isolation_config` in google-beta only. The factories no
longer pin `provider = google-beta`, so the resources move to the `google`
provider (`GoogleProvider` must be in the Stack). Confirm that
`terraform plan` shows no replacement before you apply. Pass
`provider: 'google-beta'` to keep a resource on the beta provider.

### AWS provider 6.71.0

**Breaking (`terradart_aws`).** Provider 6.71.0 adds
`route53_resolved_ip_validation` to `aws_networkfirewall_firewall_policy`,
whose `action` takes `NetworkfirewallFirewallPolicyAction` (`reject`, `drop`,
`alert`). The `action` of a stateful rule group `override` block takes
`NetworkfirewallFirewallPolicyOverrideAction`, which has `dropToAlert`. A dot
shorthand such as `.dropToAlert` compiles unchanged. The Terraform JSON for the
same value is unchanged.

| Before | After |
|---|---|
| `NetworkfirewallFirewallPolicyOverride(action: NetworkfirewallFirewallPolicyAction.dropToAlert)` | `NetworkfirewallFirewallPolicyOverride(action: NetworkfirewallFirewallPolicyOverrideAction.dropToAlert)` |

## 0.35.x → 0.36.0

### Google inputs the migrator could not build are typed

**Breaking (`terradart_google`).** `terradart migrate` now writes every
Google input with its typed shape. Ten inputs had a hand-written shape that
it could not build for every value, and it kept those resources in
Terraform. For the four enum lists, that happened only with a whole-list
variable or expression. They now take the shape the rest of the package
uses. The Terraform JSON for the same
value is unchanged.

Four enum lists were a bare Dart list. They take `EnumList<E>`, so the
members go inside `.literal([...])` and the whole list can be a
`.variable(...)` or an `.expression(...)`. These are
`GoogleMonitoringUptimeCheckConfig.selectedRegions`,
`GoogleStorageNotification.eventTypes`,
`BigqueryDatasetAccessAuthorizedDataset.targetTypes` and
`GkeBackupBackupPlanExclusionWindowDaysOfWeek.daysOfWeek`.

The firewall `rulePolicy` is derived from the provider's `allow` / `deny`
group. `.allow(...)` and `.deny(...)` take a list of `ComputeFirewallAllow`
or `ComputeFirewallDeny`, whose `ports` is a `TfArg<List<String>>`.
`ComputeFirewallAllowPolicy`, `ComputeFirewallDenyPolicy`,
`ComputeFirewallAllowRule` and `ComputeFirewallDenyRule` are removed.

The autoscaler `scalingSchedules` of `ComputeAutoscalerAutoscalingPolicy`
and `ComputeRegionAutoscalerAutoscalingPolicy` is a list. Each schedule
takes its `name`, which was the map key.

`ChronicleDashboardChartVisualization.axisType` set both axes. It is
replaced by `xAxes` and `yAxes`, each a list of `ChronicleDashboardChartAxis`
with `axisType`, `displayName`, `min` and `max`.

`ComputeSecurityPolicyRulesMatch` and `ComputeRegionSecurityPolicyRulesMatch`
are sealed. `.config(...)` and `.expr(...)` build them as before. Their
`versionedExpr`, `config` and `expr` getters are removed.

| Before | After |
|---|---|
| `GoogleMonitoringUptimeCheckConfig('u', selectedRegions: [.usa, .europe, .asiaPacific], ...)` | `GoogleMonitoringUptimeCheckConfig('u', selectedRegions: .literal([.usa, .europe, .asiaPacific]), ...)` |
| `GoogleStorageNotification('n', eventTypes: [.objectFinalize], ...)` | `GoogleStorageNotification('n', eventTypes: .literal([.objectFinalize]), ...)` |
| `BigqueryDatasetAccessAuthorizedDataset(dataset: ..., targetTypes: [.views])` | `BigqueryDatasetAccessAuthorizedDataset(dataset: ..., targetTypes: .literal([.views]))` |
| `GkeBackupBackupPlanExclusionWindowDaysOfWeek(daysOfWeek: [.monday])` | `GkeBackupBackupPlanExclusionWindowDaysOfWeek(daysOfWeek: .literal([.monday]))` |
| `GoogleComputeFirewall('f', rulePolicy: .allow(protocol: .literal('tcp'), ports: ['443']), ...)` | `GoogleComputeFirewall('f', rulePolicy: .allow([.new(protocol: .literal('tcp'), ports: .literal(['443']))]), ...)` |
| `ComputeAutoscalerAutoscalingPolicy(scalingSchedules: {'peak': .new(minRequiredReplicas: .literal(4), schedule: .literal('0 9 * * *'), durationSec: .literal(3600))}, ...)` | `ComputeAutoscalerAutoscalingPolicy(scalingSchedules: [.new(name: .literal('peak'), minRequiredReplicas: .literal(4), schedule: .literal('0 9 * * *'), durationSec: .literal(3600))], ...)` |
| `ChronicleDashboardChartVisualization(axisType: .value)` | `ChronicleDashboardChartVisualization(xAxes: [.new(axisType: .value)], yAxes: [.new(axisType: .value)])` |

### Fixed value sets are enums

**Breaking (`terradart_google`, `terradart_google_beta`, `terradart_aws`,
`terradart_cloudflare`).** 893 inputs took a raw string, or a list of
strings, although the provider accepts only a fixed set of values. Each now
takes an enum of that set. By package, 737 are in `terradart_google`, 20 in
`terradart_google_beta`, 9 in `terradart_aws` and 127 in
`terradart_cloudflare`. They include helper fields of nested blocks, and one
field whose block also moved to a new sealed variant (listed with its new
home).

A value set comes from a checked-in machine source wherever one has it. On
Google, Magic Modules `enum_values` come first (on nested blocks and list
items too). An input Magic Modules leaves a plain string takes the enum that
the Google API Discovery document of its API declares, read from the copy
`tool/fetch_discovery_enums.dart` keeps beside the schema fixture, without
the `*_UNSPECIFIED` sentinel. The aws and Cloudflare value sets come
from the provider hints, which the provider validators give. The description
is the last resort, and the reader, shared by every package, reads `Possible
values:` lists separated by commas or by spaces, `Allowed values`,
`Supported values`, `Valid values` and `Accepted values`, `One of A or B`
and `Must be one of` with or without quotes, `either A or B`, and a list of
quoted values each on its own line with a description, or with a call shape
such as `deny(403)`. The Cloudflare ones also come from `Available values:`.
Where no source has the set right, an `enumValues` entry in the wrapper
override gives it. Examples are the Google App Engine `instance_class`
classes, the lower-case Apigee quota `time_unit` values, the linked
Dialogflow CX `DataStoreType`, and the `BROKER` mirroring endpoint group
type that the public Discovery document hides.

Pass a member with a dot shorthand. A value the enum does not list goes
through `.arg(.literal(...))`. A single value still takes `.variable(...)`
and `.expression(...)`. The 79 list inputs take `EnumList<E>` from
`terradart_core`, which is `TfArg<List<E>>`. Pass the members with
`.literal([...])`. The whole list still takes `.variable(...)` or
`.expression(...)`, and each member of a literal list takes its enum's
`.variable(...)` or `.expression(...)`. Two of them were a bare Dart list
(`List<String>` or `List<TfArg<String>>`), so their members now go inside
`.literal(...)`. The Terraform JSON for the same value is unchanged, the
wire value of every member being the one the provider takes
(`thresholds.$key` for `cloudflare_api_shield_operations`).

| Before | After |
|---|---|
| `GoogleAlloydbBackup('b', type: .literal('ON_DEMAND'), ...)` | `GoogleAlloydbBackup('b', type: .onDemand, ...)` |
| `GoogleDataCatalogTaxonomy('t', activatedPolicyTypes: .literal(['FINE_GRAINED_ACCESS_CONTROL']), ...)` | `GoogleDataCatalogTaxonomy('t', activatedPolicyTypes: .literal([.fineGrainedAccessControl]), ...)` |
| `GoogleDataCatalogTaxonomy('t', activatedPolicyTypes: .variable('types'), ...)` | `GoogleDataCatalogTaxonomy('t', activatedPolicyTypes: .variable('types'), ...)` (unchanged) |
| `ComputeRouterBgp(asn: .literal(64514), advertisedGroups: ['ALL_SUBNETS'])` | `ComputeRouterBgp(asn: .literal(64514), advertisedGroups: .literal([.allSubnets]))` |
| `BigqueryDatasetAccessChild(dataset: ..., targetTypes: [.literal('VIEWS')])` | `BigqueryDatasetAccessChild(dataset: ..., targetTypes: .literal([.views]))` |
| `ComputeInstanceBootDisk(mode: .literal('READ_ONLY'), ...)` | `ComputeInstanceBootDisk(mode: .readOnly, ...)` |
| `ComputeInstanceBootDisk(interface: .literal('NVME'), ...)` | `ComputeInstanceBootDisk(interface: .nvme, ...)` |
| `DataCloudflareAccessRules('rules', direction: .literal('desc'), ...)` | `DataCloudflareAccessRules('rules', direction: .desc, ...)` |

Some Google enums lose members, or change them, because the checked-in
source has no such value for the API version the provider calls.
`AssuredWorkloadsWorkloadKajEnrollmentType` keeps only
`keyAccessTransparencyOff`, the one value its description says is
implemented and the only one assuredworkloads v1 lists.
`VertexAiReasoningEngineLanguage` keeps only `python`.
`ComputeDiskGuestOsFeatureType.suspendResumeCompatible`,
`DatabaseVersion.sqlserver2025Web` and
`DataprocMetastoreFederationBackendType.dataplex` are removed, because
compute v1, sqladmin v1 and metastore v1 do not list them. A caller that
still needs one of these values passes it with `.arg(.literal(...))`.
`MigrationCenterAssetsExportJobFileFormat` had `fileFormatCsv` and
`fileFormatJson`, whose wire values the API rejects. It now has `csv` and
`xlsx`, so the Terraform JSON of a CSV export changes from `FILE_FORMAT_CSV`
to `CSV`. `ComputeBackendServicePolicy.name` (the
`locality_lb_policies.policy.name` input) took `LocalityLbPolicy`. It now
takes `ComputeBackendServicePolicyName`, the six values Magic Modules lists,
without `weightedMaglev` and `weightedRoundRobin`. The top-level
`localityLbPolicy` keeps `LocalityLbPolicy`.
`GkeHubFeatureMembershipMesh.management` takes
`GkeHubFeatureMembershipMeshManagement`, because the
`configmanagement.management` input is now an enum with other values,
`GkeHubFeatureMembershipConfigmanagementManagement`. A dot shorthand needs
no change for either rename.

`ComputeGlobalVmExtensionPolicyRolloutInput.plan` keeps its
`.predefinedRolloutPlan(...)` variant, which now takes
`ComputeGlobalVmExtensionPolicyPredefinedRolloutPlan` (`fastRollout`,
`slowRollout`). The variant class is
`ComputeGlobalVmExtensionPolicyPredefinedRolloutPlanChoice`, because the
enum takes the old name. Write `plan: .predefinedRolloutPlan(.slowRollout)`
for `plan: .predefinedRolloutPlan(.literal('SLOW_ROLLOUT'))`.

`CloudfunctionsFunctionStatus` is new, for the output `status` of
`google_cloudfunctions_function`. Magic Modules lists `ACTOVE`, so the
override gives the set, with `active` for the `ACTIVE` the provider returns.
The `status` getter is unchanged, and no Terraform JSON changes.

`GoogleNetappVolume.protocols` takes `GoogleNetappVolumeProtocols`, because
another provider package declares `NetappVolumeProtocols`. The
`google_oracle_database_goldengate_connection` enums drop
`ConnectionProperties` from their names
(`OracleDatabaseGoldengateConnectionSnowflakeAuthenticationType`).

29 Google enums lose their `*_UNSPECIFIED` member. It is the sentinel of the
API, which the provider rejects or reads as unset, and the enum now lists
the set its source gives without it. Leave the input unset instead:
`AssuredWorkloadsWorkloadComplianceRegime.complianceRegimeUnspecified`,
`AssuredWorkloadsWorkloadPartner.partnerUnspecified`,
`AssuredWorkloadsWorkloadResourceType.resourceTypeUnspecified`,
`BigqueryReservationAssignmentJobType.unspecified`,
`DataplexZoneLocationType.locationTypeUnspecified`,
`DataplexZoneType.typeUnspecified`,
`DataprocWorkflowTemplateConsumeReservationType.typeUnspecified`,
`DataprocWorkflowTemplatePreemptibility.preemptibilityUnspecified`,
`DataprocWorkflowTemplatePrivateIpv6GoogleAccess.privateIpv6GoogleAccessUnspecified`,
`GkeHubFeatureMembershipControlPlane.controlPlaneManagementUnspecified`,
`GkeHubFeatureMembershipInstallSpec.installSpecUnspecified`,
`GkeHubFeatureMembershipInstallation.installationUnspecified`,
`GkeHubFeatureMembershipPodAffinity.affinityUnspecified`,
`KeyAlgorithm.unspecified`,
`NetworkManagementVpcFlowLogsConfigAggregationInterval.aggregationIntervalUnspecified`,
`NetworkManagementVpcFlowLogsConfigMetadata.metadataUnspecified`,
`NetworkManagementVpcFlowLogsConfigState.stateUnspecified`,
`OracleDatabaseAutonomousDatabaseDbWorkload.dbWorkloadUnspecified`,
`OracleDatabaseAutonomousDatabaseLicenseType.licenseTypeUnspecified`,
`OsConfigOsPolicyAssignmentArchiveType.archiveTypeUnspecified`,
`OsConfigOsPolicyAssignmentDesiredState.desiredStateUnspecified`,
`OsConfigOsPolicyAssignmentInterpreter.interpreterUnspecified`,
`OsConfigOsPolicyAssignmentMode.modeUnspecified`,
`OsConfigOsPolicyAssignmentState.desiredStateUnspecified`,
`ParallelstoreInstanceDeploymentType.unspecified`,
`PrivateKeyType.unspecified`,
`RecaptchaEnterpriseKeyChallengeSecurityPreference.challengeSecurityPreferenceUnspecified`,
`RecaptchaEnterpriseKeyTestingChallenge.testingChallengeUnspecified`,
`VertexAiReasoningEngineOutcome.outcomeUnspecified`. `NotificationPrompt`, a
hand-written enum no input took, is removed.
`MonitoringAlertPolicyAlertStrategy.notificationPrompts` takes
`MonitoringAlertPolicyNotificationPrompts`, as before.

`GoogleVertexAiOnlineEvaluator` derives its nested blocks. `config`,
`cloudObservability` and `metricSources` took a `Map<String, dynamic>` (a
list of them for `metricSources`). They now take
`VertexAiOnlineEvaluatorConfig`, `VertexAiOnlineEvaluatorCloudObservability`
and a list of `VertexAiOnlineEvaluatorMetricSources`, so their enum fields
are typed too.

Every retyped `terradart_google` input:

| Input | Before | After |
|---|---|---|
| `AccessContextManagerServicePerimeterVpcAccessibleServices.servicePatternsEnforcementScopes` | `TfArg<List<String>>` | `EnumList<AccessContextManagerServicePerimeterServicePatternsEnforcementScopes>` |
| `AccessContextManagerServicePerimetersVpcAccessibleServices.servicePatternsEnforcementScopes` | `TfArg<List<String>>` | `EnumList<AccessContextManagerServicePerimetersServicePatternsEnforcementScopes>` |
| `AgenticApplicationsAnalystAgentPersonaDocumentGenerationOptions.exportFormat` | `TfArg<String>` | `AgenticApplicationsAnalystAgentPersonaDocumentGenerationOptionsExportFormat` |
| `AgenticApplicationsAnalystAgentPersonaMethodologyExportOptions.exportFormat` | `TfArg<String>` | `AgenticApplicationsAnalystAgentPersonaMethodologyExportOptionsExportFormat` |
| `AgenticApplicationsAnalystAgentPersonaSlideGenerationOptions.exportFormat` | `TfArg<String>` | `AgenticApplicationsAnalystAgentPersonaSlideGenerationOptionsExportFormat` |
| `AgenticApplicationsAnalystAgentPersonaVisualizationOptions.visualizationMode` | `TfArg<String>` | `AgenticApplicationsAnalystAgentPersonaVisualizationMode` |
| `ApigeeApiProductGraphqlOperationGroupOperations.operationTypes` | `TfArg<List<String>>` | `EnumList<ApigeeApiProductOperationTypes>` |
| `ApigeeApiProductOperationConfigsQuota.timeUnit` | `TfArg<String>` | `ApigeeApiProductTimeUnit` |
| `ApigeeSecurityActionConditionConfig.httpMethods` | `TfArg<List<String>>` | `EnumList<ApigeeSecurityActionHttpMethods>` |
| `ApihubApiHubInstanceConfig.encryptionType` | `TfArg<String>` | `ApihubApiHubInstanceEncryptionType` |
| `ApihubPluginActionsConfig.triggerMode` | `TfArg<String>` | `ApihubPluginTriggerMode` |
| `ApihubPluginAdditionalConfigTemplate.valueType` | `TfArg<String>` | `ApihubPluginValueType` |
| `ApihubPluginAuthConfigTemplate.supportedAuthTypes` | `TfArg<List<String>>` | `EnumList<ApihubPluginSupportedAuthTypes>` |
| `ApihubPluginInstanceApiKeyConfig.httpElementLocation` | `TfArg<String>` | `ApihubPluginInstanceHttpElementLocation` |
| `ApihubPluginInstanceAuthConfig.authType` | `TfArg<String>` | `ApihubPluginInstanceAuthType` |
| `ApihubPluginInstanceCurationConfig.curationType` | `TfArg<String>` | `ApihubPluginInstanceCurationType` |
| `AppEngineStandardAppVersionLegacyServicesAppEngineBundledServices.appEngineBundledServices` | `TfArg<List<String>>` | `EnumList<AppEngineStandardAppVersionAppEngineBundledServices>` |
| `AppEngineStandardAppVersionVpcAccessConnector.egressSetting` | `TfArg<String>` | `AppEngineStandardAppVersionEgressSetting` |
| `ArtifactRegistryRepositoryPythonRepositoryPublicRepository.publicRepository` | `TfArg<String>` | `ArtifactRegistryPythonPublicRepository` |
| `BackupDrManagementServerNetworks.peeringMode` | `TfArg<String>` | `BackupDrManagementServerPeeringMode` |
| `BeyondcorpSecurityGatewayApplicationProxyProtocol.gatewayIdentity` | `TfArg<String>` | `BeyondcorpSecurityGatewayApplicationGatewayIdentity` |
| `BeyondcorpSecurityGatewayProxyProtocolConfig.gatewayIdentity` | `TfArg<String>` | `BeyondcorpSecurityGatewayIdentity` |
| `BiglakeIcebergTableSortOrderFields.direction` | `TfArg<String>` | `BiglakeIcebergTableDirection` |
| `BiglakeIcebergTableSortOrderFields.nullOrder` | `TfArg<String>` | `BiglakeIcebergTableNullOrder` |
| `BigqueryAnalyticsHubQueryTemplateRoutine.routineType` | `TfArg<String>` | `BigqueryAnalyticsHubQueryTemplateRoutineType` |
| `BigqueryDatasetAccessChild.targetTypes` | `List<TfArg<String>>` | `EnumList<BigqueryDatasetAccessTargetType>` |
| `BigqueryDatasetAccessSpecialGroup.specialGroup` | `TfArg<String>` | `BigqueryDatasetSpecialGroup` |
| `BigqueryJobLoad.encoding` | `TfArg<String>` | `BigqueryJobEncoding` |
| `BigqueryJobLoad.jsonExtension` | `TfArg<String>` | `BigqueryJobJsonExtension` |
| `BigqueryJobLoad.schemaUpdateOptions` | `TfArg<List<String>>` | `EnumList<BigqueryJobSchemaUpdateOptions>` |
| `BigqueryJobQuery.schemaUpdateOptions` | `TfArg<List<String>>` | `EnumList<BigqueryJobSchemaUpdateOptions>` |
| `BigqueryTableBiglakeConfiguration.fileFormat` | `TfArg<String>` | `BigqueryTableFileFormat` |
| `BigqueryTableBiglakeConfiguration.tableFormat` | `TfArg<String>` | `BigqueryTableFormat` |
| `BigqueryTableColumn.encoding` | `TfArg<String>` | `BigqueryTableColumnFamilyEncoding` |
| `BigqueryTableColumn.type` | `TfArg<String>` | `BigqueryTableColumnFamilyType` |
| `BigqueryTableColumnFamily.encoding` | `TfArg<String>` | `BigqueryTableColumnFamilyEncoding` |
| `BigqueryTableColumnFamily.type` | `TfArg<String>` | `BigqueryTableColumnFamilyType` |
| `BigqueryTableCsvOptions.encoding` | `TfArg<String>` | `BigqueryTableEncoding` |
| `BigqueryTableCsvOptions.sourceColumnMatch` | `TfArg<String>` | `BigqueryTableSourceColumnMatch` |
| `BigqueryTableExternalDataConfiguration.decimalTargetTypes` | `TfArg<List<String>>` | `EnumList<BigqueryTableDecimalTargetTypes>` |
| `BigqueryTableExternalDataConfiguration.jsonExtension` | `TfArg<String>` | `BigqueryTableJsonExtension` |
| `BigqueryTableJsonOptions.encoding` | `TfArg<String>` | `BigqueryTableJsonOptionsEncoding` |
| `BigqueryTableSchemaForeignTypeInfo.typeSystem` | `TfArg<String>` | `BigqueryTableTypeSystem` |
| `BigtableInstanceCluster.nodeScalingFactor` | `TfArg<String>` | `BigtableInstanceNodeScalingFactor` |
| `BinaryAuthorizationAttestorPkixPublicKey.signatureAlgorithm` | `TfArg<String>` | `BinaryAuthorizationAttestorSignatureAlgorithm` |
| `CertificateManagerCertificateMapEntryMatchMatcher.matcher` | `TfArg<String>` | `CertificateManagerCertificateMapEntryMatcher` |
| `CesAgentApiKeyConfig.requestLocation` | `TfArg<String>` | `CesAgentRequestLocation` |
| `CesAgentOauthConfig.oauthGrantType` | `TfArg<String>` | `CesAgentOauthGrantType` |
| `CesAppAmbientSoundConfig.prebuiltAmbientSound` | `TfArg<String>` | `CesAppPrebuiltAmbientSound` |
| `CesAppDefaultChannelProfile.channelType` | `TfArg<String>` | `CesAppChannelType` |
| `CesAppErrorHandlingSettings.errorHandlingStrategy` | `TfArg<String>` | `CesAppErrorHandlingStrategy` |
| `CesAppPersonaProperty.persona` | `TfArg<String>` | `CesAppPersona` |
| `CesAppSchema.type` | `TfArg<String>` | `CesAppType` |
| `CesAppTurnLevelMetricsThresholds.semanticSimilarityChannel` | `TfArg<String>` | `CesAppSemanticSimilarityChannel` |
| `CesAppWebWidgetConfig.modality` | `TfArg<String>` | `CesAppModality` |
| `CesAppWebWidgetConfig.theme` | `TfArg<String>` | `CesAppTheme` |
| `CesDeploymentChannelProfile.channelType` | `TfArg<String>` | `CesDeploymentChannelType` |
| `CesDeploymentPersonaProperty.persona` | `TfArg<String>` | `CesDeploymentPersona` |
| `CesDeploymentWebWidgetConfig.modality` | `TfArg<String>` | `CesDeploymentModality` |
| `CesDeploymentWebWidgetConfig.theme` | `TfArg<String>` | `CesDeploymentTheme` |
| `CesGuardrailContentFilter.matchType` | `TfArg<String>` | `CesGuardrailMatchType` |
| `CesGuardrailCustomPolicy.policyScope` | `TfArg<String>` | `CesGuardrailPolicyScope` |
| `CesToolBoostControlSpec.attributeType` | `TfArg<String>` | `CesToolAttributeType` |
| `CesToolBoostControlSpec.interpolationType` | `TfArg<String>` | `CesToolInterpolationType` |
| `CesToolModalityConfigs.modalityType` | `TfArg<String>` | `CesToolModalityType` |
| `CesToolParameters.type` | `TfArg<String>` | `CesToolParametersType` |
| `CesToolResponse.type` | `TfArg<String>` | `CesToolParametersType` |
| `CesToolsetApiKeyConfig.requestLocation` | `TfArg<String>` | `CesToolsetRequestLocation` |
| `CesToolsetEntityOperation.operation` | `TfArg<String>` | `CesToolsetOperation` |
| `CesToolsetOauthConfig.oauthGrantType` | `TfArg<String>` | `CesToolsetOauthGrantType` |
| `ChronicleFeedAmazonS3Settings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceDeletionOption` |
| `ChronicleFeedAmazonS3Settings.sourceType` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceType` |
| `ChronicleFeedAmazonS3SettingsAuthentication.region` | `TfArg<String>` | `ChronicleFeedRegion` |
| `ChronicleFeedAmazonS3V2Settings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3V2SettingsSourceDeletionOption` |
| `ChronicleFeedAmazonSqsSettings.region` | `TfArg<String>` | `ChronicleFeedRegion` |
| `ChronicleFeedAmazonSqsSettings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceDeletionOption` |
| `ChronicleFeedAmazonSqsV2Settings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3V2SettingsSourceDeletionOption` |
| `ChronicleFeedAwsIamSettings.apiType` | `TfArg<String>` | `ChronicleFeedAwsIamSettingsApiType` |
| `ChronicleFeedAzureBlobStoreSettings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceDeletionOption` |
| `ChronicleFeedAzureBlobStoreSettings.sourceType` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceType` |
| `ChronicleFeedAzureBlobStoreV2Settings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3V2SettingsSourceDeletionOption` |
| `ChronicleFeedCrowdstrikeAlertsSettings.ingestionType` | `TfArg<String>` | `ChronicleFeedCrowdstrikeAlertsSettingsIngestionType` |
| `ChronicleFeedCrowdstrikeDetectsSettings.ingestionType` | `TfArg<String>` | `ChronicleFeedCrowdstrikeDetectsSettingsIngestionType` |
| `ChronicleFeedGcsSettings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceDeletionOption` |
| `ChronicleFeedGcsSettings.sourceType` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceType` |
| `ChronicleFeedGcsV2Settings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3V2SettingsSourceDeletionOption` |
| `ChronicleFeedGoogleCloudStorageEventDrivenSettings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3V2SettingsSourceDeletionOption` |
| `ChronicleFeedHttpSettings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceDeletionOption` |
| `ChronicleFeedHttpSettings.sourceType` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceType` |
| `ChronicleFeedOffice365Settings.contentType` | `TfArg<String>` | `ChronicleFeedContentType` |
| `ChronicleFeedQualysScanSettings.apiType` | `TfArg<String>` | `ChronicleFeedQualysScanSettingsApiType` |
| `ChronicleFeedSftpSettings.sourceDeletionOption` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceDeletionOption` |
| `ChronicleFeedSftpSettings.sourceType` | `TfArg<String>` | `ChronicleFeedAmazonS3SettingsSourceType` |
| `ChronicleFeedWorkspaceUsersSettings.projectionType` | `TfArg<String>` | `ChronicleFeedProjectionType` |
| `ChronicleFindingsRefinementOutcomeFilters.outcomeFilterOperator` | `TfArg<String>` | `ChronicleFindingsRefinementOutcomeFilterOperator` |
| `ChronicleParserExtensionExtractors.preconditionOp` | `TfArg<String>` | `ChronicleParserExtensionPreconditionOp` |
| `ChronicleParserExtensionFieldExtractors.logFormat` | `TfArg<String>` | `ChronicleParserExtensionLogFormat` |
| `ChronicleParserExtractors.preconditionOp` | `TfArg<String>` | `ChronicleParserPreconditionOp` |
| `ChronicleParserFieldExtractors.logFormat` | `TfArg<String>` | `ChronicleParserLogFormat` |
| `CloudRunServiceCsi.driver` | `TfArg<String>` | `CloudRunServiceDriver` |
| `CloudRunServicePorts.name` | `TfArg<String>` | `CloudRunServicePortsName` |
| `CloudRunV2InstancePorts.name` | `TfArg<String>` | `CloudRunV2InstancePortsName` |
| `CloudRunV2JobPorts.name` | `TfArg<String>` | `CloudRunV2JobPortsName` |
| `CloudRunV2ServicePorts.name` | `TfArg<String>` | `CloudRunV2ServicePortsName` |
| `CloudSchedulerJobAppEngineHttpTarget.httpMethod` | `TfArg<String>` | `CloudSchedulerJobHttpMethod` |
| `CloudSchedulerJobHttpTarget.httpMethod` | `TfArg<String>` | `CloudSchedulerJobHttpMethod` |
| `CloudSecurityComplianceCloudControlParameterSpec.valueType` | `TfArg<String>` | `CloudSecurityComplianceCloudControlValueType` |
| `CloudSecurityComplianceCloudControlSubParameters.valueType` | `TfArg<String>` | `CloudSecurityComplianceCloudControlValueType` |
| `CloudSecurityComplianceCloudControlSubParametersSubParameters.valueType` | `TfArg<String>` | `CloudSecurityComplianceCloudControlValueType` |
| `CloudSecurityComplianceFrameworkDeploymentCloudControlMetadata.enforcementMode` | `TfArg<String>` | `CloudSecurityComplianceFrameworkDeploymentEnforcementMode` |
| `CloudbuildTriggerOptions.machineType` | `TfArg<String>` | `CloudbuildTriggerMachineType` |
| `ClouddeployTargetExecutionConfigs.usages` | `TfArg<List<String>>` | `EnumList<ClouddeployTargetUsages>` |
| `ClouddomainsRegistrationContactSettings.privacy` | `TfArg<String>` | `ClouddomainsRegistrationPrivacy` |
| `ClouddomainsRegistrationDsRecords.algorithm` | `TfArg<String>` | `ClouddomainsRegistrationAlgorithm` |
| `ClouddomainsRegistrationDsRecords.digestType` | `TfArg<String>` | `ClouddomainsRegistrationDigestType` |
| `ClouddomainsRegistrationManagementSettings.preferredRenewalMethod` | `TfArg<String>` | `ClouddomainsRegistrationPreferredRenewalMethod` |
| `ClouddomainsRegistrationManagementSettings.transferLockState` | `TfArg<String>` | `ClouddomainsRegistrationTransferLockState` |
| `ColabNotebookExecutionMachineSpec.acceleratorType` | `TfArg<String>` | `ColabNotebookExecutionAcceleratorType` |
| `ColabRuntimeTemplateMachineSpec.acceleratorType` | `TfArg<String>` | `ColabRuntimeTemplateAcceleratorType` |
| `ColabScheduleMachineSpec.acceleratorType` | `TfArg<String>` | `ColabScheduleAcceleratorType` |
| `ColabSchedulePersistentDiskSpec.diskType` | `TfArg<String>` | `ColabScheduleDiskType` |
| `ColabScheduleReservationAffinity.reservationAffinityType` | `TfArg<String>` | `ColabScheduleReservationAffinityType` |
| `ColabScheduleRuntimeConfig.failurePolicy` | `TfArg<String>` | `ColabScheduleFailurePolicy` |
| `ComposerEnvironmentAirflowMetadataRetentionConfig.retentionMode` | `TfArg<String>` | `ComposerEnvironmentRetentionMode` |
| `ComposerEnvironmentConfig.environmentSize` | `TfArg<String>` | `ComposerEnvironmentSize` |
| `ComposerEnvironmentConfig.resilienceMode` | `TfArg<String>` | `ComposerEnvironmentResilienceMode` |
| `ComposerEnvironmentDatabaseConfig.machineType` | `TfArg<String>` | `ComposerEnvironmentDatabaseConfigMachineType` |
| `ComposerEnvironmentPrivateEnvironmentConfig.connectionType` | `TfArg<String>` | `ComposerEnvironmentConnectionType` |
| `ComposerEnvironmentSoftwareConfig.webServerPluginsMode` | `TfArg<String>` | `ComposerEnvironmentWebServerPluginsMode` |
| `ComposerEnvironmentTaskLogsRetentionConfig.storageMode` | `TfArg<String>` | `ComposerEnvironmentStorageMode` |
| `ComposerEnvironmentWebServerConfig.machineType` | `TfArg<String>` | `ComposerEnvironmentWebServerConfigMachineType` |
| `ComputeFirewallPolicyWithRulesRule.action` | `TfArg<String>` | `ComputeFirewallPolicyWithRulesAction` |
| `ComputeGlobalVmExtensionPolicyPredefinedRolloutPlan.predefinedRolloutPlan` | `TfArg<String>` | `ComputeGlobalVmExtensionPolicyPredefinedRolloutPlan` (now in `ComputeGlobalVmExtensionPolicyPredefinedRolloutPlanChoice`) |
| `ComputeImageDbs.fileType` | `TfArg<String>` | `ComputeImageFileType` |
| `ComputeImageDbxs.fileType` | `TfArg<String>` | `ComputeImageFileType` |
| `ComputeImageKeks.fileType` | `TfArg<String>` | `ComputeImageFileType` |
| `ComputeImagePk.fileType` | `TfArg<String>` | `ComputeImageFileType` |
| `ComputeImageRawDisk.containerType` | `TfArg<String>` | `ComputeImageContainerType` |
| `ComputeInstanceAttachedDisk.mode` | `TfArg<String>` | `ComputeInstanceMode` |
| `ComputeInstanceBootDisk.interface` | `TfArg<String>` | `ComputeInstanceInterface` |
| `ComputeInstanceBootDisk.mode` | `TfArg<String>` | `ComputeInstanceMode` |
| `ComputeInstanceFromTemplateAccessConfig.networkTier` | `TfArg<String>` | `ComputeInstanceFromTemplateNetworkTier` |
| `ComputeInstanceFromTemplateAdvancedMachineFeatures.performanceMonitoringUnit` | `TfArg<String>` | `ComputeInstanceFromTemplatePerformanceMonitoringUnit` |
| `ComputeInstanceFromTemplateAttachedDisk.mode` | `TfArg<String>` | `ComputeInstanceFromTemplateMode` |
| `ComputeInstanceFromTemplateBootDisk.interface` | `TfArg<String>` | `ComputeInstanceFromTemplateInterface` |
| `ComputeInstanceFromTemplateBootDisk.mode` | `TfArg<String>` | `ComputeInstanceFromTemplateMode` |
| `ComputeInstanceFromTemplateConfidentialInstanceConfig.confidentialInstanceType` | `TfArg<String>` | `ComputeInstanceFromTemplateConfidentialInstanceType` |
| `ComputeInstanceFromTemplateInitializeParams.architecture` | `TfArg<String>` | `ComputeInstanceFromTemplateArchitecture` |
| `ComputeInstanceFromTemplateIpv6AccessConfig.networkTier` | `TfArg<String>` | `ComputeInstanceFromTemplateNetworkTier` |
| `ComputeInstanceFromTemplateNetworkInterface.igmpQuery` | `TfArg<String>` | `ComputeInstanceFromTemplateIgmpQuery` |
| `ComputeInstanceFromTemplateNetworkInterface.stackType` | `TfArg<String>` | `ComputeInstanceFromTemplateStackType` |
| `ComputeInstanceFromTemplateNodeAffinities.operator` | `TfArg<String>` | `ComputeInstanceFromTemplateOperator` |
| `ComputeInstanceFromTemplateScheduling.instanceTerminationAction` | `TfArg<String>` | `ComputeInstanceFromTemplateInstanceTerminationAction` |
| `ComputeInstanceFromTemplateScheduling.onHostMaintenance` | `TfArg<String>` | `ComputeInstanceFromTemplateOnHostMaintenance` |
| `ComputeInstanceFromTemplateScheduling.provisioningModel` | `TfArg<String>` | `ComputeInstanceFromTemplateProvisioningModel` |
| `ComputeInstanceFromTemplateScratchDisk.interface` | `TfArg<String>` | `ComputeInstanceFromTemplateInterface` |
| `ComputeInstanceGroupManagerInstanceLifecyclePolicy.defaultActionOnFailure` | `TfArg<String>` | `InstanceGroupManagerDefaultActionOnFailure` |
| `ComputeInstanceGroupManagerInstanceLifecyclePolicy.forceUpdateOnRepair` | `TfArg<String>` | `InstanceGroupManagerForceUpdateOnRepair` |
| `ComputeInstanceGroupManagerStandbyPolicy.mode` | `TfArg<String>` | `InstanceGroupManagerStandbyPolicyMode` |
| `ComputeInstanceGroupManagerStatefulDisk.deleteRule` | `TfArg<String>` | `ComputeInstanceGroupManagerStatefulDeleteRule` |
| `ComputeInstanceGroupManagerStatefulIp.deleteRule` | `TfArg<String>` | `ComputeInstanceGroupManagerStatefulDeleteRule` |
| `ComputeInstanceGroupManagerTargetSizePolicy.mode` | `TfArg<String>` | `InstanceGroupManagerTargetSizePolicyMode` |
| `ComputeInstanceInitializeParams.architecture` | `TfArg<String>` | `ComputeInstanceArchitecture` |
| `ComputeInstanceNetworkInterface.igmpQuery` | `TfArg<String>` | `ComputeInstanceIgmpQuery` |
| `ComputeInstanceNetworkInterface.stackType` | `TfArg<String>` | `ComputeInstanceStackType` |
| `ComputeInstanceNodeAffinities.operator` | `TfArg<String>` | `ComputeInstanceOperator` |
| `ComputeInstanceTemplateDisk.architecture` | `TfArg<String>` | `ComputeInstanceTemplateArchitecture` |
| `ComputeInstanceTemplateDisk.interface` | `TfArg<String>` | `ComputeInstanceTemplateInterface` |
| `ComputeInstanceTemplateDisk.type` | `TfArg<String>` | `ComputeInstanceTemplateType` |
| `ComputeInstanceTemplateNetworkInterface.igmpQuery` | `TfArg<String>` | `ComputeInstanceTemplateIgmpQuery` |
| `ComputeInstanceTemplateNetworkInterface.stackType` | `TfArg<String>` | `ComputeInstanceTemplateStackType` |
| `ComputeInstanceTemplateNodeAffinities.operator` | `TfArg<String>` | `ComputeInstanceTemplateOperator` |
| `ComputeNetworkFirewallPolicyWithRulesRule.action` | `TfArg<String>` | `ComputeNetworkFirewallPolicyWithRulesAction` |
| `ComputeOrganizationSecurityPolicyRuleMatch.versionedExpr` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyRuleVersionedExpr` |
| `ComputeOrganizationSecurityPolicyRuleRedirectOptions.type` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyRuleType` |
| `ComputeOrganizationSecurityPolicyRuleRequestCookie.operator` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyRuleOperator` |
| `ComputeOrganizationSecurityPolicyRuleRequestHeader.operator` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyRuleOperator` |
| `ComputeOrganizationSecurityPolicyRuleRequestQueryParam.operator` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyRuleOperator` |
| `ComputeOrganizationSecurityPolicyRuleRequestUri.operator` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyRuleOperator` |
| `ComputePreviewFeatureRolloutInput.predefinedRolloutPlan` | `TfArg<String>` | `ComputePreviewFeaturePredefinedRolloutPlan` |
| `ComputeRegionCommitmentResources.type` | `TfArg<String>` | `ComputeRegionCommitmentResourcesType` |
| `ComputeRegionInstanceGroupManagerInstanceLifecyclePolicy.defaultActionOnFailure` | `TfArg<String>` | `RegionInstanceGroupManagerDefaultActionOnFailure` |
| `ComputeRegionInstanceGroupManagerInstanceLifecyclePolicy.forceUpdateOnRepair` | `TfArg<String>` | `RegionInstanceGroupManagerForceUpdateOnRepair` |
| `ComputeRegionInstanceGroupManagerStandbyPolicy.mode` | `TfArg<String>` | `RegionInstanceGroupManagerStandbyPolicyMode` |
| `ComputeRegionInstanceGroupManagerStatefulDisk.deleteRule` | `TfArg<String>` | `ComputeRegionInstanceGroupManagerStatefulDeleteRule` |
| `ComputeRegionInstanceGroupManagerStatefulIp.deleteRule` | `TfArg<String>` | `ComputeRegionInstanceGroupManagerStatefulDeleteRule` |
| `ComputeRegionInstanceGroupManagerTargetSizePolicy.mode` | `TfArg<String>` | `RegionInstanceGroupManagerTargetSizePolicyMode` |
| `ComputeRegionInstanceTemplateAccessConfig.networkTier` | `TfArg<String>` | `ComputeRegionInstanceTemplateNetworkTier` |
| `ComputeRegionInstanceTemplateAdvancedMachineFeatures.performanceMonitoringUnit` | `TfArg<String>` | `ComputeRegionInstanceTemplatePerformanceMonitoringUnit` |
| `ComputeRegionInstanceTemplateConfidentialInstanceConfig.confidentialInstanceType` | `TfArg<String>` | `ComputeRegionInstanceTemplateConfidentialInstanceType` |
| `ComputeRegionInstanceTemplateDisk.architecture` | `TfArg<String>` | `ComputeRegionInstanceTemplateArchitecture` |
| `ComputeRegionInstanceTemplateDisk.interface` | `TfArg<String>` | `ComputeRegionInstanceTemplateInterface` |
| `ComputeRegionInstanceTemplateDisk.mode` | `TfArg<String>` | `ComputeRegionInstanceTemplateMode` |
| `ComputeRegionInstanceTemplateDisk.type` | `TfArg<String>` | `ComputeRegionInstanceTemplateType` |
| `ComputeRegionInstanceTemplateIpv6AccessConfig.networkTier` | `TfArg<String>` | `ComputeRegionInstanceTemplateNetworkTier` |
| `ComputeRegionInstanceTemplateNetworkInterface.igmpQuery` | `TfArg<String>` | `ComputeRegionInstanceTemplateIgmpQuery` |
| `ComputeRegionInstanceTemplateNetworkInterface.stackType` | `TfArg<String>` | `ComputeRegionInstanceTemplateStackType` |
| `ComputeRegionInstanceTemplateNodeAffinities.operator` | `TfArg<String>` | `ComputeRegionInstanceTemplateOperator` |
| `ComputeRegionInstanceTemplateScheduling.instanceTerminationAction` | `TfArg<String>` | `ComputeRegionInstanceTemplateInstanceTerminationAction` |
| `ComputeRegionInstanceTemplateScheduling.onHostMaintenance` | `TfArg<String>` | `ComputeRegionInstanceTemplateOnHostMaintenance` |
| `ComputeRegionInstanceTemplateScheduling.provisioningModel` | `TfArg<String>` | `ComputeRegionInstanceTemplateProvisioningModel` |
| `ComputeRegionNetworkFirewallPolicyWithRulesRule.action` | `TfArg<String>` | `ComputeRegionNetworkFirewallPolicyWithRulesAction` |
| `ComputeRegionSecurityPolicyRules.action` | `TfArg<String>` | `ComputeRegionSecurityPolicyRulesAction` |
| `ComputeRegionSecurityPolicyRulesRateLimitOptions.exceedAction` | `TfArg<String>` | `ComputeRegionSecurityPolicyExceedAction` |
| `ComputeRegionUrlMapPathRuleRetryPolicy.retryConditions` | `TfArg<List<String>>` | `EnumList<ComputeRegionUrlMapRetryConditions>` |
| `ComputeRegionUrlMapRetryPolicy.retryConditions` | `TfArg<List<String>>` | `EnumList<ComputeRegionUrlMapRetryConditions>` |
| `ComputeRegionUrlMapRouteRulesRetryPolicy.retryConditions` | `TfArg<List<String>>` | `EnumList<ComputeRegionUrlMapRetryConditions>` |
| `ComputeResourcePolicyGroupPlacementPolicy.collocation` | `TfArg<String>` | `ComputeResourcePolicyCollocation` |
| `ComputeRolloutPlanValidation.type` | `TfArg<String>` | `ComputeRolloutPlanValidationType` |
| `ComputeRouterBgp.advertisedGroups` | `List<String>` | `EnumList<ComputeRouterBgpAdvertisedGroup>` |
| `ComputeRouterNatSubnetwork.sourceIpRangesToNat` | `TfArg<List<String>>` | `EnumList<ComputeRouterNatSourceIpRangesToNat>` |
| `ComputeSecurityPolicyAdvancedOptionsConfig.requestBodyInspectionSize` | `TfArg<String>` | `ComputeSecurityPolicyRequestBodyInspectionSize` |
| `ComputeSecurityPolicyLayer7DdosDefenseConfig.ruleVisibility` | `TfArg<String>` | `SecurityPolicyRuleVisibility` |
| `ComputeSecurityPolicyRuleRedirectOptions.type` | `TfArg<String>` | `ComputeSecurityPolicyRuleType` |
| `ComputeSecurityPolicyRulesRateLimitOptions.exceedAction` | `TfArg<String>` | `ComputeSecurityPolicyExceedAction` |
| `ComputeSecurityPolicyRulesRedirectOptions.type` | `TfArg<String>` | `SecurityPolicyRedirectType` |
| `ComputeSecurityPolicyTrafficGranularityConfig.type` | `TfArg<String>` | `SecurityPolicyTrafficGranularityType` |
| `ComputeUrlMapPathRuleRetryPolicy.retryConditions` | `TfArg<List<String>>` | `EnumList<ComputeUrlMapRetryConditions>` |
| `ComputeUrlMapRetryPolicy.retryConditions` | `TfArg<List<String>>` | `EnumList<ComputeUrlMapRetryConditions>` |
| `ComputeUrlMapRouteRulesRetryPolicy.retryConditions` | `TfArg<List<String>>` | `EnumList<ComputeUrlMapRetryConditions>` |
| `ComputeWireGroupWireProperties.bandwidthAllocation` | `TfArg<String>` | `ComputeWireGroupBandwidthAllocation` |
| `ComputeWireGroupWireProperties.faultResponse` | `TfArg<String>` | `ComputeWireGroupFaultResponse` |
| `ContactCenterInsightsQaQuestionPredefinedQuestionConfig.type` | `TfArg<String>` | `ContactCenterInsightsQaQuestionPredefinedQuestionConfigType` |
| `ContactCenterInsightsQaQuestionTuningMetadata.datasetValidationWarnings` | `TfArg<List<String>>` | `EnumList<ContactCenterInsightsQaQuestionDatasetValidationWarnings>` |
| `ContainerClusterAdditionalIpRangesConfig.status` | `TfArg<String>` | `ContainerClusterStatus` |
| `ContainerClusterAdvancedMachineFeatures.performanceMonitoringUnit` | `TfArg<String>` | `ContainerClusterPerformanceMonitoringUnit` |
| `ContainerClusterAnonymousAuthenticationConfig.mode` | `TfArg<String>` | `ContainerClusterAnonymousAuthenticationConfigMode` |
| `ContainerClusterAutoMonitoringConfig.scope` | `TfArg<String>` | `ContainerClusterAutoMonitoringConfigScope` |
| `ContainerClusterAutoProvisioningDefaultsUpgradeSettings.strategy` | `TfArg<String>` | `ContainerClusterStrategy` |
| `ContainerClusterAutoscaling.autoscalingProfile` | `TfArg<String>` | `ContainerClusterAutoscalingProfile` |
| `ContainerClusterBinaryAuthorization.evaluationMode` | `TfArg<String>` | `ContainerClusterEvaluationMode` |
| `ContainerClusterCloudrunConfig.loadBalancerType` | `TfArg<String>` | `ContainerClusterLoadBalancerType` |
| `ContainerClusterConfidentialNodes.confidentialInstanceType` | `TfArg<String>` | `ContainerClusterConfidentialInstanceType` |
| `ContainerClusterDatabaseEncryption.state` | `TfArg<String>` | `ContainerClusterState` |
| `ContainerClusterDnsConfig.clusterDns` | `TfArg<String>` | `ContainerClusterDns` |
| `ContainerClusterDnsConfig.clusterDnsScope` | `TfArg<String>` | `ContainerClusterDnsScope` |
| `ContainerClusterEnterpriseConfig.desiredTier` | `TfArg<String>` | `ContainerClusterDesiredTier` |
| `ContainerClusterExclusionOptions.endTimeBehavior` | `TfArg<String>` | `ContainerClusterEndTimeBehavior` |
| `ContainerClusterExclusionOptions.scope` | `TfArg<String>` | `ContainerClusterExclusionOptionsScope` |
| `ContainerClusterFilter.eventType` | `TfArg<List<String>>` | `EnumList<ContainerClusterEventType>` |
| `ContainerClusterFleet.membershipType` | `TfArg<String>` | `ContainerClusterMembershipType` |
| `ContainerClusterGatewayApiConfig.channel` | `TfArg<String>` | `ContainerClusterGatewayApiConfigChannel` |
| `ContainerClusterGkeAutoUpgradeConfig.patchMode` | `TfArg<String>` | `ContainerClusterPatchMode` |
| `ContainerClusterGpuDriverInstallationConfig.gpuDriverVersion` | `TfArg<String>` | `ContainerClusterGpuDriverVersion` |
| `ContainerClusterGpuSharingConfig.gpuSharingStrategy` | `TfArg<String>` | `ContainerClusterGpuSharingStrategy` |
| `ContainerClusterHosts.capabilities` | `TfArg<List<String>>` | `EnumList<ContainerClusterCapabilities>` |
| `ContainerClusterIpAllocationPolicy.stackType` | `TfArg<String>` | `ContainerClusterStackType` |
| `ContainerClusterKubeletConfig.insecureKubeletReadonlyPortEnabled` | `TfArg<String>` | `ContainerClusterInsecureKubeletReadonlyPortEnabled` |
| `ContainerClusterLoggingConfig.enableComponents` | `TfArg<List<String>>` | `EnumList<ContainerClusterLoggingConfigEnableComponents>` |
| `ContainerClusterManagedOpentelemetryConfig.scope` | `TfArg<String>` | `ContainerClusterScope` |
| `ContainerClusterMonitoringConfig.enableComponents` | `TfArg<List<String>>` | `EnumList<ContainerClusterMonitoringConfigEnableComponents>` |
| `ContainerClusterNetworkPerformanceConfig.totalEgressBandwidthTier` | `TfArg<String>` | `ContainerClusterTotalEgressBandwidthTier` |
| `ContainerClusterNetworkPolicy.provider` | `TfArg<String>` | `ContainerClusterProvider` |
| `ContainerClusterNetworkTierConfig.networkTier` | `TfArg<String>` | `ContainerClusterNetworkTier` |
| `ContainerClusterNodeAffinity.operator` | `TfArg<String>` | `ContainerClusterOperator` |
| `ContainerClusterNodeConfig.gpudirectStrategy` | `TfArg<String>` | `ContainerClusterGpudirectStrategy` |
| `ContainerClusterNodeConfig.localSsdEncryptionMode` | `TfArg<String>` | `ContainerClusterLocalSsdEncryptionMode` |
| `ContainerClusterNodeConfig.loggingVariant` | `TfArg<String>` | `ContainerClusterLoggingVariant` |
| `ContainerClusterNodeConfigDefaults.insecureKubeletReadonlyPortEnabled` | `TfArg<String>` | `ContainerClusterInsecureKubeletReadonlyPortEnabled` |
| `ContainerClusterNodeConfigDefaults.loggingVariant` | `TfArg<String>` | `ContainerClusterLoggingVariant` |
| `ContainerClusterNodeConfigLinuxNodeConfig.cgroupMode` | `TfArg<String>` | `ContainerClusterCgroupMode` |
| `ContainerClusterNodeConfigLinuxNodeConfig.transparentHugepageDefrag` | `TfArg<String>` | `ContainerClusterTransparentHugepageDefrag` |
| `ContainerClusterNodeConfigLinuxNodeConfig.transparentHugepageEnabled` | `TfArg<String>` | `ContainerClusterTransparentHugepageEnabled` |
| `ContainerClusterNodeCreationConfig.nodeCreationMode` | `TfArg<String>` | `ContainerClusterNodeCreationMode` |
| `ContainerClusterNodeKernelModuleLoading.policy` | `TfArg<String>` | `ContainerClusterPolicy` |
| `ContainerClusterNodeKubeletConfig.insecureKubeletReadonlyPortEnabled` | `TfArg<String>` | `ContainerClusterInsecureKubeletReadonlyPortEnabled` |
| `ContainerClusterNodePoolAutoConfigLinuxNodeConfig.cgroupMode` | `TfArg<String>` | `ContainerClusterCgroupMode` |
| `ContainerClusterNodePoolAutoscaling.locationPolicy` | `TfArg<String>` | `ContainerClusterLocationPolicy` |
| `ContainerClusterPlacementPolicy.type` | `TfArg<String>` | `ContainerClusterPlacementPolicyType` |
| `ContainerClusterPodAutoscaling.hpaProfile` | `TfArg<String>` | `ContainerClusterHpaProfile` |
| `ContainerClusterReleaseChannel.channel` | `TfArg<String>` | `ContainerClusterReleaseChannelChannel` |
| `ContainerClusterReservationAffinity.consumeReservationType` | `TfArg<String>` | `ContainerClusterConsumeReservationType` |
| `ContainerClusterSandboxConfig.type` | `TfArg<String>` | `ContainerClusterSandboxConfigType` |
| `ContainerClusterSecondaryBootDisks.mode` | `TfArg<String>` | `ContainerClusterSecondaryBootDisksMode` |
| `ContainerClusterSecurityPostureConfig.mode` | `TfArg<String>` | `ContainerClusterSecurityPostureConfigMode` |
| `ContainerClusterSecurityPostureConfig.vulnerabilityMode` | `TfArg<String>` | `ContainerClusterVulnerabilityMode` |
| `ContainerClusterTaint.effect` | `TfArg<String>` | `ContainerClusterEffect` |
| `ContainerClusterTaintConfig.architectureTaintBehavior` | `TfArg<String>` | `ContainerClusterArchitectureTaintBehavior` |
| `ContainerClusterTopologyManager.scope` | `TfArg<String>` | `ContainerClusterTopologyManagerScope` |
| `ContainerClusterUpgradeSettings.strategy` | `TfArg<String>` | `ContainerClusterStrategy` |
| `ContainerClusterWindowsNodeConfig.osversion` | `TfArg<String>` | `ContainerClusterOsversion` |
| `ContainerClusterWorkloadMetadataConfig.mode` | `TfArg<String>` | `ContainerClusterWorkloadMetadataConfigMode` |
| `ContainerNodePoolAdvancedMachineFeatures.performanceMonitoringUnit` | `TfArg<String>` | `ContainerNodePoolPerformanceMonitoringUnit` |
| `ContainerNodePoolAutoscaling.locationPolicy` | `TfArg<String>` | `ContainerNodePoolLocationPolicy` |
| `ContainerNodePoolConfidentialNodes.confidentialInstanceType` | `TfArg<String>` | `ContainerNodePoolConfidentialInstanceType` |
| `ContainerNodePoolGpuDriverInstallationConfig.gpuDriverVersion` | `TfArg<String>` | `ContainerNodePoolGpuDriverVersion` |
| `ContainerNodePoolGpuSharingConfig.gpuSharingStrategy` | `TfArg<String>` | `ContainerNodePoolGpuSharingStrategy` |
| `ContainerNodePoolHosts.capabilities` | `TfArg<List<String>>` | `EnumList<ContainerNodePoolCapabilities>` |
| `ContainerNodePoolKubeletConfig.insecureKubeletReadonlyPortEnabled` | `TfArg<String>` | `ContainerNodePoolInsecureKubeletReadonlyPortEnabled` |
| `ContainerNodePoolLinuxNodeConfig.cgroupMode` | `TfArg<String>` | `ContainerNodePoolCgroupMode` |
| `ContainerNodePoolLinuxNodeConfig.transparentHugepageDefrag` | `TfArg<String>` | `ContainerNodePoolTransparentHugepageDefrag` |
| `ContainerNodePoolLinuxNodeConfig.transparentHugepageEnabled` | `TfArg<String>` | `ContainerNodePoolTransparentHugepageEnabled` |
| `ContainerNodePoolNetworkPerformanceConfig.totalEgressBandwidthTier` | `TfArg<String>` | `ContainerNodePoolTotalEgressBandwidthTier` |
| `ContainerNodePoolNodeAffinity.operator` | `TfArg<String>` | `ContainerNodePoolOperator` |
| `ContainerNodePoolNodeConfig.gpudirectStrategy` | `TfArg<String>` | `ContainerNodePoolGpudirectStrategy` |
| `ContainerNodePoolNodeConfig.localSsdEncryptionMode` | `TfArg<String>` | `ContainerNodePoolLocalSsdEncryptionMode` |
| `ContainerNodePoolNodeConfig.loggingVariant` | `TfArg<String>` | `ContainerNodePoolLoggingVariant` |
| `ContainerNodePoolNodeKernelModuleLoading.policy` | `TfArg<String>` | `ContainerNodePoolPolicy` |
| `ContainerNodePoolPlacementPolicy.type` | `TfArg<String>` | `ContainerNodePoolType` |
| `ContainerNodePoolReservationAffinity.consumeReservationType` | `TfArg<String>` | `ContainerNodePoolConsumeReservationType` |
| `ContainerNodePoolSandboxConfig.type` | `TfArg<String>` | `ContainerNodePoolSandboxConfigType` |
| `ContainerNodePoolSecondaryBootDisks.mode` | `TfArg<String>` | `ContainerNodePoolSecondaryBootDisksMode` |
| `ContainerNodePoolTaint.effect` | `TfArg<String>` | `ContainerNodePoolEffect` |
| `ContainerNodePoolTaintConfig.architectureTaintBehavior` | `TfArg<String>` | `ContainerNodePoolArchitectureTaintBehavior` |
| `ContainerNodePoolTopologyManager.scope` | `TfArg<String>` | `ContainerNodePoolScope` |
| `ContainerNodePoolUpgradeSettings.strategy` | `TfArg<String>` | `ContainerNodePoolStrategy` |
| `ContainerNodePoolWindowsNodeConfig.osversion` | `TfArg<String>` | `ContainerNodePoolOsversion` |
| `ContainerNodePoolWorkloadMetadataConfig.mode` | `TfArg<String>` | `ContainerNodePoolWorkloadMetadataConfigMode` |
| `DataGoogleDiscoveryEngineDataStore.location` | `TfArg<String>` | `DataDiscoveryEngineDataStoreLocation` |
| `DataGoogleDiscoveryEngineDataStores.location` | `TfArg<String>` | `DataDiscoveryEngineDataStoresLocation` |
| `DataGoogleSiteVerificationToken.type` | `TfArg<String>` | `DataSiteVerificationTokenType` |
| `DataGoogleSiteVerificationToken.verificationMethod` | `TfArg<String>` | `DataSiteVerificationTokenVerificationMethod` |
| `DataGoogleSqlDatabaseInstances.databaseVersion` | `TfArg<String>` | `DataSqlDatabaseInstancesDatabaseVersion` |
| `DataGoogleSqlDatabaseInstances.state` | `TfArg<String>` | `DataSqlDatabaseInstancesState` |
| `DataGoogleStorageControlFolderIntelligenceFindingsSummary.resourceScope` | `TfArg<String>` | `DataStorageControlFolderIntelligenceFindingsSummaryResourceScope` |
| `DataGoogleStorageControlOrganizationIntelligenceFindingsSummary.resourceScope` | `TfArg<String>` | `DataStorageControlOrganizationIntelligenceFindingsSummaryResourceScope` |
| `DataGoogleStorageControlProjectIntelligenceFindingsSummary.resourceScope` | `TfArg<String>` | `DataStorageControlProjectIntelligenceFindingsSummaryResourceScope` |
| `DataLossPreventionContentPolicyCustomInfoTypes.exclusionType` | `TfArg<String>` | `DataLossPreventionContentPolicyExclusionType` |
| `DataLossPreventionDeidentifyTemplateExpressions.logicalOperator` | `TfArg<String>` | `DataLossPreventionDeidentifyTemplateLogicalOperator` |
| `DataLossPreventionDiscoveryConfigTableModifiedCadence.types` | `TfArg<List<String>>` | `EnumList<DataLossPreventionDiscoveryConfigTableModifiedCadenceTypes>` |
| `DataLossPreventionInspectTemplateCustomInfoTypes.exclusionType` | `TfArg<String>` | `DataLossPreventionInspectTemplateExclusionType` |
| `DataLossPreventionJobTriggerCustomInfoTypes.exclusionType` | `TfArg<String>` | `DataLossPreventionJobTriggerExclusionType` |
| `DatabaseMigrationServiceConnectionProfileCloudsqlSettings.databaseVersion` | `TfArg<String>` | `DatabaseMigrationServiceConnectionProfileDatabaseVersion` |
| `DataplexMetadataFeedFilters.changeTypes` | `TfArg<List<String>>` | `EnumList<DataplexMetadataFeedChangeTypes>` |
| `DataprocClusterAttachedDiskConfig.diskType` | `TfArg<String>` | `DataprocClusterDiskType` |
| `DataprocClusterConfidentialInstanceConfig.confidentialInstanceType` | `TfArg<String>` | `DataprocClusterConfidentialInstanceType` |
| `DataprocClusterConfig.clusterTier` | `TfArg<String>` | `DataprocClusterTier` |
| `DataprocClusterConfig.clusterType` | `TfArg<String>` | `DataprocClusterType` |
| `DataprocClusterConfig.engine` | `TfArg<String>` | `DataprocClusterEngine` |
| `DataprocClusterDiskConfig.localSsdInterface` | `TfArg<String>` | `DataprocClusterLocalSsdInterface` |
| `DataprocClusterMetrics.metricSource` | `TfArg<String>` | `DataprocClusterMetricSource` |
| `DataprocClusterNodeGroup.roles` | `TfArg<List<String>>` | `EnumList<DataprocClusterRoles>` |
| `DataprocClusterNodeGroupConfigDiskConfig.localSsdInterface` | `TfArg<String>` | `DataprocClusterLocalSsdInterface` |
| `DataprocClusterNodePoolTarget.roles` | `TfArg<List<String>>` | `EnumList<DataprocClusterNodePoolTargetRoles>` |
| `DataprocClusterPreemptibleWorkerConfig.preemptibility` | `TfArg<String>` | `DataprocClusterPreemptibility` |
| `DataprocClusterReservationAffinity.consumeReservationType` | `TfArg<String>` | `DataprocClusterConsumeReservationType` |
| `DataprocClusterSoftwareConfig.optionalComponents` | `TfArg<List<String>>` | `EnumList<DataprocClusterOptionalComponents>` |
| `DataprocWorkflowTemplateAttachedDiskConfig.diskType` | `TfArg<String>` | `DataprocWorkflowTemplateDiskType` |
| `DataprocWorkflowTemplateDiskConfig.bootDiskType` | `TfArg<String>` | `DataprocWorkflowTemplateBootDiskType` |
| `DataprocWorkflowTemplateDiskConfig.localSsdInterface` | `TfArg<String>` | `DataprocWorkflowTemplateLocalSsdInterface` |
| `DataprocWorkflowTemplateSoftwareConfig.optionalComponents` | `TfArg<List<String>>` | `EnumList<DataprocWorkflowTemplateOptionalComponents>` |
| `DatastreamStreamBlmtConfig.fileFormat` | `TfArg<String>` | `DatastreamStreamBlmtConfigFileFormat` |
| `DatastreamStreamBlmtConfig.tableFormat` | `TfArg<String>` | `DatastreamStreamTableFormat` |
| `DeveloperConnectAccountConnectorCustomOauthConfig.scmProvider` | `TfArg<String>` | `DeveloperConnectAccountConnectorScmProvider` |
| `DeveloperConnectAccountConnectorProviderOauthConfig.systemProviderId` | `TfArg<String>` | `DeveloperConnectAccountConnectorSystemProviderId` |
| `DeveloperConnectConnectionGithubConfig.githubApp` | `TfArg<String>` | `DeveloperConnectConnectionGithubApp` |
| `DialogflowConversationProfileSuggestionFeature.type` | `TfArg<String>` | `DialogflowConversationProfileType` |
| `DialogflowCxGenerativeSettingsGenerativeSafetySettings.defaultBannedPhraseMatchStrategy` | `TfArg<String>` | `DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy` |
| `DialogflowCxToolApiKeyConfig.requestLocation` | `TfArg<String>` | `DialogflowCxToolRequestLocation` |
| `DialogflowCxToolDataStoreConnections.dataStoreType` | `TfArg<String>` | `DialogflowCxToolDataStoreType` |
| `DialogflowCxToolDataStoreConnections.documentProcessingMode` | `TfArg<String>` | `DialogflowCxToolDocumentProcessingMode` |
| `DialogflowCxToolOauthConfig.oauthGrantType` | `TfArg<String>` | `DialogflowCxToolOauthGrantType` |
| `DialogflowCxToolServiceAgentAuthConfig.serviceAgentAuth` | `TfArg<String>` | `DialogflowCxToolServiceAgentAuth` |
| `DialogflowCxToolVersionApiKeyConfig.requestLocation` | `TfArg<String>` | `DialogflowCxToolVersionRequestLocation` |
| `DialogflowCxToolVersionDataStoreConnections.dataStoreType` | `TfArg<String>` | `DialogflowCxToolVersionDataStoreType` |
| `DialogflowCxToolVersionDataStoreConnections.documentProcessingMode` | `TfArg<String>` | `DialogflowCxToolVersionDocumentProcessingMode` |
| `DialogflowCxToolVersionOauthConfig.oauthGrantType` | `TfArg<String>` | `DialogflowCxToolVersionOauthGrantType` |
| `DialogflowCxToolVersionServiceAgentAuthConfig.serviceAgentAuth` | `TfArg<String>` | `DialogflowCxToolVersionServiceAgentAuth` |
| `DialogflowFulfillmentFeatures.type` | `TfArg<String>` | `DialogflowFulfillmentType` |
| `DialogflowToolOauthConfig.oauthGrantType` | `TfArg<String>` | `DialogflowToolOauthGrantType` |
| `DiscoveryEngineAssistantBannedPhrases.matchType` | `TfArg<String>` | `DiscoveryEngineAssistantMatchType` |
| `DiscoveryEngineAssistantModelArmorConfig.failureMode` | `TfArg<String>` | `DiscoveryEngineAssistantFailureMode` |
| `DiscoveryEngineChatEngineAgentCreationConfig.location` | `TfArg<String>` | `DiscoveryEngineChatEngineAgentCreationConfigLocation` |
| `DiscoveryEngineControlInterpolationBoostSpec.interpolationType` | `TfArg<String>` | `DiscoveryEngineControlInterpolationType` |
| `DiscoveryEngineDataConnectorBapConfig.enabledActions` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineDataConnectorEnabledActions>` |
| `DiscoveryEngineDataConnectorBapConfig.supportedConnectorModes` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineDataConnectorSupportedConnectorModes>` |
| `DiscoveryEngineDataConnectorEntities.entityName` | `TfArg<String>` | `DiscoveryEngineDataConnectorEntityName` |
| `DiscoveryEngineDataStoreLayoutParsingConfig.structuredContentTypes` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineDataStoreStructuredContentTypes>` |
| `DiscoveryEngineRecommendationEngineMediaRecommendationEngineConfig.optimizationObjective` | `TfArg<String>` | `DiscoveryEngineRecommendationEngineOptimizationObjective` |
| `DiscoveryEngineRecommendationEngineMediaRecommendationEngineConfig.type` | `TfArg<String>` | `DiscoveryEngineRecommendationEngineType` |
| `DiscoveryEngineRecommendationEngineOptimizationObjectiveConfig.targetField` | `TfArg<String>` | `DiscoveryEngineRecommendationEngineTargetField` |
| `DiscoveryEngineRecommendationEngineRecommendedForYouConfig.contextEventType` | `TfArg<String>` | `DiscoveryEngineRecommendationEngineContextEventType` |
| `DiscoveryEngineSearchEngineConfig.searchAddOns` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineSearchEngineConfigSearchAddOns>` |
| `FirestoreFieldModeArrayConfig.arrayConfig` | `TfArg<String>` | `FirestoreFieldArrayConfig` |
| `FirestoreIndexFieldTextSpecEntry.indexType` | `TfArg<String>` | `FirestoreIndexTextIndexType` |
| `FirestoreIndexFieldTextSpecEntry.matchType` | `TfArg<String>` | `FirestoreIndexTextMatchType` |
| `FolderAccessApprovalSettingsEnrolledServices.cloudProduct` | `TfArg<String>` | `FolderAccessApprovalSettingsCloudProduct` |
| `FolderAccessApprovalSettingsEnrolledServices.enrollmentLevel` | `TfArg<String>` | `FolderAccessApprovalSettingsEnrollmentLevel` |
| `FolderIamAuditConfigAuditLogConfig.logType` | `TfArg<String>` | `FolderIamAuditConfigLogType` |
| `GkeBackupRestorePlanVolumeDataRestorePolicyBindings.volumeType` | `TfArg<String>` | `GkeBackupRestorePlanVolumeType` |
| `GkeHubFeatureMembershipConfigmanagement.management` | `TfArg<String>` | `GkeHubFeatureMembershipConfigmanagementManagement` |
| `GkeHubFeatureMembershipGit.secretType` | `TfArg<String>` | `GkeHubFeatureMembershipGitSecretType` |
| `GkeHubFeatureMembershipMonitoring.backends` | `TfArg<List<String>>` | `EnumList<GkeHubFeatureMembershipBackends>` |
| `GkeHubFeatureMembershipOci.secretType` | `TfArg<String>` | `GkeHubFeatureMembershipOciSecretType` |
| `GkeHubRolloutSequenceRolloutCreationScope.upgradeTypes` | `TfArg<List<String>>` | `EnumList<GkeHubRolloutSequenceUpgradeTypes>` |
| `GkeonpremBareMetalAdminClusterLoadBalancerNodePoolConfigNodePoolConfig.operatingSystem` | `TfArg<String>` | `GkeonpremBareMetalAdminClusterOperatingSystem` |
| `GkeonpremBareMetalAdminClusterNodePoolConfig.operatingSystem` | `TfArg<String>` | `GkeonpremBareMetalAdminClusterOperatingSystem` |
| `GkeonpremBareMetalAdminClusterNodePoolConfigTaints.effect` | `TfArg<String>` | `GkeonpremBareMetalAdminClusterTaintsEffect` |
| `GkeonpremBareMetalClusterLoadBalancerNodePoolConfigNodePoolConfig.operatingSystem` | `TfArg<String>` | `GkeonpremBareMetalClusterOperatingSystem` |
| `GkeonpremBareMetalClusterNodePoolConfig.operatingSystem` | `TfArg<String>` | `GkeonpremBareMetalClusterOperatingSystem` |
| `GkeonpremBareMetalNodePoolConfig.operatingSystem` | `TfArg<String>` | `GkeonpremBareMetalNodePoolOperatingSystem` |
| `GoogleAlloydbBackup.type` | `TfArg<String>` | `AlloydbBackupType` |
| `GoogleAlloydbCluster.databaseVersion` | `TfArg<String>` | `AlloydbClusterDatabaseVersion` |
| `GoogleAlloydbCluster.subscriptionType` | `TfArg<String>` | `AlloydbClusterSubscriptionType` |
| `GoogleAlloydbInstance.activationPolicy` | `TfArg<String>` | `AlloydbInstanceActivationPolicy` |
| `GoogleAlloydbInstance.availabilityType` | `TfArg<String>` | `AlloydbInstanceAvailabilityType` |
| `GoogleApigeeApiProduct.quotaTimeUnit` | `TfArg<String>` | `ApigeeApiProductQuotaTimeUnit` |
| `GoogleApigeeEnvReferences.resourceType` | `TfArg<String>` | `ApigeeEnvReferencesResourceType` |
| `GoogleApigeeFlowhook.flowHookPoint` | `TfArg<String>` | `ApigeeFlowhookFlowHookPoint` |
| `GoogleApigeeInstance.peeringCidrRange` | `TfArg<String>` | `ApigeeInstancePeeringCidrRange` |
| `GoogleApigeeKeystoresAliasesSelfSignedCert.sigAlg` | `TfArg<String>` | `ApigeeKeystoresAliasesSelfSignedCertSigAlg` |
| `GoogleApigeeOrganization.billingType` | `TfArg<String>` | `ApigeeOrganizationBillingType` |
| `GoogleApihubPlugin.pluginCategory` | `TfArg<String>` | `ApihubPluginCategory` |
| `GoogleApikeysKey.checkExistingUsage` | `TfArg<String>` | `ApikeysKeyCheckExistingUsage` |
| `GoogleAppEngineApplication.sslPolicy` | `TfArg<String>` | `AppEngineApplicationSslPolicy` |
| `GoogleAppEngineFlexibleAppVersion.inboundServices` | `TfArg<List<String>>` | `EnumList<AppEngineFlexibleAppVersionInboundServices>` |
| `GoogleAppEngineFlexibleAppVersion.instanceClass` | `TfArg<String>` | `AppEngineFlexibleAppVersionInstanceClass` |
| `GoogleAppEngineStandardAppVersion.inboundServices` | `TfArg<List<String>>` | `EnumList<AppEngineStandardAppVersionInboundServices>` |
| `GoogleAppEngineStandardAppVersion.instanceClass` | `TfArg<String>` | `AppEngineStandardAppVersionInstanceClass` |
| `GoogleArtifactRegistryRepository.format` | `TfArg<String>` | `ArtifactRegistryRepositoryFormat` |
| `GoogleBiglakeDatabase.type` | `TfArg<String>` | `BiglakeDatabaseType` |
| `GoogleBiglakeTable.type` | `TfArg<String>` | `BiglakeTableType` |
| `GoogleBigqueryAnalyticsHubListing.categories` | `TfArg<List<String>>` | `EnumList<BigqueryAnalyticsHubListingCategories>` |
| `GoogleBinaryAuthorizationPolicy.globalPolicyEvaluationMode` | `TfArg<String>` | `BinaryAuthorizationPolicyGlobalPolicyEvaluationMode` |
| `GoogleCesApp.toolExecutionMode` | `TfArg<String>` | `CesAppToolExecutionMode` |
| `GoogleCesTool.executionType` | `TfArg<String>` | `CesToolExecutionType` |
| `GoogleCesToolset.executionType` | `TfArg<String>` | `CesToolsetExecutionType` |
| `GoogleChronicleBigQueryExport.bigQueryExportPackage` | `TfArg<String>` | `ChronicleBigQueryExportPackage` |
| `GoogleChronicleFindingsRefinement.type` | `TfArg<String>` | `ChronicleFindingsRefinementType` |
| `GoogleChronicleReferenceList.syntaxType` | `TfArg<String>` | `ChronicleReferenceListSyntaxType` |
| `GoogleChronicleRuleDeployment.runFrequency` | `TfArg<String>` | `ChronicleRuleDeploymentRunFrequency` |
| `GoogleCloudRunV2Instance.encryptionKeyRevocationAction` | `TfArg<String>` | `CloudRunV2InstanceEncryptionKeyRevocationAction` |
| `GoogleCloudRunV2Instance.ingress` | `TfArg<String>` | `CloudRunV2InstanceIngress` |
| `GoogleCloudRunV2Instance.launchStage` | `TfArg<String>` | `CloudRunV2InstanceLaunchStage` |
| `GoogleCloudRunV2Instance.restartPolicy` | `TfArg<String>` | `CloudRunV2InstanceRestartPolicy` |
| `GoogleCloudSecurityComplianceCloudControl.severity` | `TfArg<String>` | `CloudSecurityComplianceCloudControlSeverity` |
| `GoogleCloudfunctionsFunction.dockerRegistry` | `TfArg<String>` | `CloudfunctionsFunctionDockerRegistry` |
| `GoogleCloudfunctionsFunction.ingressSettings` | `TfArg<String>` | `CloudfunctionsFunctionIngressSettings` |
| `GoogleCloudfunctionsFunction.vpcConnectorEgressSettings` | `TfArg<String>` | `CloudfunctionsFunctionVpcConnectorEgressSettings` |
| `GoogleComputeAddress.purpose` | `TfArg<String>` | `ComputeAddressPurpose` |
| `GoogleComputeAttachedDisk.interface` | `TfArg<String>` | `ComputeAttachedDiskInterface` |
| `GoogleComputeAttachedDisk.mode` | `TfArg<String>` | `ComputeAttachedDiskMode` |
| `GoogleComputeInstance.desiredStatus` | `TfArg<String>` | `ComputeInstanceDesiredStatus` |
| `GoogleComputeInstance.keyRevocationActionType` | `TfArg<String>` | `ComputeInstanceKeyRevocationActionType` |
| `GoogleComputeInstanceFromTemplate.desiredStatus` | `TfArg<String>` | `ComputeInstanceFromTemplateDesiredStatus` |
| `GoogleComputeInstanceFromTemplate.keyRevocationActionType` | `TfArg<String>` | `ComputeInstanceFromTemplateKeyRevocationActionType` |
| `GoogleComputeInstanceTemplate.keyRevocationActionType` | `TfArg<String>` | `ComputeInstanceTemplateKeyRevocationActionType` |
| `GoogleComputeInterconnect.requestedFeatures` | `TfArg<List<String>>` | `EnumList<ComputeInterconnectRequestedFeatures>` |
| `GoogleComputeInterconnectAttachment.bandwidth` | `TfArg<String>` | `ComputeInterconnectAttachmentBandwidth` |
| `GoogleComputeInterconnectAttachment.edgeAvailabilityDomain` | `TfArg<String>` | `ComputeInterconnectAttachmentEdgeAvailabilityDomain` |
| `GoogleComputeInterconnectAttachment.mtu` | `TfArg<String>` | `ComputeInterconnectAttachmentMtu` |
| `GoogleComputeNetworkFirewallPolicy.policyType` | `TfArg<String>` | `ComputeNetworkFirewallPolicyType` |
| `GoogleComputeNetworkFirewallPolicyRule.targetType` | `TfArg<String>` | `ComputeNetworkFirewallPolicyRuleTargetType` |
| `GoogleComputeNodeGroup.maintenancePolicy` | `TfArg<String>` | `ComputeNodeGroupMaintenancePolicy` |
| `GoogleComputeOrganizationSecurityPolicy.type` | `TfArg<String>` | `ComputeOrganizationSecurityPolicyType` |
| `GoogleComputePacketMirroring.enable` | `TfArg<String>` | `ComputePacketMirroringEnable` |
| `GoogleComputePerInstanceConfig.minimalAction` | `TfArg<String>` | `ComputePerInstanceConfigMinimalAction` |
| `GoogleComputePerInstanceConfig.mostDisruptiveAllowedAction` | `TfArg<String>` | `ComputePerInstanceConfigMostDisruptiveAllowedAction` |
| `GoogleComputePublicAdvertisedPrefix.ipv6AccessType` | `TfArg<String>` | `ComputePublicAdvertisedPrefixIpv6AccessType` |
| `GoogleComputeRegionCommitment.type` | `TfArg<String>` | `ComputeRegionCommitmentType` |
| `GoogleComputeRegionInstanceTemplate.keyRevocationActionType` | `TfArg<String>` | `ComputeRegionInstanceTemplateKeyRevocationActionType` |
| `GoogleComputeRegionNetworkFirewallPolicyWithRules.policyType` | `TfArg<String>` | `ComputeRegionNetworkFirewallPolicyWithRulesPolicyType` |
| `GoogleComputeRegionPerInstanceConfig.minimalAction` | `TfArg<String>` | `ComputeRegionPerInstanceConfigMinimalAction` |
| `GoogleComputeRegionPerInstanceConfig.mostDisruptiveAllowedAction` | `TfArg<String>` | `ComputeRegionPerInstanceConfigMostDisruptiveAllowedAction` |
| `GoogleComputeRegionSecurityPolicyRule.action` | `TfArg<String>` | `ComputeRegionSecurityPolicyRuleAction` |
| `GoogleComputeRouterNat.endpointTypes` | `TfArg<List<String>>` | `EnumList<ComputeRouterNatEndpointTypes>` |
| `GoogleComputeRouterPeer.advertisedGroups` | `TfArg<List<String>>` | `EnumList<ComputeRouterPeerAdvertisedGroups>` |
| `GoogleComputeSecurityPolicyRule.action` | `TfArg<String>` | `ComputeSecurityPolicyRuleAction` |
| `GoogleComputeSubnetwork.privateIpv6GoogleAccess` | `TfArg<String>` | `ComputeSubnetworkPrivateIpv6GoogleAccess` |
| `GoogleComputeTargetPool.sessionAffinity` | `TfArg<String>` | `ComputeTargetPoolSessionAffinity` |
| `GoogleContactCenterInsightsQaQuestion.questionType` | `TfArg<String>` | `ContactCenterInsightsQaQuestionType` |
| `GoogleContainerAttachedCluster.distribution` | `TfArg<String>` | `ContainerAttachedClusterDistribution` |
| `GoogleContainerCluster.datapathProvider` | `TfArg<String>` | `ContainerClusterDatapathProvider` |
| `GoogleContainerCluster.inTransitEncryptionConfig` | `TfArg<String>` | `ContainerClusterInTransitEncryptionConfig` |
| `GoogleContainerCluster.privateIpv6GoogleAccess` | `TfArg<String>` | `ContainerClusterPrivateIpv6GoogleAccess` |
| `GoogleContainerRegistry.location` | `TfArg<String>` | `ContainerRegistryLocation` |
| `GoogleDataCatalogTaxonomy.activatedPolicyTypes` | `TfArg<List<String>>` | `EnumList<DataCatalogTaxonomyActivatedPolicyTypes>` |
| `GoogleDatabaseMigrationServiceConnectionProfile.role` | `TfArg<String>` | `DatabaseMigrationServiceConnectionProfileRole` |
| `GoogleDatabaseMigrationServiceMigrationJob.desiredState` | `TfArg<String>` | `DatabaseMigrationServiceMigrationJobDesiredState` |
| `GoogleDataflowJob.ipConfiguration` | `TfArg<String>` | `DataflowJobIpConfiguration` |
| `GoogleDataflowJob.onDelete` | `TfArg<String>` | `DataflowJobOnDelete` |
| `GoogleDialogflowCxSecuritySettings.purgeDataTypes` | `TfArg<List<String>>` | `EnumList<DialogflowCxSecuritySettingsPurgeDataTypes>` |
| `GoogleDialogflowIntent.defaultResponsePlatforms` | `TfArg<List<String>>` | `EnumList<DialogflowIntentDefaultResponsePlatforms>` |
| `GoogleDiscoveryEngineAclConfig.location` | `TfArg<String>` | `DiscoveryEngineAclConfigLocation` |
| `GoogleDiscoveryEngineAssistant.location` | `TfArg<String>` | `DiscoveryEngineAssistantLocation` |
| `GoogleDiscoveryEngineAssistant.webGroundingType` | `TfArg<String>` | `DiscoveryEngineAssistantWebGroundingType` |
| `GoogleDiscoveryEngineCmekConfig.location` | `TfArg<String>` | `DiscoveryEngineCmekConfigLocation` |
| `GoogleDiscoveryEngineControl.location` | `TfArg<String>` | `DiscoveryEngineControlLocation` |
| `GoogleDiscoveryEngineControl.useCases` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineControlUseCases>` |
| `GoogleDiscoveryEngineDataConnector.connectorModes` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineDataConnectorModes>` |
| `GoogleDiscoveryEngineDataConnector.location` | `TfArg<String>` | `DiscoveryEngineDataConnectorLocation` |
| `GoogleDiscoveryEngineDataConnector.syncMode` | `TfArg<String>` | `DiscoveryEngineDataConnectorSyncMode` |
| `GoogleDiscoveryEngineDataStore.location` | `TfArg<String>` | `DiscoveryEngineDataStoreLocation` |
| `GoogleDiscoveryEngineDataStore.solutionTypes` | `TfArg<List<String>>` | `EnumList<DiscoveryEngineDataStoreSolutionTypes>` |
| `GoogleDiscoveryEngineLicenseConfig.location` | `TfArg<String>` | `DiscoveryEngineLicenseConfigLocation` |
| `GoogleDiscoveryEngineRecommendationEngine.location` | `TfArg<String>` | `DiscoveryEngineRecommendationEngineLocation` |
| `GoogleDiscoveryEngineSchema.location` | `TfArg<String>` | `DiscoveryEngineSchemaLocation` |
| `GoogleDiscoveryEngineSearchEngine.appType` | `TfArg<String>` | `DiscoveryEngineSearchEngineAppType` |
| `GoogleDiscoveryEngineServingConfig.location` | `TfArg<String>` | `DiscoveryEngineServingConfigLocation` |
| `GoogleDiscoveryEngineSitemap.location` | `TfArg<String>` | `DiscoveryEngineSitemapLocation` |
| `GoogleDiscoveryEngineTargetSite.location` | `TfArg<String>` | `DiscoveryEngineTargetSiteLocation` |
| `GoogleDiscoveryEngineUserStore.location` | `TfArg<String>` | `DiscoveryEngineUserStoreLocation` |
| `GoogleDiscoveryEngineWidgetConfig.location` | `TfArg<String>` | `DiscoveryEngineWidgetConfigLocation` |
| `GoogleEdgecontainerCluster.releaseChannel` | `TfArg<String>` | `EdgecontainerClusterReleaseChannel` |
| `GoogleEssentialContactsContact.notificationCategorySubscriptions` | `TfArg<List<String>>` | `EnumList<EssentialContactsContactNotificationCategorySubscriptions>` |
| `GoogleGeminiGeminiGcpEnablementSetting.webGroundingType` | `TfArg<String>` | `GeminiGeminiGcpEnablementSettingWebGroundingType` |
| `GoogleGeminiLoggingSettingBinding.product` | `TfArg<String>` | `GeminiLoggingSettingBindingProduct` |
| `GoogleGeminiReleaseChannelSetting.releaseChannel` | `TfArg<String>` | `GeminiReleaseChannelSettingReleaseChannel` |
| `GoogleGeminiReleaseChannelSettingBinding.product` | `TfArg<String>` | `GeminiReleaseChannelSettingBindingProduct` |
| `GoogleGkeonpremVmwareCluster.skipValidations` | `TfArg<List<String>>` | `EnumList<GkeonpremVmwareClusterSkipValidations>` |
| `GoogleHealthcareFhirStore.complexDataTypeReferenceParsing` | `TfArg<String>` | `HealthcareFhirStoreComplexDataTypeReferenceParsing` |
| `GoogleIamFoldersPolicyBinding.policyKind` | `TfArg<String>` | `IamFoldersPolicyBindingPolicyKind` |
| `GoogleIamOauthClient.allowedGrantTypes` | `TfArg<List<String>>` | `EnumList<IamOauthClientAllowedGrantTypes>` |
| `GoogleIamOauthClient.clientType` | `TfArg<String>` | `IamOauthClientType` |
| `GoogleIamOrganizationsPolicyBinding.policyKind` | `TfArg<String>` | `IamOrganizationsPolicyBindingPolicyKind` |
| `GoogleIamProjectsPolicyBinding.policyKind` | `TfArg<String>` | `IamProjectsPolicyBindingPolicyKind` |
| `GoogleIamWorkforcePoolProviderKey.use` | `TfArg<String>` | `IamWorkforcePoolProviderKeyUse` |
| `GoogleIdentityPlatformDefaultSupportedIdpConfig.idpId` | `TfArg<String>` | `IdentityPlatformDefaultSupportedIdpConfigIdpId` |
| `GoogleIdentityPlatformTenantDefaultSupportedIdpConfig.idpId` | `TfArg<String>` | `IdentityPlatformTenantDefaultSupportedIdpConfigIdpId` |
| `GoogleLustreInstance.perUnitStorageThroughput` | `TfArg<String>` | `LustreInstancePerUnitStorageThroughput` |
| `GoogleMemorystoreInstance.authorizationMode` | `TfArg<String>` | `MemorystoreInstanceAuthorizationMode` |
| `GoogleMemorystoreInstance.mode` | `TfArg<String>` | `MemorystoreInstanceMode` |
| `GoogleMemorystoreInstance.nodeType` | `TfArg<String>` | `MemorystoreInstanceNodeType` |
| `GoogleMemorystoreInstance.transitEncryptionMode` | `TfArg<String>` | `MemorystoreInstanceTransitEncryptionMode` |
| `GoogleModelArmorFloorsetting.integratedServices` | `TfArg<List<String>>` | `EnumList<ModelArmorFloorsettingIntegratedServices>` |
| `GoogleMonitoringUptimeCheckConfig.period` | `TfArg<String>` | `MonitoringUptimeCheckConfigPeriod` |
| `GoogleNetappBackupVault.backupVaultType` | `TfArg<String>` | `NetappBackupVaultType` |
| `GoogleNetappVolume.protocols` | `TfArg<List<String>>` | `EnumList<GoogleNetappVolumeProtocols>` |
| `GoogleNetappVolume.restrictedActions` | `TfArg<List<String>>` | `EnumList<NetappVolumeRestrictedActions>` |
| `GoogleNetappVolume.securityStyle` | `TfArg<String>` | `NetappVolumeSecurityStyle` |
| `GoogleNetappVolume.smbSettings` | `TfArg<List<String>>` | `EnumList<NetappVolumeSmbSettings>` |
| `GoogleNetworkConnectivityHub.policyMode` | `TfArg<String>` | `NetworkConnectivityHubPolicyMode` |
| `GoogleNetworkConnectivityHub.presetTopology` | `TfArg<String>` | `NetworkConnectivityHubPresetTopology` |
| `GoogleNetworkConnectivityInternalRange.overlaps` | `TfArg<List<String>>` | `EnumList<NetworkConnectivityInternalRangeOverlaps>` |
| `GoogleNetworkConnectivityTransport.bandwidth` | `TfArg<String>` | `NetworkConnectivityTransportBandwidth` |
| `GoogleNetworkManagementNetworkMonitoringProvider.providerType` | `TfArg<String>` | `NetworkManagementNetworkMonitoringProviderType` |
| `GoogleNetworkManagementOrganizationVpcFlowLogsConfig.aggregationInterval` | `TfArg<String>` | `NetworkManagementOrganizationVpcFlowLogsConfigAggregationInterval` |
| `GoogleNetworkManagementOrganizationVpcFlowLogsConfig.crossProjectMetadata` | `TfArg<String>` | `NetworkManagementOrganizationVpcFlowLogsConfigCrossProjectMetadata` |
| `GoogleNetworkManagementOrganizationVpcFlowLogsConfig.metadata` | `TfArg<String>` | `NetworkManagementOrganizationVpcFlowLogsConfigMetadata` |
| `GoogleNetworkManagementOrganizationVpcFlowLogsConfig.state` | `TfArg<String>` | `NetworkManagementOrganizationVpcFlowLogsConfigState` |
| `GoogleNetworkSecurityAuthzPolicy.policyProfile` | `TfArg<String>` | `NetworkSecurityAuthzPolicyProfile` |
| `GoogleNetworkSecurityMirroringEndpointGroup.type` | `TfArg<String>` | `NetworkSecurityMirroringEndpointGroupType` |
| `GoogleNetworkServicesAgentConnectivityTemplate.accessTypes` | `TfArg<List<String>>` | `EnumList<NetworkServicesAgentConnectivityTemplateAccessTypes>` |
| `GoogleNetworkServicesAgentGateway.protocols` | `TfArg<List<String>>` | `EnumList<NetworkServicesAgentGatewayProtocols>` |
| `GoogleNetworkServicesEdgeCacheOrigin.retryConditions` | `TfArg<List<String>>` | `EnumList<NetworkServicesEdgeCacheOriginRetryConditions>` |
| `GoogleNetworkServicesMulticastGroupRange.distributionScope` | `TfArg<String>` | `NetworkServicesMulticastGroupRangeDistributionScope` |
| `GoogleOrgPolicyCustomConstraint.methodTypes` | `TfArg<List<String>>` | `EnumList<OrgPolicyCustomConstraintMethodTypes>` |
| `GoogleOsConfigV2PolicyOrchestrator.action` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorAction` |
| `GoogleOsConfigV2PolicyOrchestratorForFolder.action` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForFolderAction` |
| `GoogleOsConfigV2PolicyOrchestratorForOrganization.action` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationAction` |
| `GoogleParallelstoreInstance.directoryStripeLevel` | `TfArg<String>` | `ParallelstoreInstanceDirectoryStripeLevel` |
| `GoogleParallelstoreInstance.fileStripeLevel` | `TfArg<String>` | `ParallelstoreInstanceFileStripeLevel` |
| `GoogleProjectDefaultServiceAccounts.action` | `TfArg<String>` | `ProjectDefaultServiceAccountsAction` |
| `GoogleProjectDefaultServiceAccounts.restorePolicy` | `TfArg<String>` | `ProjectDefaultServiceAccountsRestorePolicy` |
| `GoogleResourceManagerCapabilityConfig.types` | `TfArg<List<String>>` | `EnumList<ResourceManagerCapabilityConfigTypes>` |
| `GoogleSccV2FolderMuteConfig.type` | `TfArg<String>` | `SccV2FolderMuteConfigType` |
| `GoogleSccV2OrganizationMuteConfig.type` | `TfArg<String>` | `SccV2OrganizationMuteConfigType` |
| `GoogleSccV2ProjectMuteConfig.type` | `TfArg<String>` | `SccV2ProjectMuteConfigType` |
| `GoogleSecretManagerRegionalSecret.secretType` | `TfArg<String>` | `SecretManagerRegionalSecretType` |
| `GoogleSecretManagerSecret.secretType` | `TfArg<String>` | `SecretManagerSecretType` |
| `GoogleSecureSourceManagerHook.events` | `TfArg<List<String>>` | `EnumList<SecureSourceManagerHookEvents>` |
| `GoogleSpannerInstance.defaultBackupScheduleType` | `TfArg<String>` | `SpannerInstanceDefaultBackupScheduleType` |
| `GoogleSpannerInstance.instanceType` | `TfArg<String>` | `SpannerInstanceType` |
| `GoogleSqlDatabaseInstance.instanceType` | `TfArg<String>` | `SqlDatabaseInstanceType` |
| `GoogleSqlSourceRepresentationInstance.databaseVersion` | `TfArg<String>` | `SqlSourceRepresentationInstanceDatabaseVersion` |
| `GoogleStorageControlFolderIntelligenceConfig.editionConfig` | `TfArg<String>` | `StorageControlFolderIntelligenceConfigEditionConfig` |
| `GoogleStorageControlOrganizationIntelligenceConfig.editionConfig` | `TfArg<String>` | `StorageControlOrganizationIntelligenceConfigEditionConfig` |
| `GoogleStorageTransferJob.status` | `TfArg<String>` | `StorageTransferJobStatus` |
| `GoogleVectorSearchIndex.distanceMetric` | `TfArg<String>` | `VectorSearchIndexDistanceMetric` |
| `GoogleVertexAiFeaturestoreEntitytypeFeature.valueType` | `TfArg<String>` | `VertexAiFeaturestoreEntitytypeFeatureValueType` |
| `GoogleVertexAiIndex.indexUpdateMethod` | `TfArg<String>` | `VertexAiIndexUpdateMethod` |
| `HypercomputeclusterClusterAutoclass.terminalStorageClass` | `TfArg<String>` | `HypercomputeclusterClusterTerminalStorageClass` |
| `HypercomputeclusterClusterNewBucket.storageClass` | `TfArg<String>` | `HypercomputeclusterClusterStorageClass` |
| `HypercomputeclusterClusterNewLustre.perUnitStorageThroughput` | `TfArg<String>` | `HypercomputeclusterClusterPerUnitStorageThroughput` |
| `HypercomputeclusterClusterNewSpotInstances.terminationAction` | `TfArg<String>` | `HypercomputeclusterClusterTerminationAction` |
| `IamPrincipalAccessBoundaryPolicyRules.effect` | `TfArg<String>` | `IamPrincipalAccessBoundaryPolicyEffect` |
| `IamWorkforcePoolProviderExtendedAttributesOauth2Client.attributesType` | `TfArg<String>` | `IamWorkforcePoolProviderExtendedAttributesType` |
| `IapSettingsAccessSettings.identitySources` | `TfArg<List<String>>` | `EnumList<IapSettingsIdentitySources>` |
| `IdentityPlatformConfigMfa.enabledProviders` | `TfArg<List<String>>` | `EnumList<IdentityPlatformConfigEnabledProviders>` |
| `IntegrationConnectorsConnectionEventingConfigAuthConfig.authType` | `TfArg<String>` | `IntegrationConnectorsConnectionAuthConfigAuthType` |
| `IntegrationConnectorsConnectionSslConfig.clientCertType` | `TfArg<String>` | `IntegrationConnectorsConnectionClientCertType` |
| `IntegrationConnectorsConnectionSslConfig.serverCertType` | `TfArg<String>` | `IntegrationConnectorsConnectionServerCertType` |
| `KmsCryptoKeyVersionTemplate.algorithm` | `TfArg<String>` | `KmsCryptoKeyVersionAlgorithm` |
| `LustreInstanceAccessRules.squashMode` | `TfArg<String>` | `LustreInstanceSquashMode` |
| `LustreInstanceAccessRulesOptions.defaultSquashMode` | `TfArg<String>` | `LustreInstanceDefaultSquashMode` |
| `LustreInstanceDynamicTierOptions.mode` | `TfArg<String>` | `LustreInstanceMode` |
| `LustreInstanceWeeklyMaintenanceWindows.dayOfWeek` | `TfArg<String>` | `LustreInstanceDayOfWeek` |
| `ManagedKafkaAclEntries.operation` | `TfArg<String>` | `ManagedKafkaAclOperation` |
| `ManagedKafkaAclEntries.permissionType` | `TfArg<String>` | `ManagedKafkaAclPermissionType` |
| `ManagedKafkaClusterRebalanceConfig.mode` | `TfArg<String>` | `ManagedKafkaClusterMode` |
| `MemorystoreInstanceAofConfig.appendFsync` | `TfArg<String>` | `MemorystoreInstanceAppendFsync` |
| `MemorystoreInstanceRdbConfig.rdbSnapshotPeriod` | `TfArg<String>` | `MemorystoreInstanceRdbSnapshotPeriod` |
| `MigrationCenterPreferenceSetComputeEnginePreferences.licenseType` | `TfArg<String>` | `MigrationCenterPreferenceSetLicenseType` |
| `MigrationCenterPreferenceSetSoleTenancyPreferences.commitmentPlan` | `TfArg<String>` | `MigrationCenterPreferenceSetSoleTenancyPreferencesCommitmentPlan` |
| `MigrationCenterPreferenceSetSoleTenancyPreferences.hostMaintenancePolicy` | `TfArg<String>` | `MigrationCenterPreferenceSetHostMaintenancePolicy` |
| `MigrationCenterPreferenceSetVirtualMachinePreferences.commitmentPlan` | `TfArg<String>` | `MigrationCenterPreferenceSetCommitmentPlan` |
| `MigrationCenterPreferenceSetVirtualMachinePreferences.sizingOptimizationStrategy` | `TfArg<String>` | `MigrationCenterPreferenceSetSizingOptimizationStrategy` |
| `MigrationCenterPreferenceSetVirtualMachinePreferences.targetProduct` | `TfArg<String>` | `MigrationCenterPreferenceSetTargetProduct` |
| `MigrationCenterPreferenceSetVmwareEnginePreferences.commitmentPlan` | `TfArg<String>` | `MigrationCenterPreferenceSetVmwareEnginePreferencesCommitmentPlan` |
| `ModelArmorFloorsettingBasicConfig.filterEnforcement` | `TfArg<String>` | `ModelArmorFloorsettingFilterEnforcement` |
| `ModelArmorFloorsettingMaliciousUriFilterSettings.filterEnforcement` | `TfArg<String>` | `ModelArmorFloorsettingFilterEnforcement` |
| `ModelArmorFloorsettingPiAndJailbreakFilterSettings.confidenceLevel` | `TfArg<String>` | `ModelArmorFloorsettingConfidenceLevel` |
| `ModelArmorFloorsettingPiAndJailbreakFilterSettings.filterEnforcement` | `TfArg<String>` | `ModelArmorFloorsettingFilterEnforcement` |
| `ModelArmorFloorsettingRaiFilters.confidenceLevel` | `TfArg<String>` | `ModelArmorFloorsettingConfidenceLevel` |
| `ModelArmorFloorsettingRaiFilters.filterType` | `TfArg<String>` | `ModelArmorFloorsettingFilterType` |
| `ModelArmorTemplateBasicConfig.filterEnforcement` | `TfArg<String>` | `ModelArmorTemplateFilterEnforcement` |
| `ModelArmorTemplateFilterVersionSelectorAlias.alias` | `TfArg<String>` | `ModelArmorTemplateAlias` |
| `ModelArmorTemplateMaliciousUriFilterSettings.filterEnforcement` | `TfArg<String>` | `ModelArmorTemplateFilterEnforcement` |
| `ModelArmorTemplateMetadata.enforcementType` | `TfArg<String>` | `ModelArmorTemplateEnforcementType` |
| `ModelArmorTemplateMetadata.modalities` | `TfArg<List<String>>` | `EnumList<ModelArmorTemplateModalities>` |
| `ModelArmorTemplatePiAndJailbreakFilterSettings.confidenceLevel` | `TfArg<String>` | `ModelArmorTemplateConfidenceLevel` |
| `ModelArmorTemplatePiAndJailbreakFilterSettings.filterEnforcement` | `TfArg<String>` | `ModelArmorTemplateFilterEnforcement` |
| `ModelArmorTemplateRaiFilters.confidenceLevel` | `TfArg<String>` | `ModelArmorTemplateConfidenceLevel` |
| `ModelArmorTemplateRaiFilters.filterType` | `TfArg<String>` | `ModelArmorTemplateFilterType` |
| `NetworkConnectivityPolicyBasedRouteFilter.ipProtocol` | `TfArg<String>` | `NetworkConnectivityPolicyBasedRouteIpProtocol` |
| `NetworkSecurityAuthzPolicyMethods.name` | `TfArg<String>` | `NetworkSecurityAuthzPolicyMethodsName` |
| `NetworkServicesEdgeCacheOriginRedirect.redirectConditions` | `TfArg<List<String>>` | `EnumList<NetworkServicesEdgeCacheOriginRedirectConditions>` |
| `NetworkServicesHttpRouteRedirect.responseCode` | `TfArg<String>` | `NetworkServicesHttpRouteResponseCode` |
| `NetworkServicesLbEdgeExtensionExtensions.supportedEvents` | `TfArg<List<String>>` | `EnumList<NetworkServicesLbEdgeExtensionSupportedEvents>` |
| `NetworkServicesLbRouteExtensionExtensions.supportedEvents` | `TfArg<List<String>>` | `EnumList<NetworkServicesLbRouteExtensionSupportedEvents>` |
| `NetworkServicesLbTrafficExtensionExtensions.supportedEvents` | `TfArg<List<String>>` | `EnumList<NetworkServicesLbTrafficExtensionSupportedEvents>` |
| `NetworkServicesMulticastDomainConnectionConfig.connectionType` | `TfArg<String>` | `NetworkServicesMulticastDomainConnectionType` |
| `OracleDatabaseAutonomousDatabaseProperties.dbEdition` | `TfArg<String>` | `OracleDatabaseAutonomousDatabaseDbEdition` |
| `OracleDatabaseAutonomousDatabaseProperties.maintenanceScheduleType` | `TfArg<String>` | `OracleDatabaseAutonomousDatabaseMaintenanceScheduleType` |
| `OracleDatabaseAutonomousDatabaseProperties.operationsInsightsState` | `TfArg<String>` | `OracleDatabaseAutonomousDatabaseOperationsInsightsState` |
| `OracleDatabaseCloudExadataInfrastructureMaintenanceWindow.daysOfWeek` | `TfArg<List<String>>` | `EnumList<OracleDatabaseCloudExadataInfrastructureDaysOfWeek>` |
| `OracleDatabaseCloudExadataInfrastructureMaintenanceWindow.months` | `TfArg<List<String>>` | `EnumList<OracleDatabaseCloudExadataInfrastructureMonths>` |
| `OracleDatabaseCloudExadataInfrastructureMaintenanceWindow.patchingMode` | `TfArg<String>` | `OracleDatabaseCloudExadataInfrastructurePatchingMode` |
| `OracleDatabaseCloudExadataInfrastructureMaintenanceWindow.preference` | `TfArg<String>` | `OracleDatabaseCloudExadataInfrastructurePreference` |
| `OracleDatabaseCloudVmClusterProperties.diskRedundancy` | `TfArg<String>` | `OracleDatabaseCloudVmClusterDiskRedundancy` |
| `OracleDatabaseCloudVmClusterProperties.licenseType` | `TfArg<String>` | `OracleDatabaseCloudVmClusterLicenseType` |
| `OracleDatabaseCloudVmClusterProperties.vmBackupStorageType` | `TfArg<String>` | `OracleDatabaseCloudVmClusterVmBackupStorageType` |
| `OracleDatabaseCloudVmClusterProperties.vmFileSystemStorageType` | `TfArg<String>` | `OracleDatabaseCloudVmClusterVmFileSystemStorageType` |
| `OracleDatabaseDbSystemBackupDestinationDetails.type` | `TfArg<String>` | `OracleDatabaseDbSystemType` |
| `OracleDatabaseDbSystemDbBackupConfig.autoFullBackupDay` | `TfArg<String>` | `OracleDatabaseDbSystemAutoFullBackupDay` |
| `OracleDatabaseDbSystemDbBackupConfig.autoFullBackupWindow` | `TfArg<String>` | `OracleDatabaseDbSystemAutoFullBackupWindow` |
| `OracleDatabaseDbSystemDbBackupConfig.autoIncrementalBackupWindow` | `TfArg<String>` | `OracleDatabaseDbSystemAutoIncrementalBackupWindow` |
| `OracleDatabaseDbSystemDbBackupConfig.backupDeletionPolicy` | `TfArg<String>` | `OracleDatabaseDbSystemBackupDeletionPolicy` |
| `OracleDatabaseDbSystemOptions.storageManagement` | `TfArg<String>` | `OracleDatabaseDbSystemStorageManagement` |
| `OracleDatabaseDbSystemProperties.computeModel` | `TfArg<String>` | `OracleDatabaseDbSystemComputeModel` |
| `OracleDatabaseExadbVmClusterProperties.licenseModel` | `TfArg<String>` | `OracleDatabaseExadbVmClusterLicenseModel` |
| `OracleDatabaseExadbVmClusterProperties.shapeAttribute` | `TfArg<String>` | `OracleDatabaseExadbVmClusterShapeAttribute` |
| `OracleDatabaseGoldengateConnectionAmazonS3IcebergStorage.schemeType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionSchemeType` |
| `OracleDatabaseGoldengateConnectionAzureDataLakeStorageConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionAzureDataLakeStorageAuthenticationType` |
| `OracleDatabaseGoldengateConnectionCatalog.catalogType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionCatalogType` |
| `OracleDatabaseGoldengateConnectionDatabricksConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionDatabricksAuthenticationType` |
| `OracleDatabaseGoldengateConnectionDb2ConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionDb2SecurityProtocol` |
| `OracleDatabaseGoldengateConnectionElasticsearchConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionElasticsearchAuthenticationType` |
| `OracleDatabaseGoldengateConnectionElasticsearchConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionDb2SecurityProtocol` |
| `OracleDatabaseGoldengateConnectionJavaMessageServiceConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionElasticsearchAuthenticationType` |
| `OracleDatabaseGoldengateConnectionJavaMessageServiceConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionJavaMessageServiceSecurityProtocol` |
| `OracleDatabaseGoldengateConnectionKafkaConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionKafkaSecurityProtocol` |
| `OracleDatabaseGoldengateConnectionKafkaSchemaRegistryConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionKafkaSchemaRegistryAuthenticationType` |
| `OracleDatabaseGoldengateConnectionMicrosoftSqlserverConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionDb2SecurityProtocol` |
| `OracleDatabaseGoldengateConnectionMongodbConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionJavaMessageServiceSecurityProtocol` |
| `OracleDatabaseGoldengateConnectionMysqlConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionJavaMessageServiceSecurityProtocol` |
| `OracleDatabaseGoldengateConnectionMysqlConnectionProperties.sslMode` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionMysqlConnectionPropertiesSslMode` |
| `OracleDatabaseGoldengateConnectionOracleConnectionProperties.authenticationMode` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionAuthenticationMode` |
| `OracleDatabaseGoldengateConnectionOracleConnectionProperties.sessionMode` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionSessionMode` |
| `OracleDatabaseGoldengateConnectionPostgresqlConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionJavaMessageServiceSecurityProtocol` |
| `OracleDatabaseGoldengateConnectionPostgresqlConnectionProperties.sslMode` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionPostgresqlConnectionPropertiesSslMode` |
| `OracleDatabaseGoldengateConnectionProperties.connectionType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionType` |
| `OracleDatabaseGoldengateConnectionProperties.routingMethod` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionRoutingMethod` |
| `OracleDatabaseGoldengateConnectionRedisConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionElasticsearchAuthenticationType` |
| `OracleDatabaseGoldengateConnectionRedisConnectionProperties.securityProtocol` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionJavaMessageServiceSecurityProtocol` |
| `OracleDatabaseGoldengateConnectionSnowflakeConnectionProperties.authenticationType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionSnowflakeAuthenticationType` |
| `OracleDatabaseGoldengateConnectionStorage.storageType` | `TfArg<String>` | `OracleDatabaseGoldengateConnectionStorageType` |
| `OracleDatabaseGoldengateDeploymentMaintenanceWindow.day` | `TfArg<String>` | `OracleDatabaseGoldengateDeploymentDay` |
| `OracleDatabaseGoldengateDeploymentProperties.licenseModel` | `TfArg<String>` | `OracleDatabaseGoldengateDeploymentLicenseModel` |
| `OrgPolicyPolicyRules.allowAll` | `TfArg<String>` | `OrgPolicyPolicyAllowAll` |
| `OrganizationAccessApprovalSettingsEnrolledServices.cloudProduct` | `TfArg<String>` | `OrganizationAccessApprovalSettingsCloudProduct` |
| `OrganizationAccessApprovalSettingsEnrolledServices.enrollmentLevel` | `TfArg<String>` | `OrganizationAccessApprovalSettingsEnrollmentLevel` |
| `OrganizationIamAuditConfigAuditLogConfig.logType` | `TfArg<String>` | `OrganizationIamAuditConfigLogType` |
| `OsConfigV2PolicyOrchestratorEnforce.interpreter` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorInterpreter` |
| `OsConfigV2PolicyOrchestratorFile.state` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorFileState` |
| `OsConfigV2PolicyOrchestratorForOrganizationEnforce.interpreter` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationInterpreter` |
| `OsConfigV2PolicyOrchestratorForOrganizationFile.state` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationFileState` |
| `OsConfigV2PolicyOrchestratorForOrganizationOsPolicies.mode` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationMode` |
| `OsConfigV2PolicyOrchestratorForOrganizationPkg.desiredState` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationDesiredState` |
| `OsConfigV2PolicyOrchestratorForOrganizationRepositoryApt.archiveType` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationArchiveType` |
| `OsConfigV2PolicyOrchestratorForOrganizationValidate.interpreter` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorForOrganizationInterpreter` |
| `OsConfigV2PolicyOrchestratorOsPolicies.mode` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorMode` |
| `OsConfigV2PolicyOrchestratorPkg.desiredState` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorDesiredState` |
| `OsConfigV2PolicyOrchestratorRepositoryApt.archiveType` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorArchiveType` |
| `OsConfigV2PolicyOrchestratorValidate.interpreter` | `TfArg<String>` | `OsConfigV2PolicyOrchestratorInterpreter` |
| `PrivatecaCertificateTemplatePassthroughExtensions.knownExtensions` | `TfArg<List<String>>` | `EnumList<PrivatecaCertificateTemplateKnownExtensions>` |
| `ProjectAccessApprovalSettingsEnrolledServices.cloudProduct` | `TfArg<String>` | `ProjectAccessApprovalSettingsCloudProduct` |
| `ProjectAccessApprovalSettingsEnrolledServices.enrollmentLevel` | `TfArg<String>` | `ProjectAccessApprovalSettingsEnrollmentLevel` |
| `ProjectIamAuditConfigAuditLogConfig.logType` | `TfArg<String>` | `ProjectIamAuditConfigAuditLogConfigLogType` |
| `SecureSourceManagerRepositoryInitialConfig.readme` | `TfArg<String>` | `SecureSourceManagerRepositoryReadme` |
| `SecurityposturePostureCustomConstraint.methodTypes` | `TfArg<List<String>>` | `EnumList<SecurityposturePostureMethodTypes>` |
| `SqlDatabaseInstanceActiveDirectoryConfig.mode` | `TfArg<String>` | `SqlDatabaseInstanceMode` |
| `SqlDatabaseInstanceBackupRetentionSettings.retentionUnit` | `TfArg<String>` | `SqlDatabaseInstanceRetentionUnit` |
| `SqlDatabaseInstanceIpConfiguration.serverCaMode` | `TfArg<String>` | `SqlDatabaseInstanceServerCaMode` |
| `SqlDatabaseInstanceIpConfiguration.serverCertificateRotationMode` | `TfArg<String>` | `SqlDatabaseInstanceServerCertificateRotationMode` |
| `SqlDatabaseInstanceIpConfiguration.sslMode` | `TfArg<String>` | `SqlDatabaseInstanceSslMode` |
| `SqlDatabaseInstanceMaintenanceWindow.updateTrack` | `TfArg<String>` | `SqlDatabaseInstanceUpdateTrack` |
| `SqlDatabaseInstancePasswordValidationPolicy.complexity` | `TfArg<String>` | `SqlDatabaseInstanceComplexity` |
| `SqlDatabaseInstanceSettings.connectorEnforcement` | `TfArg<String>` | `SqlDatabaseInstanceConnectorEnforcement` |
| `SqlDatabaseInstanceSettings.dataApiAccess` | `TfArg<String>` | `SqlDatabaseInstanceDataApiAccess` |
| `SqlDatabaseInstanceSettings.pricingPlan` | `TfArg<String>` | `SqlDatabaseInstancePricingPlan` |
| `StorageBatchOperationsJobPutObjectHold.eventBasedHold` | `TfArg<String>` | `StorageBatchOperationsJobEventBasedHold` |
| `StorageBatchOperationsJobPutObjectHold.temporaryHold` | `TfArg<String>` | `StorageBatchOperationsJobTemporaryHold` |
| `StorageBucketAutoclass.terminalStorageClass` | `TfArg<String>` | `StorageBucketTerminalStorageClass` |
| `StorageBucketCondition.matchesStorageClass` | `TfArg<List<String>>` | `EnumList<StorageBucketMatchesStorageClass>` |
| `StorageBucketCondition.withState` | `TfArg<String>` | `StorageBucketWithState` |
| `StorageBucketCustomerManagedEncryptionEnforcementConfig.restrictionMode` | `TfArg<String>` | `StorageBucketRestrictionMode` |
| `StorageBucketCustomerSuppliedEncryptionEnforcementConfig.restrictionMode` | `TfArg<String>` | `StorageBucketRestrictionMode` |
| `StorageBucketGoogleManagedEncryptionEnforcementConfig.restrictionMode` | `TfArg<String>` | `StorageBucketRestrictionMode` |
| `StorageBucketIpFilter.mode` | `TfArg<String>` | `StorageBucketMode` |
| `StorageBucketObjectRetention.mode` | `TfArg<String>` | `StorageBucketObjectRetentionMode` |
| `StorageFtpUserCredentials.credentialType` | `TfArg<String>` | `StorageFtpUserCredentialType` |
| `StorageTransferJobLoggingConfig.logActionStates` | `TfArg<List<String>>` | `EnumList<StorageTransferJobLogActionStates>` |
| `StorageTransferJobLoggingConfig.logActions` | `TfArg<List<String>>` | `EnumList<StorageTransferJobLogActions>` |
| `StorageTransferJobMetadataOptions.acl` | `TfArg<String>` | `StorageTransferJobAcl` |
| `StorageTransferJobMetadataOptions.gid` | `TfArg<String>` | `StorageTransferJobGid` |
| `StorageTransferJobMetadataOptions.kmsKey` | `TfArg<String>` | `StorageTransferJobKmsKey` |
| `StorageTransferJobMetadataOptions.mode` | `TfArg<String>` | `StorageTransferJobMode` |
| `StorageTransferJobMetadataOptions.storageClass` | `TfArg<String>` | `StorageTransferJobStorageClass` |
| `StorageTransferJobMetadataOptions.symlink` | `TfArg<String>` | `StorageTransferJobSymlink` |
| `StorageTransferJobMetadataOptions.temporaryHold` | `TfArg<String>` | `StorageTransferJobTemporaryHold` |
| `StorageTransferJobMetadataOptions.timeCreated` | `TfArg<String>` | `StorageTransferJobTimeCreated` |
| `StorageTransferJobMetadataOptions.uid` | `TfArg<String>` | `StorageTransferJobUid` |
| `StorageTransferJobNotificationConfig.eventTypes` | `TfArg<List<String>>` | `EnumList<StorageTransferJobEventTypes>` |
| `StorageTransferJobNotificationConfig.payloadFormat` | `TfArg<String>` | `StorageTransferJobPayloadFormat` |
| `StorageTransferJobS3Metadata.authMethod` | `TfArg<String>` | `StorageTransferJobAuthMethod` |
| `StorageTransferJobS3Metadata.listApi` | `TfArg<String>` | `StorageTransferJobListApi` |
| `StorageTransferJobS3Metadata.protocol` | `TfArg<String>` | `StorageTransferJobProtocol` |
| `StorageTransferJobS3Metadata.requestModel` | `TfArg<String>` | `StorageTransferJobRequestModel` |
| `StorageTransferJobTransferOptions.overwriteWhen` | `TfArg<String>` | `StorageTransferJobOverwriteWhen` |
| `VectorSearchCollectionVertexEmbeddingConfig.taskType` | `TfArg<String>` | `VectorSearchCollectionTaskType` |
| `VertexAiDeploymentResourcePoolMachineSpec.acceleratorType` | `TfArg<String>` | `VertexAiDeploymentResourcePoolAcceleratorType` |
| `VertexAiEndpointWithModelGardenDeploymentHttpGet.scheme` | `TfArg<String>` | `VertexAiEndpointWithModelGardenDeploymentScheme` |
| `VertexAiEndpointWithModelGardenDeploymentMachineSpec.acceleratorType` | `TfArg<String>` | `VertexAiEndpointWithModelGardenDeploymentAcceleratorType` |
| `VertexAiEndpointWithModelGardenDeploymentReservationAffinity.reservationAffinityType` | `TfArg<String>` | `VertexAiEndpointWithModelGardenDeploymentReservationAffinityType` |
| `VertexAiFeaturestoreEntitytypeImportFeaturesAnalysis.anomalyDetectionBaseline` | `TfArg<String>` | `VertexAiFeaturestoreEntitytypeAnomalyDetectionBaseline` |
| `VertexAiFeaturestoreEntitytypeImportFeaturesAnalysis.state` | `TfArg<String>` | `VertexAiFeaturestoreEntitytypeState` |
| `VertexAiIndexConfig.distanceMeasureType` | `TfArg<String>` | `VertexAiIndexDistanceMeasureType` |
| `VertexAiIndexConfig.featureNormType` | `TfArg<String>` | `VertexAiIndexFeatureNormType` |
| `VertexAiIndexConfig.shardSize` | `TfArg<String>` | `VertexAiIndexShardSize` |
| `VertexAiPersistentResourceDiskSpec.bootDiskType` | `TfArg<String>` | `VertexAiPersistentResourceBootDiskType` |
| `VertexAiPersistentResourceMachineSpec.acceleratorType` | `TfArg<String>` | `VertexAiPersistentResourceAcceleratorType` |
| `VertexAiReasoningEngineContent.role` | `TfArg<String>` | `VertexAiReasoningEngineRole` |
| `VertexAiReasoningEngineManagedMemoryTopic.managedTopicEnum` | `TfArg<String>` | `VertexAiReasoningEngineManagedTopicEnum` |
| `VmwareengineClusterDatastoreMountConfig.accessMode` | `TfArg<String>` | `VmwareengineClusterAccessMode` |
| `VmwareengineClusterDatastoreMountConfig.nfsVersion` | `TfArg<String>` | `VmwareengineClusterNfsVersion` |
| `WorkbenchInstanceConfidentialInstanceConfig.confidentialInstanceType` | `TfArg<String>` | `WorkbenchInstanceConfidentialInstanceType` |

Every retyped `terradart_google_beta` input:

| Input | Before | After |
|---|---|---|
| `CesEvaluationScenario.taskCompletionBehavior` | `TfArg<String>` | `CesEvaluationTaskCompletionBehavior` |
| `CesEvaluationScenario.userGoalBehavior` | `TfArg<String>` | `CesEvaluationUserGoalBehavior` |
| `ComputeInstanceFromMachineImageAccessConfig.networkTier` | `TfArg<String>` | `ComputeInstanceFromMachineImageNetworkTier` |
| `ComputeInstanceFromMachineImageAdvancedMachineFeatures.performanceMonitoringUnit` | `TfArg<String>` | `ComputeInstanceFromMachineImagePerformanceMonitoringUnit` |
| `ComputeInstanceFromMachineImageConfidentialInstanceConfig.confidentialInstanceType` | `TfArg<String>` | `ComputeInstanceFromMachineImageConfidentialInstanceType` |
| `ComputeInstanceFromMachineImageIpv6AccessConfig.networkTier` | `TfArg<String>` | `ComputeInstanceFromMachineImageNetworkTier` |
| `ComputeInstanceFromMachineImageNetworkInterface.igmpQuery` | `TfArg<String>` | `ComputeInstanceFromMachineImageIgmpQuery` |
| `ComputeInstanceFromMachineImageNetworkInterface.stackType` | `TfArg<String>` | `ComputeInstanceFromMachineImageStackType` |
| `ComputeInstanceFromMachineImageNodeAffinities.operator` | `TfArg<String>` | `ComputeInstanceFromMachineImageOperator` |
| `ComputeInstanceFromMachineImageScheduling.instanceTerminationAction` | `TfArg<String>` | `ComputeInstanceFromMachineImageInstanceTerminationAction` |
| `ComputeInstanceFromMachineImageScheduling.maintenanceInterval` | `TfArg<String>` | `ComputeInstanceFromMachineImageMaintenanceInterval` |
| `ComputeInstanceFromMachineImageScheduling.onHostMaintenance` | `TfArg<String>` | `ComputeInstanceFromMachineImageOnHostMaintenance` |
| `ComputeInstanceFromMachineImageScheduling.provisioningModel` | `TfArg<String>` | `ComputeInstanceFromMachineImageProvisioningModel` |
| `FirebaseAiLogicConfigTelemetryConfig.mode` | `TfArg<String>` | `FirebaseAiLogicConfigMode` |
| `GoogleComputeInstanceFromMachineImage.desiredStatus` | `TfArg<String>` | `ComputeInstanceFromMachineImageDesiredStatus` |
| `GoogleComputeInstanceFromMachineImage.keyRevocationActionType` | `TfArg<String>` | `ComputeInstanceFromMachineImageKeyRevocationActionType` |
| `GoogleSaasRuntimeUnit.managementMode` | `TfArg<String>` | `SaasRuntimeUnitManagementMode` |
| `SaasRuntimeUnitKindScope.type` | `TfArg<String>` | `SaasRuntimeUnitKindType` |
| `SaasRuntimeUnitOperationInputVariables.type` | `TfArg<String>` | `SaasRuntimeUnitOperationType` |
| `TpuV2VmAcceleratorConfig.type` | `TfArg<String>` | `TpuV2VmType` |

Every retyped `terradart_aws` input:

| Input | Before | After |
|---|---|---|
| `AwsOdbCloudAutonomousVmCluster.licenseModel` | `TfArg<String>` | `OdbCloudAutonomousVmClusterLicenseModel` |
| `AwsOpensearchserverlessCollection.standbyReplicas` | `TfArg<String>` | `OpensearchserverlessCollectionStandbyReplicas` |
| `AwsOpensearchserverlessCollection.type` | `TfArg<String>` | `OpensearchserverlessCollectionType` |
| `DataAwsOpensearchserverlessSecurityPolicy.type` | `TfArg<String>` | `DataOpensearchserverlessSecurityPolicyType` |
| `Wafv2WebAclRuleGroupAssociationAwsManagedRulesAcfpRuleSetRequestInspection.payloadType` | `TfArg<String>` | `Wafv2WebAclRuleGroupAssociationPayloadType` |
| `Wafv2WebAclRuleGroupAssociationAwsManagedRulesAtpRuleSetRequestInspection.payloadType` | `TfArg<String>` | `Wafv2WebAclRuleGroupAssociationPayloadType` |
| `Wafv2WebAclRuleLabelMatchStatement.scope` | `TfArg<String>` | `Wafv2WebAclRuleScope` |
| `Wafv2WebAclRuleRateBasedStatement.aggregateKeyType` | `TfArg<String>` | `Wafv2WebAclRuleAggregateKeyType` |
| `Wafv2WebAclRuleSqliMatchStatement.sensitivityLevel` | `TfArg<String>` | `Wafv2WebAclRuleSensitivityLevel` |

Every retyped `terradart_cloudflare` input:

| Input | Before | After |
|---|---|---|
| `CloudflareSecretsStoreSecret.scopes` | `TfArg<List<String>>` | `EnumList<SecretsStoreSecretScopes>` |
| `DataCloudflareAccessRules.direction` | `TfArg<String>` | `DataAccessRulesDirection` |
| `DataCloudflareAccessRules.match` | `TfArg<String>` | `DataAccessRulesMatch` |
| `DataCloudflareAccessRules.mode` | `TfArg<String>` | `DataAccessRulesMode` |
| `DataCloudflareAccessRules.order` | `TfArg<String>` | `DataAccessRulesOrder` |
| `DataCloudflareAccountDnsSettingsInternalViews.direction` | `TfArg<String>` | `DataAccountDnsSettingsInternalViewsDirection` |
| `DataCloudflareAccountDnsSettingsInternalViews.match` | `TfArg<String>` | `DataAccountDnsSettingsInternalViewsMatch` |
| `DataCloudflareAccountDnsSettingsInternalViews.order` | `TfArg<String>` | `DataAccountDnsSettingsInternalViewsOrder` |
| `DataCloudflareAccountMembers.direction` | `TfArg<String>` | `DataAccountMembersDirection` |
| `DataCloudflareAccountMembers.order` | `TfArg<String>` | `DataAccountMembersOrder` |
| `DataCloudflareAccountMembers.status` | `TfArg<String>` | `DataAccountMembersStatus` |
| `DataCloudflareAccountTokens.direction` | `TfArg<String>` | `DataAccountTokensDirection` |
| `DataCloudflareAccounts.direction` | `TfArg<String>` | `DataAccountsDirection` |
| `DataCloudflareAiSearchInstances.orderBy` | `TfArg<String>` | `DataAiSearchInstancesOrderBy` |
| `DataCloudflareAiSearchInstances.orderByDirection` | `TfArg<String>` | `DataAiSearchInstancesOrderByDirection` |
| `DataCloudflareApiShieldDiscoveryOperations.direction` | `TfArg<String>` | `DataApiShieldDiscoveryOperationsDirection` |
| `DataCloudflareApiShieldDiscoveryOperations.order` | `TfArg<String>` | `DataApiShieldDiscoveryOperationsOrder` |
| `DataCloudflareApiShieldDiscoveryOperations.origin` | `TfArg<String>` | `DataApiShieldDiscoveryOperationsOrigin` |
| `DataCloudflareApiShieldDiscoveryOperations.state` | `TfArg<String>` | `DataApiShieldDiscoveryOperationsState` |
| `DataCloudflareApiShieldOperations.direction` | `TfArg<String>` | `DataApiShieldOperationsDirection` |
| `DataCloudflareApiShieldOperations.order` | `TfArg<String>` | `DataApiShieldOperationsOrder` |
| `DataCloudflareApiTokens.direction` | `TfArg<String>` | `DataApiTokensDirection` |
| `DataCloudflareCertificatePacks.deploy` | `TfArg<String>` | `DataCertificatePacksDeploy` |
| `DataCloudflareCertificatePacks.status` | `TfArg<String>` | `DataCertificatePacksStatus` |
| `DataCloudflareClientCertificates.status` | `TfArg<String>` | `DataClientCertificatesStatus` |
| `DataCloudflareCloudforceOneRequestMessage.sortOrder` | `TfArg<String>` | `DataCloudforceOneRequestMessageSortOrder` |
| `DataCloudflareCloudforceOneRequests.sortOrder` | `TfArg<String>` | `DataCloudforceOneRequestsSortOrder` |
| `DataCloudflareCloudforceOneRequests.status` | `TfArg<String>` | `DataCloudforceOneRequestsStatus` |
| `DataCloudflareConnectivityDirectoryServices.type` | `TfArg<String>` | `DataConnectivityDirectoryServicesType` |
| `DataCloudflareCustomHostnames.certificateAuthority` | `TfArg<String>` | `DataCustomHostnamesCertificateAuthority` |
| `DataCloudflareCustomHostnames.direction` | `TfArg<String>` | `DataCustomHostnamesDirection` |
| `DataCloudflareCustomHostnames.hostnameStatus` | `TfArg<String>` | `DataCustomHostnamesHostnameStatus` |
| `DataCloudflareCustomHostnames.order` | `TfArg<String>` | `DataCustomHostnamesOrder` |
| `DataCloudflareCustomHostnames.sslStatus` | `TfArg<String>` | `DataCustomHostnamesSslStatus` |
| `DataCloudflareCustomPages.identifier` | `TfArg<String>` | `DataCustomPagesIdentifier` |
| `DataCloudflareCustomSsls.match` | `TfArg<String>` | `DataCustomSslsMatch` |
| `DataCloudflareCustomSsls.status` | `TfArg<String>` | `DataCustomSslsStatus` |
| `DataCloudflareDnsRecords.direction` | `TfArg<String>` | `DataDnsRecordsDirection` |
| `DataCloudflareDnsRecords.match` | `TfArg<String>` | `DataDnsRecordsMatch` |
| `DataCloudflareDnsRecords.order` | `TfArg<String>` | `DataDnsRecordsOrder` |
| `DataCloudflareDnsRecords.tagMatch` | `TfArg<String>` | `DataDnsRecordsTagMatch` |
| `DataCloudflareDnsRecords.type` | `TfArg<String>` | `DataDnsRecordsType` |
| `DataCloudflareEmailRoutingAddresses.direction` | `TfArg<String>` | `DataEmailRoutingAddressesDirection` |
| `DataCloudflareEmailSecurityAllowPolicies.direction` | `TfArg<String>` | `DataEmailSecurityAllowPoliciesDirection` |
| `DataCloudflareEmailSecurityAllowPolicies.order` | `TfArg<String>` | `DataEmailSecurityAllowPoliciesOrder` |
| `DataCloudflareEmailSecurityAllowPolicies.patternType` | `TfArg<String>` | `DataEmailSecurityAllowPoliciesPatternType` |
| `DataCloudflareEmailSecurityBlockSenders.direction` | `TfArg<String>` | `DataEmailSecurityBlockSendersDirection` |
| `DataCloudflareEmailSecurityBlockSenders.order` | `TfArg<String>` | `DataEmailSecurityBlockSendersOrder` |
| `DataCloudflareEmailSecurityBlockSenders.patternType` | `TfArg<String>` | `DataEmailSecurityBlockSendersPatternType` |
| `DataCloudflareEmailSecurityDomains.activeDeliveryMode` | `TfArg<String>` | `DataEmailSecurityDomainsActiveDeliveryMode` |
| `DataCloudflareEmailSecurityDomains.allowedDeliveryMode` | `TfArg<String>` | `DataEmailSecurityDomainsAllowedDeliveryMode` |
| `DataCloudflareEmailSecurityDomains.direction` | `TfArg<String>` | `DataEmailSecurityDomainsDirection` |
| `DataCloudflareEmailSecurityDomains.order` | `TfArg<String>` | `DataEmailSecurityDomainsOrder` |
| `DataCloudflareEmailSecurityDomains.status` | `TfArg<String>` | `DataEmailSecurityDomainsStatus` |
| `DataCloudflareEmailSecurityImpersonationRegistries.direction` | `TfArg<String>` | `DataEmailSecurityImpersonationRegistriesDirection` |
| `DataCloudflareEmailSecurityImpersonationRegistries.order` | `TfArg<String>` | `DataEmailSecurityImpersonationRegistriesOrder` |
| `DataCloudflareEmailSecurityImpersonationRegistries.provenance` | `TfArg<String>` | `DataEmailSecurityImpersonationRegistriesProvenance` |
| `DataCloudflareEmailSecurityTrustedDomainsList.direction` | `TfArg<String>` | `DataEmailSecurityTrustedDomainsListDirection` |
| `DataCloudflareEmailSecurityTrustedDomainsList.order` | `TfArg<String>` | `DataEmailSecurityTrustedDomainsListOrder` |
| `DataCloudflareHostnameTlsSetting.settingId` | `TfArg<String>` | `DataHostnameTlsSettingName` |
| `DataCloudflareHostnameTlsSettings.settingId` | `TfArg<String>` | `DataHostnameTlsSettingsName` |
| `DataCloudflareLogpushDatasetField.datasetId` | `TfArg<String>` | `DataLogpushDatasetFieldDatasetId` |
| `DataCloudflareLogpushDatasetJob.datasetId` | `TfArg<String>` | `DataLogpushDatasetJobDatasetId` |
| `DataCloudflareMagicTransitConnectors.deviceType` | `TfArg<String>` | `DataMagicTransitConnectorsDeviceType` |
| `DataCloudflareObservatoryScheduledTest.region` | `TfArg<String>` | `DataObservatoryScheduledTestRegion` |
| `DataCloudflarePageShieldConnectionsList.direction` | `TfArg<String>` | `DataPageShieldConnectionsListDirection` |
| `DataCloudflarePageShieldConnectionsList.export` | `TfArg<String>` | `DataPageShieldConnectionsListExport` |
| `DataCloudflarePageShieldConnectionsList.orderBy` | `TfArg<String>` | `DataPageShieldConnectionsListOrderBy` |
| `DataCloudflarePageShieldConnectionsList.status` | `TfArg<String>` | `DataPageShieldConnectionsListStatus` |
| `DataCloudflarePageShieldCookiesList.direction` | `TfArg<String>` | `DataPageShieldCookiesListDirection` |
| `DataCloudflarePageShieldCookiesList.export` | `TfArg<String>` | `DataPageShieldCookiesListExport` |
| `DataCloudflarePageShieldCookiesList.orderBy` | `TfArg<String>` | `DataPageShieldCookiesListOrderBy` |
| `DataCloudflarePageShieldCookiesList.sameSite` | `TfArg<String>` | `DataPageShieldCookiesListSameSite` |
| `DataCloudflarePageShieldCookiesList.type` | `TfArg<String>` | `DataPageShieldCookiesListType` |
| `DataCloudflarePageShieldScriptsList.direction` | `TfArg<String>` | `DataPageShieldScriptsListDirection` |
| `DataCloudflarePageShieldScriptsList.export` | `TfArg<String>` | `DataPageShieldScriptsListExport` |
| `DataCloudflarePageShieldScriptsList.orderBy` | `TfArg<String>` | `DataPageShieldScriptsListOrderBy` |
| `DataCloudflarePageShieldScriptsList.status` | `TfArg<String>` | `DataPageShieldScriptsListStatus` |
| `DataCloudflareSecretsStoreSecrets.direction` | `TfArg<String>` | `DataSecretsStoreSecretsDirection` |
| `DataCloudflareSecretsStoreSecrets.order` | `TfArg<String>` | `DataSecretsStoreSecretsOrder` |
| `DataCloudflareSecretsStores.direction` | `TfArg<String>` | `DataSecretsStoresDirection` |
| `DataCloudflareSecretsStores.order` | `TfArg<String>` | `DataSecretsStoresOrder` |
| `DataCloudflareShareResources.resourceType` | `TfArg<String>` | `DataShareResourcesResourceType` |
| `DataCloudflareShareResources.status` | `TfArg<String>` | `DataShareResourcesStatus` |
| `DataCloudflareShares.direction` | `TfArg<String>` | `DataSharesDirection` |
| `DataCloudflareShares.kind` | `TfArg<String>` | `DataSharesKind` |
| `DataCloudflareShares.order` | `TfArg<String>` | `DataSharesOrder` |
| `DataCloudflareShares.status` | `TfArg<String>` | `DataSharesStatus` |
| `DataCloudflareShares.targetType` | `TfArg<String>` | `DataSharesTargetType` |
| `DataCloudflareSpectrumApplications.direction` | `TfArg<String>` | `DataSpectrumApplicationsDirection` |
| `DataCloudflareSpectrumApplications.order` | `TfArg<String>` | `DataSpectrumApplicationsOrder` |
| `DataCloudflareStreams.status` | `TfArg<String>` | `DataStreamsStatus` |
| `DataCloudflareTokenValidationRulesList.action` | `TfArg<String>` | `DataTokenValidationRulesListAction` |
| `DataCloudflareTurnstileWidgets.direction` | `TfArg<String>` | `DataTurnstileWidgetsDirection` |
| `DataCloudflareTurnstileWidgets.order` | `TfArg<String>` | `DataTurnstileWidgetsOrder` |
| `DataCloudflareUserGroupMembers.direction` | `TfArg<String>` | `DataUserGroupMembersDirection` |
| `DataCloudflareUserGroups.direction` | `TfArg<String>` | `DataUserGroupsDirection` |
| `DataCloudflareWebAnalyticsSites.orderBy` | `TfArg<String>` | `DataWebAnalyticsSitesOrderBy` |
| `DataCloudflareWorkerVersion.include` | `TfArg<String>` | `DataWorkerVersionInclude` |
| `DataCloudflareWorkers.order` | `TfArg<String>` | `DataWorkersOrder` |
| `DataCloudflareWorkers.orderBy` | `TfArg<String>` | `DataWorkersOrderBy` |
| `DataCloudflareWorkersKvNamespaces.direction` | `TfArg<String>` | `DataWorkersKvNamespacesDirection` |
| `DataCloudflareWorkersKvNamespaces.order` | `TfArg<String>` | `DataWorkersKvNamespacesOrder` |
| `DataCloudflareZeroTrustAccessInfrastructureTargets.direction` | `TfArg<String>` | `DataZeroTrustAccessInfrastructureTargetsDirection` |
| `DataCloudflareZeroTrustAccessInfrastructureTargets.order` | `TfArg<String>` | `DataZeroTrustAccessInfrastructureTargetsOrder` |
| `DataCloudflareZeroTrustCasbIntegrations.direction` | `TfArg<String>` | `DataZeroTrustCasbIntegrationsDirection` |
| `DataCloudflareZeroTrustCasbIntegrations.order` | `TfArg<String>` | `DataZeroTrustCasbIntegrationsOrder` |
| `DataCloudflareZeroTrustCasbIntegrations.status` | `TfArg<String>` | `DataZeroTrustCasbIntegrationsStatus` |
| `DataCloudflareZeroTrustDeviceCustomProfiles.profileType` | `TfArg<String>` | `DataZeroTrustDeviceCustomProfilesProfileType` |
| `DataCloudflareZeroTrustDexRules.sortBy` | `TfArg<String>` | `DataZeroTrustDexRulesSortBy` |
| `DataCloudflareZeroTrustDexRules.sortOrder` | `TfArg<String>` | `DataZeroTrustDexRulesSortOrder` |
| `DataCloudflareZeroTrustDexTests.kind` | `TfArg<String>` | `DataZeroTrustDexTestsKind` |
| `DataCloudflareZeroTrustDnsLocations.direction` | `TfArg<String>` | `DataZeroTrustDnsLocationsDirection` |
| `DataCloudflareZeroTrustDnsLocations.orderBy` | `TfArg<String>` | `DataZeroTrustDnsLocationsOrderBy` |
| `DataCloudflareZeroTrustGatewayPolicies.direction` | `TfArg<String>` | `DataZeroTrustGatewayPoliciesDirection` |
| `DataCloudflareZeroTrustGatewayPolicies.orderBy` | `TfArg<String>` | `DataZeroTrustGatewayPoliciesOrderBy` |
| `DataCloudflareZeroTrustGatewayProxyEndpoints.direction` | `TfArg<String>` | `DataZeroTrustGatewayProxyEndpointsDirection` |
| `DataCloudflareZeroTrustGatewayProxyEndpoints.orderBy` | `TfArg<String>` | `DataZeroTrustGatewayProxyEndpointsOrderBy` |
| `DataCloudflareZeroTrustLists.direction` | `TfArg<String>` | `DataZeroTrustListsDirection` |
| `DataCloudflareZeroTrustLists.orderBy` | `TfArg<String>` | `DataZeroTrustListsOrderBy` |
| `DataCloudflareZeroTrustLists.type` | `TfArg<String>` | `DataZeroTrustListsType` |
| `DataCloudflareZeroTrustTunnelCloudflareds.status` | `TfArg<String>` | `DataZeroTrustTunnelCloudflaredsStatus` |
| `DataCloudflareZeroTrustTunnelWarpConnectors.status` | `TfArg<String>` | `DataZeroTrustTunnelWarpConnectorsStatus` |
| `DataCloudflareZones.direction` | `TfArg<String>` | `DataZonesDirection` |
| `DataCloudflareZones.match` | `TfArg<String>` | `DataZonesMatch` |
| `DataCloudflareZones.order` | `TfArg<String>` | `DataZonesOrder` |
| `DataCloudflareZones.status` | `TfArg<String>` | `DataZonesStatus` |

### Long and repeated type names are shorter

**Breaking (`terradart_google`, `terradart_aws` and
`terradart_cloudflare`).** These derived types had names over 80 characters,
repeated words of their resource name, or shared one name across two
differently shaped inputs. The long and repeated ones were held in
`tool/type_name_length_debt.yaml` and `tool/type_name_stutter_debt.yaml`,
and both files are now empty. Fields, enum members and the Terraform JSON
are unchanged. Only the type name moves. A dot shorthand (`.new(...)`,
`.static`) needs no change.

| Before | After |
|---|---|
| `DataLossPreventionDeidentifyTemplateInfoTypeTransformationsPrimitiveTransformation` | `DataLossPreventionDeidentifyTemplateInfoTypePrimitiveTransformation` |
| `DataLossPreventionDeidentifyTemplatePrimitiveTransformationCryptoDeterministicConfig` | `DataLossPreventionDeidentifyTemplateInfoTypeCryptoDeterministicConfig` |
| `DataLossPreventionDeidentifyTemplatePrimitiveTransformationCryptoReplaceFfxFpeConfig` | `DataLossPreventionDeidentifyTemplateInfoTypeCryptoReplaceFfxFpeConfig` |
| `DataNetworkmanagerCoreNetworkPolicyDocumentAttachmentPoliciesConditions` | `DataNetworkmanagerCoreNetworkPolicyDocumentAttachmentConditions` |
| `DataNetworkmanagerCoreNetworkPolicyDocumentAttachmentRoutingPolicyRulesConditions` | `DataNetworkmanagerCoreNetworkPolicyDocumentAttachmentRoutingConditions` |
| `HostnameTlsSettingSettingId` | `HostnameTlsSettingName` |
| `ObservabilityadminCentralizationRuleForOrganizationDestinationLogsConfigurationBackupConfiguration` | `ObservabilityadminCentralizationRuleForOrganizationLogsBackupConfiguration` |
| `ObservabilityadminCentralizationRuleForOrganizationDestinationMetricsConfigurationBackupConfiguration` | `ObservabilityadminCentralizationRuleForOrganizationMetricsBackupConfiguration` |
| `ResiliencehubResiliencyPolicyPolicyRegion` | `ResiliencehubResiliencyPolicyRegional` |
| `Wafv2WebAclRuleRuleLabel` | `Wafv2WebAclRuleNamed` |
| `ZeroTrustGatewaySettingsSettingsMode` | `ZeroTrustGatewaySettingsProxyInspectionMode` |

`Wafv2WebAclRuleNamed` is the `{name}` block that `rule_label`,
`single_header`, `single_query_argument` and `excluded_rule` share on
`aws_wafv2_web_acl_rule`.

### Exclusive groups are one sealed argument

**Breaking (`terradart_google`, `terradart_aws`).** Each group below was
separate arguments, or left a member out of the constructor. It is now one
sealed argument named for the concept, with one variant per member. The
Terraform JSON for the same choice is unchanged.

| Before | After |
|---|---|
| `GoogleDatabaseMigrationServicePrivateConnection('pc', vpcPeeringConfig: peering, ...)` | `GoogleDatabaseMigrationServicePrivateConnection('pc', connectivity: .vpcPeeringConfig(peering), ...)` |
| `GoogleDatabaseMigrationServicePrivateConnection('pc', pscInterfaceConfig: psc, ...)` | `GoogleDatabaseMigrationServicePrivateConnection('pc', connectivity: .pscInterfaceConfig(psc), ...)` |
| *(not available)* | `GoogleDatabaseMigrationServicePrivateConnection('pc', connectivity: .reservedPublicIpConfig(ip), ...)` |
| `GoogleDialogflowGenerator('gen', summarizationContext: summary, ...)` | `GoogleDialogflowGenerator('gen', context: .summarizationContext(summary), ...)` |
| *(not available)* | `GoogleDialogflowGenerator('gen', context: .freeFormContext(freeForm), ...)` or `GoogleDialogflowGenerator('gen', context: .agentCoachingContext(coaching), ...)` |
| `GoogleSecretManagerRegionalSecretVersion('v1', secret: secret.ref, secretData: data)` | `GoogleSecretManagerRegionalSecretVersion('v1', secret: secret.ref, payload: .secretData(data))` |
| *(not available)* | `GoogleSecretManagerRegionalSecretVersion('v1', secret: secret.ref, payload: .secretDataWo(data), secretDataWoVersion: .literal('1'))` |
| `BigqueryConnectionCloudSqlCredential(username: user, password: password)` | `BigqueryConnectionCloudSqlCredential(username: user, password: .password(password))` |
| *(not available)* | `BigqueryConnectionCloudSqlCredential(username: user, password: .passwordWo(password), passwordWoVersion: .literal('1'))` |
| `GoogleSpannerInstance('main', numNodes: .literal(1), ...)` | `GoogleSpannerInstance('main', capacity: .numNodes(.literal(1)), ...)` |
| `GoogleSpannerInstance('main', processingUnits: .literal(100), ...)` | `GoogleSpannerInstance('main', capacity: .processingUnits(.literal(100)), ...)` |
| `GoogleSpannerInstance('main', autoscalingConfig: autoscaling, ...)` | `GoogleSpannerInstance('main', capacity: .autoscalingConfig(autoscaling), ...)` |
| `GoogleDeveloperConnectInsightsConfig('insights', appHubApplication: application, ...)` | `GoogleDeveloperConnectInsightsConfig('insights', scope: .appHubApplication(application), ...)` |
| `GoogleDeveloperConnectInsightsConfig('insights', targetProjects: projects, ...)` | `GoogleDeveloperConnectInsightsConfig('insights', scope: .targetProjects(projects), ...)` |
| `AwsS3Bucket('logs', objectLockEnabled: .literal(true))` | `AwsS3Bucket('logs', objectLock: .objectLockEnabled(.literal(true)))` |
| `AwsS3Bucket('logs', objectLockConfiguration: lock)` | `AwsS3Bucket('logs', objectLock: .objectLockConfiguration(lock))` |
| `AwsWafv2WebAcl('acl', rule: rules, ...)` | `AwsWafv2WebAcl('acl', rules: .rule(rules), ...)` |
| `AwsWafv2WebAcl('acl', ruleJson: document, ...)` | `AwsWafv2WebAcl('acl', rules: .ruleJson(document), ...)` |

`connectivity`, `context`, `payload` and the credential `password` are
required, because the provider takes exactly one member. `objectLock` and
`rules` stay optional. The inline `rule` and `object_lock_configuration`
blocks stay maps, as before. `capacity` and `scope` are optional too. Their
Magic Modules `conflicts` groups name the Terraform inputs, and the parser
used to look them up by the REST field name, so neither group sealed.

Magic Modules wrote seven more groups from another block's path, so `wrap`
read them as inputs that do not exist. They now seal in the block they sit
in. Where the group is the whole block, the helper class itself is the
sealed type. The two cloudbuild groups take a field (`event`, `revision`).

| Before | After |
|---|---|
| `CloudbuildTriggerDeveloperConnectEventConfig(gitRepositoryLink: link, push: .new(branch: .literal('main')))` | `CloudbuildTriggerDeveloperConnectEventConfig(gitRepositoryLink: link, event: .push(.new(revision: .branch(.literal('main')))))` |
| `CloudbuildTriggerBitbucketServerTriggerConfigPush(...)` | `CloudbuildTriggerPush(...)`, which every `push` block of the trigger now shares |
| `ComputeBackendServiceTlsSettings(subjectAltNames: [.new(dnsName: .literal('api.example.com'))])` | `ComputeBackendServiceTlsSettings(subjectAltNames: [.dnsName(.literal('api.example.com'))])` |
| `ComputeRegionBackendServiceTlsSettings(subjectAltNames: [.new(uniformResourceIdentifier: uri)])` | `ComputeRegionBackendServiceTlsSettings(subjectAltNames: [.uniformResourceIdentifier(uri)])` |
| `DatastreamConnectionProfilePostgresqlProfile(sslConfig: .new(serverVerification: verification), ...)` | `DatastreamConnectionProfilePostgresqlProfile(sslConfig: .serverVerification(verification), ...)` |
| `DiscoveryEngineDataStoreDocumentProcessingConfig(defaultParsingConfig: .new(ocrParsingConfig: ocr))` | `DiscoveryEngineDataStoreDocumentProcessingConfig(defaultParsingConfig: .ocrParsingConfig(ocr))` |
| `DiscoveryEngineRecommendationEngineMediaRecommendationEngineConfig(engineFeaturesConfig: .new(mostPopularConfig: popular))` | `DiscoveryEngineRecommendationEngineMediaRecommendationEngineConfig(engineFeaturesConfig: .mostPopularConfig(popular))` |

**Additive (`terradart_google`).** Five derived helpers had no constructor
argument. `GoogleAgenticApplicationsAnalystAgentPersona` takes
`webSearchConfig`, `GoogleBigqueryAnalyticsHubQueryTemplate` takes
`encryptionConfiguration`, `GoogleCesAgent` takes `remoteA2aAgent`,
`GoogleContainerCluster` takes `managedOpentelemetryConfig`, and
`GoogleContainerNodePool` takes `bestEffortProvisioning`.

### Security policy rule rate limits take an exceed action

**Additive (`terradart_google`).** The rate-limit helpers of
`google_compute_security_policy_rule` and
`google_compute_region_security_policy_rule`
(`ComputeSecurityPolicyRuleRateLimitOptions`,
`ComputeRegionSecurityPolicyRuleRateLimitOptions`) take `exceedAction`
(`ComputeSecurityPolicyRuleExceedAction`,
`ComputeRegionSecurityPolicyRuleExceedAction`).

### EMR instance fleets can set configuration blocks

**Additive (`terradart_aws`).** `EmrClusterInstanceTypeConfigs` takes
`configurations`, a list of `EmrClusterInstanceTypeConfigsConfigurations`.
Each entry sets `classification` and `properties` on
`core_instance_fleet.instance_type_configs.configurations` and on the same
block under `master_instance_fleet`. The root argument stays
`configurations`, and still chooses the string attribute `configurations`
or `configurations_json`.

| Before | After |
|---|---|
| `EmrClusterInstanceTypeConfigs(instanceType: .literal('m5.xlarge'))` | `EmrClusterInstanceTypeConfigs(instanceType: .literal('m5.xlarge'), configurations: [EmrClusterInstanceTypeConfigsConfigurations(classification: .literal('spark-defaults'), properties: .literal({'spark.executor.memory': '2G'}))])` |

The weekly `hashicorp/google` pin moved from 8.4.0 to 8.7.0, and then to
8.8.1. `terradart_google` and `terradart_google_beta` follow that pin. These
are the Dart API changes. Synth output stays the same except
`GoogleStorageFtpUser`, where `user_credentials` is now a list.

### Pub/Sub subscription delivery gains Bigtable

**Additive (`terradart_google`).** Provider 8.8.1 adds `bigtable_config` to
the set that already rejects more than one of `push_config`,
`bigquery_config`, and `cloud_storage_config`. `delivery` gains
`.bigtableConfig`. The three existing variants stay, and so do
`PubsubSubscriptionDelivery`, `PubsubSubscriptionDeliveryPushConfig`,
`PubsubSubscriptionDeliveryBigqueryConfig`, and
`PubsubSubscriptionDeliveryCloudStorageConfig`.
`PubsubSubscriptionDeliveryBigtableConfig` is new. Its slot is
`bigtableConfig`.

The weekly bump dropped the three-member `sealedNames` key because it
matched no group after `bigtable_config` joined. That removed `delivery`
and the variant types above. This bump puts the four-member group back on
`delivery`, so those removals do not ship.

| Before | After |
|---|---|
| `GooglePubsubSubscription('push', name: name, topic: topic.ref, delivery: .pushConfig(push))` | `GooglePubsubSubscription('push', name: name, topic: topic.ref, delivery: .pushConfig(push))` |
| `GooglePubsubSubscription('bq', name: name, topic: topic.ref, delivery: .bigqueryConfig(bq))` | `GooglePubsubSubscription('bq', name: name, topic: topic.ref, delivery: .bigqueryConfig(bq))` |
| `GooglePubsubSubscription('gcs', name: name, topic: topic.ref, delivery: .cloudStorageConfig(storage))` | `GooglePubsubSubscription('gcs', name: name, topic: topic.ref, delivery: .cloudStorageConfig(storage))` |
| *(not available)* | `GooglePubsubSubscription('bt', name: name, topic: topic.ref, delivery: .bigtableConfig(.new(table: .literal('projects/p/instances/i/tables/t'))))` |
| `PubsubSubscriptionDeliveryPushConfig(push)` | `PubsubSubscriptionDeliveryPushConfig(push)` |
| `PubsubSubscriptionDeliveryBigqueryConfig(bq)` | `PubsubSubscriptionDeliveryBigqueryConfig(bq)` |
| `PubsubSubscriptionDeliveryCloudStorageConfig(storage)` | `PubsubSubscriptionDeliveryCloudStorageConfig(storage)` |

`push` is a `PubsubSubscriptionPushConfig`. `bq` is a
`PubsubSubscriptionBigqueryConfig`. `storage` is a
`PubsubSubscriptionCloudStorageConfig`.

### CA pool issuance policy seals not-before

**Breaking (`terradart_google`).** Magic Modules 8.8.1 marks
`issuance_policy.backdate_duration` and
`issuance_policy.allow_requester_specified_not_before_time` as `conflicts`.
`PrivatecaCaPoolIssuancePolicy.backdateDuration` is removed. Pass one choice
on `notBefore`. The provider rejects setting both. A null choice sets
neither. The Terraform JSON for `backdate_duration` is unchanged.

| Before | After |
|---|---|
| `PrivatecaCaPoolIssuancePolicy(backdateDuration: .literal('3600s'))` | `PrivatecaCaPoolIssuancePolicy(notBefore: .backdateDuration(.literal('3600s')))` |
| *(not available)* | `PrivatecaCaPoolIssuancePolicy(notBefore: .allowRequesterSpecifiedNotBeforeTime(.literal(true)))` |

The sealed type is `PrivatecaCaPoolNotBefore`. `.backdateDuration` is
`PrivatecaCaPoolNotBeforeBackdateDuration`.
`.allowRequesterSpecifiedNotBeforeTime` is
`PrivatecaCaPoolNotBeforeAllowRequesterSpecifiedNotBeforeTime`.

The weekly `appwrite/appwrite` pin moved from 2.0.0-beta.1 to 2.3.0.
`terradart_appwrite` follows that pin.

The weekly `hashicorp/aws` pin moved from 6.68.0 to 6.69.1, and then to
6.70.0. `terradart_aws` follows that pin.

### DocumentDB ungraceful enum takes its block name

**Breaking (`terradart_aws`).** Provider 6.70.0 adds
`workflow.step.rds_switchover_read_replica_config.ungraceful`, whose only
value is `promoteReadReplica`. The DocumentDB `ungraceful` input stays
`failover`, so the two enums no longer share a type.
`ArcregionswitchPlanUngracefulUngraceful` is removed.
`ArcregionswitchPlanDocumentDbConfigUngraceful.ungraceful` is
`ArcregionswitchPlanDocumentDbConfigUngracefulUngraceful`. `.failover` is
that type's member. The Terraform JSON is unchanged.

| Before | After |
|---|---|
| `ArcregionswitchPlanUngracefulUngraceful.failover` | `ArcregionswitchPlanDocumentDbConfigUngracefulUngraceful.failover` |

### Bedrock parsing foundation-model helper takes its parent name

**Breaking (`terradart_aws`).** `aws_bedrockagent_data_source` has two
`bedrock_foundation_model_configuration` blocks, and their fields differ.
The parsing block's helper is
`BedrockagentDataSourceParsingConfigurationBedrockFoundationModelConfiguration`.
`modelArn`, `parsingModality`, and `parsingPrompt` are the same fields on
that class. `BedrockagentDataSourceBedrockFoundationModelConfiguration` is
removed. The Terraform JSON is unchanged.

| Before | After |
|---|---|
| `BedrockagentDataSourceBedrockFoundationModelConfiguration(modelArn: model, parsingModality: .multimodal, parsingPrompt: prompt)` | `BedrockagentDataSourceParsingConfigurationBedrockFoundationModelConfiguration(modelArn: model, parsingModality: .multimodal, parsingPrompt: prompt)` |

### OpenSearch `warm_type` is a string

**Breaking (`terradart_aws`).** `OpensearchDomainClusterConfig.warmType` is
`TfArg<String>?`. `OpensearchDomainWarmType` is removed, including
`ultrawarm1MediumSearch`, `ultrawarm1LargeSearch`, and
`ultrawarm1XlargeSearch`. Pass the warm node type string the old member
wrote.

| Before | After |
|---|---|
| `OpensearchDomainClusterConfig(warmType: .ultrawarm1MediumSearch)` | `OpensearchDomainClusterConfig(warmType: .literal('ultrawarm1.medium.search'))` |
| `OpensearchDomainClusterConfig(warmType: .ultrawarm1LargeSearch)` | `OpensearchDomainClusterConfig(warmType: .literal('ultrawarm1.large.search'))` |
| `OpensearchDomainClusterConfig(warmType: .ultrawarm1XlargeSearch)` | `OpensearchDomainClusterConfig(warmType: .literal('ultrawarm1.xlarge.search'))` |

### Organization telemetry evaluation takes one region choice

**Breaking (`terradart_aws`).**
`AwsObservabilityadminTelemetryEvaluationForOrganization` no longer takes
`allRegions` and `regions` as their own arguments. Provider 6.69.1 rejects
setting both. Pass one choice on `multiRegion`
(`ObservabilityadminTelemetryEvaluationForOrganizationMultiRegion`).
`.allRegions` and `.regions` are the variants. The `allRegions` and
`regions` getters stay.

| Before | After |
|---|---|
| `AwsObservabilityadminTelemetryEvaluationForOrganization('eval', allRegions: .literal(true))` | `AwsObservabilityadminTelemetryEvaluationForOrganization('eval', multiRegion: .allRegions(.literal(true)))` |
| `AwsObservabilityadminTelemetryEvaluationForOrganization('eval', regions: .literal(['us-east-1']))` | `AwsObservabilityadminTelemetryEvaluationForOrganization('eval', multiRegion: .regions(.literal(['us-east-1'])))` |

### Function and site variables seal `value`

**Breaking (`terradart_appwrite`)** — provider 2.3.0 rejects setting both
`value` and `value_wo`, and rejects setting neither, on
`appwrite_function_variable` and `appwrite_site_variable`. Each pair is one
required sealed argument. Pass the secret on `.value`. `.valueWo` sets the
write-only attribute. `apiUrl` is
`variable<String>('api_url', sensitive: true)`.

| Before | After |
|---|---|
| `AppwriteFunctionVariable('api_url', functionId: fn.ref, key: .literal('API_URL'), value: apiUrl)` | `AppwriteFunctionVariable('api_url', functionId: fn.ref, key: .literal('API_URL'), value: .value(apiUrl))` |
| `AppwriteSiteVariable('public_api', siteId: site.ref, key: .literal('NEXT_PUBLIC_API_URL'), value: apiUrl)` | `AppwriteSiteVariable('public_api', siteId: site.ref, key: .literal('NEXT_PUBLIC_API_URL'), value: .value(apiUrl))` |
| *(not available)* | `AppwriteFunctionVariable('api_url', functionId: fn.ref, key: .literal('API_URL'), value: .valueWo(apiUrl))` |

The provider stores `value` in state. Its description says to prefer
`value_wo` when the secret must not be stored, and to bump `valueWoVersion`
when that write-only value changes. A `Sensitive` variable on `.value` does
not write the secret into synth output.

`AppwriteProvider` gains optional `maxRetries` (`max_retries`, provider
default 5). `api_key` and `organization_api_key` stay off the class.

### User password, webhook password, and function schedule

**Breaking (`terradart_appwrite`)** — the same pin seals three more
slots. `password` and `authPassword` stay optional. `schedule` stays
the argument. It is now the sealed choice `FunctionSchedule`.
`.schedule` wraps the CRON string. `.interval` is minutes.

| Before | After |
|---|---|
| `AppwriteAuthUser('demo', password: password)` | `AppwriteAuthUser('demo', password: .password(password))` |
| *(not available)* | `AppwriteAuthUser('demo', password: .passwordWo(password))` |
| `AppwriteWebhook('hook', authPassword: password, ...)` | `AppwriteWebhook('hook', authPassword: .authPassword(password), ...)` |
| *(not available)* | `AppwriteWebhook('hook', authPassword: .authPasswordWo(password), ...)` |
| `AppwriteFunction('fn', schedule: .literal('0 2 * * *'), ...)` | `AppwriteFunction('fn', schedule: .schedule(.literal('0 2 * * *')), ...)` |
| *(not available)* | `AppwriteFunction('fn', schedule: .interval(.literal(60)), ...)` |

`password` is `variable<String>('password', sensitive: true)`.
`passwordWoVersion` and `authPasswordWoVersion` bump a write-only value.
The provider rejects setting both `interval` and `schedule`.

### Provider 8.7.0 dropped conflicts on thirteen slots

**Breaking (`terradart_google`)** — Magic Modules no longer marks these
members as `conflicts`. Each sealed argument is the member fields again.
Pass the value on the field. The Terraform JSON is unchanged.

| Before | After |
|---|---|
| `CloudRunV2ServiceBinaryAuthorization(policy: .useDefault(.literal(true)))` | `CloudRunV2ServiceBinaryAuthorization(useDefault: .literal(true))` |
| `CloudRunV2ServiceBinaryAuthorization(policy: .policy(.literal('projects/p/platforms/cloudRun/my-policy')))` | `CloudRunV2ServiceBinaryAuthorization(policy: .literal('projects/p/platforms/cloudRun/my-policy'))` |
| `CloudRunV2JobBinaryAuthorization(policy: .useDefault(.literal(true)))` | `CloudRunV2JobBinaryAuthorization(useDefault: .literal(true))` |
| `CloudRunV2JobBinaryAuthorization(policy: .policy(.literal('projects/p/platforms/cloudRun/my-policy')))` | `CloudRunV2JobBinaryAuthorization(policy: .literal('projects/p/platforms/cloudRun/my-policy'))` |
| `CloudRunV2WorkerPoolBinaryAuthorization(policy: .useDefault(.literal(true)))` | `CloudRunV2WorkerPoolBinaryAuthorization(useDefault: .literal(true))` |
| `CloudRunV2WorkerPoolBinaryAuthorization(policy: .policy(.literal('projects/p/platforms/cloudRun/my-policy')))` | `CloudRunV2WorkerPoolBinaryAuthorization(policy: .literal('projects/p/platforms/cloudRun/my-policy'))` |
| `ContactCenterInsightsAssessmentRuleSampleRule(amount: .samplePercentage(.literal(0)))` | `ContactCenterInsightsAssessmentRuleSampleRule(samplePercentage: .literal(0))` |
| `ContactCenterInsightsAssessmentRuleSampleRule(amount: .sampleRow(.literal(1)))` | `ContactCenterInsightsAssessmentRuleSampleRule(sampleRow: .literal(1))` |
| `DatastreamStreamMysqlSourceConfig(cdcMethod: .binaryLogPosition())` | `DatastreamStreamMysqlSourceConfig(binaryLogPosition: .new())` |
| `DatastreamStreamMysqlSourceConfig(cdcMethod: .gtid())` | `DatastreamStreamMysqlSourceConfig(gtid: .new())` |
| `PrivilegedAccessManagerEntitlementRequesterJustificationConfig(requirement: .unstructured())` | `PrivilegedAccessManagerEntitlementRequesterJustificationConfig(unstructured: .new())` |
| `PrivilegedAccessManagerEntitlementRequesterJustificationConfig(requirement: .notMandatory())` | `PrivilegedAccessManagerEntitlementRequesterJustificationConfig(notMandatory: .new())` |
| `PubsubTopicIngestionDataSourceSettings(source: .awsKinesis(kinesis))` | `PubsubTopicIngestionDataSourceSettings(awsKinesis: kinesis)` |
| `PubsubTopicIngestionDataSourceSettings(source: .awsMsk(msk))` | `PubsubTopicIngestionDataSourceSettings(awsMsk: msk)` |
| `PubsubTopicIngestionDataSourceSettings(source: .azureEventHubs(hubs))` | `PubsubTopicIngestionDataSourceSettings(azureEventHubs: hubs)` |
| `PubsubTopicIngestionDataSourceSettings(source: .cloudStorage(storage))` | `PubsubTopicIngestionDataSourceSettings(cloudStorage: storage)` |
| `PubsubTopicIngestionDataSourceSettings(source: .confluentCloud(cloud))` | `PubsubTopicIngestionDataSourceSettings(confluentCloud: cloud)` |
| `CesToolDataStoreTool(name: name, source: .dataStoreSource(store))` | `CesToolDataStoreTool(name: name, dataStoreSource: store)` |
| `CesToolDataStoreTool(name: name, source: .engineSource(engine))` | `CesToolDataStoreTool(name: name, engineSource: engine)` |
| `CloudTasksQueueHttpTarget(token: .oauthToken(oauth))` | `CloudTasksQueueHttpTarget(oauthToken: oauth)` |
| `CloudTasksQueueHttpTarget(token: .oidcToken(oidc))` | `CloudTasksQueueHttpTarget(oidcToken: oidc)` |
| `DataLossPreventionDiscoveryConfigTagFilters.namespacedTagKey(key)` | `DataLossPreventionDiscoveryConfigTagFilters(namespacedTagKey: key)` |
| `DataLossPreventionDiscoveryConfigTagFilters.namespacedTagValue(value)` | `DataLossPreventionDiscoveryConfigTagFilters(namespacedTagValue: value)` |
| `FilestoreInstancePerformanceConfig.iopsPerTb(iops)` | `FilestoreInstancePerformanceConfig(iopsPerTb: iops)` |
| `FilestoreInstancePerformanceConfig.fixedIops(iops)` | `FilestoreInstancePerformanceConfig(fixedIops: iops)` |
| `HealthcarePipelineJobMappingPipelineJob(mappingConfig: mapping, destination: .fhirStoreDestination(store))` | `HealthcarePipelineJobMappingPipelineJob(mappingConfig: mapping, fhirStoreDestination: store)` |
| `HealthcarePipelineJobMappingPipelineJob(mappingConfig: mapping, destination: .reconciliationDestination(dest))` | `HealthcarePipelineJobMappingPipelineJob(mappingConfig: mapping, reconciliationDestination: dest)` |
| `PubsubSubscriptionBigqueryConfig(table: table, schema: .useTopicSchema(.literal(true)))` | `PubsubSubscriptionBigqueryConfig(table: table, useTopicSchema: .literal(true))` |
| `PubsubSubscriptionBigqueryConfig(table: table, schema: .useTableSchema(.literal(true)))` | `PubsubSubscriptionBigqueryConfig(table: table, useTableSchema: .literal(true))` |

`CloudRunV2JobBinaryAuthorization` and
`CloudRunV2WorkerPoolBinaryAuthorization` follow the service helper. The
removed types are `CloudRunV2ServicePolicy`, `CloudRunV2JobPolicy`,
`CloudRunV2WorkerPoolPolicy`, `ContactCenterInsightsAssessmentRuleAmount`,
`DatastreamStreamCdcMethod`,
`PrivilegedAccessManagerEntitlementRequesterJustificationConfigRequirement`,
`PubsubTopicSource`, `CesToolSource`, `CloudTasksQueueToken`,
`HealthcarePipelineJobDestination`, and `PubsubSubscriptionSchema`, plus
each variant class. `DataLossPreventionDiscoveryConfigTagFilters` and
`FilestoreInstancePerformanceConfig` keep their names and take both members
as fields.

`NetworkSecurityAuthzPolicyNotOperations` is
`NetworkSecurityAuthzPolicyHttpRulesNotOperations`. Network rules gained
their own `notOperations` helper, so the HTTP helper takes the parent name.

### Disk encryption keys are sealed

**Breaking (`terradart_google`)** — `ComputeDiskEncryptionKey` and
`ComputeRegionDiskEncryptionKey` no longer take `rawKey` and
`rsaEncryptedKey` as `Sensitive<String>?`. Each pair of a plaintext input
and its write-only sibling is one nullable sealed argument. The provider
rejects setting both members. `rawKeyWoVersion` and
`rsaEncryptedKeyWoVersion` are unchanged.

| Before | After |
|---|---|
| `ComputeDiskEncryptionKey(rawKey: Sensitive.variable('disk_key'))` | `ComputeDiskEncryptionKey(rawKey: .rawKey(Sensitive.variable('disk_key')))` |
| `ComputeDiskEncryptionKey(rsaEncryptedKey: Sensitive.variable('rsa_key'))` | `ComputeDiskEncryptionKey(rsaEncryptedKey: .rsaEncryptedKey(Sensitive.variable('rsa_key')))` |
| *(not available)* | `ComputeDiskEncryptionKey(rawKey: .rawKeyWo(TfArg.variable('disk_key_wo')))` |
| *(not available)* | `ComputeDiskEncryptionKey(rsaEncryptedKey: .rsaEncryptedKeyWo(TfArg.variable('rsa_key_wo')))` |
| `ComputeRegionDiskEncryptionKey(rawKey: Sensitive.variable('disk_key'))` | `ComputeRegionDiskEncryptionKey(rawKey: .rawKey(Sensitive.variable('disk_key')))` |
| `ComputeRegionDiskEncryptionKey(rsaEncryptedKey: Sensitive.variable('rsa_key'))` | `ComputeRegionDiskEncryptionKey(rsaEncryptedKey: .rsaEncryptedKey(Sensitive.variable('rsa_key')))` |

`GoogleComputeDisk` uses `ComputeDiskRawKey` and
`ComputeDiskRsaEncryptedKey`. `GoogleComputeRegionDisk` uses
`ComputeRegionDiskRawKey` and `ComputeRegionDiskRsaEncryptedKey`. The
snapshot encryption helpers on those factories still take `rawKey` as
`Sensitive<String>?`.

### Region URL map route-rule rewrites use their own helper

**Breaking (`terradart_google`)** —
`ComputeRegionUrlMapRouteRulesRouteAction.urlRewrite` takes
`ComputeRegionUrlMapRouteActionUrlRewrite`. It used to take
`ComputeRegionUrlMapDefaultRouteActionUrlRewrite`, which the default route
action still uses. The route-rule helper adds `regexRewrite`.

| Before | After |
|---|---|
| `ComputeRegionUrlMapRouteRulesRouteAction(urlRewrite: ComputeRegionUrlMapDefaultRouteActionUrlRewrite(hostRewrite: .literal('app.example.com')))` | `ComputeRegionUrlMapRouteRulesRouteAction(urlRewrite: ComputeRegionUrlMapRouteActionUrlRewrite(hostRewrite: .literal('app.example.com'), regexRewrite: ComputeRegionUrlMapRegexRewrite(pathPattern: .literal('.*'), pathSubstitution: .literal('/'))))` |

### DLP content-policy info types share one helper

**Breaking (`terradart_google`)** — blocks that named an info type on
`GoogleDataLossPreventionContentPolicy` take
`DataLossPreventionContentPolicyInfoType`. Three helpers are removed, and
the hotword likelihood adjustment is renamed. The fields of each removed
helper are the fields of the type that replaces it. `fixedLikelihood` and
`relativeLikelihood` stay on the renamed likelihood-adjustment helper.

| Before | After |
|---|---|
| `DataLossPreventionContentPolicyCustomInfoTypes(infoType: DataLossPreventionContentPolicyCustomInfoTypesInfoType(name: .literal('EMAIL'), version: .literal('1')))` | `DataLossPreventionContentPolicyCustomInfoTypes(infoType: DataLossPreventionContentPolicyInfoType(name: .literal('EMAIL'), version: .literal('1')))` |
| `DataLossPreventionContentPolicyMaxFindingsPerInfoType(maxFindings: .literal(10), infoType: DataLossPreventionContentPolicyCustomInfoTypesInfoType(name: .literal('EMAIL')))` | `DataLossPreventionContentPolicyMaxFindingsPerInfoType(maxFindings: .literal(10), infoType: DataLossPreventionContentPolicyInfoType(name: .literal('EMAIL')))` |
| `DataLossPreventionContentPolicyMinLikelihoodPerInfoType(minLikelihood: .possible, infoType: DataLossPreventionContentPolicyMinLikelihoodPerInfoTypeInfoType(name: .literal('EMAIL'), version: .literal('1')))` | `DataLossPreventionContentPolicyMinLikelihoodPerInfoType(minLikelihood: .possible, infoType: DataLossPreventionContentPolicyInfoType(name: .literal('EMAIL'), version: .literal('1')))` |
| `DataLossPreventionContentPolicyHotwordRule(hotwordRegex: ..., likelihoodAdjustment: DataLossPreventionContentPolicyLikelihoodAdjustment(fixedLikelihood: .veryLikely), proximity: ...)` | `DataLossPreventionContentPolicyHotwordRule(hotwordRegex: ..., likelihoodAdjustment: DataLossPreventionContentPolicyHotwordRuleLikelihoodAdjustment(fixedLikelihood: .veryLikely), proximity: ...)` |

Removed, with no replacement class of the old name:

- `DataLossPreventionContentPolicyCustomInfoTypesInfoType` (`name`, `version`, `sensitivityScore`)
- `DataLossPreventionContentPolicyMinLikelihoodPerInfoTypeInfoType` (`name`, `version`)
- `DataLossPreventionContentPolicyLikelihoodAdjustment` (`fixedLikelihood`, `relativeLikelihood`)

### FTP user credentials are a list

**Breaking (`terradart_google`)** — `GoogleStorageFtpUser.userCredentials`
is `List<StorageFtpUserCredentials>?`. It was one
`StorageFtpUserCredentials?`. Synth writes `user_credentials` as a JSON
list. A stack that set one credential passes a one-element list.

| Before | After |
|---|---|
| `GoogleStorageFtpUser('deploy', userCredentials: StorageFtpUserCredentials(credentialName: .literal('deploy-key'), credentialType: .literal('PUBLIC_KEY'), sshPublicKeyBody: .literal('ssh-ed25519 AAAA')), ...)` | `GoogleStorageFtpUser('deploy', userCredentials: [StorageFtpUserCredentials(credentialName: .literal('deploy-key'), credentialType: .publicKey, sshPublicKeyBody: .literal('ssh-ed25519 AAAA'))], ...)` |

### IAM policy binding targets are a sealed choice

**Breaking (`terradart_google`)** — `IamFoldersPolicyBindingTarget`,
`IamOrganizationsPolicyBindingTarget`, and
`IamProjectsPolicyBindingTarget` are the sealed type. Callers write
`target: .principalSet(...)` or `target: .resource(...)` on the
resource. The empty constructor v0.35.0 accepted no longer compiles,
because the API requires exactly one. Replace `IamProjects` in the
names below with `IamFolders` or `IamOrganizations`. `.principalSet`
is `IamProjectsPolicyBindingTargetPrincipalSet`. `.resource` is
`IamProjectsPolicyBindingTargetResource`.

| Before | After |
|---|---|
| `IamProjectsPolicyBindingTarget(principalSet: .literal('//cloudresourcemanager.googleapis.com/projects/123'))` | `GoogleIamProjectsPolicyBinding('binding', target: .principalSet(.literal('//cloudresourcemanager.googleapis.com/projects/123')), ...)` |
| *(not available)* | `GoogleIamProjectsPolicyBinding('binding', target: .resource(.literal('//cloudresourcemanager.googleapis.com/projects/123')), ...)` |

### `terradart_cloudflare` follows `cloudflare/cloudflare` 5.28.0

**Breaking (`terradart_cloudflare`)** — the provider pin moves from `5.26.0`
to `5.28.0`, and the factories follow the provider schema. Synth output now
pins `version = "5.28.1"`, the patch release a later weekly bump took.
Run `terraform init -upgrade`. Upstream breaking notes are in the provider
[CHANGELOG](https://github.com/cloudflare/terraform-provider-cloudflare/blob/v5.28.0/CHANGELOG.md).

`cloudflare/cloudflare` 5.28.0 removes `cloudflare_registrar_domain`, the
data source of the same name, and `cloudflare_registrar_domains`. These
factories are gone, and so is `package:terradart_cloudflare/registrar.dart`.
There is no replacement factory. Delete the resources from the stack. If
state still tracks them, run `terraform state rm <address>` for each one
before you upgrade, or the new provider cannot refresh them.

| Removed factory | Terraform type |
|---|---|
| `CloudflareRegistrarDomain` | `cloudflare_registrar_domain` |
| `DataCloudflareRegistrarDomain` | `cloudflare_registrar_domain` |
| `DataCloudflareRegistrarDomains` | `cloudflare_registrar_domains` |

Access-application policy blocks use a helper named for the `policies`
block. The fields of each helper are unchanged.

| Before | After |
|---|---|
| `ZeroTrustAccessApplicationExclude(...)` | `ZeroTrustAccessApplicationPoliciesExclude(...)` |
| `ZeroTrustAccessApplicationRequire(...)` | `ZeroTrustAccessApplicationPoliciesRequire(...)` |
| `ZeroTrustAccessApplicationInclude(...)` | `ZeroTrustAccessApplicationPoliciesInclude(...)` |

`ZeroTrustAccessApplicationPolicyInclude.include` takes
`ZeroTrustAccessApplicationPoliciesInclude`.

These arguments are now required. A call that omitted them does not compile.

| Factory | Now required |
|---|---|
| `CloudflareApiShieldDiscoveryOperation` | `discoveryId`, `zoneId` |
| `CloudflareCloudConnectorRules` | `rules` |
| `CloudflareEmailSecurityTrustedDomains` | `isRecent`, `isRegex`, `isSimilarity` |
| `ZoneDnsSettingsNameservers` | `type` (`ZoneDnsSettingsType`, for example `.cloudflareStandard`) |

These members are gone or retyped.

| Before | After |
|---|---|
| `CloudflareApiShieldDiscoveryOperation('op', operationId: ..., ...)`, with the getters `CloudflareApiShieldDiscoveryOperation.id` and `CloudflareApiShieldDiscoveryOperation.operationId` | `CloudflareApiShieldDiscoveryOperation('op', discoveryId: ..., ...)`, whose discovery id is the identity. The id and operation id getters are gone |
| `CloudflareApiShieldOperation('op', feature: ..., withSchemas: ..., ...)` and `ApiShieldOperationFeature` | both arguments and the enum are gone |
| `CloudflareZeroTrustOrganization(mfaSshPivKeyRequirements: ZeroTrustOrganizationMfaSshPivKeyRequirements(...))` | the argument and the helper are gone |
| `DataCloudflareFlagshipFlags.limit` and `DataFlagshipFlagFilter.limit` as `TfArg<String>` | `TfArg<num>` |
| `CloudflareZeroTrustDlpEntry.wordList`, and the same getter on the other Zero Trust DLP entry factories and data sources (`CloudflareZeroTrustDlpCustomEntry`, `CloudflareZeroTrustDlpIntegrationEntry`, `CloudflareZeroTrustDlpPredefinedEntry`, `DataCloudflareZeroTrustDlpEntry`, `DataCloudflareZeroTrustDlpCustomEntry`, `DataCloudflareZeroTrustDlpIntegrationEntry`, `DataCloudflareZeroTrustDlpPredefinedEntry`) | `TfRef<List<String>>` |

5.28.0 also adds `CloudflareMonetizationRules`,
`DataCloudflareMonetizationRules`, `CloudflareZeroTrustCasbIntegration`,
`DataCloudflareZeroTrustCasbIntegration`, and
`DataCloudflareZeroTrustCasbIntegrations`. The monetization factories live
in `package:terradart_cloudflare/monetization.dart`. The CASB factories stay
in `package:terradart_cloudflare/zero_trust.dart`.

## 0.34.x → 0.35.0

### `terradart` asks only on a terminal, and stops with exit code 3 when it cannot

`terradart apply` and `terradart destroy` without `--auto-approve` used to
start the engine even with nobody to approve the plan: in CI the engine read
an empty answer and failed with its own exit code. Without a terminal — or
with `--no-input`, `TERRADART_NO_INPUT=1`, `CI`, or in an AI agent's shell
(`CLAUDECODE`, `CURSOR_AGENT`, `GEMINI_CLI`, `CODEX_SANDBOX`, `AI_AGENT`, ...) —
they now stop before `init` with exit code 3 and the command to run:

```text
terradart: apply needs --auto-approve when it cannot ask (CI).
  Next: terradart apply --env dev --auto-approve
```

| 0.34.x | 0.35.0 |
|---|---|
| `terradart apply` in CI runs the engine, which fails on the approval | exit code 3 before `init`; pass `--auto-approve` |
| `terradart state migrate` without a terminal: exit code 64 | exit code 3 |
| the engine-switch guard without a terminal: exit code 64 | exit code 3, with `Choices:` and `Next: ... --engine <kind>` |
| `TERRADART_ENV` / `defaultEnv` confirmation read a piped `yes` | asked on a terminal only; without one, `--auto-approve` |
| a missing `--env` on a terminal: exit code 64 | a question listing the environments |

A CI job that already passes `--auto-approve` (or `--env` with it) needs no
change. A script that piped `yes` into `terradart apply` passes
`--auto-approve` instead.

### Exit codes are a fixed table

`terradart` used to exit 0, 1, 64, or whatever the engine or the entry point
exited with. Each code now means one thing, whichever step failed, and
`--json` names it as `error.code`:

| 0.34.x | 0.35.0 |
|---|---|
| the engine's own code (`tofu plan` exits 1) | 12 `engine_failed`; the engine's code is `error.engineExitCode` with `--json` |
| the entry point failing: 1 | 10 `synth_failed` |
| an `--env` the entry point does not declare: 64 | 65 `project_config` |
| a wrong `terradart:` section in `pubspec.yaml`, a missing entry point or define output: 64 or 1 | 65 `project_config` |
| no `pubspec.yaml`: 1 | 66 `no_project` |
| no engine, or the OpenTofu download failed: 1 | 11 `engine_unavailable` |
| `terradart init` next to existing Terraform or over existing files: 1 | 64 `missing_flag` (`--force`) |

A script that tested `$? -eq 1` for a failed plan tests `$? -ne 0`, or reads
`error.code` from `terradart plan --json`.
`terradart plan --detailed-exitcode` exits 2 when the plan has changes, as
the engine's flag does. The table: [JSON and exit codes](https://terradart.dev/docs/cli/#json-and-exit-codes).

## 0.32.x → 0.33.0

### `terradart_codegen` installs `terradart-codegen`

The `terradart` command is now the user CLI of `terradart_cli`
(`terradart synth | plan | apply`). The maintainer generation CLI keeps its
commands under a new executable name:

| 0.32.x | 0.33.0 |
|---|---|
| `dart pub global activate terradart_codegen`, then `terradart wrap ...` | `dart pub global activate terradart_codegen`, then `terradart-codegen wrap ...` |
| `dart run terradart_codegen:terradart wrap ...` | unchanged |

Run `dart pub global deactivate terradart_codegen` and activate it again to
drop the old `terradart` shim from your `PATH` before activating
`terradart_cli`.

### `terradart migrate` replaces `terradart-migrate`

```sh
dart pub global activate terradart_cli
terradart migrate --dir infra --out infra_dart
```

`terradart-migrate` still runs, and prints that it is deprecated. A later
release removes it. `terradart_migrate` stays the library the command calls;
there is no Homebrew formula.

## 0.31.x → 0.32.0

0.32.0 is a breaking release for the Dart API of every package, but not for
Terraform: no provider pin moves, and synthesized JSON changes only where a
typed reference now emits a different attribute, an IAM adjunct now carries
its parent's `project` / `location`, or an explicit `false` lifecycle flag is
now written (step 4). Most of the work is mechanical — `dart analyze` lists
every break, and code completion on the argument offers the replacement.

### Upgrade guide

1. **Raise every TerraDart constraint to `^0.32.0` by hand.** Below 1.0 a
   caret never crosses a minor, so `dart pub upgrade` alone keeps you on
   0.31.x. The packages release in lockstep; move them together, then run
   `dart pub upgrade`:

   ```yaml
   dependencies:
     terradart_core: ^0.32.0
     terradart_google: ^0.32.0
     terradart_time: ^0.32.0
   ```

   and `^0.32.0` for any of `terradart_google_beta`, `terradart_aws`,
   `terradart_cloudflare` and `terradart_appwrite` you use. The Dart SDK
   minimum stays 3.10.
2. **Drop the `terradart_core` import** from files that import a provider
   barrel: every barrel re-exports it ([Fewer imports](#fewer-imports)).
3. **Fix the compile errors, one group at a time** — ordered by how many
   stacks they touch:
   1. [The local name is the first argument](#the-local-name-is-the-first-argument)
      — delete `localName: ` (`GooglePubsubTopic('orders', ...)`).
   2. [Attribute getters are plain `TfArg`s](#attribute-getters-are-plain-tfargs)
      — `topic.nameRef` is `topic.name`, and `.ref(...)` around a getter goes.
   3. [Enums are arguments](#enums-are-arguments) — drop `.literal(...)`
      around a member (`routingMode: .regional`).
   4. [`dependsOn` takes the blocks](#dependson-takes-the-blocks) and
      [`add` registers data sources](#add-registers-data-sources).
   5. [Variables are typed handles](#variables-are-typed-handles) —
      `final region = variable<String>('region')`.
   6. [Stack settings and timeouts](#stack-settings-and-timeouts) —
      `backend:` / `requiredVersion:` on the constructor, `Duration`
      timeouts, `enableApis([...])`, `outputEnvironment()`.
   7. [Providers are instances](#providers-are-instances) — `provider: eu`.
   8. Typed references: [more arguments take `RefTo<R>`](#more-arguments-take-reftor),
      [IAM adjuncts take their parent](#iam-adjuncts-take-their-parent),
      [IAM grants take an `IamPrincipal`](#iam-grants-take-an-iamprincipal),
      [AWS IAM policies and Cloudflare user groups](#aws-iam-policies-and-cloudflare-user-groups),
      [Appwrite permissions](#appwrite-permissions).
   9. [Sensitive arguments take no literal](#sensitive-arguments-take-no-literal)
      and [Typed lifecycle](#typed-lifecycle).
   10. [Synth issues](#synth-issues), [unregistered references](#unregistered-references)
       and [names](#names) — for code that catches synth errors, or reads a
       block it never passes to `add(...)`.
4. **Synthesize, then run `terraform plan` and read it before you apply.**
   A few typed references emit the attribute the provider expects instead
   of the one a stack passed ([the list](#more-arguments-take-reftor)), and
   pinning the old one (`x.ref.pinned('id')`) keeps the old value exactly.
   IAM adjuncts now write their parent's `project` (and `location`,
   `region` or `zone`), the value the provider already resolved, so the plan
   shows no change for them. An explicit `createBeforeDestroy: false` /
   `preventDestroy: false` is now written and takes effect. No provider pin
   changes, so `terraform init -upgrade` is not needed.
5. **`terradart-migrate` users:** `dart pub global activate
   terradart_migrate` installs 0.32.0, which writes the new API. A Stack
   migrated with 0.31 needs the edits above (including one
   `addExternalBlock` per sidecar block it reads), or a fresh migration.

### More arguments take `RefTo<R>`

More arguments that name another resource are typed `RefTo<R>`, as
`network: vpc.ref` already was. `dart analyze` reports each one as an
argument type error; pass the resource's `ref`, or `.literal(...)` for a
resource outside the stack:

| 0.31 | 0.32 |
|------|------|
| `instance: .ref(primary.nameRef)` | `instance: primary.ref` |
| `keyRing: .ref(ring.id)` | `keyRing: ring.ref` |
| `managedZone: .ref(zone.nameRef)` | `managedZone: zone.ref` |
| `router: .ref(router.nameRef)` | `router: router.ref` |
| `cachePolicyId: .ref(policy.id)` | `cachePolicyId: policy.ref` |
| `instance: TfArg.literal('db')` | `instance: .literal('db')` |

The reference emits the attribute the provider expects, which is not
always the one the 0.31 call site passed. Review `terraform plan` for
these inputs; the new value is the one upstream documents:

| Input | 0.31 example | 0.32 emits |
|-------|--------------|------------|
| `GooglePrivatecaCertificate(Authority).pool` | `id` | `name` |
| `GoogleFilestoreSnapshot.instance` | `id` | `name` |
| `GoogleIamWorkloadIdentityPoolProvider.workloadIdentityPoolId` | `name` | `workload_identity_pool_id` |
| `GoogleLoggingLinkedDataset.bucket`, `GoogleLoggingLogView.bucket`, `GoogleLoggingMetric.bucketName` | `bucket_id` | `id` |
| `GoogleSecretManagerSecretVersion.secret` | `id` | `name` (the same full name) |
| `GoogleAlloydbInstance.cluster`, `GoogleAlloydbUser.cluster` | `id` | `name` (the same full name) |
| `AwsRoute53Record.zoneId` | `id` | `zone_id` (the same value) |
| `AwsEcsExpressGatewayService.cluster` | `name` | `arn` |

The migrator writes the typed form, so re-running `terradart-migrate`
produces `x.ref` for these inputs.

### Appwrite permissions

The `permissions` of `AppwriteStorageBucket`, `AppwriteStorageFile`,
`AppwriteTablesdbTable` and `AppwriteTablesdbRow` are a list of
`AppwritePermission` (`package:terradart_appwrite/auth.dart`). Synth
output does not change:

| 0.31 | 0.32 |
|------|------|
| `permissions: .literal(['read("any")'])` | `permissions: .literal([.read(.any)])` |
| `permissions: .literal(['create("users")'])` | `permissions: .literal([.create(.users())])` |
| `permissions: .literal(['write("team:${team.id.interpolation}/owner")'])` | `permissions: .literal([.write(.team(team.ref, role: 'owner'))])` |
| a string the roles do not spell | `.literal('read("...")')` |

### AWS IAM policies and Cloudflare user groups

`policyArn`, `policyArns`, `managedPolicyArns` and `permissionsBoundary` on
the AWS IAM attachments, roles and users take `RefTo<AwsIamPolicy>`, and
`CloudflareUserGroupMembers` takes its group and members as references.
A literal stays a literal; a list holds one `RefTo` per entry:

| 0.31 | 0.32 |
|------|------|
| `policyArn: .literal(policy.arn.interpolation)` | `policyArn: policy.ref` |
| `policyArns: .literal(['arn:aws:iam::aws:policy/ReadOnlyAccess'])` | `policyArns: .literal([.literal('arn:aws:iam::aws:policy/ReadOnlyAccess')])` |
| `userGroupId: .literal(group.id.interpolation)` | `userGroupId: group.ref` |
| `members: [.new(id: .literal(member.id.interpolation))]` | `members: [.new(id: member.ref)]` |

### IAM adjuncts take their parent

Every `*IamMember`, `*IamBinding` and `*IamPolicy` factory takes its parent
as one `RefTo<R>` argument named after the parent, in place of the
identity argument (`name`, `secretId`, `datasetId`, ...). Drop the
`location` / `project` / `region` / `zone` you copied from the parent: they
default to the parent's own attribute, and stay available as optional
overrides.

| 0.31 | 0.32 |
|------|------|
| `name: .ref(api.nameRef), location: .literal(region)` | `service: api.ref` |
| `secretId: .ref(secret.id)` | `secret: secret.ref` |
| `datasetId: dataset.ref, tableId: .ref(t.tableIdRef)` | `table: t.ref` |
| `name: .literal('my-backend')` | `backendService: .literal('my-backend')` |

Synth output gains the parent's `project` (and its `location`, `region` or
`zone` where you did not pass one): `"project": "${google_x.y.project}"`.
It is the value the provider already resolved, so `terraform plan` shows no
change.

### Synth issues

Synth output does not change for a Stack that synthesized before, unless it
read a block it never registered — which `terraform plan` rejected anyway.

Synth now checks the whole Stack before it encodes anything and throws one
`SynthException` listing every problem, each a subtype of the sealed
`SynthIssue`. Code that caught the old errors catches the new one:

| Before (0.31) | After (0.32) |
|---------------|--------------|
| `on SensitiveLiteralError catch (e)` → `e.fieldPath` | `on SynthException catch (e)` → `e.issues.whereType<SensitiveLiteral>()`, `.field` |
| `on StateError` from `synth()` (no provider, undeclared variable, unresolvable constant, invalid `moved` target, provider conflict) | `on SynthException` — `NoProviders`, `MissingProvider`, `ProviderConflict`, `UndeclaredVariable`, `UnresolvableConstant`, `InvalidMoveTarget` |
| `on ArgumentError` from `TfTimeouts.toTfJson()` | `InvalidTimeout` at synth (a negative `Duration`; see [Stack settings and timeouts](#stack-settings-and-timeouts)) |
| `expect(stack.synth, throwsStateError)` | `expect(stack.validate(), isEmpty)`, or match `isA<SynthException>()` |
| `TfJsonEncoder.validateProviders(stack)` / `encodeArgMapWithSensitive(...)` | `stack.validate()` / `TfJsonEncoder.encodeArgMap(...)` |

### Unregistered references

A reference — in an argument, `depends_on` or `replace_triggered_by` — to a
resource, data source or module the Stack does not hold is now an
`UnregisteredReference`. Usually the block was built but never passed to
`add(...)`: pass it. When a hand-written `.tf` file beside `main.tf.json`
declares it, say so with `addExternalBlock('google_pubsub_topic.legacy')`, the
counterpart of `externalVariable`. A package `terradart-migrate` wrote
before 0.32.0 needs one such line per sidecar block its Stack reads; migrating
again writes them.

### Names

`add`, `addModule`, `variable` and `externalVariable` throw
`ArgumentError` for a `localName` or variable name that is not a Terraform
identifier (letters, digits, `_` and `-`, not starting with a digit), as
`addOutput` already did. Terraform rejected those names at `plan`.

### IAM grants take an `IamPrincipal`

The `member` of every `*IamMember` and the `members` of every
`*IamBinding` (plus audit-config `exemptedMembers`, `GoogleIamPolicy`
bindings and Privileged Access Manager `principals`) are typed
`IamPrincipal`. A block with an IAM identity hands one out as `principal`;
a literal takes the constructor of its kind:

| 0.31 | 0.32 |
|------|------|
| `member: .ref(sa.iamMember)` | `member: sa.principal` |
| `member: TfArg.ref<String>(agent.member)` | `member: agent.principal` |
| `member: .literal('user:alice@example.com')` | `member: .user('alice@example.com')` |
| `member: .literal('serviceAccount:ci@p.iam.gserviceaccount.com')` | `member: .serviceAccount('ci@p.iam.gserviceaccount.com')` |
| `member: .literal('allUsers')` | `member: .allUsers` |
| `members: .literal([sa.iamMember.interpolation, 'group:sre@example.com'])` | `members: .literal([sa.principal, .group('sre@example.com')])` |
| `member: someStringArg` | `member: .arg(someStringArg)` |

`GoogleServiceAccount.iamMember` is gone; use `principal`. Synth output
does not change.

### Attribute getters are plain `TfArg`s

`TfRef<T>` is now a `TfArg<T>`, so an attribute getter passes straight into
an argument, and getters are named after the attribute without a `Ref`
suffix. `TfArg.ref` and `TfArgRef` are gone. Synth
output does not change.

| 0.31 | 0.32 |
|------|------|
| `topic.nameRef` | `topic.name` |
| `secret.secretIdRef` | `secret.secretId` |
| `labels: .ref(other.labels)` / `TfArg.ref(other.labels)` | `labels: other.labels` |
| `addOutput('topic', .ref(topic.nameRef))` | `addOutput('topic', topic.name)` |
| `case TfArgRef(:final ref)` | `case TfRef()` / `case AttributeRef(:final owner, :final attr)` |
| `x.kindRef`, `x.defaultRef`, `x.refRef` | `x.kindAttr`, `x.defaultAttr`, `x.refAttr` |

An attribute whose camelCase name is a Dart reserved word or a member every
block already has (`kind`, `default`, `ref`, `localName`, `override`,
`runtimeType`, ...) takes an `Attr` suffix. `addConstant(name, .ref(x))`
is unchanged.

### `dependsOn` takes the blocks

`dependsOn` is a `List<TfAddressed>`: pass the resources, data sources and
module calls themselves. `DependencyTarget`, `ResourceDependency` and
`RefDependency` are gone, and `Apis.enable` returns `List<TfAddressed>`.
Terraform rejects an attribute in `depends_on`, so nothing replaces
`RefDependency`. Synth output does not change.

| 0.31 | 0.32 |
|------|------|
| `dependsOn: [ResourceDependency(schema), ResourceDependency(api)]` | `dependsOn: [schema, api]` |
| `dependsOn: [ResourceDependency(db), ...apiDeps]` | `dependsOn: [db, ...apiDeps]` |
| `final List<ResourceDependency> deps` | `final List<TfAddressed> deps` |

### `add` registers data sources

`Stack.add` takes a resource or a data source, and `addData` is gone.
Rename the calls; synth output does not change.

| 0.31 | 0.32 |
|------|------|
| `final project = addData(DataGoogleProject(...));` | `final project = add(DataGoogleProject(...));` |
| `stack.addData(trust);` | `stack.add(trust);` |

### The local name is the first argument

Every resource, data source and `ModuleCall` takes its Terraform local name
as its first positional argument instead of `localName:`. Synth output does
not change.

| 0.31 | 0.32 |
|------|------|
| `GooglePubsubTopic(localName: 'orders', name: .literal('orders'))` | `GooglePubsubTopic('orders', name: .literal('orders'))` |
| `AwsIamRole(localName: 'hello', ...)` | `AwsIamRole('hello', ...)` |
| `ModuleCall(localName: 'network', source: './network')` | `ModuleCall('network', source: './network')` |
| `MyResource({required super.localName, ...})` | `MyResource(super.localName, {...})` |

`dart fix` cannot turn a named argument into a positional one. In most
code, deleting the label is the whole change: search for `localName: ` and
remove it where it is the first argument of a constructor call. A
hand-written `Resource`, `Data` or `ModuleCall` subclass takes
`super.localName` positionally.

### Enums are arguments

Every generated enum — on every lane — is an extension type that
implements `TfArg<String>`, and an enum slot takes it bare: drop the
`.literal(...)` around a member. A list-of-enum slot is a `List<E>` of
members. `TerraformEnum` and `terraformValue` are gone. Synth output does
not change.

| 0.31 | 0.32 |
|------|------|
| `routingMode: .literal(.regional)` | `routingMode: .regional` |
| `type: TfArg.literal(Route53RecordType.a)` | `type: Route53RecordType.a` |
| `actions: [.literal(.issuecertificate), .literal(.getcertificate)]` | `actions: [.issuecertificate, .getcertificate]` |
| `type: TfArg.variable('record_type')` | `type: .variable('record_type')` |
| `type: TfArg.expression('\${local.kind}')` | `type: .expression('\${local.kind}')` |
| `type: someTfArgString` | `type: .arg(someTfArgString)` |
| `RoutingMode.regional.terraformValue` | `RoutingMode.regional.toTfJson()` |

An enum is no longer a Dart `enum`: `switch` exhaustiveness, `.name`,
`.index` and `values.byName` are gone. Compare members with `==`, and
keep a record or a map when a loop needs a name next to each member
(`for (final (suffix, type) in [('a', Route53RecordType.a), ...])`).
`E.values` still lists every member. A hand-written plain Dart `enum`
passed to `TfArg.literal` now throws at synth time; declare it as an
extension type over `TfArg<String>` instead (the `terradart_core` README
shows the shape).

### Variables are typed handles

`Stack.variable<T>(...)` declares a variable and returns its handle, a
`TfArgVariable<T>` an argument takes as it is. The Terraform `type` comes
from `T` — `String`, `int` / `double` / `num`, `bool`, and `List`, `Set`
and `Map<String, _>` of those — so `TfVariable` and its type string are no
longer written by hand. `addVariable` is removed, and `addExternalVariable`
is `externalVariable<T>`, which returns the handle too. Synth output does
not change.

| 0.31 | 0.32 |
|------|------|
| `addVariable('db_password', const TfVariable(type: 'string', sensitive: true));` | `final dbPassword = variable<String>('db_password', sensitive: true);` |
| `password: TfArg.variable('db_password')` | `password: dbPassword` |
| `addVariable('zones', const TfVariable(type: 'list(string)'));` | `final zones = variable<List<String>>('zones');` |
| `addVariable('replicas', const TfVariable(type: 'number', defaultValue: 2));` | `final replicas = variable<num>('replicas', defaultValue: 2);` |
| `addVariable('svc', const TfVariable(type: 'object({ name = string })'));` | `final svc = variable<Object?>('svc', type: .object({'name': .string}));` |
| `addExternalVariable('region');` | `final region = externalVariable<String>('region');` |
| `TfArg.expression('gs://\${var.bucket}/x')` | `.expression('gs://${bucket.interpolation}/x')` |

`TfVariable.type` is a `TfType` (`.string`, `.list(.number)`,
`.object({'port': .optional(.number, 8080)})`, ...) rather than a string,
and `variable<T>` throws `ArgumentError` for a `T` with no Terraform type
unless `type:` is given. An enum or `RefTo` slot takes the handle through
`.arg(handle)`, and `TfArg.variable('name')` still names a variable where
the handle's type does not fit. `terradart-migrate` writes
`final region = variable<String>('region', ...)` and passes `region` where
the argument takes a `TfArg<String>`; a package it wrote before 0.32.0
needs the rewrite above, or migrating again.

### Sensitive arguments take no literal

An argument the provider schema marks sensitive (`password`,
`secretData`, `privateKey`, ...) is typed `Sensitive<T>`: a variable, an
expression or an attribute getter, never `.literal(...)`. Synth already
rejected such a literal with a `SensitiveLiteral` issue; now `dart analyze`
reports it as an argument type error. Synth output does not change:

| 0.31 | 0.32 |
|------|------|
| `password: TfArg.variable('db_password')` | `password: dbPassword` (`final dbPassword = variable<String>('db_password', sensitive: true);`) |
| `password: .variable('db_password')` | `password: .variable('db_password')` |
| `secretData: .literal('...')` (a synth error) | `secretData: .expression('\${file("secret.txt")}')`, or a variable |
| `secretData: other.secretData` (an attribute getter) | unchanged: a getter is a `Sensitive<T>` |

The type follows the schema's `sensitive` flag, so a write-only `_wo`
argument is `Sensitive<T>` only when the schema marks it sensitive; most
(`GoogleSqlUser.passwordWo`) are not and keep `TfArg<T>`. Their value stays
out of Terraform state, not out of `main.tf.json`, so pass them a variable
as well. An argument an override masks without the schema marking it
(`metadataStartupScript`) keeps `TfArg<T>` and the synth-time
`SensitiveLiteral` check.

### Typed lifecycle

`LifecycleOptions.ignoreChanges` is an `IgnoreChanges` rather than a list of
strings, `replaceTriggeredBy` takes resources as well as attribute getters,
and `conditions` writes `precondition` / `postcondition` blocks:

| 0.31 | 0.32 |
|------|------|
| `ignoreChanges: ['target_size']` | `ignoreChanges: .of(['target_size'])` |
| `ignoreChanges: ['all']` | `ignoreChanges: .all` |
| `replaceTriggeredBy: [TfRef.resource(template)]` | `replaceTriggeredBy: [template]` |
| `replaceTriggeredBy: [template.id]` | unchanged |
| not available | `conditions: [.post(.expression(r'${self.state == "READY"}'), 'not ready')]` |
| `lifecycle: const LifecycleOptions(...)` | `lifecycle: const .new(...)` (either works) |

`createBeforeDestroy: false` and `preventDestroy: false` are now written to
`main.tf.json` (0.31 dropped them), so a `false` that overrides the `true`
Terraform propagates from a dependency takes effect. Synth reports an
`InvalidLifecycle` for a data source in `replaceTriggeredBy`, an `'all'`
inside `.of([...])`, and a condition with an empty error message.
`terradart-migrate` writes the new forms, including the conditions.

### Providers are instances

`provider:` on a factory takes the `StackProvider` instance the Stack
registers instead of a `'name.alias'` string, and `ModuleCall.providers`
maps a child name to an instance. `Stack.addProvider` registers a
configuration from the constructor body and returns it:

| 0.31 | 0.32 |
|------|------|
| `super(providers: [GoogleProvider(...), GoogleProvider(alias: 'eu', ...)])` | `super(providers: [GoogleProvider(...)])`, then `final eu = addProvider(GoogleProvider(alias: 'eu', ...));` in the body |
| `provider: 'google.eu'` | `provider: eu` |
| `provider: 'google-beta'` on a GA type | `provider: beta`, with `final beta = addProvider(GoogleBetaProvider(...));` |
| `providers: {'google': 'google.eu'}` on a `ModuleCall` | `providers: {'google': eu}` |
| `Resource.provider` is a `String?` | a `StackProvider?`; `Resource.defaultProvider` is the name a block without one uses |

The synth output is the same. Synth reports `MissingProvider` for an
instance the Stack does not register, an equal-looking copy included,
because a copy may carry different settings than the registered one. A
hand-written `Resource` for a type whose prefix is not its provider's name
overrides `defaultProvider` (the `terradart_google_beta` wrappers return
`'google-beta'`) instead of passing `provider: 'google-beta'`.
`terradart-migrate` registers each selected configuration with
`addProvider` (`googleEuProvider`, `googleBetaProvider`) and passes it.

### Fewer imports

Every barrel of every provider package — the service barrels,
`provider.dart`, `data.dart`, `google_beta.dart` and `terradart_time.dart`
— re-exports `terradart_core`, so a Stack drops its
`import 'package:terradart_core/terradart_core.dart';` (the analyzer
reports it as `unnecessary_import`). A data source is also exported from
its service barrel when one matches its name, so
`package:terradart_google/compute.dart` brings `DataGoogleComputeNetwork`;
`data.dart` still exports every data source.

| 0.31 | 0.32 |
|------|------|
| `GoogleProject` (the `google_project` data source) | `DataGoogleProject`, like every other data source |
| `TfJsonEncoder`, `hasTemplateSequence`, `templateVariableNames` from `terradart_core.dart` | `package:terradart_core/internal.dart` |
| a helper's `encode()`, a sealed choice's `blockKey` / `encode()` / `argMap` | `@internal`: the generated wrapper calls them, a Stack does not |

### Stack settings and timeouts

The backend and the required Terraform version are constructor
arguments of the Stack, timeouts are `Duration`s, and a few call shapes
are shorter:

| 0.31 | 0.32 |
|------|------|
| `stack.setBackend(GcsBackend(...))` | `super.backend` on the Stack constructor; `MyStack(backend: GcsBackend(...))` |
| `stack.setRequiredVersion('>= 1.12.0')` | `super(requiredVersion: '>= 1.12.0')` (default `'>= 1.11.0'`) |
| `stack.writeTo('tf-out')` | `stack.writeTo()` (`'tf-out'` is the default) |
| `const TfTimeouts(create: '30m', delete: '1h30m')` | `const TfTimeouts(create: Duration(minutes: 30), delete: Duration(hours: 1, minutes: 30))` |
| `TfTimeouts.of(...)`, `TfTimeouts.isDuration(...)` | removed; a negative `Duration` is an `InvalidTimeout` at synth |
| `for (final MapEntry(:key, :value) in outputEnvironment().entries)` | `for (final (:name, :value) in outputEnvironment())` |
| `variables: .literal({for (final MapEntry(:key, :value) in outputEnvironment().entries) key: value.toTfJson() as String})` | `variables: outputEnvironment().variables` |
| `Apis.enable(this, barrels: [Barrels.cloudRun, Barrels.redis])` | `enableApis([.cloudRun, .redis])` (google; `Apis.required` is unchanged) |
| `.avroFormat(const PubsubTopicAvroFormat())` | `.avroFormat()`: a variant of a block with no fields takes no argument |
| `.gateway(nextHopGateway: .literal(...))` | `.gateway(.literal(...))`: a hand-written variant with one field takes it positionally, like a generated one |
| `TfArg.literal<String>('x')` | `TfArg<String>.literal('x')`; `.literal('x')` needs neither |

`TfArg.literal` is a `const` factory, so a helper built from literals can
be `const` (`const .new(enabled: .literal(true))`). The hand-written
variants with one field are google's `ComputeImageSource`,
`ComputeSnapshotSource`, `ComputeRouteNextHop`, `StorageBucketObjectBody`,
`SecretManagerSecretVersionPayload.plaintext`, and 14 more; the ones with
several fields keep named parameters. `terradart-migrate` writes every
new form.

## 0.30.x → 0.31.0

0.31.0 is a breaking release for the Dart API of every package, but not for
Terraform: no provider pin moves, and synthesized JSON changes only where a
typed reference now emits a different attribute (step 4). Most of the work is
mechanical — `dart analyze` lists every break, and code completion on the
argument offers the replacement. The groups after the upgrade guide are
ordered by how many stacks they touch.

### Upgrade guide

1. **Install Dart 3.10 or later** (`dart --version`) and raise your stack's
   SDK constraint; the dot shorthands below need it
   ([details](#dart-310-is-the-minimum-sdk)):

   ```yaml
   environment:
     sdk: ^3.10.0
   ```

2. **Raise every TerraDart constraint to `^0.31.0` by hand.** Below 1.0 a
   caret never crosses a minor, so `dart pub upgrade` alone keeps you on
   0.30.x. The packages release in lockstep; move them together, then run
   `dart pub upgrade`:

   ```yaml
   dependencies:
     terradart_core: ^0.31.0
     terradart_google: ^0.31.0
     terradart_time: ^0.31.0
   ```

   and `^0.31.0` for any of `terradart_google_beta`, `terradart_aws`,
   `terradart_cloudflare` and `terradart_appwrite` you use.
   `terradart_google_beta` now depends on `terradart_google`.
3. **Fix the compile errors, one group at a time:**
   1. [Sealed arguments and dot shorthands](#sealed-arguments-and-dot-shorthands)
      — an argument that takes one of several inputs is one sealed argument
      named by concept: `code: .filename(...)`, `name: .namePrefix(...)`.
   2. [Typed references](#typed-references) — an argument that names
      another resource takes `RefTo<R>`: `network: vpc.ref`.
   3. [Outputs and constants](#outputs-and-constants) — `addExport` is
      `addOutput` / `addConstant`, and the constants file moves to
      `appExports:`.
   4. [Typed nested helpers](#typed-nested-helpers) — Google blocks take
      derived helper classes instead of hand-written ones or map literals.
   5. [Type names](#type-names) — derived helpers, enums and sealed types
      are `<ResourceStem><Block>`.
   6. [Other factory changes](#other-factory-changes).
4. **Synthesize, then run `terraform plan` and read it before you apply.**
   Typed references emit the attribute the argument expects, which is not
   always the one a stack passed before — Google `network` / `subnetwork`
   arguments emit `id` instead of `self_link`, for example
   ([the full list](#arguments-that-name-another-resource-take-reftor)).
   The provider accepts both forms, but where it does not treat them as
   equal the plan shows a change, and on an argument that forces
   replacement, a replacement. Pin the old attribute
   (`vpc.ref.pinned('self_link')`) wherever you want the old value exactly.
   No provider pin changes, so `terraform init -upgrade` is not needed.
5. **`terradart-migrate` users:** `dart pub global activate
   terradart_migrate` installs 0.31.0, which writes the new API. A Stack
   migrated with 0.30 needs the edits above, or a fresh migration.

### Sealed arguments and dot shorthands

#### Sealed arguments are built with dot shorthands

**Breaking (`terradart_aws`, every package with a derived sealed type)** —
a derived sealed type (an exactly-one or at-most-one input group) declares
one `const factory` constructor per member, named after the member and
taking its value positionally. With Dart 3.10 dot shorthands you write
the constructor without the type name, and IDE completion lists the
choices. The `<Prefix><Member>Option` variant classes are gone: each
variant is a class named `<SealedType><Member>` that you only need for
pattern matching. The hand-written `terradart_google` sealed types
(`source`, `payload`, health-check `protocol`, ...) gain the same
factories. Their variant classes keep their names, so existing call sites
still compile, except the variants of five types whose names said a block
segment twice:

| Before (0.30) | After |
|--------|-------|
| `StorageBucketObjectBucketObjectContent` / `BucketObjectFromSource` / `BucketObjectFromContent` | `StorageBucketObjectBody` / `StorageBucketObjectBodySource` / `StorageBucketObjectBodyContent` |
| `ColabNotebookExecutionExecutionUser` / `ColabNotebookExecutionServiceAccount` | `ColabNotebookExecutionIdentityExecutionUser` / `ColabNotebookExecutionIdentityServiceAccount` |
| `ComputeImageDiskSource` / `ComputeImageImageSource` / `ComputeImageSnapshotSource` | `ComputeImageSourceDisk` / `ComputeImageSourceImage` / `ComputeImageSourceSnapshot` |
| `ComputeRegionHealthCheckRegionHealthCheck<Protocol>Config` | `ComputeRegionHealthCheck<Protocol>HealthCheckConfig` |
| `FirebaseAppHostingBuildAppHostingBuildSource` (+ `Codebase` / `Container`) | `FirebaseAppHostingBuildSource` (+ `Codebase` / `Container`) |

| Before (0.30) | After |
|--------|-------|
| `AwsLambdaFunction(filenameOrImageUriOrS3Bucket: LambdaFunctionFilenameOption(filename: TfArg.literal('bootstrap.zip')), ...)` | `AwsLambdaFunction(code: .filename(.literal('bootstrap.zip')), ...)` |
| `case LambdaFunctionFilenameOption(:final filename)` | `case LambdaFunctionCodeFilename(:final filename)` |
| `source: CloudRunV2ServiceEnvVarFromLiteral(TfArg.literal('info'))` | `source: .value(.literal('info'))` (the old form still compiles) |

Replace every `<Prefix><Member>Option(member: value)` with
`.member(value)`. Where no type is known from context (a local `final`
without a type), write the sealed type: `LambdaFunctionCode.filename(...)`.
`terradart-migrate` emits the dot-shorthand form.

The same shorthand works for every `TfArg` argument and every enum inside
one, with no API change: `name: .literal('orders')`,
`member: .ref(sa.iamMember)`, `type: .literal(.cname)`. Spell out
`TfArg.` / the enum type only where there is no context type — a local
`final` without a type, an untyped `Map<String, dynamic>` passthrough, or a
`List<Object>` element.

#### Sealed arguments take concept names

**Breaking (every package with a derived sealed type)** — a derived sealed
argument is named after the concept its members share, like a protobuf
`oneof`, instead of its members joined by `Or`. The sealed type is
`<ResourceStem><Concept>` (inside a block too; see *Generated type names
are short*), and
each variant is `<SealedType><Member>`. The name comes from the lane's
wrapper override (`sealedNames:`), else from the members' shared prefix or
suffix. Every group on every lane has a name in this release. The variant
constructors keep their member names, so only the argument name and the
type name change:

| Before (0.30) | After |
|--------|-------|
| `AwsLambdaFunction(filenameOrImageUriOrS3Bucket: ..., ...)` | `AwsLambdaFunction(code: .filename(...), ...)` |
| `AwsRoute53Record(aliasOrRecords: ..., ...)` | `AwsRoute53Record(target: .records(...), ...)` |
| `AwsAcmCertificate(domainNameOrPrivateKeyOrPrivateKeyWo: ..., ...)` | `AwsAcmCertificate(source: .domainName(...), ...)` |
| `InstanceLaunchTemplate(idOrName: ...)` | `InstanceLaunchTemplate(identifier: .id(...))` |

No type name says a block segment twice. A joined name drops the words the
two halves share (`RdsCluster` + `cluster_identifier` →
`RdsClusterIdentifier`); a variant whose name would still repeat a
segment, or take a class the resource already declares (usually the
member block's own helper), ends in `Choice`, `Option` or `Variant`
instead (`DataplexDatascanTriggerOnDemand`).

A block that holds nothing but one group — every input is a member of an
exactly-one group, or of an at-most-one group on an optional block — gets
no argument of its own: the block's class *is* the sealed type, and its
parent passes the choice straight to the block's argument. Those rows read
*the `<name>` block* in the tables below:

| Before (0.30) | After |
|--------|-------|
| `amount: BillingBudgetAmount(lastPeriodAmount: TfArg.literal(true))` | `amount: .lastPeriodAmount(.literal(true))` |
| `data: DataplexDatascanData(resource: TfArg.literal(uri))` | `data: .resource(.literal(uri))` |

The 160 `terradart_aws` exactly-one groups released in 0.30 are the only
derived sealed arguments that change name. Every one is listed here:

<details><summary><code>terradart_aws</code> renames (160 groups)</summary>

| Class | 0.30 argument | New argument | Sealed type |
|---|---|---|---|
| `AppmeshGatewayRouteSpec` | `grpcRouteOrHttp2RouteOrHttpRoute` | `route` | `AppmeshGatewayRouteRoute` |
| `AppmeshVirtualGatewayTlsCertificate` | `fileOrSds` | *the `certificate` block* | `AppmeshVirtualGatewayTlsCertificate` |
| `AppmeshVirtualGatewayValidationTrust` | `acmOrFileOrSds` | *the `trust` block* | `AppmeshVirtualGatewayValidationTrust` |
| `ApprunnerServiceSourceConfiguration` | `codeRepositoryOrImageRepository` | `repository` | `ApprunnerServiceRepository` |
| `AwsAcmCertificate` | `domainNameOrPrivateKeyOrPrivateKeyWo` | `source` | `AcmCertificateSource` |
| `AwsAlb` | `subnetMappingOrSubnets` | `subnet` | `AlbSubnet` |
| `AwsAmiLaunchPermission` | `accountIdOrGroupOrOrganizationArnOrOrganizationalUnitArn` | `grantee` | `AmiLaunchPermissionGrantee` |
| `AwsAppstreamImageBuilder` | `imageArnOrImageName` | `image` | `AppstreamImageBuilderImage` |
| `AwsAppsyncSourceApiAssociation` | `mergedApiArnOrMergedApiId` | `mergedApi` | `AppsyncSourceApiAssociationMergedApi` |
| `AwsAppsyncSourceApiAssociation` | `sourceApiArnOrSourceApiId` | `sourceApi` | `AppsyncSourceApiAssociationSourceApi` |
| `AwsAutoscalingAttachment` | `elbOrLbTargetGroupArn` | `target` | `AutoscalingAttachmentTarget` |
| `AwsAutoscalingGroup` | `launchConfigurationOrLaunchTemplateOrMixedInstancesPolicy` | `instanceSource` | `AutoscalingGroupInstanceSource` |
| `AwsBackupRestoreTestingSelection` | `protectedResourceArnsOrProtectedResourceConditions` | `protectedResource` | `BackupRestoreTestingSelectionProtectedResource` |
| `AwsBedrockagentcoreApiKeyCredentialProvider` | `apiKeyOrApiKeySecretConfigOrApiKeyWo` | `apiKey` | `BedrockagentcoreApiKeyCredentialProviderApiKey` |
| `AwsCloudhsmV2Hsm` | `availabilityZoneOrSubnetId` | `placement` | `CloudhsmV2HsmPlacement` |
| `AwsCloudwatchLogResourcePolicy` | `policyNameOrResourceArn` | `scope` | `CloudwatchLogResourcePolicyScope` |
| `AwsCloudwatchMetricAlarm` | `evaluationCriteriaOrMetricNameOrMetricQuery` | `signal` | `CloudwatchMetricAlarmSignal` |
| `AwsCognitoManagedLoginBranding` | `settingsOrUseCognitoProvidedValues` | `style` | `CognitoManagedLoginBrandingStyle` |
| `AwsCognitoManagedUserPoolClient` | `namePatternOrNamePrefix` | `name` | `CognitoManagedUserPoolClientName` |
| `AwsConfigAggregateAuthorization` | `authorizedAwsRegionOrRegion` | `region` | `ConfigAggregateAuthorizationRegion` |
| `AwsDbProxyTarget` | `dbClusterIdentifierOrDbInstanceIdentifier` | `database` | `DbProxyTargetDatabase` |
| `AwsDmsCertificate` | `certificatePemOrCertificateWallet` | `content` | `DmsCertificateContent` |
| `AwsDxHostedPrivateVirtualInterfaceAccepter` | `dxGatewayIdOrVpnGatewayId` | `gatewayId` | `DxHostedPrivateVirtualInterfaceAccepterGatewayId` |
| `AwsDxPrivateVirtualInterface` | `dxGatewayIdOrVpnGatewayId` | `gatewayId` | `DxPrivateVirtualInterfaceGatewayId` |
| `AwsEc2ClientVpnAuthorizationRule` | `accessGroupIdOrAuthorizeAllGroups` | `audience` | `Ec2ClientVpnAuthorizationRuleAudience` |
| `AwsEc2Host` | `instanceFamilyOrInstanceType` | `instance` | `Ec2HostInstance` |
| `AwsEc2TrafficMirrorTarget` | `gatewayLoadBalancerEndpointIdOrNetworkInterfaceIdOrNetworkLoadBalancerArn` | `destination` | `Ec2TrafficMirrorTargetDestination` |
| `AwsEipAssociation` | `instanceIdOrNetworkInterfaceId` | `target` | `EipAssociationTarget` |
| `AwsElasticacheCluster` | `engineOrReplicationGroupId` | `source` | `ElasticacheClusterSource` |
| `AwsEmrStudioSessionMapping` | `identityIdOrIdentityName` | `identity` | `EmrStudioSessionMappingIdentity` |
| `AwsFlowLog` | `eniIdOrRegionalNatGatewayIdOrSubnetIdOrTransitGatewayAttachmentIdOrTransitGatewayIdOrVpcId` | `source` | `FlowLogSource` |
| `AwsFsxOntapFileSystem` | `throughputCapacityOrThroughputCapacityPerHaPair` | `throughputCapacity` | `FsxOntapFileSystemThroughputCapacity` |
| `AwsFsxOntapVolume` | `sizeInBytesOrSizeInMegabytes` | `size` | `FsxOntapVolumeSize` |
| `AwsGameliftFleet` | `buildIdOrScriptId` | `artifact` | `GameliftFleetArtifact` |
| `AwsGameliftScript` | `storageLocationOrZipFile` | `code` | `GameliftScriptCode` |
| `AwsImagebuilderComponent` | `dataOrUri` | `document` | `ImagebuilderComponentDocument` |
| `AwsImagebuilderContainerRecipe` | `dockerfileTemplateDataOrDockerfileTemplateUri` | `dockerfileTemplate` | `ImagebuilderContainerRecipeDockerfileTemplate` |
| `AwsImagebuilderImage` | `containerRecipeArnOrImageRecipeArn` | `recipeArn` | `ImagebuilderImageRecipeArn` |
| `AwsImagebuilderImagePipeline` | `containerRecipeArnOrImageRecipeArn` | `recipeArn` | `ImagebuilderImagePipelineRecipeArn` |
| `AwsImagebuilderWorkflow` | `dataOrUri` | `document` | `ImagebuilderWorkflowDocument` |
| `AwsKmsCiphertext` | `plaintextOrPlaintextWo` | `plaintext` | `KmsCiphertextPlaintext` |
| `AwsLakeformationPermissions` | `catalogResourceOrDataCellsFilterOrDataLocationOrDatabaseOrLfTagOrLfTagPolicyOrTableOrTableWithColumns` | `resource` | `LakeformationPermissionsResource` |
| `AwsLakeformationResourceLfTag` | `databaseOrTableOrTableWithColumns` | `resource` | `LakeformationResourceLfTagResource` |
| `AwsLakeformationResourceLfTags` | `databaseOrTableOrTableWithColumns` | `resource` | `LakeformationResourceLfTagsResource` |
| `AwsLambdaEventSourceMapping` | `eventSourceArnOrSelfManagedEventSource` | `eventSource` | `LambdaEventSourceMappingEventSource` |
| `AwsLambdaFunction` | `filenameOrImageUriOrS3Bucket` | `code` | `LambdaFunctionCode` |
| `AwsLb` | `subnetMappingOrSubnets` | `subnet` | `LbSubnet` |
| `AwsMskChannel` | `icebergDestinationOrS3Destination` | `destination` | `MskChannelDestination` |
| `AwsNeptuneGlobalCluster` | `engineOrSourceDbClusterIdentifier` | `source` | `NeptuneGlobalClusterSource` |
| `AwsNetworkAclRule` | `cidrBlockOrIpv6CidrBlock` | `cidr` | `NetworkAclRuleCidr` |
| `AwsNetworkfirewallFirewall` | `transitGatewayIdOrVpcId` | `attachment` | `NetworkfirewallFirewallAttachment` |
| `AwsOpensearchserverlessSecurityConfig` | `iamFederationOptionsOrIamIdentityCenterOptionsOrSamlOptions` | `options` | `OpensearchserverlessSecurityConfigOptions` |
| `AwsPinpointGcmChannel` | `apiKeyOrServiceJson` | `credentials` | `PinpointGcmChannelCredentials` |
| `AwsPinpointsmsvoicev2EventDestination` | `cloudwatchLogsDestinationOrKinesisFirehoseDestinationOrSnsDestination` | `target` | `Pinpointsmsvoicev2EventDestinationTarget` |
| `AwsRedshiftDataShareConsumerAssociation` | `associateEntireAccountOrConsumerArnOrConsumerRegion` | `consumer` | `RedshiftDataShareConsumerAssociationConsumer` |
| `AwsRoute53Record` | `aliasOrRecords` | `target` | `Route53RecordTarget` |
| `AwsRoute53recoverycontrolconfigSafetyRule` | `assertedControlsOrGatingControls` | `controls` | `Route53recoverycontrolconfigSafetyRuleControls` |
| `AwsRouteTableAssociation` | `gatewayIdOrSubnetId` | `target` | `RouteTableAssociationTarget` |
| `AwsRumAppMonitor` | `domainOrDomainList` | `domain` | `RumAppMonitorDomain` |
| `AwsS3BucketAcl` | `accessControlPolicyOrAcl` | `policy` | `S3BucketAclPolicy` |
| `AwsSagemakerApp` | `spaceNameOrUserProfileName` | `owner` | `SagemakerAppOwner` |
| `AwsSagemakerPipeline` | `pipelineDefinitionOrPipelineDefinitionS3Location` | `pipelineDefinition` | `SagemakerPipelineDefinition` |
| `AwsSagemakerWorkforce` | `cognitoConfigOrOidcConfig` | `identityProvider` | `SagemakerWorkforceIdentityProvider` |
| `AwsServicecatalogProvisionedProduct` | `productIdOrProductName` | `identifier` | `ServicecatalogProvisionedProductIdentifier` |
| `AwsServicecatalogProvisionedProduct` | `provisioningArtifactIdOrProvisioningArtifactName` | `provisioningArtifact` | `ServicecatalogProvisionedProductProvisioningArtifact` |
| `AwsServicecatalogProvisioningArtifact` | `templatePhysicalIdOrTemplateUrl` | `template` | `ServicecatalogProvisioningArtifactTemplate` |
| `AwsServicequotasTemplate` | `awsRegionOrRegion` | `region` | `ServicequotasTemplateRegion` |
| `AwsSpotFleetRequest` | `launchSpecificationOrLaunchTemplateConfig` | `launch` | `SpotFleetRequestLaunch` |
| `AwsSsmParameter` | `insecureValueOrValueOrValueWo` | `value` | `SsmParameterValue` |
| `AwsStoragegatewayGateway` | `activationKeyOrGatewayIpAddress` | `activation` | `StoragegatewayGatewayActivation` |
| `AwsStoragegatewayUploadBuffer` | `diskIdOrDiskPath` | `disk` | `StoragegatewayUploadBufferDisk` |
| `AwsTranscribeVocabulary` | `phrasesOrVocabularyFileUri` | `terms` | `TranscribeVocabularyTerms` |
| `AwsTranscribeVocabularyFilter` | `vocabularyFilterFileUriOrWords` | `terms` | `TranscribeVocabularyFilterTerms` |
| `AwsTransferHostKey` | `hostKeyBodyOrHostKeyBodyWo` | `hostKeyBody` | `TransferHostKeyBody` |
| `AwsVpcBlockPublicAccessExclusion` | `subnetIdOrVpcId` | `target` | `VpcBlockPublicAccessExclusionTarget` |
| `AwsVpcEndpointConnectionNotification` | `vpcEndpointIdOrVpcEndpointServiceId` | `vpcEndpoint` | `VpcEndpointConnectionNotificationVpcEndpoint` |
| `AwsVpclatticeResourceConfiguration` | `resourceConfigurationGroupIdOrResourceGatewayIdentifier` | `parent` | `VpclatticeResourceConfigurationParent` |
| `AwsWafv2WebAclRuleGroupAssociation` | `managedRuleGroupOrRuleGroupReference` | `source` | `Wafv2WebAclRuleGroupAssociationSource` |
| `BedrockEvaluationJobEvaluationConfig` | `automatedOrHuman` | *the `evaluationConfig` block* | `BedrockEvaluationJobEvaluationConfig` |
| `BedrockEvaluationJobValue` | `floatValueOrStringValue` | *the `value` block* | `BedrockEvaluationJobValue` |
| `BedrockEvaluationJobInferenceConfig` | `modelOrRagConfig` | *the `inferenceConfig` block* | `BedrockEvaluationJobInferenceConfig` |
| `BedrockEvaluationJobModel` | `bedrockModelOrPrecomputedInferenceSource` | *the `model` block* | `BedrockEvaluationJobModel` |
| `BedrockEvaluationJobRagConfig` | `knowledgeBaseConfigOrPrecomputedRagSourceConfig` | *the `ragConfig` block* | `BedrockEvaluationJobRagConfig` |
| `BedrockEvaluationJobKnowledgeBaseConfig` | `retrieveAndGenerateConfigOrRetrieveConfig` | *the `knowledgeBaseConfig` block* | `BedrockEvaluationJobKnowledgeBaseConfig` |
| `BedrockEvaluationJobPrecomputedRagSourceConfig` | `retrieveAndGenerateSourceConfigOrRetrieveSourceConfig` | *the `precomputedRagSourceConfig` block* | `BedrockEvaluationJobPrecomputedRagSourceConfig` |
| `BedrockagentFlowConnectionConfiguration` | `conditionalOrData` | *the `configuration` block* | `BedrockagentFlowConnectionConfiguration` |
| `BedrockagentFlowNodeConfiguration` | `agentOrCollectorOrConditionOrInlineCodeOrInputOrIteratorOrKnowledgeBaseOrLambdaFunctionOrLexOrOutputOrPromptOrRetrievalOrStorage` | *the `configuration` block* | `BedrockagentFlowNodeConfiguration` |
| `BedrockagentFlowSourceConfiguration` | `inlineOrResource` | *the `sourceConfiguration` block* | `BedrockagentFlowSourceConfiguration` |
| `BedrockagentFlowTemplateConfiguration` | `chatOrText` | *the `templateConfiguration` block* | `BedrockagentFlowTemplateConfiguration` |
| `BedrockagentFlowContent` | `cachePointOrText` | *the `content` block* | `BedrockagentFlowContent` |
| `BedrockagentFlowSystem` | `cachePointOrText` | *the `system` block* | `BedrockagentFlowSystem` |
| `BedrockagentFlowTool` | `cachePointOrToolSpec` | *the `tool` block* | `BedrockagentFlowTool` |
| `BedrockagentFlowToolChoice` | `anyOrAutoOrTool` | *the `toolChoice` block* | `BedrockagentFlowToolChoice` |
| `BedrockagentPromptVariant` | `genAiResourceOrModelId` | `model` | `BedrockagentPromptModel` |
| `BedrockagentPromptTemplateConfiguration` | `chatOrText` | *the `templateConfiguration` block* | `BedrockagentPromptTemplateConfiguration` |
| `BedrockagentPromptContent` | `cachePointOrText` | *the `content` block* | `BedrockagentPromptContent` |
| `BedrockagentPromptSystem` | `cachePointOrText` | *the `system` block* | `BedrockagentPromptSystem` |
| `BedrockagentPromptTool` | `cachePointOrToolSpec` | *the `tool` block* | `BedrockagentPromptTool` |
| `BedrockagentPromptToolChoice` | `anyOrAutoOrTool` | *the `toolChoice` block* | `BedrockagentPromptToolChoice` |
| `BedrockagentcoreEvaluatorConfig` | `codeBasedOrLlmAsAJudge` | *the `evaluatorConfig` block* | `BedrockagentcoreEvaluatorConfig` |
| `BedrockagentcoreEvaluatorRatingScale` | `categoricalOrNumerical` | *the `ratingScale` block* | `BedrockagentcoreEvaluatorRatingScale` |
| `BedrockagentcoreGatewayRuleAction` | `configurationBundleOrRouteToTarget` | *the `action` block* | `BedrockagentcoreGatewayRuleAction` |
| `BedrockagentcoreGatewayRuleConfigurationBundle` | `staticOverrideOrWeightedOverride` | *the `configurationBundle` block* | `BedrockagentcoreGatewayRuleConfigurationBundle` |
| `BedrockagentcoreGatewayRuleRouteToTarget` | `staticRouteOrWeightedRoute` | *the `routeToTarget` block* | `BedrockagentcoreGatewayRuleRouteToTarget` |
| `BedrockagentcoreGatewayRuleCondition` | `matchPathsOrMatchPrincipals` | *the `condition` block* | `BedrockagentcoreGatewayRuleCondition` |
| `CloudwatchEventConnectionAuthParameters` | `apiKeyOrBasicOrOauth` | `auth` | `CloudwatchEventConnectionAuth` |
| `CognitoManagedUserPoolClientAnalyticsConfiguration` | `applicationArnOrApplicationId` | `application` | `CognitoManagedUserPoolClientApplication` |
| `CognitoUserPoolClientAnalyticsConfiguration` | `applicationArnOrApplicationId` | `application` | `CognitoUserPoolClientApplication` |
| `ComprehendDocumentClassifierInputDataConfig` | `augmentedManifestsOrS3Uri` | `source` | `ComprehendDocumentClassifierSource` |
| `ComprehendEntityRecognizerInputDataConfig` | `annotationsOrEntityList` | `labels` | `ComprehendEntityRecognizerLabels` |
| `ComprehendEntityRecognizerInputDataConfig` | `augmentedManifestsOrDocuments` | `source` | `ComprehendEntityRecognizerSource` |
| `DatasyncLocationFsxOntapFileSystemProtocol` | `nfsOrSmb` | *the `protocol` block* | `DatasyncLocationFsxOntapFileSystemProtocol` |
| `EbsSnapshotImportDiskContainer` | `urlOrUserBucket` | `source` | `EbsSnapshotImportSource` |
| `EksNodeGroupUpdateConfig` | `maxUnavailableOrMaxUnavailablePercentage` | `maxUnavailable` | `EksNodeGroupMaxUnavailable` |
| `EmrcontainersJobTemplateJobDriver` | `sparkSqlJobDriverOrSparkSubmitJobDriver` | *the `jobDriver` block* | `EmrcontainersJobTemplateJobDriver` |
| `GlueCatalogTableSchemaReference` | `schemaIdOrSchemaVersionId` | `schema` | `GlueCatalogTableSchema` |
| `GlueCatalogTableSchemaId` | `schemaArnOrSchemaName` | `schema` | `GlueCatalogTableSchemaIdSchema` |
| `InstanceCapacityReservationSpecification` | `capacityReservationPreferenceOrCapacityReservationTarget` | *the `capacityReservationSpecification` block* | `InstanceCapacityReservationSpecification` |
| `InstanceLaunchTemplate` | `idOrName` | `identifier` | `InstanceIdentifier` |
| `IvschatLoggingConfigurationDestinationConfiguration` | `cloudwatchLogsOrFirehoseOrS3` | *the `destinationConfiguration` block* | `IvschatLoggingConfigurationDestinationConfiguration` |
| `KinesisAnalyticsApplicationMappingParameters` | `csvOrJson` | *the `mappingParameters` block* | `KinesisAnalyticsApplicationMappingParameters` |
| `KinesisAnalyticsApplicationMappingParameters` | `csvOrJson` | *the `mappingParameters` block* | `KinesisAnalyticsApplicationMappingParameters` |
| `Kinesisanalyticsv2ApplicationInput` | `kinesisFirehoseInputOrKinesisStreamsInput` | `kinesis` | `Kinesisanalyticsv2ApplicationKinesis` |
| `Kinesisanalyticsv2ApplicationMappingParameters` | `csvMappingParametersOrJsonMappingParameters` | *the `mappingParameters` block* | `Kinesisanalyticsv2ApplicationMappingParameters` |
| `Kinesisanalyticsv2ApplicationMappingParameters` | `csvMappingParametersOrJsonMappingParameters` | *the `mappingParameters` block* | `Kinesisanalyticsv2ApplicationMappingParameters` |
| `LakeformationDataCellsFilterTableData` | `columnNamesOrColumnWildcard` | `column` | `LakeformationDataCellsFilterColumn` |
| `LakeformationDataCellsFilterRowFilter` | `allRowsWildcardOrFilterExpression` | *the `rowFilter` block* | `LakeformationDataCellsFilterRowFilter` |
| `LakeformationOptInResourceData` | `catalogOrDataCellsFilterOrDataLocationOrDatabaseOrLfTagOrLfTagExpressionOrLfTagPolicyOrTableOrTableWithColumns` | *the `resourceData` block* | `LakeformationOptInResourceData` |
| `M2ApplicationDefinition` | `contentOrS3Location` | *the `definition` block* | `M2ApplicationDefinition` |
| `M2EnvironmentStorageConfiguration` | `efsOrFsx` | *the `storageConfiguration` block* | `M2EnvironmentStorageConfiguration` |
| `MailmanagerRelayAuthentication` | `noAuthenticationOrSecretArn` | *the `authentication` block* | `MailmanagerRelayAuthentication` |
| `MailmanagerRuleSetBooleanExpressionEvaluate` | `analysisOrAttributeOrIsInAddressList` | *the `evaluate` block* | `MailmanagerRuleSetBooleanExpressionEvaluate` |
| `MailmanagerRuleSetStringExpressionEvaluate` | `analysisOrAttributeOrClientCertificateAttributeOrMimeHeaderAttribute` | *the `evaluate` block* | `MailmanagerRuleSetStringExpressionEvaluate` |
| `MailmanagerRuleSetVerdictExpressionEvaluate` | `analysisOrAttribute` | *the `evaluate` block* | `MailmanagerRuleSetVerdictExpressionEvaluate` |
| `MailmanagerRuleSetBooleanExpressionEvaluate` | `analysisOrAttributeOrIsInAddressList` | *the `evaluate` block* | `MailmanagerRuleSetBooleanExpressionEvaluate` |
| `MailmanagerRuleSetStringExpressionEvaluate` | `analysisOrAttributeOrClientCertificateAttributeOrMimeHeaderAttribute` | *the `evaluate` block* | `MailmanagerRuleSetStringExpressionEvaluate` |
| `MailmanagerRuleSetVerdictExpressionEvaluate` | `analysisOrAttribute` | *the `evaluate` block* | `MailmanagerRuleSetVerdictExpressionEvaluate` |
| `MailmanagerTrafficPolicyStringExpressionEvaluate` | `analysisOrAttribute` | *the `evaluate` block* | `MailmanagerTrafficPolicyStringExpressionEvaluate` |
| `MskReplicatorReplicationInfoList` | `sourceKafkaClusterArnOrSourceKafkaClusterId` | `sourceKafkaCluster` | `MskReplicatorSourceKafkaCluster` |
| `MskReplicatorReplicationInfoList` | `targetKafkaClusterArnOrTargetKafkaClusterId` | `targetKafkaCluster` | `MskReplicatorTargetKafkaCluster` |
| `MskconnectConnectorCapacity` | `autoscalingOrProvisionedCapacity` | *the `capacity` block* | `MskconnectConnectorCapacity` |
| `PrometheusAnomalyDetectorMissingDataAction` | `markAsAnomalyOrSkip` | *the `missingDataAction` block* | `PrometheusAnomalyDetectorMissingDataAction` |
| `RdsClusterRestoreToPointInTime` | `sourceClusterIdentifierOrSourceClusterResourceId` | `sourceCluster` | `RdsClusterSourceCluster` |
| `RdsClusterRestoreToPointInTime` | `restoreToTimeOrUseLatestRestorableTime` | `target` | `RdsClusterTarget` |
| `RedshiftScheduledActionTargetAction` | `pauseClusterOrResizeClusterOrResumeCluster` | *the `targetAction` block* | `RedshiftScheduledActionTargetAction` |
| `S3BucketLoggingTargetObjectKeyFormat` | `partitionedPrefixOrSimplePrefix` | *the `targetObjectKeyFormat` block* | `S3BucketLoggingTargetObjectKeyFormat` |
| `S3BucketWebsite` | `indexDocumentOrRedirectAllRequestsTo` | `mode` | `S3BucketMode` |
| `SagemakerEndpointDeploymentConfig` | `blueGreenUpdatePolicyOrRollingUpdatePolicy` | `updatePolicy` | `SagemakerEndpointUpdatePolicy` |
| `SagemakerWorkteamIamPolicyConstraints` | `sourceIpOrVpcSourceIp` | *the `iamPolicyConstraints` block* | `SagemakerWorkteamIamPolicyConstraints` |
| `SecretsmanagerSecretRotationRules` | `automaticallyAfterDaysOrScheduleExpression` | `schedule` | `SecretsmanagerSecretRotationSchedule` |
| `SecurityhubConnectorV2ConnectorProvider` | `jiraCloudOrServiceNow` | *the `connectorProvider` block* | `SecurityhubConnectorV2ConnectorProvider` |
| `ServicecatalogProductProvisioningArtifactParameters` | `templatePhysicalIdOrTemplateUrl` | `template` | `ServicecatalogProductTemplate` |
| `ServicecatalogProvisionedProductStackSetProvisioningPreferences` | `failureToleranceCountOrFailureTolerancePercentage` | `failureTolerance` | `ServicecatalogProvisionedProductFailureTolerance` |
| `ServicecatalogProvisionedProductStackSetProvisioningPreferences` | `maxConcurrencyCountOrMaxConcurrencyPercentage` | `maxConcurrency` | `ServicecatalogProvisionedProductMaxConcurrency` |
| `Sesv2ConfigurationSetEventDestinationEventDestination` | `cloudWatchDestinationOrEventBridgeDestinationOrKinesisFirehoseDestinationOrPinpointDestinationOrSnsDestination` | `target` | `Sesv2ConfigurationSetEventDestinationTarget` |
| `SpotInstanceRequestCapacityReservationSpecification` | `capacityReservationPreferenceOrCapacityReservationTarget` | *the `capacityReservationSpecification` block* | `SpotInstanceRequestCapacityReservationSpecification` |
| `SpotInstanceRequestLaunchTemplate` | `idOrName` | `identifier` | `SpotInstanceRequestIdentifier` |
| `VpclatticeListenerRuleAction` | `fixedResponseOrForward` | *the `action` block* | `VpclatticeListenerRuleAction` |
| `VpclatticeResourceConfigurationDefinition` | `arnResourceOrDnsResourceOrIpResource` | *the `resourceConfigurationDefinition` block* | `VpclatticeResourceConfigurationDefinition` |
| `WorkspaceswebSessionLoggerEventFilter` | `allOrInclude` | *the `eventFilter` block* | `WorkspaceswebSessionLoggerEventFilter` |

</details>

Every other derived sealed argument is new in this release; it replaces the
separate optional member arguments you set in 0.30 (see the per-lane
sections below). Each group, by class:

<details><summary><code>google</code> (106 groups)</summary>

| Class | Member arguments | Sealed argument | Sealed type |
|---|---|---|---|
| `AgentIdentityAuthProviderTypeParams` | `apiKey`, `threeLeggedOauth`, `twoLeggedOauth` | *the `authProviderTypeParams` block* | `AgentIdentityAuthProviderTypeParams` |
| `BigqueryAnalyticsHubDataExchangeSharingEnvironmentConfig` | `dcrExchangeConfig`, `defaultExchangeConfig` | *the `sharingEnvironmentConfig` block* | `BigqueryAnalyticsHubDataExchangeSharingEnvironmentConfig` |
| `BigqueryAnalyticsHubListingSelectedResources` | `routine`, `table` | *the `selectedResources` block* | `BigqueryAnalyticsHubListingSelectedResources` |
| `BillingBudgetAmount` | `lastPeriodAmount`, `specifiedAmount` | *the `amount` block* | `BillingBudgetAmount` |
| `CesToolDataStoreTool` | `dataStoreSource`, `engineSource` | `source` | `CesToolSource` |
| `ChronicleFeedDetails` | `amazonKinesisFirehoseSettings`, `amazonS3Settings`, `amazonS3V2Settings`, `amazonSqsSettings`, `amazonSqsV2Settings`, `anomaliSettings`, `awsEc2HostsSettings`, `awsEc2InstancesSettings`, `awsEc2VpcsSettings`, `awsIamSettings`, `azureAdAuditSettings`, `azureAdContextSettings`, `azureAdSettings`, `azureBlobStoreSettings`, `azureBlobStoreV2Settings`, `azureEventHubSettings`, `azureMdmIntuneSettings`, `cloudPassageSettings`, `cortexXdrSettings`, `crowdstrikeAlertsSettings`, `crowdstrikeDetectsSettings`, `dummyLogTypeSettings`, `duoAuthSettings`, `duoUserContextSettings`, `foxItStixSettings`, `gcsSettings`, `gcsV2Settings`, `googleCloudIdentityDeviceUsersSettings`, `googleCloudIdentityDevicesSettings`, `googleCloudStorageEventDrivenSettings`, `httpSettings`, `httpsPushAmazonKinesisFirehoseSettings`, `httpsPushGoogleCloudPubsubSettings`, `httpsPushWebhookSettings`, `impervaWafSettings`, `mandiantIocSettings`, `microsoftGraphAlertSettings`, `microsoftSecurityCenterAlertSettings`, `mimecastMailSettings`, `mimecastMailV2Settings`, `netskopeAlertSettings`, `netskopeAlertV2Settings`, `office365Settings`, `oktaSettings`, `oktaUserContextSettings`, `panIocSettings`, `panPrismaCloudSettings`, `proofpointMailSettings`, `proofpointOnDemandSettings`, `pubsubSettings`, `qualysScanSettings`, `qualysVmSettings`, `rapid7InsightSettings`, `recordedFutureIocSettings`, `rhIsacIocSettings`, `salesforceSettings`, `sentineloneAlertSettings`, `serviceNowCmdbSettings`, `sftpSettings`, `symantecEventExportSettings`, `thinkstCanarySettings`, `threatConnectIocSettings`, `threatConnectIocV3Settings`, `trellixHxAlertsSettings`, `trellixHxBulkAcqsSettings`, `trellixHxHostsSettings`, `webhookSettings`, `workdaySettings`, `workspaceActivitySettings`, `workspaceAlertsSettings`, `workspaceChromeOsSettings`, `workspaceGroupsSettings`, `workspaceMobileSettings`, `workspacePrivilegesSettings`, `workspaceUsersSettings` | `source` | `ChronicleFeedSource` |
| `CloudRunServiceLivenessProbe` | `grpc`, `httpGet` | `check` | `CloudRunServiceLivenessProbeCheck` |
| `CloudRunServiceReadinessProbe` | `grpc`, `httpGet` | `check` | `CloudRunServiceReadinessProbeCheck` |
| `CloudRunServiceStartupProbe` | `grpc`, `httpGet`, `tcpSocket` | `check` | `CloudRunServiceStartupProbeCheck` |
| `CloudRunV2WorkerPoolBinaryAuthorization` | `policy`, `useDefault` | `policy` | `CloudRunV2WorkerPoolPolicy` |
| `CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig` | `existingTargetResource`, `targetResourceCreationConfig` | *the `targetResourceConfig` block* | `CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig` |
| `CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig` | `folderCreationConfig`, `projectCreationConfig` | *the `targetResourceCreationConfig` block* | `CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig` |
| `ClouddeployCustomTargetTypeIncludeSkaffoldModules` | `git`, `googleCloudBuildRepo`, `googleCloudStorage` | `source` | `ClouddeployCustomTargetTypeSource` |
| `ColabNotebookExecutionVmImage` | `family`, `name` | `selector` | `ColabNotebookExecutionSelector` |
| `ComputeGlobalVmExtensionPolicyRolloutInput` | `name`, `predefinedRolloutPlan` | `plan` | `ComputeGlobalVmExtensionPolicyPlan` |
| `ComputeReservationSpecificReservation` | `instanceProperties`, `sourceInstanceTemplate` | `instanceSpec` | `ComputeReservationInstanceSpec` |
| `ContactCenterInsightsAssessmentRuleSampleRule` | `samplePercentage`, `sampleRow` | `amount` | `ContactCenterInsightsAssessmentRuleAmount` |
| `DataLossPreventionDiscoveryConfigTagFilters` | `namespacedTagKey`, `namespacedTagValue` | *the `tagFilters` block* | `DataLossPreventionDiscoveryConfigTagFilters` |
| `DatabaseMigrationServiceConnectionProfileAuthorizedNetworks` | `expireTime`, `ttl` | `expiration` | `DatabaseMigrationServiceConnectionProfileExpiration` |
| `DatabaseMigrationServiceConnectionProfileOracle` | `forwardSshConnectivity`, `privateConnectivity`, `staticServiceIpConnectivity` | `connectivity` | `DatabaseMigrationServiceConnectionProfileConnectivity` |
| `DatabaseMigrationServiceConnectionProfileForwardSshConnectivity` | `password`, `privateKey` | `credential` | `DatabaseMigrationServiceConnectionProfileCredential` |
| `DataplexDatascanData` | `entity`, `resource` | *the `data` block* | `DataplexDatascanData` |
| `DataplexDatascanExecutionIdentity` | `dataplexServiceAgent`, `serviceAccount`, `userCredential` | *the `executionIdentity` block* | `DataplexDatascanExecutionIdentity` |
| `DataplexDatascanTrigger` | `onDemand`, `oneTime`, `schedule` | *the `trigger` block* | `DataplexDatascanTrigger` |
| `DataprocBatchExecutionConfig` | `networkUri`, `subnetworkUri` | `network` | `DataprocBatchNetwork` |
| `DatastreamConnectionProfileForwardSshConnectivity` | `password`, `privateKey` | `credential` | `DatastreamConnectionProfileCredential` |
| `DatastreamStreamDestinationConfig` | `bigqueryDestinationConfig`, `gcsDestinationConfig` | `system` | `DatastreamStreamDestinationConfigSystem` |
| `DatastreamStreamBigqueryDestinationConfig` | `singleTargetDataset`, `sourceHierarchyDatasets` | `dataset` | `DatastreamStreamDataset` |
| `DatastreamStreamBigqueryDestinationConfig` | `appendOnly`, `merge` | `writeMode` | `DatastreamStreamWriteMode` |
| `DatastreamStreamGcsDestinationConfig` | `avroFileFormat`, `jsonFileFormat` | `fileFormat` | `DatastreamStreamFileFormat` |
| `DatastreamStreamSourceConfig` | `mongodbSourceConfig`, `mysqlSourceConfig`, `oracleSourceConfig`, `postgresqlSourceConfig`, `salesforceSourceConfig`, `spannerSourceConfig`, `sqlServerSourceConfig` | `system` | `DatastreamStreamSourceConfigSystem` |
| `DatastreamStreamMysqlSourceConfig` | `binaryLogPosition`, `gtid` | `cdcMethod` | `DatastreamStreamCdcMethod` |
| `DialogflowCxTestCaseTestConfig` | `flow`, `page` | `start` | `DialogflowCxTestCaseStart` |
| `DiscoveryEngineChatEngineConfig` | `agentCreationConfig`, `dialogflowAgentToLink` | `agent` | `DiscoveryEngineChatEngineAgent` |
| `GkeBackupBackupPlanBackupConfig` | `allNamespaces`, `selectedApplications`, `selectedNamespaceLabels`, `selectedNamespaces` | `scope` | `GkeBackupBackupPlanScope` |
| `GkeHubScopeRbacRoleBindingRole` | `customRole`, `predefinedRole` | *the `role` block* | `GkeHubScopeRbacRoleBindingRole` |
| `GkeonpremBareMetalClusterLoadBalancer` | `bgpLbConfig`, `manualLbConfig`, `metalLbConfig` | `lbConfig` | `GkeonpremBareMetalClusterLbConfig` |
| `GkeonpremVmwareAdminClusterLoadBalancer` | `f5Config`, `manualLbConfig`, `metalLbConfig` | `lbConfig` | `GkeonpremVmwareAdminClusterLbConfig` |
| `GkeonpremVmwareAdminClusterNetworkConfig` | `dhcpIpConfig`, `staticIpConfig` | `ipConfig` | `GkeonpremVmwareAdminClusterIpConfig` |
| `GkeonpremVmwareClusterLoadBalancer` | `f5Config`, `manualLbConfig`, `metalLbConfig` | `lbConfig` | `GkeonpremVmwareClusterLbConfig` |
| `GkeonpremVmwareClusterNetworkConfig` | `dhcpIpConfig`, `staticIpConfig` | `ipConfig` | `GkeonpremVmwareClusterIpConfig` |
| `GoogleAccessContextManagerAccessLevel` | `basic`, `custom` | `definition` | `AccessContextManagerAccessLevelDefinition` |
| `GoogleApigeeSecurityAction` | `expireTime`, `ttl` | `expiration` | `ApigeeSecurityActionExpiration` |
| `GoogleArtifactRegistryRepository` | `remoteRepositoryConfig`, `virtualRepositoryConfig` | `repositoryConfig` | `ArtifactRegistryRepositoryConfig` |
| `GoogleBigqueryAnalyticsHubListing` | `bigqueryDataset`, `pubsubTopic` | `source` | `BigqueryAnalyticsHubListingSource` |
| `GoogleBigqueryDatasetAccess` | `dataset`, `domain`, `groupByEmail`, `iamMember`, `routine`, `specialGroup`, `userByEmail`, `view` | `grantee` | `BigqueryDatasetAccessGrantee` |
| `GoogleChronicleParserExtension` | `cbnSnippet`, `dynamicParsing`, `fieldExtractors` | `definition` | `ChronicleParserExtensionDefinition` |
| `GoogleCloudbuildv2Connection` | `bitbucketCloudConfig`, `bitbucketDataCenterConfig`, `githubConfig`, `githubEnterpriseConfig`, `gitlabConfig` | `host` | `Cloudbuildv2ConnectionHost` |
| `GoogleClouddeployCustomTargetType` | `customActions`, `tasks` | `actions` | `ClouddeployCustomTargetTypeActions` |
| `GoogleComputeNodeTemplate` | `nodeType`, `nodeTypeFlexibility` | `nodeType` | `ComputeNodeTemplateNodeType` |
| `GoogleComputeRegionTargetHttpsProxy` | `certificateManagerCertificates`, `sslCertificates` | `certificates` | `ComputeRegionTargetHttpsProxyCertificates` |
| `GoogleComputeRegionUrlMap` | `defaultRouteAction`, `defaultUrlRedirect` | `defaultAction` | `ComputeRegionUrlMapDefaultAction` |
| `GoogleComputeTargetHttpsProxy` | `certificateManagerCertificates`, `sslCertificates` | `certificates` | `ComputeTargetHttpsProxyCertificates` |
| `GoogleComputeUrlMap` | `defaultRouteAction`, `defaultUrlRedirect` | `defaultAction` | `ComputeUrlMapDefaultAction` |
| `GoogleComputeVpnTunnel` | `peerExternalGateway`, `peerGcpGateway` | `peer` | `ComputeVpnTunnelPeer` |
| `GoogleDatabaseMigrationServiceMigrationJob` | `reverseSshConnectivity`, `staticIpConnectivity`, `vpcPeeringConnectivity` | `connectivity` | `DatabaseMigrationServiceMigrationJobConnectivity` |
| `GoogleDatastreamConnectionProfile` | `forwardSshConnectivity`, `privateConnectivity` | `connectivity` | `DatastreamConnectionProfileConnectivity` |
| `GoogleDialogflowCxSecuritySettings` | `retentionStrategy`, `retentionWindowDays` | `retention` | `DialogflowCxSecuritySettingsRetention` |
| `GoogleFirebaseAppHostingTraffic` | `rolloutPolicy`, `target` | `routing` | `FirebaseAppHostingTrafficRouting` |
| `GoogleHealthcarePipelineJob` | `backfillPipelineJob`, `mappingPipelineJob`, `reconciliationPipelineJob` | `task` | `HealthcarePipelineJobTask` |
| `GoogleLoggingSavedQuery` | `loggingQuery`, `opsAnalyticsQuery` | `definition` | `LoggingSavedQueryDefinition` |
| `GoogleMemorystoreInstance` | `gcsSource`, `managedBackupSource` | `source` | `MemorystoreInstanceSource` |
| `GoogleMonitoringSlo` | `calendarPeriod`, `rollingPeriodDays` | `period` | `MonitoringSloPeriod` |
| `GoogleNetworkConnectivityPolicyBasedRoute` | `interconnectAttachment`, `virtualMachine` | `scope` | `NetworkConnectivityPolicyBasedRouteScope` |
| `GoogleNetworkSecuritySecurityProfile` | `customInterceptProfile`, `customMirroringProfile`, `threatPreventionProfile`, `urlFilteringProfile` | `settings` | `NetworkSecuritySecurityProfileSettings` |
| `GoogleNetworkServicesGateway` | `allPorts`, `ports` | `ports` | `NetworkServicesGatewayPorts` |
| `GooglePrivatecaCertificate` | `config`, `pemCsr` | `request` | `PrivatecaCertificateRequest` |
| `GooglePubsubSubscription` | `bigqueryConfig`, `cloudStorageConfig`, `pushConfig` | `delivery` | `PubsubSubscriptionDelivery` |
| `GoogleSpannerInstancePartition` | `autoscalingConfig`, `nodeCount`, `processingUnits` | `capacity` | `SpannerInstancePartitionCapacity` |
| `GoogleVertexAiIndexEndpoint` | `network`, `privateServiceConnectConfig` | `connectivity` | `VertexAiIndexEndpointConnectivity` |
| `GoogleVertexAiRagCorpus` | `vectorDbConfig`, `vertexAiSearchConfig` | `backend` | `VertexAiRagCorpusBackend` |
| `GoogleVpcAccessConnector` | `maxInstances`, `maxThroughput` | `maxCapacity` | `VpcAccessConnectorMaxCapacity` |
| `GoogleVpcAccessConnector` | `minInstances`, `minThroughput` | `minCapacity` | `VpcAccessConnectorMinCapacity` |
| `HealthcarePipelineJobMappingPipelineJob` | `fhirStoreDestination`, `reconciliationDestination` | `destination` | `HealthcarePipelineJobDestination` |
| `IntegrationsAuthConfigDecryptedCredential` | `authToken`, `jwt`, `oauth2AuthorizationCode`, `oauth2ClientCredentials`, `oidcToken`, `serviceAccountCredentials`, `usernameAndPassword` | `secret` | `IntegrationsAuthConfigSecret` |
| `ModelArmorTemplateSdpSettings` | `advancedConfig`, `basicConfig` | *the `sdpSettings` block* | `ModelArmorTemplateSdpSettings` |
| `ModelArmorTemplateFilterVersionSelector` | `alias`, `version` | *the `filterVersionSelector` block* | `ModelArmorTemplateFilterVersionSelector` |
| `NetappVolumeRestoreParameters` | `sourceBackup`, `sourceSnapshot` | *the `restoreParameters` block* | `NetappVolumeRestoreParameters` |
| `NetworkServicesHttpRouteMatches` | `fullPathMatch`, `prefixMatch`, `regexMatch` | `match` | `NetworkServicesHttpRouteMatch` |
| `NetworkServicesHttpRouteHeaders` | `exactMatch`, `prefixMatch`, `presentMatch`, `rangeMatch`, `regexMatch`, `suffixMatch` | `match` | `NetworkServicesHttpRouteHeadersMatch` |
| `NetworkServicesHttpRouteQueryParameters` | `exactMatch`, `presentMatch`, `regexMatch` | `match` | `NetworkServicesHttpRouteQueryParametersMatch` |
| `OsConfigPatchDeploymentLinuxExecStepConfig` | `gcsObject`, `localPath` | `script` | `OsConfigPatchDeploymentLinuxExecStepConfigScript` |
| `OsConfigPatchDeploymentWindowsExecStepConfig` | `gcsObject`, `localPath` | `script` | `OsConfigPatchDeploymentWindowsExecStepConfigScript` |
| `OsConfigPatchDeploymentLinuxExecStepConfig` | `gcsObject`, `localPath` | `script` | `OsConfigPatchDeploymentLinuxExecStepConfigScript` |
| `OsConfigPatchDeploymentWindowsExecStepConfig` | `gcsObject`, `localPath` | `script` | `OsConfigPatchDeploymentWindowsExecStepConfigScript` |
| `OsConfigPatchDeploymentDisruptionBudget` | `fixed`, `percentage` | *the `disruptionBudget` block* | `OsConfigPatchDeploymentDisruptionBudget` |
| `PrivilegedAccessManagerEntitlementRequesterJustificationConfig` | `notMandatory`, `unstructured` | `requirement` | `PrivilegedAccessManagerEntitlementRequesterJustificationConfigRequirement` |
| `SpannerBackupScheduleEncryptionConfig` | `kmsKeyName`, `kmsKeyNames` | `kmsKeyName` | `SpannerBackupScheduleKmsKeyName` |
| `SpannerInstancePartitionAutoscalingLimits` | `maxNodes`, `maxProcessingUnits` | `maxCapacity` | `SpannerInstancePartitionMaxCapacity` |
| `SpannerInstancePartitionAutoscalingLimits` | `minNodes`, `minProcessingUnits` | `minCapacity` | `SpannerInstancePartitionMinCapacity` |
| `StorageControlFolderIntelligenceConfigFilter` | `excludedCloudStorageBuckets`, `includedCloudStorageBuckets` | `cloudStorageBuckets` | `StorageControlFolderIntelligenceConfigCloudStorageBuckets` |
| `StorageControlFolderIntelligenceConfigFilter` | `excludedCloudStorageLocations`, `includedCloudStorageLocations` | `cloudStorageLocations` | `StorageControlFolderIntelligenceConfigCloudStorageLocations` |
| `StorageControlOrganizationIntelligenceConfigFilter` | `excludedCloudStorageBuckets`, `includedCloudStorageBuckets` | `cloudStorageBuckets` | `StorageControlOrganizationIntelligenceConfigCloudStorageBuckets` |
| `StorageControlOrganizationIntelligenceConfigFilter` | `excludedCloudStorageLocations`, `includedCloudStorageLocations` | `cloudStorageLocations` | `StorageControlOrganizationIntelligenceConfigCloudStorageLocations` |
| `StorageControlProjectIntelligenceConfigFilter` | `excludedCloudStorageBuckets`, `includedCloudStorageBuckets` | `cloudStorageBuckets` | `StorageControlProjectIntelligenceConfigCloudStorageBuckets` |
| `StorageControlProjectIntelligenceConfigFilter` | `excludedCloudStorageLocations`, `includedCloudStorageLocations` | `cloudStorageLocations` | `StorageControlProjectIntelligenceConfigCloudStorageLocations` |
| `VertexAiFeaturestoreOnlineServingConfig` | `fixedNodeCount`, `scaling` | *the `onlineServingConfig` block* | `VertexAiFeaturestoreOnlineServingConfig` |
| `VertexAiIndexAlgorithmConfig` | `bruteForceConfig`, `treeAhConfig` | *the `algorithmConfig` block* | `VertexAiIndexAlgorithmConfig` |
| `VertexAiRagCorpusVectorDbConfig` | `pinecone`, `ragManagedDb`, `vertexVectorSearch` | `backend` | `VertexAiRagCorpusVectorDbConfigBackend` |
| `VertexAiRagCorpusApiKeyConfig` | `apiKeySecretVersion`, `apiKeyString` | *the `apiKeyConfig` block* | `VertexAiRagCorpusApiKeyConfig` |
| `VertexAiRagCorpusRagManagedDb` | `ann`, `knn` | *the `ragManagedDb` block* | `VertexAiRagCorpusRagManagedDb` |
| `VertexAiReasoningEngineMemoryTopics` | `customMemoryTopic`, `managedMemoryTopic` | *the `memoryTopics` block* | `VertexAiReasoningEngineMemoryTopics` |
| `VertexAiReasoningEngineTtlConfig` | `defaultTtl`, `granularTtlConfig` | `policy` | `VertexAiReasoningEnginePolicy` |
| `VertexAiReasoningEngineSpec` | `containerSpec`, `sourceCodeSpec` | `deployment` | `VertexAiReasoningEngineDeployment` |
| `VertexAiReasoningEngineSourceCodeSpec` | `imageSpec`, `pythonSpec` | `runtime` | `VertexAiReasoningEngineRuntime` |
| `WorkbenchInstanceGceSetup` | `containerImage`, `vmImage` | `image` | `WorkbenchInstanceImage` |

</details>

<details><summary><code>google_beta</code> (6 groups)</summary>

| Class | Member arguments | Sealed argument | Sealed type |
|---|---|---|---|
| `GoogleApiGatewayApiConfig` | `grpcServices`, `openapiDocuments` | `spec` | `ApiGatewayApiConfigSpec` |
| `GoogleComputeRegionNetworkPolicyTrafficClassificationRule` | `targetSecureTags`, `targetServiceAccounts` | `target` | `ComputeRegionNetworkPolicyTrafficClassificationRuleTarget` |
| `GoogleFirebaseHostingChannel` | `expireTime`, `ttl` | `expiration` | `FirebaseHostingChannelExpiration` |
| `GoogleTpuV2Vm` | `acceleratorConfig`, `acceleratorType` | `accelerator` | `TpuV2VmAccelerator` |
| `GoogleTpuV2Vm` | `networkConfig`, `networkConfigs` | `network` | `TpuV2VmNetwork` |
| `PrivilegedAccessManagerSettingsEmailNotificationSettings` | `customNotificationBehavior`, `disableAllNotifications` | *the `emailNotificationSettings` block* | `PrivilegedAccessManagerSettingsEmailNotificationSettings` |

</details>

<details><summary><code>aws</code> (232 groups)</summary>

| Class | Member arguments | Sealed argument | Sealed type |
|---|---|---|---|
| `AccessanalyzerAnalyzerConfiguration` | `internalAccess`, `unusedAccess` | *the `configuration` block* | `AccessanalyzerAnalyzerConfiguration` |
| `AppautoscalingPolicyTargetTrackingScalingPolicyConfiguration` | `customizedMetricSpecification`, `predefinedMetricSpecification` | `metricSpecification` | `AppautoscalingPolicyTargetTrackingScalingPolicyConfigurationMetricSpecification` |
| `AppmeshVirtualNodeServiceDiscovery` | `awsCloudMap`, `dns` | *the `serviceDiscovery` block* | `AppmeshVirtualNodeServiceDiscovery` |
| `AppmeshVirtualServiceProvider` | `virtualNode`, `virtualRouter` | *the `provider` block* | `AppmeshVirtualServiceProvider` |
| `AutoscalingGroupCapacityReservationTarget` | `capacityReservationIds`, `capacityReservationResourceGroupArns` | *the `capacityReservationTarget` block* | `AutoscalingGroupCapacityReservationTarget` |
| `AutoscalingGroupLaunchTemplate` | `id`, `name` | `identifier` | `AutoscalingGroupIdentifier` |
| `AutoscalingPolicyPredictiveScalingConfigurationMetricSpecification` | `customizedScalingMetricSpecification`, `predefinedScalingMetricSpecification` | `scalingMetricSpecification` | `AutoscalingPolicyScalingMetricSpecification` |
| `AutoscalingPolicyTargetTrackingConfiguration` | `customizedMetricSpecification`, `predefinedMetricSpecification` | `metricSpecification` | `AutoscalingPolicyTargetTrackingConfigurationMetricSpecification` |
| `AutoscalingplansScalingPlanApplicationSource` | `cloudformationStackArn`, `tagFilter` | `selector` | `AutoscalingplansScalingPlanApplicationSourceSelector` |
| `AwsAlb` | `name`, `namePrefix` | `name` | `AlbName` |
| `AwsAlbTargetGroup` | `name`, `namePrefix` | `name` | `AlbTargetGroupName` |
| `AwsAppsyncResolver` | `dataSource`, `pipelineConfig` | `backend` | `AppsyncResolverBackend` |
| `AwsArczonalshiftZonalAutoshiftConfiguration` | `allowedWindows`, `blockedWindows` | `windows` | `ArczonalshiftZonalAutoshiftConfigurationWindows` |
| `AwsAutoscalingGroup` | `name`, `namePrefix` | `name` | `AutoscalingGroupName` |
| `AwsAutoscalingGroup` | `availabilityZones`, `vpcZoneIdentifier` | `placement` | `AutoscalingGroupPlacement` |
| `AwsAutoscalingPolicy` | `scalingAdjustment`, `stepAdjustment` | `adjustment` | `AutoscalingPolicyAdjustment` |
| `AwsBatchComputeEnvironment` | `name`, `namePrefix` | `name` | `BatchComputeEnvironmentName` |
| `AwsBatchJobDefinition` | `containerProperties`, `ecsProperties`, `eksProperties`, `nodeProperties` | `properties` | `BatchJobDefinitionProperties` |
| `AwsBedrockagentAgentActionGroup` | `description`, `parentActionGroupSignature` | `definition` | `BedrockagentAgentActionGroupDefinition` |
| `AwsBudgetsBudget` | `costFilter`, `filterExpression` | `scope` | `BudgetsBudgetScope` |
| `AwsBudgetsBudget` | `costTypes`, `metrics` | `measure` | `BudgetsBudgetMeasure` |
| `AwsBudgetsBudget` | `name`, `namePrefix` | `name` | `BudgetsBudgetName` |
| `AwsCeAnomalyMonitor` | `monitorDimension`, `monitorSpecification` | `scope` | `CeAnomalyMonitorScope` |
| `AwsCloudformationStackInstances` | `accounts`, `deploymentTargets` | `targets` | `CloudformationStackInstancesTargets` |
| `AwsCloudformationStackSet` | `templateBody`, `templateUrl` | `template` | `CloudformationStackSetTemplate` |
| `AwsCloudformationStackSetInstance` | `region`, `stackSetInstanceRegion` | `targetRegion` | `CloudformationStackSetInstanceTargetRegion` |
| `AwsCloudformationStackSetInstance` | `accountId`, `deploymentTargets` | `target` | `CloudformationStackSetInstanceTarget` |
| `AwsCloudfrontPublicKey` | `name`, `namePrefix` | `name` | `CloudfrontPublicKeyName` |
| `AwsCloudtrail` | `advancedEventSelector`, `eventSelector` | `selectors` | `CloudtrailSelectors` |
| `AwsCloudwatchEventRule` | `name`, `namePrefix` | `name` | `CloudwatchEventRuleName` |
| `AwsCloudwatchEventRule` | `isEnabled`, `state` | `status` | `CloudwatchEventRuleStatus` |
| `AwsCloudwatchEventTarget` | `input`, `inputPath`, `inputTransformer` | `input` | `CloudwatchEventTargetInput` |
| `AwsCloudwatchLogGroup` | `name`, `namePrefix` | `name` | `CloudwatchLogGroupName` |
| `AwsCloudwatchMetricAlarm` | `extendedStatistic`, `statistic` | `aggregation` | `CloudwatchMetricAlarmAggregation` |
| `AwsCloudwatchMetricAlarm` | `threshold`, `thresholdMetricId` | `threshold` | `CloudwatchMetricAlarmThreshold` |
| `AwsCloudwatchMetricStream` | `excludeFilter`, `includeFilter` | `filter` | `CloudwatchMetricStreamFilter` |
| `AwsCloudwatchMetricStream` | `name`, `namePrefix` | `name` | `CloudwatchMetricStreamName` |
| `AwsCodebuildWebhook` | `branchFilter`, `filterGroup` | `trigger` | `CodebuildWebhookTrigger` |
| `AwsCodeconnectionsConnection` | `hostArn`, `providerType` | `host` | `CodeconnectionsConnectionHost` |
| `AwsCodestarconnectionsConnection` | `hostArn`, `providerType` | `host` | `CodestarconnectionsConnectionHost` |
| `AwsCognitoUser` | `password`, `temporaryPassword` | `password` | `CognitoUserPassword` |
| `AwsCognitoUserPool` | `aliasAttributes`, `usernameAttributes` | `signInAttributes` | `CognitoUserPoolSignInAttributes` |
| `AwsComprehendDocumentClassifier` | `versionName`, `versionNamePrefix` | `versionName` | `ComprehendDocumentClassifierVersionName` |
| `AwsComprehendEntityRecognizer` | `versionName`, `versionNamePrefix` | `versionName` | `ComprehendEntityRecognizerVersionName` |
| `AwsConfigConfigurationAggregator` | `accountAggregationSource`, `organizationAggregationSource` | `aggregationSource` | `ConfigConfigurationAggregatorAggregationSource` |
| `AwsConfigOrganizationConformancePack` | `templateBody`, `templateS3Uri` | `template` | `ConfigOrganizationConformancePackTemplate` |
| `AwsConnectContactFlow` | `content`, `filename` | `content` | `ConnectContactFlowContent` |
| `AwsConnectContactFlowModule` | `content`, `filename` | `content` | `ConnectContactFlowModuleContent` |
| `AwsCustomerGateway` | `bgpAsn`, `bgpAsnExtended` | `bgpAsn` | `CustomerGatewayBgpAsn` |
| `AwsDatasyncLocationHdfs` | `kerberosKeytab`, `kerberosKeytabBase64` | `kerberosKeytab` | `DatasyncLocationHdfsKerberosKeytab` |
| `AwsDatasyncLocationHdfs` | `kerberosKrb5Conf`, `kerberosKrb5ConfBase64` | `kerberosKrb5Conf` | `DatasyncLocationHdfsKerberosKrb5Conf` |
| `AwsDbEventSubscription` | `name`, `namePrefix` | `name` | `DbEventSubscriptionName` |
| `AwsDbInstance` | `identifier`, `identifierPrefix` | `identifier` | `DbInstanceIdentifier` |
| `AwsDbInstance` | `manageMasterUserPassword`, `password`, `passwordWo` | `password` | `DbInstancePassword` |
| `AwsDbOptionGroup` | `name`, `namePrefix` | `name` | `DbOptionGroupName` |
| `AwsDbParameterGroup` | `name`, `namePrefix` | `name` | `DbParameterGroupName` |
| `AwsDbSubnetGroup` | `name`, `namePrefix` | `name` | `DbSubnetGroupName` |
| `AwsDmsReplicationTask` | `cdcStartPosition`, `cdcStartTime` | `cdcStart` | `DmsReplicationTaskCdcStart` |
| `AwsDocdbCluster` | `clusterIdentifier`, `clusterIdentifierPrefix` | `clusterIdentifier` | `DocdbClusterIdentifier` |
| `AwsDocdbCluster` | `manageMasterUserPassword`, `masterPassword`, `masterPasswordWo` | `masterPassword` | `DocdbClusterMasterPassword` |
| `AwsDocdbCluster` | `restoreToPointInTime`, `snapshotIdentifier` | `restoreSource` | `DocdbClusterRestoreSource` |
| `AwsDocdbClusterInstance` | `identifier`, `identifierPrefix` | `identifier` | `DocdbClusterInstanceIdentifier` |
| `AwsDocdbClusterParameterGroup` | `name`, `namePrefix` | `name` | `DocdbClusterParameterGroupName` |
| `AwsDocdbEventSubscription` | `name`, `namePrefix` | `name` | `DocdbEventSubscriptionName` |
| `AwsDocdbGlobalCluster` | `engine`, `sourceDbClusterIdentifier` | `source` | `DocdbGlobalClusterSource` |
| `AwsDocdbSubnetGroup` | `name`, `namePrefix` | `name` | `DocdbSubnetGroupName` |
| `AwsDynamodbTable` | `importTable`, `restoreBackupArn`, `restoreSourceName`, `restoreSourceTableArn` | `source` | `DynamodbTableSource` |
| `AwsEc2SecondarySubnet` | `availabilityZone`, `availabilityZoneId` | `availabilityZone` | `Ec2SecondarySubnetAvailabilityZone` |
| `AwsEcsTaskSet` | `capacityProviderStrategy`, `launchType` | `compute` | `EcsTaskSetCompute` |
| `AwsEksNodeGroup` | `nodeGroupName`, `nodeGroupNamePrefix` | `nodeGroupName` | `EksNodeGroupName` |
| `AwsElasticBeanstalkEnvironment` | `platformArn`, `solutionStackName`, `templateName` | `platform` | `ElasticBeanstalkEnvironmentPlatform` |
| `AwsElasticacheReplicationGroup` | `authToken`, `authTokenWo`, `userGroupIds` | `auth` | `ElasticacheReplicationGroupAuth` |
| `AwsElasticacheReplicationGroup` | `nodeGroupConfiguration`, `preferredCacheClusterAzs` | `topology` | `ElasticacheReplicationGroupTopology` |
| `AwsElb` | `name`, `namePrefix` | `name` | `ElbName` |
| `AwsEmrCluster` | `configurations`, `configurationsJson` | `configurations` | `EmrClusterConfigurations` |
| `AwsEmrSecurityConfiguration` | `name`, `namePrefix` | `name` | `EmrSecurityConfigurationName` |
| `AwsFmsPolicy` | `resourceType`, `resourceTypeList` | `resourceType` | `FmsPolicyResourceType` |
| `AwsFsxWindowsFileSystem` | `activeDirectoryId`, `selfManagedActiveDirectory` | `activeDirectory` | `FsxWindowsFileSystemActiveDirectory` |
| `AwsGlueClassifier` | `csvClassifier`, `grokClassifier`, `jsonClassifier`, `xmlClassifier` | `format` | `GlueClassifierFormat` |
| `AwsGlueDevEndpoint` | `publicKey`, `publicKeys` | `publicKey` | `GlueDevEndpointPublicKey` |
| `AwsIamGroupPolicy` | `name`, `namePrefix` | `name` | `IamGroupPolicyName` |
| `AwsIamInstanceProfile` | `name`, `namePrefix` | `name` | `IamInstanceProfileName` |
| `AwsIamPolicy` | `name`, `namePrefix` | `name` | `IamPolicyName` |
| `AwsIamRole` | `name`, `namePrefix` | `name` | `IamRoleName` |
| `AwsIamRolePolicy` | `name`, `namePrefix` | `name` | `IamRolePolicyName` |
| `AwsIamServerCertificate` | `name`, `namePrefix` | `name` | `IamServerCertificateName` |
| `AwsIamUserPolicy` | `name`, `namePrefix` | `name` | `IamUserPolicyName` |
| `AwsInstance` | `hostResourceGroupArn`, `placementGroup` | `placement` | `InstancePlacement` |
| `AwsInstance` | `userData`, `userDataBase64` | `userData` | `InstanceUserData` |
| `AwsKeyPair` | `keyName`, `keyNamePrefix` | `keyName` | `KeyPairKeyName` |
| `AwsKinesisFirehoseDeliveryStream` | `kinesisSourceConfiguration`, `mskSourceConfiguration`, `serverSideEncryption` | `source` | `KinesisFirehoseDeliveryStreamSource` |
| `AwsKinesisStream` | `shardCount`, `warmThroughputMibPs` | `capacity` | `KinesisStreamCapacity` |
| `AwsKmsAlias` | `name`, `namePrefix` | `name` | `KmsAliasName` |
| `AwsLambdaEventSourceMapping` | `amazonManagedKafkaEventSourceConfig`, `selfManagedKafkaEventSourceConfig` | `managedKafkaEventSourceConfig` | `LambdaEventSourceMappingManagedKafkaEventSourceConfig` |
| `AwsLambdaPermission` | `statementId`, `statementIdPrefix` | `statementId` | `LambdaPermissionStatementId` |
| `AwsLaunchConfiguration` | `name`, `namePrefix` | `name` | `LaunchConfigurationName` |
| `AwsLaunchConfiguration` | `userData`, `userDataBase64` | `userData` | `LaunchConfigurationUserData` |
| `AwsLaunchTemplate` | `defaultVersion`, `updateDefaultVersion` | `defaultVersion` | `LaunchTemplateDefaultVersion` |
| `AwsLaunchTemplate` | `instanceRequirements`, `instanceType` | `instance` | `LaunchTemplateInstance` |
| `AwsLaunchTemplate` | `name`, `namePrefix` | `name` | `LaunchTemplateName` |
| `AwsLaunchTemplate` | `securityGroupNames`, `vpcSecurityGroupIds` | `securityGroups` | `LaunchTemplateSecurityGroups` |
| `AwsLb` | `name`, `namePrefix` | `name` | `LbName` |
| `AwsLbTargetGroup` | `name`, `namePrefix` | `name` | `LbTargetGroupName` |
| `AwsLbTrustStore` | `name`, `namePrefix` | `name` | `LbTrustStoreName` |
| `AwsLexIntent` | `conclusionStatement`, `followUpPrompt` | `closing` | `LexIntentClosing` |
| `AwsLightsailKeyPair` | `name`, `namePrefix` | `name` | `LightsailKeyPairName` |
| `AwsMacie2ClassificationJob` | `name`, `namePrefix` | `name` | `Macie2ClassificationJobName` |
| `AwsMacie2CustomDataIdentifier` | `name`, `namePrefix` | `name` | `Macie2CustomDataIdentifierName` |
| `AwsMacie2FindingsFilter` | `name`, `namePrefix` | `name` | `Macie2FindingsFilterName` |
| `AwsMemorydbAcl` | `name`, `namePrefix` | `name` | `MemorydbAclName` |
| `AwsMemorydbCluster` | `name`, `namePrefix` | `name` | `MemorydbClusterName` |
| `AwsMemorydbCluster` | `snapshotArns`, `snapshotName` | `snapshot` | `MemorydbClusterSnapshot` |
| `AwsMemorydbParameterGroup` | `name`, `namePrefix` | `name` | `MemorydbParameterGroupName` |
| `AwsMemorydbSnapshot` | `name`, `namePrefix` | `name` | `MemorydbSnapshotName` |
| `AwsMemorydbSubnetGroup` | `name`, `namePrefix` | `name` | `MemorydbSubnetGroupName` |
| `AwsNatGateway` | `secondaryPrivateIpAddressCount`, `secondaryPrivateIpAddresses` | `secondaryPrivateIpAddress` | `NatGatewaySecondaryPrivateIpAddress` |
| `AwsNeptuneCluster` | `clusterIdentifier`, `clusterIdentifierPrefix` | `clusterIdentifier` | `NeptuneClusterIdentifier` |
| `AwsNeptuneClusterInstance` | `identifier`, `identifierPrefix` | `identifier` | `NeptuneClusterInstanceIdentifier` |
| `AwsNeptuneClusterParameterGroup` | `name`, `namePrefix` | `name` | `NeptuneClusterParameterGroupName` |
| `AwsNeptuneEventSubscription` | `name`, `namePrefix` | `name` | `NeptuneEventSubscriptionName` |
| `AwsNeptuneParameterGroup` | `name`, `namePrefix` | `name` | `NeptuneParameterGroupName` |
| `AwsNeptuneSubnetGroup` | `name`, `namePrefix` | `name` | `NeptuneSubnetGroupName` |
| `AwsNeptunegraphGraph` | `graphName`, `graphNamePrefix` | `graphName` | `NeptunegraphGraphName` |
| `AwsNetworkInterface` | `ipv4PrefixCount`, `ipv4Prefixes` | `ipv4Prefix` | `NetworkInterfaceIpv4Prefix` |
| `AwsNetworkInterface` | `ipv6AddressCount`, `ipv6AddressList`, `ipv6Addresses` | `ipv6Address` | `NetworkInterfaceIpv6Address` |
| `AwsNetworkInterface` | `ipv6PrefixCount`, `ipv6Prefixes` | `ipv6Prefix` | `NetworkInterfaceIpv6Prefix` |
| `AwsNetworkmanagerCoreNetwork` | `basePolicyDocument`, `basePolicyRegions` | `basePolicy` | `NetworkmanagerCoreNetworkBasePolicy` |
| `AwsPinpointApp` | `name`, `namePrefix` | `name` | `PinpointAppName` |
| `AwsPipesPipe` | `name`, `namePrefix` | `name` | `PipesPipeName` |
| `AwsRbinRule` | `excludeResourceTags`, `resourceTags` | `tagFilter` | `RbinRuleTagFilter` |
| `AwsRdsCluster` | `clusterIdentifier`, `clusterIdentifierPrefix` | `clusterIdentifier` | `RdsClusterIdentifier` |
| `AwsRdsCluster` | `manageMasterUserPassword`, `masterPassword`, `masterPasswordWo` | `masterPassword` | `RdsClusterMasterPassword` |
| `AwsRdsClusterEndpoint` | `excludedMembers`, `staticMembers` | `members` | `RdsClusterEndpointMembers` |
| `AwsRdsClusterInstance` | `identifier`, `identifierPrefix` | `identifier` | `RdsClusterInstanceIdentifier` |
| `AwsRdsClusterParameterGroup` | `name`, `namePrefix` | `name` | `RdsClusterParameterGroupName` |
| `AwsRdsCustomDbEngineVersion` | `filename`, `manifest` | `manifest` | `RdsCustomDbEngineVersionManifest` |
| `AwsRedshiftCluster` | `manageMasterPassword`, `masterPassword`, `masterPasswordWo` | `masterPassword` | `RedshiftClusterMasterPassword` |
| `AwsRedshiftCluster` | `snapshotArn`, `snapshotIdentifier` | `snapshot` | `RedshiftClusterSnapshot` |
| `AwsRedshiftSnapshotSchedule` | `identifier`, `identifierPrefix` | `identifier` | `RedshiftSnapshotScheduleIdentifier` |
| `AwsRedshiftserverlessNamespace` | `adminUserPassword`, `adminUserPasswordWo`, `manageAdminPassword` | `adminPassword` | `RedshiftserverlessNamespaceAdminPassword` |
| `AwsRoute` | `carrierGatewayId`, `destinationIpv6CidrBlock` | `carrierIpv6` | `RouteCarrierIpv6` |
| `AwsRoute` | `destinationCidrBlock`, `egressOnlyGatewayId` | `ipv4Egress` | `RouteIpv4Egress` |
| `AwsRoute` | `destinationPrefixListId`, `vpcEndpointId` | `prefixListEndpoint` | `RoutePrefixListEndpoint` |
| `AwsRoute53Record` | `cidrRoutingPolicy`, `failoverRoutingPolicy`, `geolocationRoutingPolicy`, `geoproximityRoutingPolicy`, `latencyRoutingPolicy`, `multivalueAnswerRoutingPolicy`, `weightedRoutingPolicy` | `routingPolicy` | `Route53RecordRoutingPolicy` |
| `AwsRoute53Zone` | `delegationSetId`, `vpc` | `visibility` | `Route53ZoneVisibility` |
| `AwsS3Bucket` | `acl`, `grant` | `access` | `S3BucketAccess` |
| `AwsS3Bucket` | `bucket`, `bucketPrefix` | `name` | `S3BucketName` |
| `AwsS3BucketObject` | `content`, `contentBase64`, `source` | `body` | `S3BucketObjectBody` |
| `AwsS3BucketObject` | `etag`, `kmsKeyId` | `integrity` | `S3BucketObjectIntegrity` |
| `AwsS3Object` | `content`, `contentBase64`, `source` | `body` | `S3ObjectBody` |
| `AwsS3Object` | `etag`, `kmsKeyId` | `integrity` | `S3ObjectIntegrity` |
| `AwsS3ObjectCopy` | `acl`, `grant` | `access` | `S3ObjectCopyAccess` |
| `AwsSagemakerEndpointConfiguration` | `name`, `namePrefix` | `name` | `SagemakerEndpointConfigurationName` |
| `AwsSchedulerSchedule` | `name`, `namePrefix` | `name` | `SchedulerScheduleName` |
| `AwsSchedulerScheduleGroup` | `name`, `namePrefix` | `name` | `SchedulerScheduleGroupName` |
| `AwsSecretsmanagerSecret` | `name`, `namePrefix` | `name` | `SecretsmanagerSecretName` |
| `AwsSecretsmanagerSecretVersion` | `secretBinary`, `secretString`, `secretStringWo` | `secret` | `SecretsmanagerSecretVersionSecret` |
| `AwsSecurityGroup` | `name`, `namePrefix` | `name` | `SecurityGroupName` |
| `AwsServicecatalogProvisionedProduct` | `pathId`, `pathName` | `path` | `ServicecatalogProvisionedProductPath` |
| `AwsSesEventDestination` | `cloudwatchDestination`, `kinesisDestination`, `snsDestination` | `target` | `SesEventDestinationTarget` |
| `AwsSfnStateMachine` | `name`, `namePrefix` | `name` | `SfnStateMachineName` |
| `AwsShieldProtectionGroup` | `members`, `resourceType` | `scope` | `ShieldProtectionGroupScope` |
| `AwsSignerSigningProfile` | `name`, `namePrefix` | `name` | `SignerSigningProfileName` |
| `AwsSignerSigningProfilePermission` | `statementId`, `statementIdPrefix` | `statementId` | `SignerSigningProfilePermissionStatementId` |
| `AwsSpotInstanceRequest` | `hostResourceGroupArn`, `placementGroup`, `placementGroupId` | `placement` | `SpotInstanceRequestPlacement` |
| `AwsSpotInstanceRequest` | `userData`, `userDataBase64` | `userData` | `SpotInstanceRequestUserData` |
| `AwsSubnet` | `availabilityZone`, `availabilityZoneId` | `availabilityZone` | `SubnetAvailabilityZone` |
| `AwsSubnet` | `ipv6CidrBlock`, `ipv6NetmaskLength` | `ipv6` | `SubnetIpv6` |
| `AwsSwfDomain` | `name`, `namePrefix` | `name` | `SwfDomainName` |
| `AwsVpc` | `cidrBlock`, `ipv4NetmaskLength` | `ipv4Cidr` | `VpcIpv4Cidr` |
| `AwsVpcEndpoint` | `resourceConfigurationArn`, `serviceName`, `serviceNetworkArn` | `service` | `VpcEndpointService` |
| `AwsVpcIpamPoolCidr` | `cidr`, `netmaskLength` | `range` | `VpcIpamPoolCidrRange` |
| `AwsVpcIpamPoolCidrAllocation` | `cidr`, `netmaskLength` | `cidr` | `VpcIpamPoolCidrAllocationCidr` |
| `AwsWafv2IpSet` | `name`, `namePrefix` | `name` | `Wafv2IpSetName` |
| `AwsWafv2RegexPatternSet` | `name`, `namePrefix` | `name` | `Wafv2RegexPatternSetName` |
| `AwsWafv2RuleGroup` | `name`, `namePrefix` | `name` | `Wafv2RuleGroupName` |
| `AwsWafv2RuleGroup` | `rule`, `rulesJson` | `rules` | `Wafv2RuleGroupRules` |
| `AwsWafv2WebAcl` | `name`, `namePrefix` | `name` | `Wafv2WebAclName` |
| `AwsWafv2WebAclRule` | `action`, `overrideAction` | `behavior` | `Wafv2WebAclRuleBehavior` |
| `BatchComputeEnvironmentLaunchTemplate` | `launchTemplateId`, `launchTemplateName` | `identifier` | `BatchComputeEnvironmentIdentifier` |
| `BedrockagentAgentActionGroupApiSchema` | `payload`, `s3` | *the `apiSchema` block* | `BedrockagentAgentActionGroupApiSchema` |
| `BedrockagentDataSourceChunkingConfiguration` | `fixedSizeChunkingConfiguration`, `hierarchicalChunkingConfiguration`, `semanticChunkingConfiguration` | `strategy` | `BedrockagentDataSourceStrategy` |
| `BedrockagentcoreOauth2CredentialProviderMicrosoftOauth2ProviderConfig` | `tenantId`, `tenantIdWo` | `tenantId` | `BedrockagentcoreOauth2CredentialProviderTenantId` |
| `CloudformationStackInstancesOperationPreferences` | `failureToleranceCount`, `failureTolerancePercentage` | `failureTolerance` | `CloudformationStackInstancesFailureTolerance` |
| `CloudformationStackInstancesOperationPreferences` | `maxConcurrentCount`, `maxConcurrentPercentage` | `maxConcurrent` | `CloudformationStackInstancesMaxConcurrent` |
| `CloudformationStackSetInstanceOperationPreferences` | `failureToleranceCount`, `failureTolerancePercentage` | `failureTolerance` | `CloudformationStackSetInstanceFailureTolerance` |
| `CloudformationStackSetInstanceOperationPreferences` | `maxConcurrentCount`, `maxConcurrentPercentage` | `maxConcurrent` | `CloudformationStackSetInstanceMaxConcurrent` |
| `CloudformationStackSetOperationPreferences` | `failureToleranceCount`, `failureTolerancePercentage` | `failureTolerance` | `CloudformationStackSetFailureTolerance` |
| `CloudformationStackSetOperationPreferences` | `maxConcurrentCount`, `maxConcurrentPercentage` | `maxConcurrent` | `CloudformationStackSetMaxConcurrent` |
| `CodedeployDeploymentConfigTrafficRoutingConfig` | `timeBasedCanary`, `timeBasedLinear` | `timeBased` | `CodedeployDeploymentConfigTimeBased` |
| `ComputeoptimizerRecommendationPreferencesPreferredResource` | `excludeList`, `includeList` | `filter` | `ComputeoptimizerRecommendationPreferencesFilter` |
| `DbInstanceRestoreToPointInTime` | `restoreTime`, `useLatestRestorableTime` | `target` | `DbInstanceTarget` |
| `DocdbClusterRestoreToPointInTime` | `restoreToTime`, `useLatestRestorableTime` | `target` | `DocdbClusterTarget` |
| `Ec2ClientVpnEndpointTransitGatewayConfiguration` | `availabilityZoneIds`, `availabilityZones` | `availabilityZone` | `Ec2ClientVpnEndpointAvailabilityZone` |
| `EksNodeGroupLaunchTemplate` | `id`, `name` | `identifier` | `EksNodeGroupIdentifier` |
| `EksNodeGroupNodeRepairConfig` | `maxParallelNodesRepairedCount`, `maxParallelNodesRepairedPercentage` | `maxParallelNodesRepaired` | `EksNodeGroupMaxParallelNodesRepaired` |
| `EksNodeGroupNodeRepairConfig` | `maxUnhealthyNodeThresholdCount`, `maxUnhealthyNodeThresholdPercentage` | `maxUnhealthyNodeThreshold` | `EksNodeGroupMaxUnhealthyNodeThreshold` |
| `EmrClusterEc2Attributes` | `subnetId`, `subnetIds` | `subnet` | `EmrClusterSubnet` |
| `EvidentlyProjectDataDelivery` | `cloudwatchLogs`, `s3Destination` | *the `dataDelivery` block* | `EvidentlyProjectDataDelivery` |
| `GameliftGameServerGroupLaunchTemplate` | `id`, `name` | `identifier` | `GameliftGameServerGroupIdentifier` |
| `ImagebuilderInfrastructureConfigurationPlacement` | `hostId`, `hostResourceGroupArn` | `host` | `ImagebuilderInfrastructureConfigurationHost` |
| `InstanceCapacityReservationTarget` | `capacityReservationId`, `capacityReservationResourceGroupArn` | *the `capacityReservationTarget` block* | `InstanceCapacityReservationTarget` |
| `KinesisFirehoseDeliveryStreamElasticsearchConfiguration` | `clusterEndpoint`, `domainArn` | `domain` | `KinesisFirehoseDeliveryStreamElasticsearchConfigurationDomain` |
| `KinesisFirehoseDeliveryStreamDeserializer` | `hiveJsonSerDe`, `openXJsonSerDe` | `jsonSerDe` | `KinesisFirehoseDeliveryStreamDeserializerJsonSerDe` |
| `KinesisFirehoseDeliveryStreamSerializer` | `orcSerDe`, `parquetSerDe` | `serDe` | `KinesisFirehoseDeliveryStreamSerializerSerDe` |
| `KinesisFirehoseDeliveryStreamOpensearchConfiguration` | `clusterEndpoint`, `domainArn` | `domain` | `KinesisFirehoseDeliveryStreamOpensearchConfigurationDomain` |
| `Kinesisanalyticsv2ApplicationCodeContent` | `s3ContentLocation`, `textContent` | *the `codeContent` block* | `Kinesisanalyticsv2ApplicationCodeContent` |
| `LaunchTemplateCapacityReservationTarget` | `capacityReservationId`, `capacityReservationResourceGroupArn` | *the `capacityReservationTarget` block* | `LaunchTemplateCapacityReservationTarget` |
| `LaunchTemplateIamInstanceProfile` | `arn`, `name` | *the `iamInstanceProfile` block* | `LaunchTemplateIamInstanceProfile` |
| `LaunchTemplateInstanceRequirements` | `allowedInstanceTypes`, `excludedInstanceTypes` | `instanceTypes` | `LaunchTemplateInstanceTypes` |
| `LaunchTemplateInstanceRequirements` | `maxSpotPriceAsPercentageOfOptimalOnDemandPrice`, `spotMaxPricePercentageOverLowestPrice` | `price` | `LaunchTemplatePrice` |
| `LaunchTemplatePlacement` | `groupId`, `groupName` | `group` | `LaunchTemplateGroup` |
| `LaunchTemplatePlacement` | `hostId`, `hostResourceGroupArn` | `host` | `LaunchTemplateHost` |
| `Macie2ClassificationJobS3JobDefinition` | `bucketCriteria`, `bucketDefinitions` | `bucket` | `Macie2ClassificationJobBucket` |
| `Macie2ClassificationJobScheduleFrequency` | `dailySchedule`, `monthlySchedule`, `weeklySchedule` | *the `scheduleFrequency` block* | `Macie2ClassificationJobScheduleFrequency` |
| `NetworkmanagerDeviceAwsLocation` | `subnetArn`, `zone` | *the `awsLocation` block* | `NetworkmanagerDeviceAwsLocation` |
| `PipesPipeSourceParameters` | `activemqBrokerParameters`, `dynamodbStreamParameters`, `kinesisStreamParameters`, `managedStreamingKafkaParameters`, `rabbitmqBrokerParameters`, `selfManagedKafkaParameters`, `sqsQueueParameters` | `service` | `PipesPipeSourceParametersService` |
| `PipesPipeTargetParameters` | `batchJobParameters`, `cloudwatchLogsParameters`, `ecsTaskParameters`, `eventbridgeEventBusParameters`, `httpParameters`, `kinesisStreamParameters`, `lambdaFunctionParameters`, `redshiftDataParameters`, `sagemakerPipelineParameters`, `sqsQueueParameters`, `stepFunctionStateMachineParameters` | `service` | `PipesPipeTargetParametersService` |
| `PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove` | `amount`, `ratio` | *the `ignoreNearExpectedFromAbove` block* | `PrometheusAnomalyDetectorIgnoreNearExpectedFromAbove` |
| `PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow` | `amount`, `ratio` | *the `ignoreNearExpectedFromBelow` block* | `PrometheusAnomalyDetectorIgnoreNearExpectedFromBelow` |
| `QuicksightRefreshScheduleRefreshOnDay` | `dayOfMonth`, `dayOfWeek` | *the `refreshOnDay` block* | `QuicksightRefreshScheduleRefreshOnDay` |
| `RekognitionStreamProcessorOutput` | `kinesisDataStream`, `s3Destination` | *the `output` block* | `RekognitionStreamProcessorOutput` |
| `RekognitionStreamProcessorRegionsOfInterest` | `boundingBox`, `polygon` | *the `regionsOfInterest` block* | `RekognitionStreamProcessorRegionsOfInterest` |
| `RekognitionStreamProcessorSettings` | `connectedHome`, `faceSearch` | *the `settings` block* | `RekognitionStreamProcessorSettings` |
| `S3BucketInventoryEncryption` | `sseKms`, `sseS3` | *the `encryption` block* | `S3BucketInventoryEncryption` |
| `S3BucketObjectLockConfigurationDefaultRetention` | `days`, `years` | `period` | `S3BucketObjectLockConfigurationPeriod` |
| `SagemakerHyperParameterTuningJobTrainingJobDefinition` | `hyperParameterTuningResourceConfig`, `resourceConfig` | `resources` | `SagemakerHyperParameterTuningJobTrainingJobDefinitionResources` |
| `SagemakerHyperParameterTuningJobAlgorithmSpecification` | `algorithmName`, `trainingImage` | `algorithm` | `SagemakerHyperParameterTuningJobAlgorithm` |
| `SagemakerHyperParameterTuningJobTrainingJobDefinitions` | `hyperParameterTuningResourceConfig`, `resourceConfig` | `resources` | `SagemakerHyperParameterTuningJobTrainingJobDefinitionsResources` |
| `SagemakerHyperParameterTuningJobAlgorithmSpecification` | `algorithmName`, `trainingImage` | `algorithm` | `SagemakerHyperParameterTuningJobAlgorithm` |
| `SecurityhubConfigurationPolicySecurityControlsConfiguration` | `disabledControlIdentifiers`, `enabledControlIdentifiers` | `controlIdentifiers` | `SecurityhubConfigurationPolicyControlIdentifiers` |
| `SpotInstanceRequestCapacityReservationTarget` | `capacityReservationId`, `capacityReservationResourceGroupArn` | *the `capacityReservationTarget` block* | `SpotInstanceRequestCapacityReservationTarget` |

</details>

<details><summary><code>cloudflare</code> (27 groups)</summary>

| Class | Member arguments | Sealed argument | Sealed type |
|---|---|---|---|
| `CloudflareAccountMember` | `policies`, `roles` | `access` | `AccountMemberAccess` |
| `CloudflareDnsRecord` | `content`, `data` | `content` | `DnsRecordContent` |
| `CloudflareRuleset` | `accountId`, `zoneId` | `scope` | `RulesetScope` |
| `CloudflareWorkersScript` | `content`, `contentFile` | `content` | `WorkersScriptContent` |
| `CloudflareZeroTrustAccessApplication` | `destinations`, `selfHostedDomains` | `targets` | `ZeroTrustAccessApplicationTargets` |
| `CloudflareZeroTrustDeviceCustomProfile` | `exclude`, `include` | `splitTunnel` | `ZeroTrustDeviceCustomProfileSplitTunnel` |
| `CloudflareZeroTrustDeviceDefaultProfile` | `exclude`, `include` | `splitTunnel` | `ZeroTrustDeviceDefaultProfileSplitTunnel` |
| `ListItems` | `asn`, `hostname`, `ip`, `redirect` | `value` | `ListValue` |
| `RulesetActionParameters` | `assetName`, `content` | `body` | `RulesetBody` |
| `RulesetActionParameters` | `fromList`, `fromValue` | `source` | `RulesetSource` |
| `RulesetActionParameters` | `expression`, `values` | `value` | `RulesetValue` |
| `RulesetQueryString` | `exclude`, `include` | *the `queryString` block* | `RulesetQueryString` |
| `RulesetExclude` | `all`, `list` | *the `exclude` block* | `RulesetExclude` |
| `RulesetInclude` | `all`, `list` | *the `include` block* | `RulesetInclude` |
| `RulesetStatusCodeTtl` | `statusCode`, `statusCodeRange` | `match` | `RulesetMatch` |
| `RulesetTargetUrl` | `expression`, `value` | *the `targetUrl` block* | `RulesetTargetUrl` |
| `RulesetHeaders` | `expression`, `value` | `value` | `RulesetHeadersValue` |
| `RulesetPath` | `expression`, `value` | *the `path` block* | `RulesetPath` |
| `RulesetQuery` | `expression`, `value` | *the `query` block* | `RulesetQuery` |
| `WorkerVersionAssets` | `directory`, `jwt` | `source` | `WorkerVersionAssetsSource` |
| `WorkerVersionModules` | `contentBase64`, `contentFile` | `content` | `WorkerVersionContent` |
| `WorkersScriptAssets` | `directory`, `jwt` | `source` | `WorkersScriptSource` |
| `WorkersScriptFiles` | `contentBase64`, `contentFile` | `content` | `WorkersScriptFilesContent` |
| `ZeroTrustAccessApplicationCorsHeaders` | `allowAllHeaders`, `allowedHeaders` | `requestHeaders` | `ZeroTrustAccessApplicationRequestHeaders` |
| `ZeroTrustAccessApplicationCorsHeaders` | `allowAllMethods`, `allowedMethods` | `methods` | `ZeroTrustAccessApplicationMethods` |
| `ZeroTrustAccessApplicationCorsHeaders` | `allowAllOrigins`, `allowedOrigins` | `origins` | `ZeroTrustAccessApplicationOrigins` |
| `ZeroTrustAccessApplicationPolicies` | `id`, `include` | `policy` | `ZeroTrustAccessApplicationPolicy` |

</details>

#### `terradart_google` Magic Modules input groups are sealed types

**Breaking (`terradart_google`)** — input groups the Magic Modules YAML
declares mutually exclusive take one sealed-type argument (or helper field)
instead of several optional ones: an `exactly_one_of` group (or an
`at_least_one_of` set whose members all `conflicts`) becomes a **required**
argument, and a `conflicts` set no such group covers becomes a **nullable**
one (leave it out to set none). The argument takes a concept name (see
*Sealed arguments take concept names*), and each member is a factory
constructor on the sealed type you pick with a dot shorthand (`.member(...)`), as on `terradart_google_beta`
/ `terradart_aws`.
Synth output is unchanged. Groups a hand-written sealed argument already
covers (`BigtableAppProfileRouting`, `ComputeHealthCheckProtocol`, ...) keep
it. Setting two members, or none of an exactly-one group, used to fail at
`terraform validate`; now it doesn't compile. `terradart-migrate` picks the
variant from whichever member the source sets.

Compute and networking (16 groups on 13 resources):

| Before | After |
|--------|-------|
| `GoogleComputeTargetHttpsProxy(sslCertificates: TfArg.literal([...]), ...)` | `GoogleComputeTargetHttpsProxy(certificates: .sslCertificates(TfArg.literal([...])), ...)` |
| `GoogleVpcAccessConnector(minInstances: TfArg.literal(2), maxInstances: TfArg.literal(3), ...)` | `GoogleVpcAccessConnector(minCapacity: .minInstances(TfArg.literal(2)), maxCapacity: .maxInstances(TfArg.literal(3)), ...)` |
| `GoogleNetworkConnectivityPolicyBasedRoute(virtualMachine: ..., ...)` | `GoogleNetworkConnectivityPolicyBasedRoute(scope: .virtualMachine(...), ...)` |
| `NetworkServicesHttpRouteMatches(fullPathMatch: TfArg.literal('/x'))` | `NetworkServicesHttpRouteMatches(match: .fullPathMatch(TfArg.literal('/x')))` |
| `ComputeGlobalVmExtensionPolicyRolloutInput(name: ...)` | `ComputeGlobalVmExtensionPolicyRolloutInput(plan: .name(...))` |

The other groups: `GoogleComputeRegionTargetHttpsProxy` (as the global
proxy), `GoogleComputeUrlMap` / `GoogleComputeRegionUrlMap`
(`default_url_redirect` / `default_route_action`, which keep their helper
classes), `GoogleComputeNodeTemplate` (`node_type` /
`node_type_flexibility`), `GoogleComputeVpnTunnel` (`peer_external_gateway`
/ `peer_gcp_gateway`), `GoogleNetworkSecuritySecurityProfile` (the four
profile blocks), `GoogleNetworkServicesGateway` (`all_ports` / `ports`),
`GoogleComputeReservation`'s `specific_reservation`
(`instance_properties` / `source_instance_template`), and the
`GoogleNetworkServicesHttpRoute` header and query-parameter matches.

Data, storage, databases and observability (35 groups on 20 resources):

| Before | After |
|--------|-------|
| `GooglePubsubSubscription(pushConfig: PubsubSubscriptionPushConfig(...), ...)` | `GooglePubsubSubscription(delivery: .pushConfig(PubsubSubscriptionPushConfig(...)), ...)` |
| `GoogleBigqueryDatasetAccess(specialGroup: TfArg.literal(...), ...)` | `GoogleBigqueryDatasetAccess(grantee: .specialGroup(TfArg.literal(...)), ...)` |
| `GoogleBigqueryAnalyticsHubListing(bigqueryDataset: TfArg.literal({'dataset': ...}), ...)` | `GoogleBigqueryAnalyticsHubListing(source: .bigqueryDataset(BigqueryAnalyticsHubListingBigqueryDataset(dataset: TfArg.literal(...))), ...)` |
| `GoogleMonitoringSlo(rollingPeriodDays: TfArg.literal(30), ...)` | `GoogleMonitoringSlo(period: .rollingPeriodDays(TfArg.literal(30)), ...)` |
| `GoogleLoggingSavedQuery(loggingQuery: LoggingSavedQueryLoggingQuery(...), ...)` | `GoogleLoggingSavedQuery(definition: .loggingQuery(LoggingSavedQueryLoggingQuery(...)), ...)` |
| `data: DataplexDatascanData(resource: TfArg.literal(...))` | `data: .resource(TfArg.literal(...))` |
| `DatastreamStreamSourceConfig(mysqlSourceConfig: ..., ...)` | `DatastreamStreamSourceConfig(system: .mysqlSourceConfig(...), ...)` |

`GoogleBigqueryDatasetAccess`'s `view`, `dataset` and `routine` keep their
helper classes (`BigqueryDatasetAccessView`, ...) inside the variants. The
other groups: `GoogleBigqueryAnalyticsHubDataExchange`
(`default_exchange_config` / `dcr_exchange_config`), the listing's
`selected_resources` (`table` / `routine`),
`GoogleDatabaseMigrationServiceMigrationJob` (the three connectivity
blocks), `GoogleDataplexDatascan` (`execution_identity` and the trigger),
`GoogleDataprocBatch` (`network_uri` / `subnetwork_uri`),
`GoogleDatastreamConnectionProfile` (SSH / private connectivity and the SSH
`password` / `private_key`), the rest of `GoogleDatastreamStream`'s
destination (GCS / BigQuery, file format, target dataset, merge / append
only) and MySQL `binary_log_position` / `gtid`,
`GoogleDataLossPreventionDiscoveryConfig` (namespaced tag value / key),
`GoogleHealthcarePipelineJob` (the three job kinds and the reconciliation
destination), `GoogleMemorystoreInstance` (`gcs_source` /
`managed_backup_source`), `GoogleNetappVolume`'s `restore_parameters`,
`GoogleSpannerBackupSchedule` (`kms_key_name` / `kms_key_names`),
`GoogleSpannerInstancePartition` (node count / processing units /
autoscaling and the autoscaling limits), and the included / excluded bucket
and location filters of the three `GoogleStorageControl*IntelligenceConfig`
resources.

AI / ML, serverless, containers and CI/CD (35 groups on 25 resources):

| Before | After |
|--------|-------|
| `GoogleCloudbuildv2Connection(githubConfig: Cloudbuildv2ConnectionGithubConfig(...), ...)` | `GoogleCloudbuildv2Connection(host: .githubConfig(Cloudbuildv2ConnectionGithubConfig(...)), ...)` |
| `GoogleFirebaseAppHostingTraffic(target: FirebaseAppHostingTrafficAppHostingTrafficTarget(...), ...)` | `GoogleFirebaseAppHostingTraffic(routing: .target(FirebaseAppHostingTrafficAppHostingTrafficTarget(...)), ...)` |
| `role: GkeHubScopeRbacRoleBindingRole(predefinedRole: TfArg.literal(...))` | `role: .predefinedRole(TfArg.literal(...))` |
| `GoogleGkeBackupBackupPlan(backupConfig: TfArg.literal({'all_namespaces': ..., ...}), retentionPolicy: TfArg.literal({...}), ...)` | `GoogleGkeBackupBackupPlan(backupConfig: GkeBackupBackupPlanBackupConfig(scope: .allNamespaces(TfArg.literal(true)), ...), retentionPolicy: GkeBackupBackupPlanRetentionPolicy(...), ...)` |
| `GoogleClouddeployCustomTargetType(customActions: TfArg.literal({...}), ...)` | `GoogleClouddeployCustomTargetType(actions: .customActions(ClouddeployCustomTargetTypeCustomActions(...)), ...)` |
| `IntegrationsAuthConfigDecryptedCredential(usernameAndPassword: ..., ...)` | `IntegrationsAuthConfigDecryptedCredential(secret: .usernameAndPassword(...), ...)` |

Four resources whose sealed groups sit in blocks that used to be untyped
maps take typed nested helpers now: `GoogleGkeBackupBackupPlan`,
`GoogleClouddeployCustomTargetType`, `GoogleCloudRunV2WorkerPool` and
`GoogleVertexAiRagCorpus` (replace `TfArg.literal({...})` with the helper
class of the same block). The other groups: `GoogleCloudRunService`'s
liveness / readiness / startup probe handlers, `GoogleCloudRunV2WorkerPool`,
`GoogleArtifactRegistryRepository`, `GoogleAgentIdentityAuthProvider`,
`GoogleApigeeSecurityAction`, `GoogleCesTool`,
`GoogleDialogflowCxSecuritySettings`, `GoogleDialogflowCxTestCase`,
`GoogleDiscoveryEngineChatEngine`, `GoogleGkeonpremBareMetalCluster`,
`GoogleGkeonpremVmwareAdminCluster`, `GoogleGkeonpremVmwareCluster`,
`GoogleModelArmorTemplate`, `GoogleVertexAiFeaturestore`,
`GoogleVertexAiIndex`, `GoogleVertexAiIndexEndpoint`,
`GoogleVertexAiRagCorpus` (vector DB / Vertex AI Search, the vector DB
kind, KNN / ANN, API key source), `GoogleVertexAiReasoningEngine`
(container / source-code spec, image / Python spec) and
`GoogleWorkbenchInstance`.

Security, identity, billing and operations (13 groups on 8 resources):

| Before | After |
|--------|-------|
| `GoogleAccessContextManagerAccessLevel(basic: AccessContextManagerAccessLevelBasic(...), ...)` | `GoogleAccessContextManagerAccessLevel(definition: .basic(AccessContextManagerAccessLevelBasic(...)), ...)` |
| `GooglePrivatecaCertificate(pemCsr: TfArg.literal(...), ...)` | `GooglePrivatecaCertificate(request: .pemCsr(TfArg.literal(...)), ...)` |
| `amount: BillingBudgetAmount(lastPeriodAmount: TfArg.literal(true))` | `amount: .lastPeriodAmount(TfArg.literal(true))` |
| `PrivilegedAccessManagerEntitlementRequesterJustificationConfig(unstructured: ...)` | `PrivilegedAccessManagerEntitlementRequesterJustificationConfig(requirement: .unstructured(...))` |

`GooglePrivatecaCertificate`'s `config` keeps its helper class inside the
`.config(...)` variant. The other groups:
`GoogleChronicleParserExtension` (`cbn_snippet` / `field_extractors` /
`dynamic_parsing`), `GoogleCloudSecurityComplianceFrameworkDeployment`
(existing target resource / creation config, folder / project creation),
`GoogleContactCenterInsightsAssessmentRule` (`sample_percentage` /
`sample_row`), and `GoogleOsConfigPatchDeployment` (the four pre / post step
`local_path` / `gcs_object` choices and the disruption budget's `fixed` /
`percentage`).

Every `terradart_google` resource override now derives its Magic Modules
groups, and a later MM group seals on the weekly schema bump. Group size is
not capped: `GoogleChronicleFeed`'s 75 `details` feed kinds are one
`source:` argument (`ChronicleFeedDetails(source: .amazonS3Settings(...))`).

#### `terradart_cloudflare` exactly-one inputs are sealed types

**Breaking (`terradart_cloudflare`)** — 13 input groups across 5 resources
that the provider requires exactly one of take one required sealed-type
argument (or helper field) instead of several optional ones. These are the
provider's `ExactlyOneOf` sets at the pinned `5.26.0`, plus the
`AtLeastOneOf` sets whose members all conflict with each other; 2 are on
resource arguments and 11 inside nested blocks. The argument takes a
concept name, and each member is a factory constructor on the sealed type
(`.member(...)`). Synth output is unchanged.

| Before | After |
|--------|-------|
| `CloudflareRuleset(zoneId: TfArg.literal(zoneId), ...)` | `CloudflareRuleset(scope: .zoneId(TfArg.literal(zoneId)), ...)` |
| `CloudflareAccountMember(roles: TfArg.literal([roleId]), ...)` | `CloudflareAccountMember(access: .roles(TfArg.literal([roleId])), ...)` |
| `WorkerVersionModules(contentFile: TfArg.literal('dist/index.js'), ...)` | `WorkerVersionModules(content: .contentFile(TfArg.literal('dist/index.js')), ...)` |
| `path: RulesetPath(value: TfArg.literal('/new'))` | `path: .value(TfArg.literal('/new'))` |

The other groups: `WorkersScriptFiles` (`content_base64` / `content_file`),
the ruleset's `from_value.target_url` (`value` / `expression`), `uri.query`
(`value` / `expression`), `edge_ttl.status_code_ttl`
(`status_code_range` / `status_code`) and the cache key's
`query_string.include` / `exclude` (`list` / `all`), and
`CloudflareZeroTrustAccessApplication`'s `cors_headers`
(`allow_all_methods` / `allowed_methods`, `allow_all_origins` /
`allowed_origins`) and `policies` (`id` / `include`). Leaving the argument
out, or setting two members, used to fail at `terraform validate`; now it
doesn't compile. Mutually exclusive inputs the provider lets you
leave all unset are the next section. `terradart-migrate` picks the variant
from whichever member the source sets.

#### `terradart_cloudflare` at-most-one inputs are nullable sealed types

**Breaking (`terradart_cloudflare`)** — 14 input groups across 8 resources
whose members conflict with each other, with no rule requiring one of them,
take one optional sealed-type argument (or helper field) instead of several
optional ones. These are the provider's `ConflictsWith` / `Conflicting` sets
at the pinned `5.26.0` that no exactly-one group covers; 5 are on resource
arguments and 9 inside nested blocks. Naming follows the exactly-one
groups: the argument takes a concept name, and each member is a
`.member(...)` factory constructor. Leave the argument out to set none of
them. Synth output is unchanged.

| Before | After |
|--------|-------|
| `CloudflareDnsRecord(content: TfArg.literal('ghs.googlehosted.com'), ...)` | `CloudflareDnsRecord(content: .content(TfArg.literal('ghs.googlehosted.com')), ...)` |
| `CloudflareWorkersScript(contentFile: TfArg.literal('dist/index.js'), ...)` | `CloudflareWorkersScript(content: .contentFile(TfArg.literal('dist/index.js')), ...)` |
| `CloudflareZeroTrustDeviceCustomProfile(include: [...], ...)` | `CloudflareZeroTrustDeviceCustomProfile(splitTunnel: .include([...]), ...)` |
| `ListItems(ip: TfArg.literal('192.0.2.1'))` | `ListItems(value: .ip(TfArg.literal('192.0.2.1')))` |

The other groups: `CloudflareZeroTrustDeviceDefaultProfile` (`exclude` /
`include`), `CloudflareZeroTrustAccessApplication` (`self_hosted_domains` /
`destinations`, and `cors_headers` `allow_all_headers` /
`allowed_headers`), the `assets` block of `CloudflareWorkersScript` and
`CloudflareWorkerVersion` (`directory` / `jwt`), and the ruleset's
`action_parameters` (`asset_name` / `content`, `from_list` / `from_value`,
`values` / `expression`, `headers` `value` / `expression`, and the cache
key's `query_string` `include` / `exclude`). Setting two members used to
fail at `terraform validate`; now it doesn't compile. `terradart-migrate`
picks the variant from whichever member the source sets, and leaves the
argument out when none is set.

#### `terradart_aws` at-most-one inputs are nullable sealed types

**Breaking (`terradart_aws`)** — 229 input groups across 160 resources whose
members conflict with each other, with no rule requiring one of them, take
one optional sealed-type argument (or helper field) instead of several
optional ones: the provider's SDKv2 `ConflictsWith` lists and framework
`ConflictsWith` / `Conflicting` validators at the pinned version that no
exactly-one group covers. 169 are on resource arguments and 60 inside nested
blocks; 59 are `name` / `name_prefix`. Naming follows the exactly-one groups:
the argument takes a concept name (`name` for `name` / `name_prefix`), and
each member is a `.member(...)` factory constructor. Leave the argument out to set none of them
(for `name` / `name_prefix`, the provider then generates a name). Synth
output is unchanged.

| Before | After |
|--------|-------|
| `AwsIamRole(name: TfArg.literal('hello'), ...)` | `AwsIamRole(name: .name(TfArg.literal('hello')), ...)` |
| `AwsCloudwatchLogGroup(name: TfArg.literal('/aws/lambda/hello'), ...)` | `AwsCloudwatchLogGroup(name: .name(TfArg.literal('/aws/lambda/hello')), ...)` |
| `AwsS3Bucket(bucketPrefix: TfArg.literal('site-'), ...)` | `AwsS3Bucket(name: .bucketPrefix(TfArg.literal('site-')), ...)` |
| `AppautoscalingPolicyTargetTrackingScalingPolicyConfiguration(predefinedMetricSpecification: spec, ...)` | `...(metricSpecification: .predefinedMetricSpecification(spec), ...)` |

Three exactly-one groups are new too. `AwsDocdbGlobalCluster` gains a
required sealed argument: the provider requires at least one of `engine` /
`source_db_cluster_identifier`, and they conflict, so exactly one is set:
`AwsDocdbGlobalCluster(source: .engine(TfArg.literal(DocdbGlobalClusterEngine.docdb)), ...)`.
`AwsPrometheusAnomalyDetector`'s `ignore_near_expected_from_above` and
`ignore_near_expected_from_below` blocks are sealed types themselves, with
`.amount(...)` / `.ratio(...)` variants (a `float64validator.ExactlyOneOf`
the extractor used to skip): `ignoreNearExpectedFromAbove: .ratio(...)`.

Setting two members used to fail at `terraform validate`; now it doesn't
compile. Two groups stay as separate arguments because one member has no
typed shape: `AwsS3Bucket` `object_lock_configuration` /
`object_lock_enabled` and `AwsWafv2WebAcl` `rule` / `rule_json`.
`terradart-migrate` picks the variant from whichever member the source sets,
and leaves the argument out when none is set.

### Typed references

#### Arguments that name another resource take `RefTo<R>`

**Breaking (`terradart_google`, `terradart_aws`, `terradart_cloudflare`)** —
an argument that names another resource (`network`, `subnetwork`,
`service_account`, `topic`, `bucket`, `role`, `vpc_id`, `security_group_ids`,
`zone_id`, ...) takes a `RefTo<Target>` (a list of them for list arguments)
instead of a `TfArg<String>`. Pass the target's `ref` getter: the argument
picks the attribute it emits, so passing a subnetwork where a network is
expected, or an `arn` where a `name` is expected, no longer compiles. The
types covered, and the attribute each argument emits, are listed in
[`tool/reference_targets.yaml`](tool/reference_targets.yaml): network,
subnetwork, service account, KMS crypto key, bucket, Pub/Sub topic and
BigQuery dataset on google; IAM role, KMS key, S3 bucket, subnet, security
group, VPC, CloudWatch log group, SNS topic and Lambda function on aws;
account and zone on cloudflare.

| Before | After |
|--------|-------|
| `network: TfArg.ref(vpc.selfLink)` | `network: vpc.ref` |
| `topic: TfArg.ref(topic.nameRef)` | `topic: topic.ref` |
| `role: TfArg.ref(role.arn)` | `role: role.ref` |
| `zoneId: TfArg.ref(zone.id)` | `zoneId: zone.ref` |
| `network: TfArg.literal('default')` | `network: .literal('default')` |
| `subnetIds: TfArg.literal([TfArg.ref(a.id), TfArg.ref(b.id)])` | `subnetIds: .literal([a.ref, b.ref])` |
| `datasetId: TfArg.ref(ds.datasetIdRef)` (data source) | `datasetId: ds.ref` — a data source that reads the type has the same getter |
| `bucket: TfArg.variable('bucket')` | `bucket: .variable('bucket')` |
| `bucket: TfArg.ref(TfRef.attribute(module, 'bucket'))` (module output, another Stack) | `bucket: .arg(.ref(TfRef.attribute(module, 'bucket')))` |

`RefTo.literal`, `RefTo.variable` and `RefTo.expression` (written `.literal`,
`.variable`, `.expression` where the argument type is known) cover values
that are not a block of the Stack, and `RefTo.arg(TfArg<String>)` takes any
string argument unchecked. To keep emitting the attribute you passed before,
pin it: `vpc.ref.pinned('self_link')`.

**Synth output changes** where the old code passed a different attribute
than the argument now emits. Every new value is one the provider accepts for
that argument, but run `terraform plan` before applying: where the provider
does not treat the old and new forms as equal, the argument shows a change,
and on an argument that forces replacement that means a replacement. Pin the
old attribute (`vpc.ref.pinned('self_link')`) to keep the exact old value.
The examples changed in these places:

- google `network` / `subnetwork` arguments emit `id`
  (`projects/p/global/networks/n`) instead of `self_link` or `name`
  (Compute addresses, firewalls, forwarding rules, NEGs, instance groups and
  subnetworks, service networking, GKE clusters, Oracle Database ODB
  networks, Network Connectivity transports, subnetwork IAM);
- `topic` on `google_pubsub_topic_iam_member` / `_binding` / `_policy` emits
  `id` instead of `name`;
- `service_account` on `google_cloudbuild_trigger` emits `name` instead of
  `id` (the same `projects/p/serviceAccounts/email` value);
- `function_name` on `aws_lambda_function_url` emits `function_name`
  instead of `arn`.

`terradart-migrate` writes `x.ref` for a reference to a migrated block,
`x.ref.pinned('attr')` when the source reads another attribute, and
`.literal` / `.variable` / `.expression` otherwise, so migrated stacks keep
their synth output.

A sealed choice between such arguments takes the same `RefTo<Target>`,
whether it is a top-level argument or a field of a nested helper. Synth
output does not change: each variant emits the attribute the plain argument
emits.

| Resource | Before | After |
|----------|--------|-------|
| `cloudflare_ruleset` | `scope: .zoneId(TfArg.ref(zone.id))` | `scope: .zoneId(zone.ref)` |
| `aws_lambda_function` | `code: .s3Bucket(TfArg.ref(bucket.id))` | `code: .s3Bucket(bucket.ref)` |
| `aws_lb` / `aws_alb` | `subnet: .subnets(TfArg.literal([a.id.interpolation]))` | `subnet: .subnets(.literal([a.ref]))` |
| `aws_flow_log` | `source: .vpcId(TfArg.ref(vpc.id))` | `source: .vpcId(vpc.ref)` |

The other sealed members typed this way: `aws_cloudhsm_v2_hsm`
`subnet_id`, `aws_s3_object` / `aws_s3_bucket_object` `kms_key_id`,
`aws_launch_template`, `aws_route_table_association`,
`aws_vpc_block_public_access_exclusion`, `aws_emr_cluster`,
`aws_networkfirewall_firewall`, `google_dataproc_batch`,
`google_spanner_backup_schedule` and `google_vertex_ai_index_endpoint`.

Data-source arguments that name a resource take `RefTo<Target>` the same
way: `DataAwsNatGateway(vpcId: vpc.ref)`,
`DataCloudflareZoneLockdowns(zoneId: zone.ref)`,
`DataGoogleKmsCryptoKeyVersion(cryptoKey: key.ref)`. A string that is not a
block of the Stack takes `.literal(...)`; synth output does not change.

**Breaking (`terradart_appwrite`)** — Appwrite arguments that name another
Appwrite resource take `RefTo<Target>` the same way, emitting its `id`:
`project_id`, `database_id` (the database of the same family: TablesDB,
MongoDB, MySQL or PostgreSQL), `table_id` / `related_table_id`, `bucket_id`,
`topic_id`, `function_id` and `site_id`.

| Before | After |
|--------|-------|
| `databaseId: .ref(db.id)` | `databaseId: db.ref` |
| `bucketId: .ref(bucket.id)` | `bucketId: bucket.ref` |
| `projectId: .literal('my-project')` | unchanged (`RefTo.literal`) |

**Breaking (`terradart_google_beta`)** — a beta-only resource argument that
names a GA resource takes the `terradart_google` `RefTo` type
(`RefTo<GoogleComputeNetwork>`, `RefTo<GoogleComputeSubnetwork>`,
`RefTo<GoogleKmsCryptoKey>`, `RefTo<GoogleServiceAccount>`,
`RefTo<GoogleStorageBucket>`, `RefTo<GoogleBigqueryDataset>`), so
`terradart_google_beta` now depends on `terradart_google`. Pass the GA
block's `ref` (`network: vpc.ref`) or `.literal('...')`; the arguments emit
the attribute the matching GA argument emits (`name` for
`google_dataflow_flex_template_job.network`, `self_link` for its
`subnetwork`, as on `google_dataflow_job`).

#### Gemini setting bindings and the Observability link take `RefTo<R>`

**Breaking (`terradart_google`)** — these inputs name another resource and
take a `RefTo<Target>` instead of a `TfArg<String>`. Each emits the
parent's own id attribute.

| Input | Target (attribute) |
|-------|--------------------|
| `<setting>SettingId` on the seven `GoogleGemini*SettingBinding` | the matching `GoogleGemini*Setting` (`*_setting_id`) |
| `codeRepositoryIndex` on `GoogleGeminiRepositoryGroup` and its IAM adjuncts | `GoogleGeminiCodeRepositoryIndex` (`code_repository_index_id`) |
| `repositoryGroupId` on the `GoogleGeminiRepositoryGroup` IAM adjuncts | `GoogleGeminiRepositoryGroup` (`repository_group_id`) |
| `bucket` on `GoogleObservabilityLink` | `GoogleObservabilityBucket` (`bucket_id`) |

| Before | After |
|--------|-------|
| `loggingSettingId: .literal('terradart-logging')` | `loggingSettingId: logging.ref` (or keep `.literal('terradart-logging')`) |
| `bucket: .literal('telemetry')` beside a `GoogleObservabilityBucket` | `bucket: observabilityBucket.ref` |

`.literal(...)`, `.variable(...)` and `.expression(...)` keep compiling with
the same synth output; only code that passed a `TfArg<String>` value needs a
change (`.arg(value)` keeps it as is). Switching to `.ref` emits the parent's
attribute instead of the literal id, so Terraform orders the two.

### Outputs and constants

#### `addOutput` and `addConstant` replace `addExport`

**Breaking (`terradart_core`)** — a Terraform output and a Dart constant are
separate methods, and the constants file is a constructor parameter.
`AppExport`, `ResourceIdExport`, `ResourceAttributeExport`, `StringExport`,
`EnvBackedExport` and `setAppExportsOutputPath` are gone.

```dart
// Before
final class OrdersStack extends Stack {
  OrdersStack() : super(providers: [...]) {
    final topic = add(GooglePubsubTopic(localName: 'orders', name: .literal('orders-prod')));
    addExport('ORDERS_TOPIC_NAME', ResourceIdExport(topic.nameRef));
    addExport('ORDERS_TOPIC_ID', ResourceIdExport(topic.id, emitTerraformOutput: true));
    addExport('API_VERSION', StringExport('v1'));
    setAppExportsOutputPath('lib/generated/orders_stack.app.dart');
  }
}
// OrdersStackExports.ORDERS_TOPIC_NAME

// After
final class OrdersStack extends Stack {
  OrdersStack()
    : super(
        providers: [...],
        appExports: AppExports('lib/generated/orders_stack.app.dart'),
      ) {
    final topic = add(GooglePubsubTopic(localName: 'orders', name: .literal('orders-prod')));
    addConstant('ordersTopicName', .ref(topic.nameRef));
    addOutput('orders_topic_id', .ref(topic.id));
    addConstant('apiVersion', const .value('v1'));
  }
}
// OrdersStackConstants.ordersTopicName
```

| Before | After |
|--------|-------|
| `ResourceIdExport(x.attr)` on a literal attribute | `addConstant('name', .ref(x.attr))` |
| `ResourceIdExport(x.attr)` on an apply-time attribute (it became an output) | `addOutput('name', .ref(x.attr))` |
| `emitTerraformOutput: true` | a separate `addOutput` |
| `terraformOutputName: 'x'` | `addOutput('x', ...)` — the output name is the first argument |
| `StringExport('v')` | `addConstant('name', const .value('v'))` — any `String` / `int` / `double` / `num` / `bool` / `Object`, or a `List` / `String`-keyed `Map` of them |
| `EnvBackedExport(envVarName: 'X')` | `addConstant('name', .fromEnvironment('X'))` |
| `setAppExportsOutputPath(path)` | `appExports: AppExports(path)` on the `super(...)` call |
| `synth(stackName: 'Custom')` | `AppExports(path, name: 'Custom')` |
| `SynthResult.dartConstants` | `SynthResult.dartSource` (and `dartSourcePath`) |
| `OrdersStackExports.ORDERS_TOPIC_NAME` | `OrdersStackConstants.ordersTopicName` |

What changes in behavior:

- **A `.ref` constant that cannot resolve fails synth.** `ResourceIdExport`
  silently dropped the constant when its attribute was not a literal (and
  emitted an output instead). `addConstant(.ref(...))` throws a `StateError`
  that says what the attribute is set by — a reference, a variable, an
  expression, or nothing (the provider computes it) — or that it is a
  sensitive field. Use `addOutput` for those values.
- **Names are checked at registration.** A constant name must be a public
  Dart identifier (`ordersTopicName`, not `ORDERS_TOPIC_NAME`, although that
  still compiles); an output name a Terraform identifier. A duplicate of
  either throws `ArgumentError`, as does an output that reads a sensitive
  field without `sensitive: true` (Terraform rejects it at plan).
- **Output names are yours.** An export used to emit its Dart name as the
  output name; rename outputs to snake_case when you migrate if you like, and
  update anything that reads them (`terraform output -raw orders_topic_id`,
  `terraform_remote_state`).
- **The file is always written** when `appExports` is set, rewritten in full
  on every synth, and the class is `<Stack>Constants` (was `<Stack>Exports`).
  The Stack's class name drops a leading `_`.
- **The file also holds a typed outputs reader**, `<Stack>Outputs`, with a
  getter per non-sensitive output (`ordersTopicId` for `orders_topic_id`).
  Replace code that shells out to `terraform output -raw` or reads a
  hand-named environment variable with
  `<Stack>Outputs.fromTerraformJson(...)` /
  `<Stack>Outputs.fromEnvironment(Platform.environment)`. With `appExports`
  set, an output name whose getter would not be a Dart identifier
  (`class`), or that shares its getter or variable with another output
  (`topic_id` / `topic-id`), throws; rename it. A Cloud Run `env` list that
  hand-copies output values (`name: .literal('DB_INSTANCE'), source:
  .value(.ref(sql.connectionName))`) can become `addOutput('db_instance',
  ...)` plus a loop over `outputEnvironment()`.
- `DartConstantsEmitter`, `LiteralResolver` and the `OutputEmitter` types are
  no longer exported from `package:terradart_core/terradart_core.dart`; they
  were synth internals.

A Stack `terradart-migrate` wrote before this release has an `addExport` per
`output` block; re-run the migration, or replace each
`addExport(r'key', ResourceIdExport(x.attr, emitTerraformOutput: true, ...))`
with `addOutput(r'<output name>', .ref(x.attr), ...)` and delete the
`setAppExportsOutputPath` line.

### Typed nested helpers

#### `terradart_google_beta` inputs are typed like `terradart_google`

**Breaking (`terradart_google_beta`)** — beta factories now derive their
types from Magic Modules YAML, like the GA package. Synth output is
unchanged, so no Terraform step is needed; fix the compile errors:

- **Nested blocks take helper classes.** An input that took
  `TfArg<Map<String, dynamic>>` takes its generated helper; one that took
  `TfArg<List<Map<String, dynamic>>>` takes a `List` of them. Helper fields
  are `TfArg`s named in camelCase; nested blocks inside them are helpers too.
- **Inputs with a fixed value set are enums**, at the top level and inside
  helpers. Wrap the enum member in `TfArg.literal` as before.
- **`exactly_one_of` groups are one required sealed argument** with a
  concept name; each member is a `.member(...)` factory constructor.
- **`conflicts` sets are one optional sealed argument**, named the same way:
  4 groups on 3 resources (`GoogleTpuV2Vm` `accelerator_type` /
  `accelerator_config` and `network_config` / `network_configs`,
  `GoogleFirebaseHostingChannel` `expire_time` / `ttl`,
  `GoogleComputeRegionNetworkPolicyTrafficClassificationRule`
  `target_service_accounts` / `target_secure_tags`). Leave it out to set
  none.

| Before | After |
|--------|-------|
| `GoogleComputeFutureReservation(timeWindow: TfArg.literal({'start_time': t0, 'end_time': t1}), ...)` | `GoogleComputeFutureReservation(timeWindow: ComputeFutureReservationTimeWindow(startTime: TfArg.literal(t0), endTime: TfArg.literal(t1)), ...)` |
| `GoogleOsConfigGuestPolicies(assignment: TfArg.literal({'zones': ['us-central1-a']}), ...)` | `GoogleOsConfigGuestPolicies(assignment: OsConfigGuestPoliciesAssignment(zones: TfArg.literal(['us-central1-a'])), ...)` |
| `GoogleComputeNetworkFirewallPolicyPacketMirroringRule(direction: TfArg.literal('INGRESS'), ...)` | `...(direction: TfArg.literal(ComputeNetworkFirewallPolicyPacketMirroringRuleDirection.ingress), ...)` |
| `GoogleGkeHubMembershipRbacRoleBinding(role: TfArg.literal({'predefined_role': 'ADMIN'}), ...)` | `...(role: GkeHubMembershipRbacRoleBindingRole(predefinedRole: TfArg.literal(GkeHubMembershipRbacRoleBindingPredefinedRole.admin)), ...)` |
| `GoogleApiGatewayApiConfig(openapiDocuments: TfArg.literal([{'document': {'contents': c, 'path': 'openapi.yaml'}}]), ...)` | `GoogleApiGatewayApiConfig(spec: .openapiDocuments([ApiGatewayApiConfigOpenapiDocuments(document: ApiGatewayApiConfigDocument(contents: TfArg.literal(c), path: TfArg.literal('openapi.yaml')))]), ...)` |
| `GoogleFirebaseHostingChannel(ttl: TfArg.literal('86400s'), ...)` | `GoogleFirebaseHostingChannel(expiration: .ttl(TfArg.literal('86400s')), ...)` |
| `GooglePrivilegedAccessManagerSettings(emailNotificationSettings: TfArg.literal({'disable_all_notifications': {}}), ...)` | `...(emailNotificationSettings: .disableAllNotifications(PrivilegedAccessManagerSettingsDisableAllNotifications()), ...)` |

`examples/beta_leftover_quickstart` shows the typed form of every beta
factory. `terradart-migrate` emits the typed form for `google-beta`
resources.

#### Value lists inside helper classes take their element type

**Breaking (`terradart_google`, `terradart_google_beta`, `terradart_aws`,
`terradart_cloudflare`)** — a list or set of strings, numbers or booleans
inside a generated helper class is a `TfArg<List<String>>` /
`TfArg<List<num>>` / `TfArg<List<bool>>` instead of a
`TfArg<List<Object?>>`, as the same input already was at the top level. A
list literal (`.literal(['10.0.0.0/8'])`) keeps compiling; a list typed
`List<Object?>`, or one mixing element types, no longer does. Put an
attribute of another block in the list as its interpolation string. Lists of
objects stay `List<Object?>`. Synth output is unchanged.

| Before | After |
|--------|-------|
| `StorageFtpServerExternalConfig(allowedCidrBlocks: .literal(<Object?>['203.0.113.0/24']))` | `StorageFtpServerExternalConfig(allowedCidrBlocks: .literal(['203.0.113.0/24']))` |
| `values: .literal([TfArg.ref(distribution.arn)])` (an IAM policy document condition) | `values: .literal([distribution.arn.interpolation])` |
| `values: .literal(<Object?>[0.0, 0.0])` | `values: .literal(<num>[0.0, 0.0])` |

On `terradart_aws`, the QuickSight helper classes shared by blocks of one
shape split where the element type tells the blocks apart: the string
parameter declaration's `defaultValues` takes
`Quicksight{Analysis,Dashboard}DefinitionParameterDeclarationsStringParameterDeclarationDefaultValues`
/ `QuicksightTemplateStringParameterDeclarationDefaultValues`
(was the decimal declaration's class), and `parameters.decimalParameters` /
`integerParameters` take `Quicksight{Analysis,Dashboard}ParametersDecimalParameters`
(was `...ParametersDateTimeParameters`).

#### Compute nested blocks use derived helper types

**Breaking (`terradart_google`)** — the Compute Engine factories below no
longer carry hand-written helper classes or `TfArg<Map>` blocks; their
nested blocks are derived from the provider schema like the rest of the
catalog. That puts every Magic Modules exactly-one / at-most-one group
inside them in a sealed type and every input that names another resource
(network, subnetwork, KMS key, service account) on `RefTo<R>`.

- Helper classes are named `<Resource><BlockPath>`, without the doubled
  resource segment: `ComputeInstanceTemplateInstanceTemplateDisk` →
  `ComputeInstanceTemplateDisk`,
  `ComputeBackendServiceBackendServiceBackend` →
  `ComputeBackendServiceBackend`, `ComputeUrlMapUrlMapPathMatcher` →
  `ComputeUrlMapPathMatcher`, `ComputeInstanceInitializeParams` →
  `ComputeInstanceInitializeParams`,
  `ComputeResourcePolicyRetentionPolicy` →
  `ComputeResourcePolicyRetentionPolicy`. Each
  helper's doc names the block it models.
- List-block parameters take the Terraform block name: `backends` →
  `backend` (`GoogleComputeBackendService`,
  `GoogleComputeRegionBackendService`), `hostRules` / `pathMatchers` /
  `tests` → `hostRule` / `pathMatcher` / `test` (`GoogleComputeUrlMap`,
  `GoogleComputeRegionUrlMap`).
- Helper fields are `TfArg<T>` (`TfArg<Enum>` for enums), so they take dot
  shorthands: `balancingMode: .literal(.rate)`,
  `image: .literal('debian-cloud/debian-12')`.
- `GoogleComputeInstanceFromTemplate` and `GoogleComputeRegionInstanceTemplate`
  take typed helpers instead of `TfArg<Map>` / `TfArg<List<Map>>` blocks.
- `GoogleComputeResourcePolicy`: `snapshotSchedulePolicy`,
  `groupPlacementPolicy`, `instanceSchedulePolicy` and
  `diskConsistencyGroupPolicy` are one nullable sealed argument, `kind`; a
  snapshot schedule's `schedule` is itself the hourly / daily / weekly sealed
  type (`schedule: .dailySchedule(...)`).
- `GoogleComputeRouter`: `network` and `nccGateway` are one sealed
  argument, `network`.
- Newly exposed inputs: encryption keys and `params` on `GoogleComputeDisk`,
  `GoogleComputeRegionDisk`, `GoogleComputeImage`, `GoogleComputeSnapshot`,
  `GoogleComputeStoragePool` and `GoogleComputeInterconnectAttachment`
  (plus `l2Forwarding`); `asyncPrimaryDisk` on the disks;
  `instanceEncryptionKey` and `workloadIdentityConfig` on
  `GoogleComputeInstance`; `logConfig`, `rules`, `subnetwork` and
  `nat64Subnetwork` on `GoogleComputeRouterNat`; `bfd`,
  `md5AuthenticationKey`, `advertisedIpRanges` and `customLearnedIpRanges`
  on `GoogleComputeRouterPeer`; `targetSecureTags` on
  `GoogleComputeRegionNetworkFirewallPolicyRule`;
  `defaultCustomErrorResponsePolicy` on `GoogleComputeUrlMap`.

| Before | After |
|--------|-------|
| `ComputeInstanceBootDisk(initializeParams: ComputeInstanceInitializeParams(image: .literal('debian-cloud/debian-12')))` | `ComputeInstanceBootDisk(initializeParams: ComputeInstanceInitializeParams(image: .literal('debian-cloud/debian-12')))` |
| `ComputeInstanceNetworkInterface(subnetwork: .ref(subnet.selfLink))` | `ComputeInstanceNetworkInterface(subnetwork: subnet.ref)` |
| `backends: [ComputeBackendServiceBackendServiceBackend(group: ..., balancingMode: BackendServiceBalancingMode.rate)]` | `backend: [ComputeBackendServiceBackend(group: ..., balancingMode: .literal(.rate))]` |
| `disk: .literal([{'boot': true, 'source_image': 'debian-cloud/debian-12'}])` (`GoogleComputeRegionInstanceTemplate`) | `disk: [ComputeRegionInstanceTemplateDisk(boot: .literal(true), sourceImage: .literal('debian-cloud/debian-12'))]` |
| `instanceSchedulePolicy: .literal({'time_zone': 'Asia/Tokyo', ...})` | `kind: .instanceSchedulePolicy(ComputeResourcePolicyInstanceSchedulePolicy(timeZone: .literal('Asia/Tokyo'), ...))` |
| `snapshotSchedulePolicy: ComputeResourcePolicySnapshotSchedulePolicy(schedule: .daily(daysInCycle: .literal(1), startTime: .literal('04:00')), ...)` | `kind: .snapshotSchedulePolicy(ComputeResourcePolicySnapshotSchedulePolicy(schedule: .dailySchedule(ComputeResourcePolicyDailySchedule(daysInCycle: .literal(1), startTime: .literal('04:00'))), ...))` |
| `GoogleComputeRouter(network: vpc.ref, ...)` | `GoogleComputeRouter(network: .network(vpc.ref), ...)` |

Synth output changes in two ways, both accepted by the provider: a
`max_items = 1` block the hand helpers emitted as a one-element list
(`boot_disk.initialize_params`, `network_performance_config`) is an object,
and a network / subnetwork reference emits `id` where the examples passed
`self_link`.

#### Data and storage nested blocks use derived helper types

**Breaking (`terradart_google`)** — the AlloyDB, BigQuery, Bigtable, Cloud
SQL, Data Catalog, Dataplex, Dataproc Metastore, Filestore, Firestore,
Healthcare and Cloud Storage factories below no longer carry hand-written
helper classes or `TfArg<Map>` blocks; their nested blocks are derived
from the provider schema like the rest of the catalog. That puts every
Magic Modules exactly-one / at-most-one group inside them in a sealed type
and every input that names another resource (network, KMS key, dataset,
bucket, topic) on `RefTo<R>`.

- Helper classes are named `<Resource><BlockPath>`:
  `SqlDatabaseInstanceIpConfiguration` →
  `SqlDatabaseInstanceIpConfiguration` (likewise
  `BackupConfiguration`, `LocationPreference`, `MaintenanceWindow`;
  `SqlDatabaseInstanceDatabaseFlag` →
  `SqlDatabaseInstanceDatabaseFlags`),
  `StorageBucketBucketCors` / `BucketLogging` / `BucketWebsite` →
  `StorageBucketCors` / `Logging` / `Website`,
  `StorageBucketLifecycleAction` / `Condition` →
  `StorageBucketAction` / `Condition`,
  `BigqueryTableTableView` → `BigqueryTableView`, the
  `BigqueryTable*Options` classes → `BigqueryTableExternalDataConfiguration*Options`,
  `BigqueryTablePrimaryKey` / `ForeignKey` →
  `BigqueryTablePrimaryKey` / `ForeignKeys`,
  `FilestoreInstanceFileShare` / `Network` →
  `FilestoreInstanceFileShares` / `Networks`,
  `FirestoreFieldSingleFieldIndex` → `FirestoreFieldIndexes`,
  `AlloydbClusterMaintenanceWindow` →
  `AlloydbClusterMaintenanceWindows`. Each helper's
  doc names the block it models.
- Helper fields are `TfArg<T>` (`TfArg<Enum>` for enums), so they take dot
  shorthands: `writeDisposition: .literal(.writeTruncate)`. A list block
  with `max_items = 1` takes one helper, not a list
  (`StorageBatchOperationsJobBucketList.buckets`).
- New sealed arguments (the variant is the member name):

  | Factory | Argument | Members |
  |---------|----------|---------|
  | `GoogleBigqueryJob` | `configuration` (was `jobConfiguration`) | `query`, `load`, `copy`, `extract` |
  | `GoogleBigqueryAnalyticsHubListingSubscription` | `destination` | `destinationDataset` |
  | `GoogleBigqueryDatapolicyDataPolicy` | `dataMaskingPolicy` (the block is the sealed type) | `predefinedExpression`, `routine` |
  | `GoogleDatabaseMigrationServiceConnectionProfile` | `engine` | `alloydb`, `cloudsql`, `mysql`, `oracle`, `postgresql` |
  | `GoogleDataformRepository` git remote settings | `authentication` | `authenticationTokenSecretVersion`, `sshAuthenticationConfig`, `gitRepositoryLink` |
  | `GoogleDataplexTask` | `workload` | `spark`, `notebook` (a spark task's `driver`: `mainClass`, `mainJarFileUri`, `pythonScriptFile`, `sqlScript`, `sqlScriptFile`) |
  | `GoogleDataprocGdcSparkApplication` | `workload` (was `sparkApplicationConfig`) | `sparkApplicationConfig`, `pysparkApplicationConfig`, `sparkRApplicationConfig`, `sparkSqlApplicationConfig` |
  | `GoogleDataprocMetastoreService` | `capacity` (was `tier`) | `tier`, `scalingConfig` (itself sealed: `instanceSize`, `scalingFactor`, `autoscalingConfig`) |
  | `GoogleDatastreamConnectionProfile` | `endpoint` (was `gcsProfile` etc.) | the seven `*Profile` blocks |
  | `GoogleDatastreamPrivateConnection` | `connectivity` (was `vpcPeeringConfig`) | `vpcPeeringConfig`, `pscInterfaceConfig` |
  | `GoogleDatastreamStream` | `backfill` (was `backfillNone`) | `backfillNone`, `backfillAll` |
  | `GoogleFilestoreInstance` | `performanceConfig` (the block is the sealed type) | `fixedIops`, `iopsPerTb` |
  | `GoogleFirestoreField` index | `mode` | `order`, `arrayConfig` |
  | `GoogleStorageBatchOperationsJob` | `operation`; a bucket's `objects` | `putMetadata`, `putObjectHold`, `rewriteObject`, `deleteObject`; `prefixList`, `manifest` |
  | `GoogleStorageInsightsDatasetConfig` | `cloudStorageBuckets`, `cloudStorageLocations` (was `includeCloudStorageBuckets`) | include / exclude |
  | `GoogleAlloydbCluster` | `restore`; backup policy `retention` | `restoreBackupSource`, `restoreContinuousBackupSource`; `timeBasedRetention`, `quantityBasedRetention` |
  | `GoogleSpannerInstance` autoscaling limits | `min`, `max` | node / processing-unit counts |

- `BigqueryDataTransferConfigSensitiveParams` is derived too: the
  `BigqueryDataTransferConfigSecretAccessKey` sealed type and its
  `WriteOnly` / `Plaintext` variants are replaced by the derived
  `secretAccessKey: .secretAccessKeyWo(...)` (or `.secretAccessKey(...)`),
  with `secretAccessKeyWoVersion` beside it.
- `GoogleBigqueryDataset` and `GoogleBigqueryDatasetAccess` keep their
  hand-written `access` grantee types; the `datasetId` of their view,
  dataset and routine references takes `RefTo<GoogleBigqueryDataset>`.
- Newly exposed inputs, among them: `GoogleAlloydbCluster`
  `continuousBackupConfig`, `encryptionConfig`, `pscConfig`, `restore`,
  `secondaryConfig`; `GoogleAlloydbInstance` `networkConfig`,
  `readPoolConfig`, `queryInsightsConfig`; `GoogleFilestoreInstance`
  `kmsKeyName`, `performanceConfig`, `directoryServices`, `protocol`;
  `GoogleDataprocMetastoreService` `encryptionConfig`, `networkConfig`,
  `scheduledBackup`; `GoogleHealthcareFhirStore` `notificationConfigs`,
  `streamConfigs`; `GoogleLookerInstance` `pscConfig`; `GoogleNetappVolume`
  `blockDevices`, `tieringPolicy`; `GoogleRedisCluster` `aclPolicy`,
  `crossClusterReplicationConfig`; `GoogleSqlDatabaseInstance` `clone`,
  `restoreBackupContext`; `GoogleStorageTransferJob` `eventStream`,
  `replicationSpec`; `GoogleSpannerInstance` `autoscalingConfig`.
- `GoogleDataFusionInstance`, `GoogleBigqueryBiReservation`,
  `GoogleOracleDatabaseCloudVmCluster` and
  `GoogleOracleDatabaseGoldengateConnection` take typed helpers instead of
  `TfArg<Map>` / `TfArg<List<Map>>` blocks.

| Before | After |
|--------|-------|
| `GoogleBigqueryJob(jobConfiguration: .query(query: ..., destinationTable: BigqueryJobDestinationTable(datasetId: .ref(dataset.datasetIdRef), ...), writeDisposition: BigqueryJobWriteDisposition.writeTruncate))` | `GoogleBigqueryJob(configuration: .query(BigqueryJobQuery(query: ..., destinationTable: BigqueryJobDestinationTable(datasetId: dataset.ref, ...), writeDisposition: .literal(.writeTruncate))))` |
| `SqlDatabaseInstanceSettings(ipConfiguration: SqlDatabaseInstanceIpConfiguration(...))` | `SqlDatabaseInstanceSettings(ipConfiguration: SqlDatabaseInstanceIpConfiguration(...))` |
| `StorageBucketLifecycleAction(type: LifecycleActionType.setStorageClass, storageClass: BucketStorageClass.archive)` | `StorageBucketAction(type: .literal(.setStorageClass), storageClass: .literal(.archive))` |
| `GoogleFilestoreInstance(fileShares: FilestoreInstanceFileShare(...), networks: [FilestoreInstanceNetwork(network: .ref(vpc.id), modes: const [FilestoreInstanceNetworkMode.modeIpv4])])` | `GoogleFilestoreInstance(fileShares: FilestoreInstanceFileShares(...), networks: [FilestoreInstanceNetworks(network: vpc.ref, modes: [.literal(.modeIpv4)])])` |
| `GoogleDataplexTask(workload: .spark(sqlScript: ...))` | `GoogleDataplexTask(workload: .spark(DataplexTaskSpark(driver: .sqlScript(...))))` |
| `GoogleDataprocMetastoreService(tier: .literal(.developer))` | `GoogleDataprocMetastoreService(capacity: .tier(.literal(.developer)))` |
| `GoogleStorageBatchOperationsJob(bucketList: StorageBatchOperationsJobBucketList(buckets: [StorageBatchOperationsJobBuckets(bucket: .ref(bucket.nameRef), prefixList: ...)]), operation: .putMetadata(customMetadata: ...))` | `GoogleStorageBatchOperationsJob(bucketList: StorageBatchOperationsJobBucketList(buckets: StorageBatchOperationsJobBuckets(bucket: bucket.ref, objects: .prefixList(...))), operation: .putMetadata(StorageBatchOperationsJobPutMetadata(customMetadata: ...)))` |

Synth output changes in two ways, both accepted by the provider: a
`max_items = 1` block the hand helpers emitted as a one-element list
(`settings`, `ip_configuration`, `versioning`, `lifecycle_rule.action`,
`query`, `file_shares`, ...) is an object, and a reference emits the
attribute the reference ledger names — `GoogleAlloydbCluster`
`network_config.network` emits `id` where the examples passed `self_link`,
and `GoogleFilestoreInstance` `networks.network` emits the network `name`,
which is what the Filestore API reads.

#### Serverless and application-platform nested blocks use derived helper types

**Breaking (`terradart_google`)** — the Cloud Run v2, Cloud Functions,
Cloud Build, Cloud Scheduler, Cloud Tasks, Pub/Sub, Eventarc, Artifact
Registry, Cloud Deploy, App Engine, Colab, Discovery Engine, Apigee and
Vertex AI factories below drop their hand-written helper classes and
`TfArg<Map>` blocks for helpers derived from the provider schema, as the
data and storage factories did. Every Magic Modules exactly-one /
at-most-one group inside them becomes a sealed type, and every input that
names another resource takes `RefTo<R>`.

- Helper classes are named `<Resource><BlockPath>`. The renames most
  callers meet:

  | Before | After |
  |--------|-------|
  | `CloudRunV2ServiceServiceContainer` | `CloudRunV2ServiceContainers` |
  | `CloudRunV2ServiceContainerPort` / `ContainerResources` | `CloudRunV2ServicePorts` / `ContainersResources` |
  | `CloudRunV2ServiceEnvVar` | `CloudRunV2ServiceEnv` |
  | `CloudRunV2ServiceServiceVolume` | `CloudRunV2ServiceVolumes` |
  | `CloudRunV2ServiceVpcAccess` / `VpcNetworkInterface` | `CloudRunV2ServiceVpcAccess` / `TemplateVpcAccessNetworkInterfaces` |
  | `CloudRunV2ServiceServiceScaling` | `CloudRunV2ServiceScaling` |
  | `CloudRunV2JobTaskTemplate` / `JobContainer` | `CloudRunV2JobTemplateTemplate` / `JobTemplateTemplateContainers` |
  | `CloudRunV2WorkerPoolInstanceSplit` | `CloudRunV2WorkerPoolInstanceSplits` |
  | `CloudSchedulerJobSchedulerRetryConfig` | `CloudSchedulerJobRetryConfig` |
  | `CloudSchedulerJobHttpOidcToken` / `HttpOauthToken` | `CloudSchedulerJobOidcToken` / `HttpTargetOauthToken` |
  | `CloudTasksQueueQueueHttpTarget` | `CloudTasksQueueHttpTarget` |
  | `PubsubSubscriptionOidcToken` / `NoWrapper` | `PubsubSubscriptionOidcToken` / `PushConfigNoWrapper` |
  | `PubsubSubscriptionBigQueryConfig` | `PubsubSubscriptionBigqueryConfig` |
  | `ArtifactRegistryRepositoryArtifactRegistry*` | `ArtifactRegistryRepository*` (`CleanupPolicies`, `DockerConfig`, `MavenConfig`, ...) |
  | `EventarcTriggerCloudRunService` / `HttpEndpoint` | `EventarcTriggerCloudRunService` / `DestinationHttpEndpoint` |
  | `EventarcMessageBusLoggingConfig` (on `GoogleEventarcPipeline`) | `EventarcPipelineLoggingConfig` |
  | `Cloudfunctions2FunctionEventFilter` | `Cloudfunctions2FunctionEventFilters` |
  | `StorageSource` / `RepoSource` (Cloud Functions build source) | `Cloudfunctions2FunctionStorageSource` / `SourceRepoSource`, passed as `.storageSource(...)` / `.repoSource(...)` |
  | `AutomaticUpdatePolicy` / `OnDeployUpdatePolicy` | `Cloudfunctions2FunctionAutomaticUpdatePolicy` / `OnDeployUpdatePolicy`, passed as `.automaticUpdatePolicy(...)` / `.onDeployUpdatePolicy(...)` |

  Each helper's doc names the block it models.
- Helper fields are `TfArg<T>`, so they take dot shorthands
  (`containerPort: .literal(8080)`).
- `GoogleClouddeployTarget`, `GoogleClouddeployAutomation`,
  `GoogleColabRuntimeTemplate`, `GoogleEventarcPipeline`, the Pub/Sub
  `messageTransforms` / `messageStoragePolicy` inputs and the Vertex AI
  `encryptionSpec` inputs take typed helpers instead of `TfArg<Map>` /
  `TfArg<List<Map>>` blocks.
- Sealed arguments (the variant is the member name):

  | Factory or helper | Argument | Members |
  |-------------------|----------|---------|
  | `CloudRunV2*TemplateContainersEnv` | `source` (was `source`) | `value`, `valueSource` |
  | `CloudRunV2*TemplateVolumes` | `source` (was `source`) | `cloudSqlInstance`, `emptyDir`, `gcs`, `nfs`, `secret` |
  | `CloudRunV2ServiceVpcAccess` | `connection` | `connector`, `networkInterfaces` |
  | `CloudRunV2ServiceBinaryAuthorization`, `CloudRunV2JobBinaryAuthorization` | `policy` | `useDefault`, `policy` |
  | `GoogleCloudRunV2Job` | `executionToken` | `startExecutionToken`, `runExecutionToken` |
  | `GoogleCloudSchedulerJob` | `target` | `pubsubTarget`, `httpTarget`, `appEngineHttpTarget` |
  | `CloudTasksQueueHttpTarget` | `token` | `oauthToken`, `oidcToken` |
  | `GoogleCloudbuildTrigger` | `buildSpec` | `filename`, `build`, `gitFileSource` |
  | `CloudbuildTriggerGithub`, `RepositoryEventConfig`, `BitbucketServerTriggerConfig` | `event`; a push's `revision` | `pullRequest`, `push`; `branch`, `tag` |
  | `CloudbuildTriggerTemplate`, build `repoSource` | `revision` | `branchName`, `tagName`, `commitSha` |
  | `Cloudfunctions2FunctionBuildConfig` | `updatePolicy` (required, as Magic Modules declares); `source` (the block is the sealed type) | `automaticUpdatePolicy`, `onDeployUpdatePolicy`; `storageSource`, `repoSource` |
  | `Cloudfunctions2FunctionServiceConfig` | `connection` | `vpcConnector`, `directVpcNetworkInterface` |
  | `PubsubSubscriptionBigqueryConfig` | `schema` | `useTopicSchema`, `useTableSchema` |
  | `PubsubTopicIngestionDataSourceSettings` | `source`; Cloud Storage `format` | `awsKinesis`, `cloudStorage`, `azureEventHubs`, `awsMsk`, `confluentCloud`; `textFormat`, `avroFormat`, `pubsubAvroFormat` |
  | `ArtifactRegistryRepositoryRemoteRepositoryConfig` | `format`; each `*Repository` block is itself sealed | the `*Repository` blocks; `publicRepository`, `customRepository` |
  | `GoogleClouddeployAutomation` | each `rules` element and each repair phase is itself sealed | the four `*Rule` blocks; `retry`, `rollback` |
  | `GoogleAppEngineStandardAppVersion` | `scaling`, `legacyServices` (were `automaticScaling` / `manualScaling`, `appEngineApis`) | `automaticScaling`, `basicScaling`, `manualScaling`; `appEngineApis`, `appEngineBundledServices` |
  | `GoogleApigeeSecurityAction` | `effect` (was `deny` etc.) | `allow`, `deny`, `flag` |
  | `GoogleColabSchedule` | `request` (was `createNotebookExecutionJobRequest`) | `createNotebookExecutionJobRequest`, `createPipelineJobRequest` |
  | `GoogleColabNotebookExecution` | `source`, `compute`, `identity` (unchanged names) | as before |
  | `GoogleDiscoveryEngineControl` | `action`; boost action `boost` | the five `*Action` blocks; `fixedBoost`, `interpolationBoostSpec` |
  | `GoogleDiscoveryEngineDataConnector` | `params` (was `jsonParams`) | `params`, `jsonParams` |
  | `GoogleVertexAiFeatureOnlineStoreFeatureview` | `source`; `syncConfig` (the block is the sealed type) | `bigQuerySource`, `featureRegistrySource`; `cron`, `continuous` |

- A hand-sealed variant used to take the member's fields inline; a derived
  variant takes the member's helper: `.pubsubTarget(topicName: ...)` is
  `.pubsubTarget(CloudSchedulerJobPubsubTarget(topicName: ...))`.
- Newly exposed inputs, among them: `GoogleCloudRunV2Service` /
  `GoogleCloudRunV2Job` `binaryAuthorization` and volume sources on every
  container; `GoogleColabNotebookExecution` `workbenchRuntime`;
  `GoogleDiscoveryEngineControl` `conditions`; the Cloud Deploy target and
  automation blocks; the App Engine scaling blocks.
- `GoogleVertexAiFeatureOnlineStore` keeps its hand-written `storage`
  sealed type, and `GoogleAppEngineFlexibleAppVersion` its `scaling`.

| Before | After |
|--------|-------|
| `CloudRunV2ServiceServiceContainer(env: [CloudRunV2ServiceEnvVar(name: .literal('DB'), source: .secret(secret: .literal('db'), version: .literal('latest')))])` | `CloudRunV2ServiceContainers(env: [CloudRunV2ServiceEnv(name: .literal('DB'), source: .valueSource(CloudRunV2ServiceValueSource(secretKeyRef: CloudRunV2ServiceSecretKeyRef(secret: .literal('db'), version: .literal('latest')))))])` |
| `CloudRunV2ServiceVpcAccess(connector: .ref(connector.selfLink))` | `CloudRunV2ServiceVpcAccess(connection: .connector(.ref(connector.selfLink)))` |
| `GoogleCloudSchedulerJob(target: .pubsubTarget(topicName: .ref(topic.id)))` | `GoogleCloudSchedulerJob(target: .pubsubTarget(CloudSchedulerJobPubsubTarget(topicName: .of(topic))))` |
| `GoogleCloudbuildTrigger(repositoryEventConfig: CloudbuildTriggerRepositoryEventConfig(push: CloudbuildTriggerPushFilter(branch: ...)), buildSpec: .filename(filename: ...))` | `GoogleCloudbuildTrigger(repositoryEventConfig: CloudbuildTriggerRepositoryEventConfig(event: .push(CloudbuildTriggerBitbucketServerTriggerConfigPush(revision: .branch(...)))), buildSpec: .filename(...))` |
| `Cloudfunctions2FunctionBuildConfig(source: .storageSource(bucket: ..., object: ...))` | `Cloudfunctions2FunctionBuildConfig(source: .storageSource(Cloudfunctions2FunctionStorageSource(bucket: bucket.ref, object: ...)), updatePolicy: .automaticUpdatePolicy(Cloudfunctions2FunctionAutomaticUpdatePolicy()))` |
| `GoogleClouddeployTarget(run: .literal({'location': ...}))` | `GoogleClouddeployTarget(run: ClouddeployTargetRun(location: .literal(...)))` |
| `GoogleColabSchedule(createNotebookExecutionJobRequest: .literal({...}))` | `GoogleColabSchedule(request: .createNotebookExecutionJobRequest(ColabScheduleCreateNotebookExecutionJobRequest(...)))` |

Synth output changes in two ways, both accepted by the provider: a
`max_items = 1` block the hand helpers emitted as a one-element list
(`template`, `scaling`, `build_config`, `service_config`, `destination`,
`repository_event_config.push`, `logging_config`, ...) is an object, and a
Cloud Functions build config the example left without an update policy
emits `automatic_update_policy {}`, the provider's default.

#### Security and operations nested blocks use derived helper types

**Breaking (`terradart_google`)** — the Certificate Manager, Private CA,
Secret Manager, IAM workload / workforce identity, Sensitive Data
Protection (DLP), Cloud Monitoring, Cloud Logging, OS Config, Network
Security TLS policy, Identity Platform, Access Context Manager and
Chronicle factories below drop their hand-written helper classes and
`TfArg<Map>` blocks for helpers derived from the provider schema, as the
serverless factories did. Every Magic Modules exactly-one / at-most-one
group inside them becomes a sealed type. Top-level argument names are
unchanged; what changes is the helper a sealed variant takes.

- Helper classes are named `<Resource><BlockPath>`. The renames most
  callers meet:

  | Before | After |
  |--------|-------|
  | `MonitoringAlertPolicyAlertCondition` | `MonitoringAlertPolicyConditions` |
  | `MonitoringAlertPolicyConditionThreshold` / `Aggregation` | `MonitoringAlertPolicyConditionThreshold` / `ConditionsConditionThresholdAggregations` (likewise the other `Condition*` blocks) |
  | `MonitoringAlertPolicyNotificationRateLimit` / `DocumentationLink` | `MonitoringAlertPolicyNotificationRateLimit` / `DocumentationLinks` |
  | `MonitoringSloGoodTotalRatio` | `MonitoringSloGoodTotalRatio` |
  | `MonitoringUptimeCheckConfigContentMatcher` / `AcceptedResponseStatus` | `MonitoringUptimeCheckConfigContentMatchers` / `HttpCheckAcceptedResponseStatusCodes` |
  | `MonitoringUptimeCheckConfigHttpAuthInfo` | `MonitoringUptimeCheckConfigAuthInfo` |
  | `SecretManagerSecretReplica` / `SecretTopic` | `SecretManagerSecretReplicas` / `SecretManagerSecretTopics` |
  | `PrivatecaCertificateAuthoritySubjectConfig` / `Subject` / `X509Config` | `PrivatecaCertificateAuthoritySubjectConfig` / `ConfigSubjectConfigSubject` / `ConfigX509Config` |
  | `IamWorkloadIdentityPoolProvider{Aws,Oidc,Saml,X509}Trust` | `IamWorkloadIdentityPoolProvider{Aws,Oidc,Saml,X509}` |
  | `IamWorkforcePoolProvider{Oidc,Saml}Trust` | `IamWorkforcePoolProvider{Oidc,Saml}` |
  | `CertificateManagerCertificateManagedProvisioning` / `SelfManagedProvisioning` | `CertificateManagerCertificateManaged` / `SelfManaged` |

  Each helper's doc names the block it models.
- Helper fields are `TfArg<T>` (`TfArg<Enum>` for enums), so they take dot
  shorthands: `perSeriesAligner: .literal(.alignNextOlder)`,
  `requestMethod: .literal(.get)`. A list of strings is one
  `TfArg<List<String>>` (`allowedAudiences: .literal([...])`).
- A hand-sealed variant used to take the member's fields inline; a derived
  variant takes the member's helper: `.regex(pattern: ...)` is
  `.regex(DataLossPreventionStoredInfoTypeRegex(pattern: ...))`,
  `SecretManagerSecretReplication.userManaged([...])` is
  `.userManaged(SecretManagerSecretUserManaged(replicas: [...]))`.
  Presets the hand helpers carried are gone:
  `PrivatecaCertificateAuthorityX509Config.rootCa()` is spelled out as
  `caOptions` + `keyUsage`.
- A write-only input and its plaintext sibling are one sealed argument,
  named after the plaintext input: `password: .passwordWo(...)`
  (`GoogleAlloydbUser`, `GoogleAlloydbCluster` `initialUser`),
  `privateKey: .privateKey(...)` / `.privateKeyWo(...)`
  (`GoogleComputeSslCertificate`, `GoogleComputeRegionSslCertificate`, the
  Certificate Manager self-managed block), `credential: .authTokenWo(...)`
  (`MonitoringNotificationChannelSensitiveLabels`),
  `secretAccessKey: .secretAccessKeyWo(...)`
  (`BigqueryDataTransferConfigSensitiveParams`). The provider rejects
  setting both.
- New sealed arguments (the variant is the member name):

  | Factory or helper | Argument | Members |
  |-------------------|----------|---------|
  | `GoogleDataLossPreventionDeidentifyTemplate` | `deidentifyConfig` (was a `TfArg<Map>`) | `infoTypeTransformations`, `recordTransformations`, `imageTransformations` |
  | `DataLossPreventionJobTriggerInspectJob…CloudStorageOptions` | `fileSet` | `url`, `regexFileSet` |
  | `GoogleMonitoringSlo` request- and windows-based SLIs | `requestBasedSli` (the block is the sealed type); windows `criterion` | `goodTotalRatio`, `distributionCut`; `goodBadMetricFilter`, `goodTotalRatioThreshold`, `metricMeanInRange`, `metricSumInRange` |
  | `MonitoringAlertPolicyConditionSql` | `schedule`, `test` | `minutes`, `hourly`, `daily`; `rowCountTest`, `booleanTest` |
  | `GoogleOsConfigPatchDeployment` | `schedule` (unchanged name); a recurring schedule's `monthly`; each pre / post step `script` | `oneTimeSchedule`, `recurringSchedule`; `weekDayOfMonth`, `monthDay`; `localPath`, `gcsObject` |
  | `GoogleLoggingSavedQuery` | `definition` (unchanged name); a logging query's summary field | `loggingQuery`, `opsAnalyticsQuery`; `summaryFieldStart`, `summaryFieldEnd` |
  | `GoogleAccessContextManagerGcpUserAccessBinding` | `subject` (was `groupKey`, a nullable string) | `groupKey`, `principal` |
  | `GoogleNetworkSecurityClientTlsPolicy`, `…ServerTlsPolicy` | `clientCertificate`, `serverCertificate`; each validation CA | `certificateProviderInstance`, `grpcEndpoint` |
  | `GoogleIdentityPlatformConfig` | `smsRegionConfig` (the block is the sealed type) | `allowByDefault`, `allowlistOnly` |
  | `GooglePrivatecaCertificateAuthority` | `keySpec` (the block is the sealed type, was a helper class); `subordinateConfig` | `algorithm`, `cloudKmsKeyVersion`; `certificateAuthority`, `pemIssuerChain` |

- Newly exposed inputs, among them: `GoogleSecretManagerSecret`
  `secretType`; `GoogleIdentityPlatformConfig` `signIn`, `mfa`,
  `blockingFunctions`, `client`, `monitoring`, `multiTenant`, `quota`,
  `smsRegionConfig`; `GooglePrivatecaCertificateAuthority` `lifetime`,
  `gcsBucket`, `subordinateConfig`, `pemCaCertificate`,
  `userDefinedAccessUrls`;
  `GoogleAccessContextManagerGcpUserAccessBinding` `dryRunAccessLevels`;
  `GoogleSecretManagerRegionalSecret`
  `customerManagedEncryption`, `rotation`, `topics`;
  `GoogleIamWorkloadIdentityPool` `inlineCertificateIssuanceConfig`,
  `inlineTrustConfig`; `GoogleIamWorkforcePoolProvider`
  `detailedAuditLogging`, `scimUsage`, `extendedAttributesOauth2Client`,
  `extraAttributesOauth2Client`; `GoogleLoggingProjectBucketConfig`
  `cmekSettings`, `indexConfigs`; `GoogleObservabilityBucket`
  `cmekSettings`; the OS Config `exec` / `file` / `pkg` / `repository`
  resource blocks, which `GoogleOsConfigOsPolicyAssignment` and
  `GoogleOsConfigV2PolicyOrchestrator` took as `TfArg<List<Map>>`.

| Before | After |
|--------|-------|
| `replication: SecretManagerSecretReplication.auto()` | `replication: const .auto(SecretManagerSecretAuto())` |
| `sli: .requestBasedSli(goodTotalRatio: MonitoringSloGoodTotalRatio(goodServiceFilter: ..., totalServiceFilter: ...))` | `sli: .requestBasedSli(.goodTotalRatio(MonitoringSloGoodTotalRatio(goodServiceFilter: ..., totalServiceFilter: ...)))` |
| `conditions: [MonitoringAlertPolicyAlertCondition(conditionThreshold: MonitoringAlertPolicyConditionThreshold(aggregations: [MonitoringAlertPolicyAggregation(perSeriesAligner: Aligner.percentile95)]))]` | `conditions: [MonitoringAlertPolicyConditions(conditionThreshold: MonitoringAlertPolicyConditionThreshold(aggregations: [MonitoringAlertPolicyAggregations(perSeriesAligner: .literal(.percentile95))]))]` |
| `target: .monitoredResource(type: .literal('uptime_url'), labels: {...})` | `target: .monitoredResource(MonitoringUptimeCheckConfigMonitoredResource(type: .literal('uptime_url'), labels: .literal({...})))` |
| `trustSource: .oidc(issuerUri: ..., allowedAudiences: [.literal('aud')])` | `trustSource: .oidc(IamWorkloadIdentityPoolProviderOidc(issuerUri: ..., allowedAudiences: .literal(['aud'])))` |
| `provisioning: .managed(domains: ['app.example.com'], dnsAuthorizations: [.ref(auth.id)])` | `provisioning: .managed(CertificateManagerCertificateManaged(domains: .literal(['app.example.com']), dnsAuthorizations: .literal([auth.id.interpolation])))` |
| `GoogleAlloydbUser(passwordWo: .literal(pw), ...)` | `GoogleAlloydbUser(password: .passwordWo(.literal(pw)), ...)` |
| `GoogleComputeSslCertificate(privateKey: TfArg.variable('key'), ...)` | `GoogleComputeSslCertificate(privateKey: .privateKey(TfArg.variable('key')), ...)` |
| `GoogleDataLossPreventionStoredInfoType(definition: .regex(pattern: .literal(r'\d{4}')))` | `GoogleDataLossPreventionStoredInfoType(definition: .regex(DataLossPreventionStoredInfoTypeRegex(pattern: .literal(r'\d{4}'))))` |
| `GoogleDataLossPreventionJobTrigger(inspectJob: .literal({...}), triggers: .literal([...]))` | `GoogleDataLossPreventionJobTrigger(inspectJob: DataLossPreventionJobTriggerInspectJob(...), triggers: [DataLossPreventionJobTriggerTriggers(...)])` |

Synth output changes in one way, accepted by the provider: a
`max_items = 1` block the hand helpers emitted as a one-element list
(`managed`, `config`, `key_spec`, `regex`, `oidc`, `alert_strategy`,
`condition_threshold`, `request_based_sli`, `http_check`,
`monitored_resource`, `logging_query`, `one_time_schedule`, ...) is an
object.

#### GKE nested blocks use derived helper types

**Breaking (`terradart_google`)** — `GoogleContainerCluster` and
`GoogleContainerNodePool` take a derived helper for every nested block
instead of `TfArg<Map>` (a repeated block is a `List` of helpers). Helpers
are named `ContainerCluster<BlockPath>` / `ContainerNodePool<BlockPath>`,
and their fields are `TfArg<T>`. The references inside them are typed:
`network` / `subnetwork` in `network_config`, `service_account` in
`node_config` and the autoprovisioning defaults, the
`database_encryption` key, the notification Pub/Sub topic and the usage
export dataset take `RefTo<R>`.

| Before | After |
|--------|-------|
| `workloadIdentityConfig: .literal({'workload_pool': TfArg.literal(pool)})` | `workloadIdentityConfig: ContainerClusterWorkloadIdentityConfig(workloadPool: .literal(pool))` |
| `addonsConfig: .literal({'gke_backup_agent_config': {'enabled': TfArg.literal(true)}})` | `addonsConfig: ContainerClusterAddonsConfig(gkeBackupAgentConfig: ContainerClusterGkeBackupAgentConfig(enabled: .literal(true)))` |
| `nodeConfig: .literal({'machine_type': TfArg.literal('e2-medium')})` | `nodeConfig: ContainerNodePoolNodeConfig(machineType: .literal('e2-medium'))` |

Newly exposed inputs: `GoogleContainerCluster` `dataplaneOptimizationMode`,
`deletionPolicy`, `desiredEmulatedVersion`, `ignoreNodeCountChanges`,
`skipNodePoolRefresh`, `nodeCreationConfig`, `rollbackSafeUpgrade`,
`secretSyncConfig`; `GoogleContainerNodePool` `deletionPolicy`,
`ignoreNodeCountChanges`, `maintenancePolicy`.

`GoogleGkeHubScopeRbacRoleBinding` took only `user`; the Magic Modules
`user` / `group` exactly-one group is now the required sealed argument
`principal`, so a Google Group can be bound too. Synth output is unchanged.

| Before | After |
|--------|-------|
| `user: .literal('alice@example.com')` | `principal: .user(.literal('alice@example.com'))` |
| *(not available)* | `principal: .group(.literal('team@example.com'))` |

#### Monitoring snooze and Gemini observability settings use derived helper types

**Breaking (`terradart_google`)** — the blocks the 8.x schema bumps left as
`TfArg<Map>` take the helper types `terradart wrap` derives from the
provider schema. Synth output is unchanged.

| Before | After |
|--------|-------|
| `GoogleMonitoringSnooze(criteria: .literal({'policies': [...]}), interval: .literal({'end_time': ...}))` | `GoogleMonitoringSnooze(criteria: MonitoringSnoozeCriteria(policies: .literal([...])), interval: MonitoringSnoozeInterval(endTime: ...))` |
| `GoogleGeminiGdaObservabilitySetting(conversationalAnalyticsSetting: .literal({'logging_enabled': true}))` | `GoogleGeminiGdaObservabilitySetting(conversationalAnalyticsSetting: GeminiGdaObservabilitySettingConversationalAnalyticsSetting(loggingEnabled: .literal(true)))` |
| `GoogleGeminiGibqObservabilitySetting(conversationalAnalyticsSetting: .literal({...}))` | `GoogleGeminiGibqObservabilitySetting(conversationalAnalyticsSetting: GeminiGibqObservabilitySettingConversationalAnalyticsSetting(...))` |

#### `GoogleStorageFtpServer` `config` uses derived helper types

**Breaking (`terradart_google`)** — the hand-written `StorageFtpServerConfig`
from 0.30.0 is replaced by the sealed argument `terradart wrap` derives from
the Magic Modules `internal_config` / `external_config` group. The argument
keeps its name, `config`; its variants are named after the members and take
the derived block helpers. The consumer-list entry classes are renamed, and
`allowedCidrBlocks` is a `TfArg<List<String>>`. Synth output is unchanged.

| Before | After |
|--------|-------|
| `config: StorageFtpServerConfig.internal(consumerAcceptList: [...], consumerRejectList: [...])` | `config: .internalConfig(StorageFtpServerInternalConfig(consumerAcceptList: [...], consumerRejectList: [...]))` |
| `config: StorageFtpServerConfig.external(allowedCidrBlocks: ...)` | `config: .externalConfig(StorageFtpServerExternalConfig(allowedCidrBlocks: ...))` |
| `StorageFtpServerConsumerAccept(project: ..., connectionLimit: ...)` | `StorageFtpServerConsumerAcceptList(project: ..., connectionLimit: ...)` |
| `StorageFtpServerConsumerReject(project: ...)` | `StorageFtpServerConsumerRejectList(project: ...)` |

#### The last hand-written Google sealed helpers are derived

**Breaking (`terradart_google`)** — six factories that kept a hand-written
sealed helper take the helpers `terradart wrap` derives, so each variant
wraps the block's own helper class and nested enum fields are
`TfArg<Enum>`. Synth output is unchanged.

| Before | After |
|--------|-------|
| `ConfigDeploymentTerraformBlueprint(source: .git(repo: ..., ref: ...))` | `ConfigDeploymentTerraformBlueprint(source: .gitSource(ConfigDeploymentGitSource(repo: ..., ref: ...)))` |
| `source: .gcs(gcsSource: .literal('gs://b/bp.zip'))` | `source: .gcsSource(.literal('gs://b/bp.zip'))` |
| `ConfigDeploymentInputValue(variableName: ..., inputValue: ...)` | `ConfigDeploymentInputValues(variableName: ..., inputValue: ...)` |
| `controlPlane: .remote(nodeLocation: ...)` | `controlPlane: .remote(EdgecontainerClusterRemote(nodeLocation: ...))` |
| `EdgecontainerClusterSharedDeploymentPolicy.allowed` | `EdgecontainerClusterSharedDeploymentPolicy.allowed` |
| `source: .codebase(branch: .literal('main'))` | `source: .codebase(FirebaseAppHostingBuildCodebase(branch: .literal('main')))` |
| `GkeBackupRestorePlanRestoreConfig(allNamespaces: .literal(true), namespacedResourceRestoreMode: GkeBackupRestorePlanNamespacedResourceRestoreMode.deleteAndRestore)` | `GkeBackupRestorePlanRestoreConfig(namespaces: .allNamespaces(.literal(true)), namespacedResourceRestoreMode: .literal(.deleteAndRestore))` |
| `ragManagedDbConfig: const .basic()` | `ragManagedDbConfig: const .basic(VertexAiRagEngineConfigBasic())` |
| `attachment: .linkedVpcNetwork(uri: .ref(vpc.id))` | `attachment: .linkedVpcNetwork(NetworkConnectivitySpokeLinkedVpcNetwork(uri: .ref(vpc.id)))` |

`GkeBackupRestorePlanRestoreConfig`'s five namespace selectors are one
required sealed `namespaces` argument, and the restore plan's other hand
enums are named after their block (`GkeBackupRestorePlanRestoreConfig*`).
`GoogleEdgecontainerCluster.controlPlane` is optional, as in the provider
schema. The spoke's `linked_producer_vpc_network` `network` takes
`RefTo<GoogleComputeNetwork>`; `attachment` stays required.

`GoogleIamWorkforcePoolProvider` takes `extendedAttributesOauth2Client` and
`scimUsage` as one nullable sealed argument, because the API rejects a
provider that sets both:

| Before | After |
|--------|-------|
| `scimUsage: .literal(IamWorkforcePoolProviderScimUsage.enabledForGroups)` | `groupSource: .scimUsage(.literal(.enabledForGroups))` |
| `extendedAttributesOauth2Client: IamWorkforcePoolProviderExtendedAttributesOauth2Client(...)` | `groupSource: .extendedAttributesOauth2Client(IamWorkforcePoolProviderExtendedAttributesOauth2Client(...))` |

`GoogleCesApp` no longer takes `dataStoreSettings`, and
`ChronicleFeedFailureDetails` is gone: both blocks are output-only, and
the API ignored them.

#### Remaining Compute, networking and DNS blocks use derived helper types

**Breaking (`terradart_google`)** — every Compute, networking, DNS and
certificate override now sets `deriveNestedTypes`, so the blocks that
still took `TfArg<Map>` take the helper `terradart wrap` derives from the
provider schema (a repeated block is a `List` of helpers). Most are IAM
conditions: `condition` on the 26 Compute, DNS and network IAM
member / binding factories takes `<Resource>Condition`. Synth output is
unchanged.

| Before | After |
|--------|-------|
| `condition: .literal({'title': 't', 'expression': 'e'})` | `condition: ComputeDiskIamMemberCondition(title: .literal('t'), expression: .literal('e'))` |
| `instances: .literal([{'name': 'vm-1'}])` | `instances: [ComputeBulkPerInstanceConfigInstances(name: .literal('vm-1'))]` |
| `secondaryDisk: .literal({'disk': disk.id.interpolation})` | `secondaryDisk: ComputeDiskAsyncReplicationSecondaryDisk(disk: .ref(disk.id))` |
| `interface: .literal([{'id': 0, 'ip_address': '203.0.113.1'}])` | `interface: [ComputeExternalVpnGatewayInterface(id: .literal(0), ipAddress: .literal('203.0.113.1'))]` |
| `extensionPolicies: .literal([{'extension_name': 'ops-agent'}])` | `extensionPolicies: [ComputeZoneVmExtensionPolicyExtensionPolicies(extensionName: .literal('ops-agent'))]` |

`GoogleComputeInstanceGroup.namedPort` and `GoogleDnsResponsePolicy`'s
`networks` / `gkeClusters` are typed the same way.

Newly exposed inputs: `params` (resource manager tags) on
`GoogleComputeExternalVpnGateway`, `GoogleComputeHaVpnGateway`,
`GoogleComputeInstantSnapshot`, `GoogleComputeInterconnect`,
`GoogleComputeVpnGateway` and `GoogleComputeVpnTunnel`;
`GoogleComputeHaVpnGateway.vpnInterfaces`,
`GoogleComputeInterconnect.macsec`, `GoogleComputeVpnTunnel.cipherSuite`,
`GoogleComputeZoneVmExtensionPolicy.instanceSelectors`, and `condition`
on the two network firewall policy IAM members.

#### Remaining data, analytics and storage blocks use derived helper types

**Breaking (`terradart_google`)** — every BigQuery, BigLake, Dataplex,
Dataproc, Cloud Storage, Healthcare, Data Catalog, Bigtable, Spanner,
Cloud SQL, Firestore, Filestore, Data Fusion, Dataform, Pub/Sub, Document
AI and Discovery Engine override, plus the Google data sources, now sets
`deriveNestedTypes`, so the blocks that still took `TfArg<Map>` take the
helper `terradart wrap` derives from the provider schema. Most are IAM
conditions: `condition` on the 104 IAM member / binding factories of these

#### Remaining platform, serverless and operations blocks use derived helper types

**Breaking (`terradart_google`)** — every remaining Google override
without hand-written helpers (Cloud Run, Cloud Functions, App Engine,
GKE, GKE Hub, GKE Backup, Cloud Deploy, Cloud Build, Artifact Registry,
Vertex AI, Gemini, Eventarc, Service Directory, Monitoring, Logging,
Observability, Endpoints, Apigee, Workstations, Workbench, Colab, Cloud
Tasks, Chronicle, and the other platform services) now sets
`deriveNestedTypes`, so the blocks that still took `TfArg<Map>` take the
helper `terradart wrap` derives from the provider schema. Most are IAM
conditions: `condition` on the 63 IAM member / binding factories of these
services takes `<Resource>Condition`. Synth output is unchanged.

| Before | After |
|--------|-------|
| `condition: .literal({'title': 't', 'expression': 'e'})` | `condition: PubsubTopicIamMemberCondition(title: .literal('t'), expression: .literal('e'))` |
| `hiveOptions: .literal({'location_uri': uri, 'parameters': {...}})` | `hiveOptions: BiglakeDatabaseHiveOptions(locationUri: .literal(uri), parameters: .literal({...}))` |
| `hiveOptions: .literal({'table_type': 'MANAGED_TABLE', 'storage_descriptor': {...}})` | `hiveOptions: BiglakeTableHiveOptions(tableType: .literal('MANAGED_TABLE'), storageDescriptor: BiglakeTableStorageDescriptor(...))` |
| `entrySource: .literal({'display_name': 'd'})` | `entrySource: DataplexEntrySource(displayName: .literal('d'))` |
| `groupKey: .literal({'id': 'g@example.com'})` | `groupKey: DataCloudIdentityGroupLookupGroupKey(id: .literal('g@example.com'))` |

`GoogleDataplexEntry.aspects`,
`GoogleDataplexDataProductDataAsset.accessGroupConfigs` and
`DataGoogleIamPolicy`'s `binding` / `auditConfig` are typed the same way.
A data source's helpers carry its `Data` prefix
(`DataCloudIdentityGroupLookupGroupKey`), so they never clash with the
helpers of the resource of the same type.

Newly exposed inputs: `GoogleDataplexEntryType.requiredAspects`,
`GoogleDataplexLake.metastore`, and `condition` on
`GoogleHealthcareFhirStoreIamMember`.

#### Remaining security, IAM and resource-manager blocks use derived helper types

**Breaking (`terradart_google`)** — every IAP, IAM, KMS, Secret Manager,
Security Command Center, Secure Source Manager, Private CA, Parameter
Manager, Access Context Manager, BeyondCorp, Binary Authorization, API
Keys, Tags, resource-manager (organization, folder, project), Billing and
Firebase App Check override now sets `deriveNestedTypes`, so the blocks
that still took `TfArg<Map>` take the helper `terradart wrap` derives
from the provider schema. Most are IAM conditions: `condition` on the 84
IAM member / binding factories of these services takes
`<Resource>Condition`. Synth output is unchanged.

| Before | After |
|--------|-------|
| `condition: .literal({'title': 't', 'expression': 'e'})` | `condition: IapWebIamMemberCondition(title: .literal('t'), expression: .literal('e'))` |
| `restrictions: .literal({'api_targets': [{'service': s}]})` | `restrictions: ApikeysKeyRestrictions(apiTargets: [ApikeysKeyApiTargets(service: .literal(s))])` |
| `attestationAuthorityNote: .literal({'note_reference': n, 'public_keys': [...]})` | `attestationAuthorityNote: BinaryAuthorizationAttestorAttestationAuthorityNote(noteReference: .literal(n), publicKeys: [...])` |

`GoogleIamWorkloadIdentityPoolManagedIdentity.attestationRules` is typed
the same way.
| `condition: .literal({'title': 't', 'expression': 'e'})` | `condition: CloudRunV2ServiceIamMemberCondition(title: .literal('t'), expression: .literal('e'))` |
| `dispatchRules: .literal([{'domain': '*', 'path': '/*', 'service': 'default'}])` | `dispatchRules: [AppEngineApplicationUrlDispatchRulesDispatchRules(domain: .literal('*'), path: .literal('/*'), service: .literal('default'))]` |
| `serialPipeline: .literal({'stages': [...]})` | `serialPipeline: ClouddeployDeliveryPipelineSerialPipeline(stages: [...])` |
| `bigQuery: .literal({'big_query_source': {'input_uri': uri}, ...})` | `bigQuery: VertexAiFeatureGroupBigQuery(bigQuerySource: VertexAiFeatureGroupBigQuerySource(inputUri: .literal(uri)), ...)` |

`GoogleGkeHubMembership` `endpoint` / `authority` and
`GoogleGkeHubRolloutSequence` `stages` / `autoUpgradeConfig` /
`ignoredClustersSelector` are typed the same way.

Newly exposed inputs: `GoogleMonitoringCustomService.telemetry`, and
`condition` on the three Cloud Deploy IAM members.

#### Hand-curated Google overrides derive their remaining blocks

**Breaking (`terradart_google`)** — 122 overrides with hand-written
helpers or `customSlots` now also set `deriveNestedTypes`. Their hand
helpers stay as they are; the blocks the hand curation did not cover
take the helper `terradart wrap` derives instead of `TfArg<Map>`, and
blocks a hand `paramOrder` hid are exposed. Hand enums that were only
usable as `.terraformValue` inside a map literal now type the derived
field. Synth output is unchanged.

| Before | After |
|--------|-------|
| `properties: .literal({'db_workload': OracleDatabaseAutonomousDatabaseDbWorkload.oltp.terraformValue, 'license_type': ...})` | `properties: OracleDatabaseAutonomousDatabaseProperties(dbWorkload: .literal(.oltp), licenseType: .literal(.licenseIncluded))` |
| `properties: .literal({'shape': 'Exadata.X9M', 'compute_count': 2})` | `properties: OracleDatabaseCloudExadataInfrastructureProperties(shape: .literal('Exadata.X9M'), computeCount: .literal(2))` |
| `properties: .literal({'goldengate_connection': TfArg.ref(c.nameRef), ...})` | `properties: OracleDatabaseGoldengateConnectionAssignmentProperties(goldengateConnection: .ref(c.nameRef), ...)` |
| `performanceData: .literal({'max_days': 30})` | `performanceData: MigrationCenterAssetsExportJobPerformanceData(maxDays: .literal(30))` |

The same applies to `properties` on the other Oracle Database factories
(DB system, Exadata VM cluster, Exascale storage vault, GoldenGate
deployment), `GoogleAppEngineApplication` `featureSettings` / `iap`,
`GoogleChronicleNativeDashboard.charts`, `GoogleComputeRouter`
`md5AuthenticationKeys` / `params`, `GoogleComputeSecurityPolicyRule`
`headerAction` / `redirectOptions`,
`GoogleComputeRegionSecurityPolicyRule.networkMatch`,
`GoogleComputeServiceAttachment.consumerAcceptLists`, `GoogleDnsPolicy`
`dns64Config` / `networks`, and `GoogleMigrationCenterAssetsExportJob`
`condition` / `signedUriDestination`.

Newly exposed inputs: `params` on `GoogleComputeFirewall`,
`GoogleComputeNetwork`, `GoogleComputeRoute` and
`GoogleComputeSubnetwork`; `GoogleBiglakeIcebergCatalog`
`federatedCatalogOptions` / `restrictedLocationsConfig`,
`GoogleBigtableTable.automatedBackupPolicy`,
`GoogleKmsCryptoKeyVersion.externalProtectionLevelOptions`,
`GoogleMemcacheInstance.memcacheParameters`,
`GoogleNetworkConnectivityInternalRange.migration`,
`GoogleOracleDatabaseAutonomousDatabase.sourceConfig`,
`GooglePrivatecaCertificateTemplate` `passthroughExtensions` /
`predefinedValues`, `GoogleSqlUser.passwordPolicy` and
`GoogleStorageBucketObject.contexts`.

#### Hidden and mis-modelled blocks on hand-curated Google factories

**Breaking (`terradart_google`)** — hand-written overrides that hid
provider inputs, or modelled them wrongly, now expose every input:

- `GoogleBigtableAppProfile.routing` used to be one sealed choice of
  single-cluster routing, standard isolation and Data Boost isolation, so
  multi-cluster routing could not be set and isolation could not be
  combined with routing. It is now two Magic Modules groups: `routing`
  (`.singleClusterRouting(...)` or `.multiClusterRoutingUseAny(...)`, with
  `multiClusterRoutingClusterIds`) and the optional `isolation`
  (`.standardIsolation(...)` or `.dataBoostIsolationReadOnly(...)`).
  `single_cluster_routing` is emitted as an object instead of a
  one-element list; Terraform reads both the same.
- `GooglePrivatecaCaPool` takes `issuancePolicy`, `publishingOptions`,
  `encryptionSpec`, `deletionPolicy` and `project`. The hand
  `PrivatecaCaPoolEllipticCurveKeyType` (which no input took) is gone; its
  derived counterpart is
  `PrivatecaCaPoolEllipticCurve`.
- `GooglePrivatecaCertificate`'s inline config takes derived helpers named
  after their block path, and the certificate takes `deletionPolicy` and
  `project`.
- `GoogleComputeHealthCheck` / `GoogleComputeRegionHealthCheck` `protocol`
  gains a `.grpcTls(...)` variant for `grpc_tls_health_check`.
- `GoogleComputeRegionNetworkEndpointGroup` takes `pscData`, and
  `GoogleBigqueryDatasetAccess` takes `condition`
  (`BigqueryDatasetAccessCondition`, the same helper as
  `GoogleBigqueryDataset`'s access entries).

| Before | After |
|--------|-------|
| `routing: .singleClusterRouting(clusterId: .literal('c1'))` | `routing: .singleClusterRouting(BigtableAppProfileSingleClusterRouting(clusterId: .literal('c1')))` |
| `routing: .standardIsolation(priority: .literal(.priorityHigh))` | `routing: ..., isolation: .standardIsolation(BigtableAppProfileStandardIsolation(priority: .literal(.priorityHigh)))` |
| `routing: .dataBoostIsolation(computeBillingOwner: .literal(.hostPays))` | `routing: ..., isolation: .dataBoostIsolationReadOnly(BigtableAppProfileDataBoostIsolationReadOnly(computeBillingOwner: .literal(.hostPays)))` |
| `PrivatecaCertificateSubjectConfig(subject: PrivatecaCertificateSubject(...))` | `PrivatecaCertificateSubjectConfig(subject: PrivatecaCertificateSubject(...))` |
| `PrivatecaCertificateX509Config(keyUsage: PrivatecaCertificateKeyUsage(...))` | `PrivatecaCertificateX509Config(keyUsage: PrivatecaCertificateKeyUsage(...))` |
| `PrivatecaCertificatePublicKey(format: .literal(.pem))` | `PrivatecaCertificatePublicKey(format: .literal(.pem))` |

`BigtableAppProfileIsolationPriority` is now
`BigtableAppProfilePriority`, and
`PrivatecaCertificatePublicKeyFormat` is
`PrivatecaCertificateFormat`.

#### The last Google `TfArg<Map>` blocks use derived helper types

**Breaking (`terradart_google`)** — the seven factories whose overrides
kept blocks as literal maps take the derived helpers instead, so no
`terradart_google` constructor or helper field takes a `TfArg<Map>` or a
list of maps any more. Synth output is unchanged.

- `GoogleBiglakeIcebergTable` `schema` / `partitionSpec` / `sortOrder`.
- `GoogleClouddeployDeployPolicy` `selectors` / `rules` (lists of helpers).
- `GoogleDataLossPreventionInspectTemplate.inspectConfig`.
- `GoogleLustreInstance` `accessRulesOptions` / `dynamicTierOptions` /
  `maintenancePolicy`.
- `GoogleComputeOrganizationSecurityPolicy.advancedOptionsConfig`.
- `GoogleDataprocGdcServiceInstance.sparkServiceInstanceConfig`.
- `GoogleDataplexDatascan.scanSpec`: the hand-written `DataplexDatascanSpec`
  is replaced by `DataplexDatascanScanSpec`, sealed from the Magic Modules
  group; each variant takes the block's helper, whose map fields
  (`rules`, `postScanActions`, `storageConfig`, ...) are typed too.

| Before | After |
|--------|-------|
| `schema: .literal({'type': 'struct', 'fields': [{'id': 1, 'name': 'id', 'type': 'long', 'required': true}]})` | `schema: BiglakeIcebergTableSchema(type: .literal('struct'), fields: [BiglakeIcebergTableSchemaFields(id: .literal(1), name: .literal('id'), type: .literal('long'), required: .literal(true))])` |
| `rules: .literal([{'rollout_restriction': {'id': 'r', 'invokers': ['DEPLOY_AUTOMATION']}}])` | `rules: [ClouddeployDeployPolicyRules(rolloutRestriction: ClouddeployDeployPolicyRolloutRestriction(id: .literal('r'), invokers: [.literal(.deployAutomation)]))]` |
| `inspectConfig: .literal({'info_types': [{'name': 'EMAIL_ADDRESS'}], 'min_likelihood': 'POSSIBLE'})` | `inspectConfig: DataLossPreventionInspectTemplateInspectConfig(infoTypes: [DataLossPreventionInspectTemplateInfoTypes(name: .literal('EMAIL_ADDRESS'))], minLikelihood: .literal(.possible))` |
| `scanSpec: .dataProfileSpec(samplingPercent: .literal(10))` | `scanSpec: .dataProfileSpec(DataplexDatascanDataProfileSpec(samplingPercent: .literal(10)))` |
| `scanSpec: const .dataDiscoverySpec()` | `scanSpec: const .dataDiscoverySpec(DataplexDatascanDataDiscoverySpec())` |

### Type names

#### Generated type names are short

**Breaking (`terradart_google`, `terradart_google_beta`, `terradart_aws`,
`terradart_cloudflare`, `terradart_appwrite`)** — a derived helper class, enum or nested sealed
type is named after its resource stem and its own block or attribute,
instead of the resource stem followed by every block on the path to it.
Arguments, variant constructors and synth output do not change; only the
type names you write do.

| Before (0.30) | After |
|--------|-------|
| `CloudRunV2ServiceTemplateContainers` | `CloudRunV2ServiceContainers` |
| `CloudRunV2ServiceTemplateContainersEnvValueSourceSecretKeyRef` | `CloudRunV2ServiceSecretKeyRef` |
| `QuicksightDashboardDefinitionColumnConfigurationsFormatConfigurationDateTimeFormatConfigurationNumericFormatConfigurationCurrencyDisplayFormatConfigurationSeparatorConfigurationThousandsSeparator` | `QuicksightDashboardThousandsSeparator` |
| `ZeroTrustAccessApplicationPoliciesConnectionRulesRdpAllowedClipboardLocalToRemoteFormats` | `ZeroTrustAccessApplicationAllowedClipboardLocalToRemoteFormats` |

The rules, in the order `wrap` applies them within one resource:

- **Own name first.** A type is `<ResourceStem><Leaf>`: the block for a
  helper, the attribute for an enum, the concept (`sealedNames`, or the
  members' shared prefix or suffix) for a nested sealed type. The two halves
  drop the words they share, as sealed names already did.
- **A parent only to tell two apart.** When two differently shaped blocks
  would take the same name, the shallower keeps it and the deeper takes its
  nearest parent (`<ResourceStem><Parent><Leaf>`), then its last three
  segments. The factory's own argument types and sealed types are never
  taken.
- **One type per shape.** Blocks of the same name and shape share one
  helper, and enum inputs of the same name and value set share one enum,
  named after the shallowest copy. 3,538 fewer types are declared; code
  that built two copies with two class names now uses one.
- **Variants replace the concept.** A variant whose member ends with its
  sealed type's concept replaces the concept instead of repeating it
  (`StorageControlOrganizationIntelligenceConfigCloudStorageLocations` +
  `excluded_cloud_storage_locations` →
  `StorageControlOrganizationIntelligenceConfigExcludedCloudStorageLocations`),
  and ends in `Choice` when that name is the member block's own helper
  (`...ExcludedCloudStorageLocationsChoice` here).
- **Each word once.** A name never repeats the words its resource stem ends
  with: `ComputeSnapshot` + `snapshot_type` is `ComputeSnapshotType`, and
  `MongoBackupStorage` + `storage_provider` is
  `MongoBackupStorageProvider`. The words stay when the shorter name is
  reserved — for a top-level input of the resource
  (`HostnameTlsSettingSettingId`, since `id` would take
  `HostnameTlsSettingId`), or for an input of the resource the dropped words
  would leave
  (`AutoscalingGroupTagTag`, since `aws_autoscaling_group`'s `tag` is
  `AutoscalingGroupTag`).

| Before (0.30) | After |
|--------|-------|
| `ComputeSnapshotSnapshotType` | `ComputeSnapshotType` |
| `S3BucketVersioningVersioningConfiguration` | `S3BucketVersioningConfiguration` |
| `ComputeFutureReservationReservationMode` (google-beta) | `ComputeFutureReservationMode` |
| `MongoBackupStorageStorageProvider` (appwrite) | `MongoBackupStorageProvider` |

To migrate, let `dart analyze` list the undefined classes and rename each
to the resource stem plus the block it builds: the constructor parameter
that takes it names the block, and code completion on that parameter
offers the new type. 5,364 google, 170 google-beta, 8,671 aws, 975
cloudflare and 3 appwrite types are renamed. Hand-written override classes
(`prelude`) that said their resource twice drop the repeat too:

| Before (0.30) | After |
|--------|-------|
| `ComputeSecurityPolicySecurityPolicyRule<Block>` | `ComputeSecurityPolicyRules<Block>` (after the `rules` block; `ComputeSecurityPolicyRule…` is the `google_compute_security_policy_rule` resource's) |
| `ComputeSecurityPolicySecurityPolicy<Block>` | `ComputeSecurityPolicy<Block>` |
| `ComputeRegionSecurityPolicyRegionSecurityPolicyRule<Block>` | `ComputeRegionSecurityPolicyRules<Block>` |
| `ComputeRegionSecurityPolicyRegionSecurityPolicy<Block>` | `ComputeRegionSecurityPolicy<Block>` |
| `ComputeRegionInstanceGroupManagerRegionInstanceGroupManager<Block>` | `ComputeRegionInstanceGroupManager<Block>` |
| `ComputeInstanceGroupManagerInstanceGroupManager<Block>` | `ComputeInstanceGroupManager<Block>` |
| `ComputeAutoscalerAutoscaler<Block>`, `ComputeRegionAutoscalerRegionAutoscaler<Block>` | `ComputeAutoscaler<Block>`, `ComputeRegionAutoscaler<Block>` |
| `ComputeBackendBucketBackendBucket<Block>` | `ComputeBackendBucket<Block>` |
| `ComputeFirewallFirewall<Block>`, `ComputeHealthCheckHealthCheck<Block>`, `ComputeRegionHealthCheckRegionHealthCheck<Block>`, `ComputeSubnetworkSubnetwork<Block>` | `ComputeFirewall<Block>`, `ComputeHealthCheck<Block>`, `ComputeRegionHealthCheck<Block>`, `ComputeSubnetwork<Block>` |
| `ComputeForwardingRuleForwardingRule<Block>`, `ComputeGlobalForwardingRuleGlobalForwardingRule<Block>` | `ComputeForwardingRule<Block>`, `ComputeGlobalForwardingRule<Block>` |
| `ComputeManagedSslCertificateManagedSslCertificateConfig` | `ComputeManagedSslCertificateConfig` |
| `ComputeRegionNetworkEndpointGroupRegionNetworkEndpointGroup<Block>` | `ComputeRegionNetworkEndpointGroup<Block>` |
| `BigqueryDatasetDataset<Block>` | `BigqueryDataset<Block>` |
| `FirestoreIndexIndex<Block>` | `FirestoreIndex<Block>` |
| `FirebaseAppHostingBackendAppHostingBackendCodebase`, `FirebaseAppHostingDomainAppHostingDomain<Block>`, `FirebaseAppHostingTrafficAppHostingTraffic<Block>` | `FirebaseAppHostingBackendCodebase`, `FirebaseAppHostingDomain<Block>`, `FirebaseAppHostingTraffic<Block>` |
| `FirebaseRemoteConfigRemoteConfigRemoteConfig<Block>` | `FirebaseRemoteConfigRemoteConfig<Block>` |
| `BiglakeIcebergCatalogCatalogType`, `ChronicleDashboardChartChartLayout`, `DiscoveryEngineSearchEngineSearchTier`, `NetworkSecurityDnsThreatDetectorThreatDetectorProvider`, `StorageBucketObjectBucketObjectRetention` | `BiglakeIcebergCatalogType`, `ChronicleDashboardChartLayout`, `DiscoveryEngineSearchEngineTier`, `NetworkSecurityDnsThreatDetectorProvider`, `StorageBucketObjectRetention` |

### Dart SDK

#### Dart 3.10 is the minimum SDK

**Breaking (every package)** — all `terradart_*` packages declare
`sdk: ^3.10.0` (was `^3.6.0`). Upgrade the Dart SDK to 3.10 or later
(`dart --version`), then raise the lower bound in your own stack's
`pubspec.yaml`:

```yaml
environment:
  sdk: ^3.10.0
```

and run `dart pub upgrade`. Nothing else changes: the Dart API and synth
output are the same. Raising your package's language version also switches
`dart format` to the tall style, so expect a one-time reformat of your own
code.

### Other factory changes

#### `GoogleComputeRegionNetworkEndpointGroup` serverless targets are one argument

**Breaking (`terradart_google`)** — `cloudRun`, `cloudFunction` and
`appEngine` are one nullable sealed argument, `serverless`. The Magic
Modules group also names the beta-only `serverless_deployment`, which kept
it unsealed; `terradart wrap` now drops group members the provider schema
has no input for. Synth output is unchanged.

| Before | After |
|--------|-------|
| `GoogleComputeRegionNetworkEndpointGroup(cloudRun: ComputeRegionNetworkEndpointGroupRegionNetworkEndpointGroupCloudRun(service: ...), ...)` | `GoogleComputeRegionNetworkEndpointGroup(serverless: .cloudRun(ComputeRegionNetworkEndpointGroupRegionNetworkEndpointGroupCloudRun(service: ...)), ...)` |

#### `CloudflareEmailSecurityAllowPolicy` drops the deprecated sender flags

**Breaking (`terradart_cloudflare`)** — `CloudflareEmailSecurityAllowPolicy`
no longer takes `isSender`, `isSpoof` or `isRecipient`. Cloudflare
deprecated them on 2025-07-01 with an end of life of 2026-07-01; use the
replacements the provider names, which the constructor already requires:

| Before | After |
|--------|-------|
| `isSender: .literal(true)` | `isTrustedSender: .literal(true)` |
| `isSpoof: .literal(true)` | `isAcceptableSender: .literal(true)` |
| `isRecipient: .literal(true)` | `isExemptRecipient: .literal(true)` |

Synth output no longer contains the three keys. `terradart-migrate` keeps a
policy that sets one of them in the leftover sidecar.

## 0.29.x → 0.30.0

0.30.0 is a breaking release for every provider package, and for Google it
also changes the Terraform provider major (`hashicorp/google` 7.x → 8.x), so
some steps must happen **before** you raise the Dart constraint. Follow the
upgrade guide in order; the sections after it are the per-package
references.

### Upgrade guide

1. **On 0.29.x, before anything else — remove the resource types provider
   8.0 deletes from state.** Terraform on provider 8.x cannot read a
   `google_beyondcorp_app_*`, `google_iap_brand` / `google_iap_client`,
   `google_ml_engine_model`, `google_notebooks_*` or
   `google_vertex_ai_schedule` resource. For each such address, either keep
   the cloud resource and stop managing it:

   ```sh
   terraform state list | grep -E 'google_(beyondcorp_app_|iap_(brand|client)|ml_engine_model|notebooks_|vertex_ai_schedule)'
   terraform state rm '<address>'
   ```

   or move to the successor and apply while still on 0.29.x
   ([removed factories and successors](#terradart_google-factories-hashicorpgoogle-80-removes)).
   Skip this step if the list is empty or you do not use `terradart_google`.
2. **Raise every TerraDart constraint to `^0.30.0` by hand.** Below 1.0 a
   caret never crosses a minor, so `dart pub upgrade` alone keeps you on
   0.29.x. The packages release in lockstep; move them together:

   ```yaml
   dependencies:
     terradart_core: ^0.30.0
     terradart_google: ^0.30.0      # and any of: terradart_google_beta,
     terradart_time: ^0.30.0        # terradart_aws, terradart_cloudflare,
                                    # terradart_appwrite — all ^0.30.0
   ```

   then run `dart pub upgrade`.
3. **Fix the compile errors.** Every Dart API break has a before / after in
   the sections below: [Google 8.x API changes](#dart-api-changes),
   [removed Google factories](#terradart_google-factories-hashicorpgoogle-80-removes),
   [beta → GA imports](#beta-only-types-now-in-terradart_google),
   [Cloudflare 5.26.0](#terradart_cloudflare-follows-cloudflarecloudflare-5260),
   [Cloudflare enums](#terradart_cloudflare-inputs-with-a-fixed-value-set-are-enums),
   [Cloudflare map-of-object inputs](#terradart_cloudflare-map-of-object-attributes-take-a-map-of-helpers),
   [Appwrite enums](#terradart_appwrite-inputs-with-a-fixed-value-set-are-enums),
   [AWS enums](#terradart_aws-inputs-with-a-fixed-value-set-are-enums) and
   [AWS exactly-one groups](#terradart_aws-exactly-one-inputs-are-sealed-types).
   Enum and sealed-type changes do not change the synthesized JSON.
4. **Synthesize, then upgrade the provider lock file.** The Google stacks now
   pin `~> 8.0` and Cloudflare stacks `5.26.0`, which no longer match
   `.terraform.lock.hcl`; a plain `terraform init` fails with *locked
   provider … does not match configured version constraint*. Run once, in
   each root module's `tf-out/` directory:

   ```sh
   dart run bin/infra.dart
   cd tf-out
   terraform init -upgrade
   ```

   and commit the updated `.terraform.lock.hcl`.
5. **Run `terraform plan` and read it before you apply.** Provider 8.0
   changes some defaults with no Dart signal
   ([behaviour changes](#behaviour-changes-the-compiler-cannot-show) — for
   example `load_balancing_scheme` now defaults to `EXTERNAL_MANAGED`), and
   the 16 promoted types move from the `google-beta` to the `google`
   provider in state. Expect no replacements; set the old value explicitly
   in the Stack wherever the plan shows one you did not intend, and apply
   only when the plan is what you expect.
6. **Tooling, if you used it.** `terradart-coverage` is retired in favour of
   `terradart-migrate --report`, and `terradart-migrate` moves from
   Homebrew to pub.dev:

   ```sh
   brew uninstall terradart-coverage terradart-migrate   # whichever you had
   dart pub global activate terradart_migrate
   ```

   `--update`, `--in-place`, `--allow-todo` and `--inline-locals` are gone
   ([details](#terradart-migrate-flags-removed)).

### `terradart_google` / `terradart_google_beta`: `hashicorp/google` 8.x

`terradart_google` and `terradart_google_beta` now target provider 8.x. The
stack's `required_providers` pin moves from `~> 7.0` to `~> 8.0` for both
`google` and `google-beta`. The provider's own
[v8 upgrade guide](https://registry.terraform.io/providers/hashicorp/google/latest/docs/guides/version_8_upgrade)
applies in full; the steps below are the TerraDart side of it.

#### Upgrade steps

1. **Take removed resource types out of state first, on your current
   version.** Terraform on provider 8.x cannot read a resource whose type 8.0
   deleted ([list](#terradart_google-factories-hashicorpgoogle-80-removes)).
   Keep the cloud resource with `terraform state rm <address>`, or replace it
   with its successor and apply while you are still on 0.29.x.
2. **Raise the constraint by hand.** A caret constraint never crosses a
   minor below 1.0, so `terradart_google: ^0.29.0` does not pull 0.30.0 and
   `dart pub upgrade` alone changes nothing. Move every TerraDart package in
   `pubspec.yaml` to `^0.30.0` together (they release in lockstep), then run
   `dart pub upgrade`.
3. **Fix the compile errors.** Each maps to one row of
   [Dart API changes](#dart-api-changes); a removed factory is in the
   [removed list](#terradart_google-factories-hashicorpgoogle-80-removes).
4. **Synthesize, then upgrade the provider lock.** The new
   `required_providers` (`~> 8.0`) no longer matches the 7.x version in
   `.terraform.lock.hcl`, so a plain `terraform init` fails with *locked
   provider … does not match configured version constraint*. Run
   `terraform init -upgrade` once and commit the updated lock file. Every
   other module in the same root module has to accept provider 8.x too.
5. **Run `terraform plan` and read it before you apply.** 8.0 changes some
   defaults with no Dart signal (see
   [Behaviour changes](#behaviour-changes-the-compiler-cannot-show)); a
   routine plan that suddenly wants to update or replace a load balancer,
   an accelerator-backed instance or a dataset comes from those. Set the old
   value explicitly in the Stack when you want to keep it, and apply only
   once the plan shows what you expect.

#### Dart API changes

| Change | What to do |
|--------|------------|
| `GoogleSecretManagerSecretVersion` takes a required sealed `payload:` instead of `secretData` / `secretDataWo` / `secretDataWoVersion` (8.0 makes the version required with `secret_data_wo`, and a string) | `payload: SecretManagerSecretVersionWriteOnlyPayload(secretDataWo: ..., secretDataWoVersion: TfArg.literal('1'))`, or the deprecated `SecretManagerSecretVersionPlaintextPayload(secretData: ...)`. The version was `int`: `TfArg.literal(1)` → `TfArg.literal('1')`; `'0'` counts as unset. State migrates automatically. |
| `BigqueryDataTransferConfigSensitiveParams` takes a required sealed `secretAccessKey:` (8.0 makes `secret_access_key` / `secret_access_key_wo` exactly-one-of) | `BigqueryDataTransferConfigSensitiveParams(secretAccessKey: BigqueryDataTransferConfigWriteOnlySecretAccessKey(secretAccessKeyWo: ..., secretAccessKeyWoVersion: TfArg.literal('1')))`, or `BigqueryDataTransferConfigPlaintextSecretAccessKey(secretAccessKey: ...)`. The version is a string now (was `num`). |
| `MonitoringUptimeCheckConfigHttpAuthInfo` takes a required sealed `password:` (8.0 makes `password` / `password_wo` exactly-one-of) | `password: MonitoringUptimeCheckConfigHttpAuthWriteOnlyPassword(passwordWo: ..., passwordWoVersion: ...)`, or `MonitoringUptimeCheckConfigHttpAuthPlaintextPassword(password: ...)`. |
| `GoogleWorkflowsWorkflow.sourceContents` is required | Pass the workflow definition. |
| `GoogleIamWorkforcePoolProviderScimTenant.claimMapping` is required | Pass the SCIM attribute mapping, e.g. `{'google.subject': 'user.externalId', 'google.group': 'group.externalId'}`. |
| `GoogleCloudRunV2WorkerPool.customAudiences` and the `DataGoogleCloudRunV2WorkerPool.customAudiences` getter are removed | Drop them; the API no longer accepts custom audiences on worker pools. |
| `GoogleIntegrationsClient.runAsServiceAccount` is removed | Drop it. |
| `DataGoogleBackupDrBackupPlanAssociations.resourceType` and `DataGoogleBackupDrDataSourceReferences.resourceType` are removed | Drop them. |
| `GoogleComputeReservation.reservationBlockCount` (and the data source getter) is removed | Drop the reference. |
| `DataGoogleContainerCluster.skipNodePoolRefresh` getter is removed (8.4) | Drop the reference. |
| The 16 types of [Beta-only types now in `terradart_google`](#beta-only-types-now-in-terradart_google) are gone from `terradart_google_beta` | Import them from `terradart_google`. |

Blocks 8.0 turned from lists into sets
(`compute_service_attachment.nat_subnets` / `consumer_reject_lists`,
`container_cluster.*_config.enable_components`,
`cloud_security_compliance_framework.cloud_control_details`) keep their Dart
`List` type. A Terraform expression that indexes one (`...nat_subnets[0]`)
needs `tolist(...)` now.

#### Behaviour changes the compiler cannot show

- **`load_balancing_scheme` defaults to `EXTERNAL_MANAGED`** on
  `GoogleComputeBackendService` and `GoogleComputeGlobalForwardingRule`
  (was `EXTERNAL`). Leaving it unset now plans a change or a replacement of
  a classic load balancer; set `loadBalancingScheme: 'EXTERNAL'` to keep it.
- **`guest_accelerator` on `GoogleComputeInstance`** can now be updated to
  `count = 0` in place, which detaches the accelerators. Removing the block
  still detaches nothing (the field is computed); set `count = 0` explicitly.
- **`GoogleBigqueryDataset.defaultCollation`** is no longer computed: a
  dataset whose collation was set outside Terraform now shows a diff until
  the Stack sets it.
- **GKE node pool `name_prefix`** may now be up to 31 characters (was 14).
  A prefix longer than 14 characters gets a shorter, more collision-prone
  random suffix.
- **`GoogleComputeServiceAttachment.consumerAcceptLists`**: the
  `project_id_or_num`, `network_url` and `endpoint_url` fields default to
  `""` instead of null.
- **Nested fields 8.0 removed that TerraDart passes as raw maps** do not
  fail to compile; `terraform validate` rejects them. Drop
  `http_get.http_headers.port` from Cloud Run v2 worker pool probes (and set
  `http_headers.name`, now required), `actions.publish_findings_to_cloud_data_catalog`
  from `GoogleDataLossPreventionJobTrigger` (use
  `publish_findings_to_dataplex_catalog`), and
  `node_config.host_maintenance_policy` from `GoogleContainerCluster` /
  `GoogleContainerNodePool` (removed in 8.4). The
  `logical_structure[*].zones[*].attachment` output of
  `GoogleComputeInterconnectAttachmentGroup` is gone too.

#### Beta-only types now in `terradart_google`

Provider 8.2 and 8.3 promoted 16 beta-only types to GA, so their factories
move from `terradart_google_beta` to `terradart_google` (same fields; one
constructor change, noted after the list):

- `GoogleBiglakeHiveCatalog`, `GoogleBiglakeHiveDatabase`,
  `GoogleBiglakeHiveTable`, and their `*IamMember` / `*IamBinding` /
  `*IamPolicy` factories (`package:terradart_google/biglake.dart`)
- `GoogleObservabilityFolderSettings`,
  `GoogleObservabilityOrganizationSettings`,
  `GoogleObservabilityProjectSettings`
  (`package:terradart_google/observability.dart`)
- `GoogleComputeNetworkEdgeSecurityService`
  (`package:terradart_google/compute.dart`)

`package:terradart_google_beta/biglake.dart` and
`package:terradart_google_beta/observability.dart` are gone. Change the
import; the compiler finds every use. `GoogleBiglakeHiveTable` also takes
typed blocks now: `storageDescriptor` is a
`BiglakeHiveTableStorageDescriptor` (with
`BiglakeHiveTableStorageDescriptorColumns` entries) and `partitionKeys` a
`List<BiglakeHiveTablePartitionKeys>`, instead of `TfArg` maps. The synth
output is the same. The factories no longer pin
`provider = google-beta`, so the resources move to the `google` provider
(`GoogleProvider` must be in the Stack). The type and schema are identical
in both providers, so Terraform switches the provider in state without
replacing anything; confirm that `terraform plan` shows no replacement
before you apply. Pass `provider: 'google-beta'` to keep a resource on the
beta provider.

#### `terradart-migrate` users

Migrate HCL that already runs on provider 8.x. The migrator emits the
`terradart_google` pin (`~> 8.0`) and warns when the source pins something
else (*required_providers.google pins "~> 7.0"; the Stack emits the
terradart_google pin "~> 8.0"*); a resource of a type 8.0 removed has no
factory and stays in the sidecar. So upgrade the source first — the steps of
the provider's v8 upgrade guide, `terraform init -upgrade`, and a plan with
*No changes* — then migrate, and expect *No changes* again from the
migrated package. A package you migrated earlier follows the upgrade steps
above like any other Stack.

### `terradart_google`: factories `hashicorp/google` 8.0 removes

Provider 8.0 deletes these Terraform types, so their factories are gone from
`terradart_google` with no deprecation release (a factory for a type the
provider no longer has cannot synthesize a plan). The Dart compiler points at
every use:

| Removed factory (Terraform type) | Move to |
|----------------------------------|---------|
| `GoogleBeyondcorpAppConnection`, `GoogleBeyondcorpAppConnector`, `GoogleBeyondcorpAppGateway` (`google_beyondcorp_app_*`) and their `DataGoogleBeyondcorpApp*` data sources | `GoogleBeyondcorpSecurityGateway` / `GoogleBeyondcorpSecurityGatewayApplication` |
| `GoogleIapBrand`, `GoogleIapClient` (`google_iap_brand`, `google_iap_client`) and `DataGoogleIapClient` | manage the OAuth brand and clients in the Google Cloud console |
| `GoogleMlEngineModel` (`google_ml_engine_model`) | Vertex AI (`GoogleVertexAiEndpoint`) |
| `GoogleNotebooksEnvironment`, `GoogleNotebooksInstance`, `GoogleNotebooksRuntime` (`google_notebooks_*`), their `*IamMember` / `*IamBinding` / `*IamPolicy` factories and the `DataGoogleNotebooks*IamPolicy` data sources | `GoogleWorkbenchInstance` (+ `GoogleWorkbenchInstanceIam*`) |
| `GoogleVertexAiSchedule` (`google_vertex_ai_schedule`) | `GoogleColabSchedule` |

`package:terradart_google/notebooks.dart` is gone with them; drop the import.

**Before you upgrade**, take these resources out of Terraform state, or
Terraform on provider 8.x cannot read them:

- To keep the cloud resource and stop managing it:
  `terraform state rm <address>` for each of them.
- To replace it with the successor: create the successor first on your
  current version, move the workload, then delete the old resource from the
  Stack and apply — all before you upgrade.

### `terradart_cloudflare` follows `cloudflare/cloudflare` 5.26.0

**Breaking (`terradart_cloudflare`)** — the provider pin moves from `5.23.0`
to `5.26.0`, and the factories follow the provider's own schema changes
(upstream ships breaking changes in 5.24.0; see its
[CHANGELOG](https://github.com/cloudflare/terraform-provider-cloudflare/blob/v5.26.0/CHANGELOG.md)).
Synth output now pins `version = "5.26.0"`; run `terraform init -upgrade`.

| Before (5.23.0) | After (5.26.0) |
|-----------------|----------------|
| `DataCloudflareRateLimits` | removed upstream; read one rule with `DataCloudflareRateLimit` |
| `CloudflareRateLimit(...).id`, `.description`, `.disabled` (and the `bypass` block) | removed upstream; `rateLimitId:` names the rule |
| `CloudflareFlagshipFlag(flagKey: ...)` | removed; the flag is identified by `key:`, and `.id` is a computed getter |
| `CloudConnectorRulesRules(provider: ...)` | `CloudConnectorRulesRules(cloudConnectorRulesProvider: ...)` |
| `PipelineSinkSchema(format: PipelineSinkSchemaFormat(...))`, `PipelineStreamSchema(format: PipelineStreamSchemaFormat(...))` | the nested `format` is gone from `schema`; drop it |
| `AiSearchInstanceSourceParamsWebCrawler(storeOptions: ...)` and `CloudflareAiSearchInstance.vectorizeName` | removed; `discoverOptions:` (`AiSearchInstanceSourceParamsWebCrawlerDiscoverOptions`) is the new crawl setting |
| `CloudflareEmailRoutingDns.success`, `DataCloudflareEmailRoutingDns.success` | removed |
| `DataCloudflareHostnameTlsSetting(...)` returning `.hostname` / `.id` | `hostname:` is a required input; read `settingId` instead of `id` |
| `DataCloudflareZeroTrustResourceLibraryApplication(id: ...)`, `.intelId` | `id` is computed now, so look the application up with `filter:`; `.intelId` is removed |
| `DataCloudflareZeroTrustResourceLibraryCategory(id: TfArg<String>)` | `id: TfArg<num>` |
| optional `zoneId:` / `accountId:` on `DataCloudflareCloudConnectorRules`, `DataCloudflareEmailRoutingDns`, `DataCloudflareEmailSecurityBlockSender(s)`, `DataCloudflareMagicTransitConnector(s)`, `DataCloudflareRegistrarDomains` | required |

The 14 resources and 22 data sources that 5.24.0–5.26.0 add get factories
too (`CloudflareCtAlerting`, `CloudflareFieldExtractor`,
`CloudflareZeroTrustCasbPolicy`, `CloudflareZoneTracing`, ...), with new
`ct`, `field`, `nel` and `precursor` barrels.

### `terradart_cloudflare` inputs with a fixed value set are enums

**Breaking (`terradart_cloudflare`)** — every constructor slot and helper
field whose provider attribute takes one of a fixed set of values is now a
generated `TerraformEnum` instead of a `String`: 538 string slots and 41
list slots across resources, data sources and their nested helpers, with
579 new enums. The value sets come from the provider's own validators
(`stringvalidator.OneOf`) and its `Available values:` descriptions at the
pinned version. Synth output is unchanged: each member synthesizes its
Terraform value.

| Before | After |
|--------|-------|
| `CloudflareDnsRecord(type: TfArg.literal('CNAME'), ...)` | `CloudflareDnsRecord(type: TfArg.literal(DnsRecordType.cname), ...)` |
| `AccessRuleConfiguration(target: TfArg.literal('ip'), ...)` | `AccessRuleConfiguration(target: TfArg.literal(AccessRuleConfigurationTarget.ip), ...)` |
| `CloudflareHealthcheck(checkRegions: TfArg.literal(['WNAM']), ...)` | `CloudflareHealthcheck(checkRegions: [TfArg.literal(HealthcheckCheckRegions.wnam)], ...)` |
| `R2BucketCorsRulesAllowed(methods: TfArg.literal(['GET']), ...)` | `R2BucketCorsRulesAllowed(methods: [TfArg.literal(R2BucketCorsRulesAllowedMethods.get)], ...)` |

Replace each string with the enum member named after it; the analyzer
names the enum type at every call site. A list of values becomes a Dart
list of `TfArg` elements, so one element can still be a reference. A value
that is not a Dart identifier gets a spelled-out member name (`<` → `lt`,
`<=` → `lte`, `1.2` → `v1p2`). A slot still takes `TfArg.expression(...)`
or a reference to another resource's output.

`terradart-migrate` maps the values in existing Terraform onto the enums,
ignoring case: `type = "cname"` becomes `DnsRecordType.cname`, which
synthesizes `"CNAME"`, and the report warns about each value it
normalized, because `terraform plan` shows the new spelling as a change
wherever the provider compares the value case-sensitively.

### `terradart_cloudflare` map-of-object attributes take a `Map` of helpers

**Breaking (`terradart_cloudflare`)** — an attribute the provider schema
declares as a map of objects (`nested_type` with `nesting_mode: "map"`) used
to take a single helper object, so no value passed `terraform validate`.
Those slots and helper fields now take `Map<String, Helper>`, keyed by the
map key: 34 inputs across 7 resources (`CloudflareZeroTrustRiskBehavior`,
`CloudflarePagesProject`, `CloudflareRuleset`, `CloudflareWorker`,
`CloudflareWorkerVersion`, `CloudflareWorkersScript`, `CloudflareAiGateway`).

| Before | After |
|--------|-------|
| `CloudflareZeroTrustRiskBehavior(behaviors: ZeroTrustRiskBehaviorBehaviors(...), ...)` | `CloudflareZeroTrustRiskBehavior(behaviors: {'imp_travel': ZeroTrustRiskBehaviorBehaviors(...)}, ...)` |
| `PagesProjectDeploymentConfigsPreview(envVars: PagesProjectDeploymentConfigsPreviewEnvVars(...))` | `PagesProjectDeploymentConfigsPreview(envVars: {'API_KEY': PagesProjectDeploymentConfigsPreviewEnvVars(...)})` |
| `CloudflareWorkersScript(files: WorkersScriptFiles(...), ...)` | `CloudflareWorkersScript(files: {'index.js': WorkersScriptFiles(...)}, ...)` |

Wrap the old helper in a map literal under the key Terraform expects. A
sensitive field inside such a map (`env_vars.*.value` on the Pages project
deployment configs) is now checked per entry, so synth rejects a plain
literal there as it does for any other sensitive field — pass a sensitive
variable or reference. `terradart-migrate` translates these maps into the
new shape.

### `terradart_appwrite` inputs with a fixed value set are enums

**Breaking (`terradart_appwrite`)** — 23 string slots across 17 resources
take a generated `TerraformEnum` instead of a `String`: the 21 the
provider's validators restrict (`stringvalidator.OneOf` at the pinned
`2.0.0-beta.1`), plus `AppwriteMessagingProvider.type` and
`AppwriteTablesdbColumn.type`, whose value sets the provider enforces when
it creates the resource. Synth output is unchanged.

| Before | After |
|--------|-------|
| `AppwriteMessagingProvider(type: TfArg.literal('smtp'), ...)` | `AppwriteMessagingProvider(type: TfArg.literal(MessagingProviderType.smtp), ...)` |
| `AppwriteTablesdbColumn(type: TfArg.literal('enum'), ...)` | `AppwriteTablesdbColumn(type: TfArg.literal(TablesdbColumnType.enumCase), ...)` |
| `AppwriteStorageBucket(compression: TfArg.literal('gzip'), ...)` | `AppwriteStorageBucket(compression: TfArg.literal(StorageBucketCompression.gzip), ...)` |
| `AppwritePostgresqlDatabase(syncMode: TfArg.literal('quorum'), ...)` | `AppwritePostgresqlDatabase(syncMode: TfArg.literal(PostgresqlDatabaseSyncMode.quorum), ...)` |
| `AppwriteMysqlBackupStorage(storageProvider: TfArg.literal('s3'), ...)` | `AppwriteMysqlBackupStorage(storageProvider: TfArg.literal(MysqlBackupStorageStorageProvider.s3), ...)` |

The other typed slots: `status` / `maintenanceWindowDay` on the three
`Appwrite*Database` resources, `type` on the `Appwrite*BackupPolicy`
resources, `mode` on `Appwrite*Pooler`, `sourceType` on
`AppwriteFunctionDeployment` / `AppwriteSiteDeployment`, and
`AppwriteProxyRule.type`. The analyzer names the enum at every call site.
`terradart-migrate` maps existing values onto the members, as for
Cloudflare.

### `terradart_aws` inputs with a fixed value set are enums

**Breaking (`terradart_aws`)** — 2903 string inputs across 811 resources
take a generated `TerraformEnum` instead of a `String`. These are the value
sets the provider's validators enforce at the pinned `6.66.0`:
`enum.Validate[T]` / `fwtypes.StringEnumType[T]` over an aws-sdk-go-v2
`types` enum, `validation.StringInSlice` and `stringvalidator.OneOf`. A set
the provider only offers as one alternative (`validation.Any` beside an ARN
or `""`, as on `cloudwatch_role_arn`) stays a `String`. Synth output is
unchanged.

| Before | After |
|--------|-------|
| `AwsLambdaFunction(runtime: TfArg.literal('provided.al2023'), ...)` | `AwsLambdaFunction(runtime: TfArg.literal(LambdaFunctionRuntime.providedAl2023), ...)` |
| `AwsLambdaFunction(architectures: TfArg.literal(['x86_64']), ...)` | `AwsLambdaFunction(architectures: [TfArg.literal(LambdaFunctionArchitectures.x8664)], ...)` |
| `AwsLambdaFunctionUrl(authorizationType: TfArg.literal('NONE'), ...)` | `AwsLambdaFunctionUrl(authorizationType: TfArg.literal(LambdaFunctionUrlAuthorizationType.none), ...)` |
| `AwsAcmCertificate(validationMethod: TfArg.literal('DNS'), ...)` | `AwsAcmCertificate(validationMethod: TfArg.literal(AcmCertificateValidationMethod.dns), ...)` |
| `AwsRoute53Record(type: TfArg.literal('A'), ...)` | `AwsRoute53Record(type: TfArg.literal(Route53RecordType.a), ...)` |
| `AwsCloudfrontDistribution(priceClass: TfArg.literal('PriceClass_100'), ...)` | `AwsCloudfrontDistribution(priceClass: TfArg.literal(CloudfrontDistributionPriceClass.priceclass100), ...)` |

A list of strings with a value set becomes a list of enum literals
(`List<TfArg<E>>`), as `architectures` shows. Nested blocks follow the same
pattern: `CloudfrontDistributionDefaultCacheBehavior(viewerProtocolPolicy:
TfArg.literal(CloudfrontDistributionDefaultCacheBehaviorViewerProtocolPolicy.redirectToHttps))`.
The analyzer names the enum at every call site. Data sources and map-typed
inputs are unchanged. `terradart-migrate` maps existing values onto the
members, as for Cloudflare.

### `terradart_aws` exactly-one inputs are sealed types

**Breaking (`terradart_aws`)** — 160 input groups across 116 resources that
the provider requires exactly one of take one required sealed-type argument
instead of several optional ones. These are the provider's `ExactlyOneOf`
groups at the pinned `6.66.0`, 74 of them on resource arguments and 86 inside
nested blocks. The argument is named after its members joined by `Or`, and
each member is a variant class named `<Prefix><Member>Option`. Synth output
is unchanged.

| Before | After |
|--------|-------|
| `AwsLambdaFunction(filename: TfArg.literal('bootstrap.zip'), ...)` | `AwsLambdaFunction(filenameOrImageUriOrS3Bucket: LambdaFunctionFilenameOption(filename: TfArg.literal('bootstrap.zip')), ...)` |
| `AwsAcmCertificate(domainName: TfArg.literal('example.com'), ...)` | `AwsAcmCertificate(domainNameOrPrivateKeyOrPrivateKeyWo: AcmCertificateDomainNameOption(domainName: TfArg.literal('example.com')), ...)` |
| `AwsRoute53Record(records: TfArg.literal(['192.0.2.1']), ...)` | `AwsRoute53Record(aliasOrRecords: Route53RecordRecordsOption(records: TfArg.literal(['192.0.2.1'])), ...)` |
| `AwsRoute53Record(alias: Route53RecordAlias(...), ...)` | `AwsRoute53Record(aliasOrRecords: Route53RecordAliasOption(alias: Route53RecordAlias(...)), ...)` |

Leaving the argument out, or setting two members, used to fail at
`terraform validate`; now it doesn't compile. A group inside a nested block
works the same way on the helper class:
`WorkspaceswebSessionLoggerEventFilter(allOrInclude:
WorkspaceswebSessionLoggerEventFilterIncludeOption(include: [...]))`. The
other inputs are unchanged, and a member's own type (an enum, a nested
helper) stays what it was. `terradart-migrate` picks the variant from whichever member the source
sets.

### `terradart-coverage` retired

**`terradart-coverage` is retired** — the `terradart_coverage` package, its
release binaries and its Homebrew formula are gone. The Dart packages you
depend on are unchanged. If you installed it:

```sh
brew uninstall terradart-coverage
```

`terradart-migrate --report` replaces it. It reads the same `.tf` / `.tf.json`
source with no `terraform` run, and writes nothing:

| `terradart-coverage` | `terradart-migrate` |
|----------------------|---------------------|
| `terradart-coverage` / `--dir <dir>` | `terradart-migrate --report` / `--report --dir <dir>` |
| `--json` | `--report --json` |
| "Supported" / "Not in catalog" per type | per type: blocks that translate, blocks kept in Terraform (each with its reason), `not in any catalog` |
| "Not analyzed" (remote module) | "Not scanned" |
| `terraform show -json` piped in | not supported: the report reads source. A `count` / `for_each` that is not a literal counts once |
| `package:terradart_coverage` (`scanConfigDir`, `buildCoverageReport`) | `package:terradart_migrate` (`scanModuleTree`, `migrateTree`, `MigrationCoverage.of`) |

A file that does not parse now stops the report with its error (exit 65),
where `terradart-coverage` skipped it.

### `terradart-migrate` flags removed

`--update`, `--in-place`, `--allow-todo` and `--inline-locals` are gone; each
now exits 64. Every migration writes what stays in Terraform to the sidecar,
and finishing it is an edit to the Stack, checked by `terraform plan`:

| Removed flag | Instead |
|--------------|---------|
| `--update <package>` | port the sidecar block into the Stack by hand (`terradart-migrate --report` over the sidecar files shows what translates today), delete it from the sidecar, synthesize, plan |
| `--in-place` | delete the migrated blocks from your source tree yourself, or retire it once the package plans with *No changes* |
| `--allow-todo` | the sidecar: every kept block is listed in `MIGRATION.md` with its reason |
| `--inline-locals` | declare the literal `locals` as Dart `final`s in the Stack and drop them from `locals.tf` |

On the library side `migrateModule` / `migrateTree` lose `allowTodo` and
`inlineLocals`, `MigrationResult.sidecar` and `MigratedModule.sidecar` are
never null, and `rerunProject`, `writeRerun`, `rewriteInPlace` and their
types are removed. The report JSON drops `allowTodo`, `planDiffers` and
`todos`.

### `terradart-migrate` moves from Homebrew to pub.dev

The release binaries and the `nozomi-koborinai/tap/terradart-migrate` formula
are gone; `terradart-migrate` is a pub.dev package now. Switch with:

```sh
brew uninstall terradart-migrate
dart pub global activate terradart_migrate
```

The executable keeps its name and flags. It needs a Dart SDK on the machine,
and `~/.pub-cache/bin` on your `PATH`.

## 0.28.x → 0.29.0

Two breaking changes, neither of which changes synthesized JSON: an import
move for `TimeProvider` / `TimeSleep`, and the retirement of the optional
`terradart-mcp` binary. Everything else in 0.29.0 is additive (the new
`terradart_aws` package among it).

### `terradart-mcp` retired

**`terradart-mcp` is retired.** The `terradart_agent` package, the `terradart-mcp` binary and its Homebrew formula are gone; the Dart packages you depend on are unchanged. If you installed it:

```sh
brew uninstall terradart-mcp
```

and remove the `terradart` entry (`"command": "terradart-mcp"`) from your MCP client configuration (`.mcp.json`, `.cursor/mcp.json`, `claude mcp remove terradart`, ...).

Give your coding agent the [TerraDart Agent Skill](skills/terradart/SKILL.md) instead (`npx skills add nozomi-koborinai/terradart --skill terradart`). It points the agent at what the MCP tools used to return, for every provider package rather than only `terradart_google`:

| `terradart-mcp` tool | Replacement |
|----------------------|-------------|
| `list_resources`, `list_barrels`, `get_resource_schema` | the package's generated `lib/src/_catalog.g.dart` and wrapper sources, or the [coverage page](https://terradart.dev/docs/coverage/) |
| `get_quickstart` | the CI-validated [`examples/`](examples/) |
| `check_coverage` | the `terradart-coverage` CLI |
| `migrate_module` | the `terradart-migrate` CLI |

### `TimeProvider` / `TimeSleep` moved to `terradart_time`

They are no longer part of `terradart_google`, so a stack on any provider
package can use them. Add the package, at the same caret as your
`terradart_google` dependency (the workspace releases in lockstep), and
change the import:

```yaml
dependencies:
  terradart_google: ^0.29.0
  terradart_time: ^0.29.0
```

```dart
// Before
import 'package:terradart_google/time.dart';

// After
import 'package:terradart_time/terradart_time.dart';
```

The classes, their parameters and the synthesized JSON are unchanged.
`Apis.enable` still inserts the propagation `TimeSleep` and still throws
`StateError` unless `const TimeProvider()` is in `Stack.providers`.

A package generated by an earlier `terradart-migrate` imports
`package:terradart_google/time.dart` wherever the source had a `time_sleep`;
apply the same two edits to it. Migrations run with 0.29.0 emit the new
import and dependency themselves, so an AWS or Cloudflare stack no longer
pulls in `terradart_google` just for the wait.

## 0.27.0 → 0.28.0

**`terradart_core`** — `TfArg` gains a fourth variant, `TfArgExpression`
(`TfArg.expression(...)`): a raw Terraform expression, emitted verbatim.
`TfArg` is sealed, so an exhaustive `switch` over its subtypes needs one
more case:

```dart
// Before
switch (arg) {
  case TfArgLiteral(:final value): ...
  case TfArgRef(:final ref): ...
  case TfArgVariable(:final name): ...
}

// After
switch (arg) {
  case TfArgLiteral(:final value): ...
  case TfArgRef(:final ref): ...
  case TfArgVariable(:final name): ...
  case TfArgExpression(:final template): ...
}
```

Nothing changes for code that only constructs arguments. Two synth
behaviours are new, both additive:

- the `var.<name>` references inside a `TfArg.expression` template are
  checked against the Stack's declarations, as `TfArg.variable` is —
  declare them with `addVariable` or `addExternalVariable`;
- a nested sensitive field accepts any Terraform template (a string holding
  an unescaped `${ ... }` or `%{ ... }` anywhere), where it used to accept
  only a string *starting* with `${`.

Where you wrote `TfArg.literal(r'${...}')` to smuggle an expression through
a string argument, write `TfArg.expression(r'${...}')`; the literal form
still works on non-sensitive string arguments.

**`terradart_core`** — `StackProvider` gains `String? get alias`. Every
provider class in the workspace implements it; a hand-written
`StackProvider` implementation needs the getter (`null` for the default
configuration):

```dart
final class MyProvider implements StackProvider {
  const MyProvider({this.alias});

  @override
  final String? alias;
  // providerName, source, versionConstraint, configArgs as before
}
```

That is the whole breaking surface. Provider aliases are now end-to-end
(#666): register a second configuration with `alias:` and select it on a
resource with the `provider:` parameter every curated factory and data
source now takes:

```dart
final class MultiRegionStack extends Stack {
  MultiRegionStack({required String projectId})
      : super(providers: [
          GoogleProvider(project: projectId, region: 'asia-northeast1'),
          GoogleProvider(alias: 'eu', project: projectId, region: 'europe-west1'),
          GoogleBetaProvider(project: projectId),
        ]) {
    add(GoogleStorageBucket(
      localName: 'assets_eu',
      name: TfArg.literal('my-app-assets-eu'),
      location: TfArg.literal('EUROPE-WEST1'),
      provider: 'google.eu', // provider = google.eu
    ));
    add(GooglePubsubTopic(
      localName: 'preview',
      name: TfArg.literal('preview'),
      provider: 'google-beta', // a GA type on the registered beta provider
    ));
  }
}
```

Synth changes, additive for a Stack that registers each provider once:

- the `provider` block is emitted as a list when a name has more than one
  configuration — Terraform's JSON form for aliases:
  `"google": [{"project": "p"}, {"alias": "eu", "project": "p", "region": "europe-west1"}]`.
  A single default configuration keeps the object form it had;
- synth rejects a `provider:` with no matching registration, the same
  provider registered twice without an alias (or with the same alias
  twice), and an alias that is not a Terraform identifier.

**`terradart_core`** — `Stack.addMoved(from, to)` records a
`moved { from = ... to = ... }` block (additive, #663): synth emits the
entries under the top-level `moved` key, so a renamed resource — or a
`count` / `for_each` instance unrolled into its own resource — keeps its
state instead of being destroyed and re-created. `to` must name a resource
of the Stack (or lie inside a `module.` call); synth checks it, as Terraform
would.

```dart
add(GooglePubsubTopic(localName: 'orders_0', name: TfArg.literal('orders-0')));
addMoved('google_pubsub_topic.orders[0]', 'google_pubsub_topic.orders_0');
```

**`terradart_core`** — three additions that turn migrator blockers into
translations (#671), all additive:

- **`timeouts:`** on every curated factory and data source, mirroring
  `lifecycle`. `TfTimeouts` carries the Go duration strings Terraform
  writes; which operations a type declares is `terraform validate`'s
  business, not synth's:

  ```dart
  add(GoogleStorageBucket(
    localName: 'assets',
    name: TfArg.literal('my-app-assets'),
    location: TfArg.literal('ASIA-NORTHEAST1'),
    timeouts: const TfTimeouts(create: '10m', read: '5m', update: '10m'),
  ));
  ```

  `TfTimeouts.of(create: Duration(minutes: 10))` builds one from
  `Duration`s (rendered as whole seconds). A hand-written `Resource`
  subclass gains the parameter for free; a hand-written *factory* that
  wants to expose it forwards `super.timeouts` like `super.lifecycle`.

- **`TfArg.workspace()`** — `${terraform.workspace}` under a name.
  Sugar over `TfArg.expression`; use `TfArg.expression` to interpolate the
  workspace into a larger string.

- **Partial backend configuration**: every field of `GcsBackend` and
  `S3Backend` is optional now, so a block whose values arrive at
  `terraform init -backend-config` time is expressible —
  `const GcsBackend()` emits `backend "gcs" {}`. Passing them still works
  exactly as before.

**`terradart_core`** — `Stack.addModule(...)` registers a `ModuleCall`
(additive, #665): a `module "<name>" { ... }` block as a Dart value. Synth
emits the calls under the top-level `module` key, and reads a module's
outputs back as `TfRef`s, so they flow into any `TfArg` slot like a
resource attribute.

```dart
final naming = addModule(ModuleCall(
  localName: 'naming',
  source: '../modules/naming',
  inputs: {'env': TfArg.literal('prod')},
));
add(GooglePubsubTopic(
  localName: 'orders',
  name: TfArg.ref(naming.output<String>('topic_name')),
));
```

A root that *only* calls modules needs no provider of its own —
`Stack(providers: [])` now synthesizes when the stack registers a
`ModuleCall` and no resource or data source, and the `terraform` block
omits `required_providers` instead of emitting an empty one; the child
modules pin what they use. A stack with a resource still needs its
provider registered, as before.

`source` is copied verbatim and Terraform resolves it relative to the
directory the Stack synthesizes into (`tf-out/`), so a local module lives
beside that directory, not beside the Dart. `version`, `providers`,
`dependsOn`, `count` and `forEach` cover the rest of the `module` block;
an input named like one of those meta-arguments is rejected at construction,
and synth checks that every `providers` value names a registered provider
configuration.

`terradart-migrate` now translates `module` blocks instead of leaving them
in the sidecar, and generates a typed wrapper per local module directory
from its `variable` and `output` blocks
(`ServiceAccountModule(localName: 'sa_bff', source: '../modules/service_account', accountId: ...)`,
`sa.member`). Re-running the migrator on a tree migrated with 0.27.0 moves
those calls out of `terradart_leftover.tf` and into the Stack; the plan is
unchanged either way, since the address keeps its `module.<name>.` prefix.

## 0.26.0 → 0.27.0

**Breaking (`terradart_core`)** — synth now refuses to emit a config whose
`TfArg.variable('<name>')` references have no matching declaration. Before,
such a config synthesised cleanly and failed later at `terraform plan` with
*Reference to undeclared input variable*.

Declare the variable on the Stack:

```dart
// Before — the declaration lived in a hand-written file, or nowhere.
password: TfArg.variable('db_password'),

// After — declare it alongside the reference.
addVariable(
  'db_password',
  const TfVariable(type: 'string', sensitive: true),
);
password: TfArg.variable('db_password'),
```

Synth emits the collected declarations under the top-level `variable` key of
`main.tf.json`, and omits the key when a stack declares none (Terraform
rejects an empty `variable` block).

**If your `variable` blocks live in a hand-written file** beside the
generated `main.tf.json` — a legitimate setup, since Terraform merges every
`.tf` / `.tf.json` in the module directory, and the only way to express what
`TfVariable` does not model such as `validation { ... }` blocks — register
the name instead of moving the block. Synth then accepts the reference and
emits nothing for it, so there is no duplicate declaration:

```dart
addExternalVariable('db_password');
```

The reference check still catches typos in every other name.

**Delete any `variables.tf.json` you were writing by hand.** If you followed
the previous pattern — writing a second JSON file next to the generated
`main.tf.json` after `writeTo()` — that file is still on disk, and synth does
not remove it. Once the same names are declared through `addVariable`,
Terraform sees both files and fails:

```
Error: Duplicate variable declaration

  on variables.tf.json line 3, in variable:
A variable named "ops_folder_id" was already declared at main.tf.json.
```

Remove the stale file once (`rm tf-out/variables.tf.json`); nothing
regenerates it.

---

## 0.25.3 → 0.26.0

**Breaking (`terradart_cloudflare`)** — `CloudflareZone.account` is a typed
`ZoneAccount` helper instead of `TfArg<Map<String, dynamic>>`. Nested
plugin-framework objects across the filled `5.23.0` catalog are typed helper
classes, not `TfArg<Map<...>>`.

```dart
// Before
CloudflareZone(
  localName: 'main',
  name: TfArg.literal('example.com'),
  account: TfArg.literal({'id': accountId}),
);

// After
CloudflareZone(
  localName: 'main',
  name: TfArg.literal('example.com'),
  account: ZoneAccount(id: TfArg.literal(accountId)),
);
```

`CloudflareDnsRecord` now exposes typed `data` (`DnsRecordData`), `settings`
(`DnsRecordSettings`), and `private_routing` slots that were previously
omitted from the curated constructor.

`^0.25.x` patches on pub.dev stay compatible with the previous
`TfArg<Map>` zone account.

---

## 0.23.0 → 0.24.0

**Breaking** — 19 resources that previously took an opaque, hand-shaped
`TfArg<Map<String, dynamic>>?` (or `TfArg<List<Map<String, dynamic>>>?` for a
repeated block) for a top-level nested block now take a typed helper class
(or `List<...>` of one) instead. The serialized Terraform JSON is
**semantically unchanged**: the typed `encode()` writes fields in a fixed
alphabetical order, so the JSON object *key order* may differ from what your
hand-written map produced — key order carries no meaning in Terraform. Only
the Dart-side authoring API narrows, from an untyped map literal to a
generated `@immutable` class with named fields, `TerraformEnum` members
where the schema documents finite values, and its own `encode()`.

One value-representation note: attributes whose schema type is `map(string)`
now require string values at compile time. If you previously passed a number
in such a map (e.g. `GoogleAppEngineServiceSplitTraffic`'s
`split.allocations: {'v1': 1.0}`), it becomes `{'v1': '1.0'}` — Terraform
treats a JSON number and a JSON string identically for a string-typed
attribute, so the plan/apply behavior does not change.

New type names follow `<FactoryNameWithoutGoogle><BlockPathInPascalCase>`
(e.g. `google_app_engine_domain_mapping`'s `ssl_settings` block →
`AppEngineDomainMappingSslSettings`); let your IDE's autocomplete on the
constructor parameter's expected type find the exact name rather than
guessing it.

### Before / after: `google_app_engine_domain_mapping.ssl_settings`

```dart
// Before
GoogleAppEngineDomainMapping(
  localName: 'demo',
  domainName: TfArg.literal('example.com'),
  sslSettings: TfArg.literal({'ssl_management_type': 'AUTOMATIC'}),
);

// After
GoogleAppEngineDomainMapping(
  localName: 'demo',
  domainName: TfArg.literal('example.com'),
  sslSettings: AppEngineDomainMappingSslSettings(
    sslManagementType: TfArg.literal(
      AppEngineDomainMappingSslSettingsSslManagementType.automatic,
    ),
  ),
);
```

### Retyped top-level parameters

| Factory | Retyped params |
| --- | --- |
| `GoogleAccessContextManagerAccessLevel` | `basic`, `custom` |
| `GoogleAccessContextManagerServicePerimeter` | `spec`, `status` |
| `GoogleAppEngineDomainMapping` | `sslSettings` |
| `GoogleAppEngineFlexibleAppVersion` | `livenessCheck`, `readinessCheck`, `vpcAccessConnector` |
| `GoogleAppEngineServiceNetworkSettings` | `networkSettings` |
| `GoogleAppEngineServiceSplitTraffic` | `split` |
| `GoogleAppEngineStandardAppVersion` | `handlers`, `deployment`, `entrypoint`, `automaticScaling`, `manualScaling`, `vpcAccessConnector` |
| `GoogleBinaryAuthorizationPolicy` | `admissionWhitelistPatterns`, `clusterAdmissionRules`, `defaultAdmissionRule` |
| `GoogleDataplexAsset` | `discoverySpec`, `resourceSpec` |
| `GoogleDataplexDatascan` | `data`, `executionSpec`, `executionIdentity` |
| `GoogleDataplexEntryLink` | `entryReferences`, `aspects` |
| `GoogleDataplexTask` | `triggerSpec`, `executionSpec` |
| `GoogleDataplexZone` | `discoverySpec`, `resourceSpec` |
| `GoogleNetworkManagementConnectivityTest` | `source`, `destination` |
| `GoogleOsConfigOsPolicyAssignment` | `osPolicies`, `instanceFilter`, `rollout` |
| `GoogleOsConfigPatchDeployment` | `instanceFilter`, `patchConfig`, `rollout` |
| `GoogleRecaptchaEnterpriseKey` | `webSettings`, `androidSettings`, `iosSettings`, `wafSettings`, `testingOptions` |

`GoogleComputeRouterNat` and `GoogleComputeRouterPeer` are in this same
migration wave (their schemas gained the same treatment) but expose no
constructor change: the nested blocks the schema newly types on these two
(`rules`, `subnetwork`, `nat64_subnetwork`, `advertised_ip_ranges`) were
never in the curated `paramOrder` to begin with, so nothing user-facing moves.

`google_dataplex_task`'s `workload`, `google_dataplex_datascan`'s `scanSpec`,
`google_app_engine_flexible_app_version`'s `scaling`, and
`google_os_config_patch_deployment`'s `schedule` are pre-existing
hand-curated sealed types (`DataplexTaskWorkload`,
`DataplexDatascanSpec`, `AppEngineFlexibleAppVersionScaling`,
`OsConfigPatchDeploymentSchedule`) — unrelated to this wave, not listed above.

### Some subtrees stay `Map`-shaped on purpose

A handful of deeply-nested or already-hand-curated subtrees were
deliberately excluded from typing (`nestedTypeExcludes` on the override) to
avoid either a runaway class count on a single resource or a name collision
with a pre-existing hand-written type. These keep taking a literal map (or
list-of-map) exactly as before:

- `GoogleOsConfigOsPolicyAssignment`'s `osPolicies[].resourceGroups[].resources`
  stays `TfArg<List<Map<String, dynamic>>>` — the `exec` / `file` / `pkg` /
  `repository` resource-spec shapes underneath it are not typed.
- `GoogleDataplexDatascan`'s four `scan_spec` variants (`data_profile_spec`,
  `data_quality_spec`, `data_discovery_spec`, `data_documentation_spec`) are
  untouched by this wave — they're already the hand-written
  `DataplexDatascanDataProfileSpec` / `...DataQualitySpec` /
  `...DataDiscoverySpec` / `...DataDocumentationSpec` classes (accessed via
  `scanSpec`), which predate `deriveNestedTypes` and would otherwise collide
  with a freshly-derived class of the same name.

## 0.22.x → 0.23.0

### `StackProvider.toTfJson()` removed

The backwards-compat shim (it just returned `configArgs`) is gone. Read
`configArgs` directly:

```dart
// before
final map = provider.toTfJson();
// after
final map = provider.configArgs;
```

`Backend.toTfJson()` and `TfArg.toTfJson()` are unrelated real APIs and are
unchanged.

### Six string fields became typed enums

The serialized Terraform JSON is unchanged; only the Dart type narrows.

| Factory | Field | New type |
| --- | --- | --- |
| `GoogleAccessContextManagerServicePerimeter` | `perimeterType` | `AccessContextManagerServicePerimeterPerimeterType` |
| `GoogleComputeHaVpnGateway` | `gatewayIpVersion` | `ComputeHaVpnGatewayGatewayIpVersion` |
| `GoogleComputeHaVpnGateway` | `stackType` | `ComputeHaVpnGatewayStackType` |
| `GoogleComputeNetworkPeering` | `stackType` | `ComputeNetworkPeeringStackType` |
| `GoogleComputeNetworkPeering` | `updateStrategy` | `ComputeNetworkPeeringUpdateStrategy` |
| `GoogleComputeRouterPeer` | `advertiseMode` | `ComputeRouterPeerAdvertiseMode` |

Replace the string literal with the enum member:

```dart
// before
stackType: TfArg.literal('IPV4_IPV6'),
// after
stackType: TfArg.literal(ComputeHaVpnGatewayStackType.ipv4Ipv6),
```

## 0.13.0 → 0.14.0

**Breaking** — one curated nested block became typed.

### `connection_tracking_policy` on `google_compute_region_backend_service`

Previously this nested block fell through untyped (`TfArg<Map>`); it is now a
typed helper class with two enums.

```dart
// Before
connectionTrackingPolicy: TfArg.literal({
  'tracking_mode': 'PER_SESSION',
  'connection_persistence_on_unhealthy_backends': 'NEVER_PERSIST',
}),

// After
connectionTrackingPolicy:
    const ComputeRegionBackendServiceRegionBackendServiceConnectionTrackingPolicy(
  trackingMode: RegionBackendServiceTrackingMode.perSession,
  connectionPersistenceOnUnhealthyBackends:
      RegionBackendServiceConnectionPersistence.neverPersist,
),
```

If you did not set `connection_tracking_policy`, no change is needed.

## 0.12.20 → 0.13.0

**Breaking changes** — API-enablement collapse, time-wrapper relocation, and
removal of the unimplemented provider-aliasing surface.

### `Apis.enable` replaces `ApisEnablement` / `ApiEnablement`

The two-layer bundle API is gone; one static call registers the services plus
the propagation `TimeSleep` and returns the dependency list:

```dart
// Before
final apiDeps = ApisEnablement.enable(
  barrels: [Barrels.cloudRun, Barrels.redis],
).registerOn(this);

// After
final apiDeps = Apis.enable(
  this,
  barrels: [Barrels.cloudRun, Barrels.redis],
);
```

Defaults are unchanged (60s propagation, `api` prefix). Callers that built
`ApiEnablement(services: ...)` directly should register the `Apis.required`
list themselves and wire `ResourceDependency` manually.

### `TimeProvider` / `TimeSleep` moved to `terradart_google`

`terradart_core` is provider-neutral again. Import the `time` barrel instead:

```dart
// Before: exported by package:terradart_core/terradart_core.dart
// After:
import 'package:terradart_google/time.dart';
```

### Provider-aliasing surface removed

`GoogleProvider.providerAlias`, `StackProvider.providerAlias`,
`ProviderBinding`, and `Resource.provider` are removed. None of them ever
reached the synthesized Terraform JSON — synth ignored the alias and never
emitted a `provider` meta-argument — so any code passing them was a silent
no-op. Aliasing returns as an end-to-end feature when multi-provider stacks
land.

### Synth validates provider coverage

`Stack.synth()` now throws `StateError` when a registered resource or data
source has no matching provider in `Stack.providers` (matched by the type's
prefix before the first `_`, e.g. `time_sleep` → `time`). Previously Terraform
silently fell back to an unpinned implied provider. Fix: add the missing
provider (e.g. `const TimeProvider()`).

### `GoogleCertificateManagerCertificateMapEntry` — sealed `match`

The provider requires exactly one of `hostname` / `matcher`; both optional
params are replaced by one required sealed `match`:

```dart
// Before
GoogleCertificateManagerCertificateMapEntry(
  // ...
  hostname: TfArg.literal('app.example.com'),
);

// After
GoogleCertificateManagerCertificateMapEntry(
  // ...
  match: CertificateManagerCertificateMapEntryMatch.hostname(
    TfArg.literal('app.example.com'),
  ),
);
// or .matcher(TfArg.literal('PRIMARY'))
```

### `LoggingSavedQueryVisibility.privateVisibility` → `.private`

The enum is now derived from Magic Modules; the value's Dart name matches the
upstream constant directly. Rename `LoggingSavedQueryVisibility.privateVisibility`
to `LoggingSavedQueryVisibility.private` (`.shared` is unchanged).

## 0.12.11 → 0.12.12

**Breaking changes** in `terradart_google` — several curated factories now enforce
GCP / Terraform `exactly_one_of` constraints at compile time via sealed virtual
slots (closes #107 exactly-one debt):

| Factory | Before | After |
|---------|--------|-------|
| `GoogleComputeFirewall` | optional `allow:` / `deny:` | required `rulePolicy:` (`ComputeFirewallAllowPolicy` / `ComputeFirewallDenyPolicy`) |
| `GoogleComputeHealthCheck` | optional `httpHealthCheck:` / `httpsHealthCheck:` / … | required `protocol:` (`ComputeHealthCheckProtocol` variant) |
| `GoogleComputeRegionHealthCheck` | optional per-protocol params | required `protocol:` (`ComputeRegionHealthCheckProtocol` variant) |
| `GoogleMonitoringUptimeCheckConfig` | optional `monitoredResource:` / `resourceGroup:` / `syntheticMonitor:` | required `target:` (`MonitoringUptimeCheckConfigTarget` variant) |
| `GoogleBigqueryJob` | optional `query:` / `load:` / `extract:` / `copy:` | required `jobConfiguration:` (`BigqueryJobConfiguration` variant) |
| `GoogleBigqueryConnection` | optional `cloudSql:` / `aws:` / … | required `backend:` (`BigqueryConnectionBackend` variant) |
| `GoogleCloudbuildTrigger` | optional `filename:` / `build:` / `gitFileSource:` | required `buildSpec:` (`CloudbuildTriggerBuildSpec` variant) |

Example (`GoogleComputeHealthCheck`):

```dart
// Before
GoogleComputeHealthCheck(
  localName: 'api_hc',
  name: TfArg.literal('api-hc'),
  httpsHealthCheck: ComputeHealthCheckHttpsHealthCheckConfig(
    port: TfArg.literal(443),
    requestPath: TfArg.literal('/healthz'),
  ),
);

// After
GoogleComputeHealthCheck(
  localName: 'api_hc',
  name: TfArg.literal('api-hc'),
  protocol: ComputeHealthCheckHttpsHealthCheckConfig(
    port: TfArg.literal(443),
    requestPath: TfArg.literal('/healthz'),
  ),
);
```

Example (`GoogleCloudbuildTrigger` filename path):

```dart
// Before
GoogleCloudbuildTrigger(
  localName: 'main_push',
  name: TfArg.literal('main-push'),
  filename: TfArg.literal('cloudbuild.yaml'),
);

// After
GoogleCloudbuildTrigger(
  localName: 'main_push',
  name: TfArg.literal('main-push'),
  buildSpec: CloudbuildTriggerFilenameSpec(
    filename: TfArg.literal('cloudbuild.yaml'),
  ),
);
```

## 0.12.9 → 0.12.10

**Breaking changes** in `terradart_google` — finite schema fields now use typed
enums instead of `TfArg<String>`:

| Factory | Field | Enum |
|---------|-------|------|
| `GoogleBigqueryDatapolicyDataPolicy` | `dataPolicyType` | `BigqueryDatapolicyDataPolicyType` |
| `GoogleBigqueryReservationAssignment` | `jobType` | `BigqueryReservationAssignmentJobType` |
| `GoogleComputeServiceAttachment` | `connectionPreference` | `ServiceAttachmentConnectionPreference` |
| `GoogleComputeRegionSecurityPolicy` | `type` | `RegionSecurityPolicyType` |
| `GoogleComputeRegionSslPolicy` | `profile` / `minTlsVersion` | `RegionSslPolicyProfile` / `RegionSslPolicyMinTlsVersion` |
| `GoogleComputeTargetTcpProxy` | `proxyHeader` | `TargetTcpProxyProxyHeader` |
| `GoogleComputeTargetSslProxy` | `proxyHeader` | `TargetSslProxyProxyHeader` |
| `GoogleComputeRegionTargetTcpProxy` | `proxyHeader` | `RegionTargetTcpProxyProxyHeader` |
| `GoogleCloudTasksQueue` | `desiredState` | `CloudTasksQueueDesiredState` |
| `GoogleLoggingSavedQuery` | `visibility` | `LoggingSavedQueryVisibility` |
| `GoogleMonitoringSlo` | `calendarPeriod` | `MonitoringSloCalendarPeriod` |
| `GoogleStorageHmacKey` | `state` | `StorageHmacKeyState` |
| `GoogleKmsCryptoKeyVersion` | `state` | `KmsCryptoKeyVersionState` |
| `GoogleSecretManagerSecretVersion` | `deletionPolicy` | `SecretManagerSecretVersionDeletionPolicy` |
| `GoogleComputeInstanceGroupManager` | `listManagedInstancesResults` | `InstanceGroupManagerListManagedInstancesResults` |
| `GoogleComputeRegionInstanceGroupManager` | `listManagedInstancesResults` | `RegionInstanceGroupManagerListManagedInstancesResults` |
| `GoogleSqlUser` | `deletionPolicy` | `SqlUserDeletionPolicy` |

Optional Analytics Hub `discoveryType` fields use
`BigqueryAnalyticsHubDataExchangeDiscoveryType` /
`BigqueryAnalyticsHubListingDiscoveryType`.

`GoogleDnsRecordSet.type` and `GoogleCloudRunV2WorkerPool.launchStage` ship as
enums in `0.12.10` (new factories); no prior `String` API.

Nested blocks that previously accepted `TfArg<Map<String, dynamic>>?` now use
typed helpers:

| Factory | Slot | Helper / enum |
|---------|------|----------------|
| `GoogleComputeRouter` | `bgp` | `ComputeRouterBgp` / `ComputeRouterBgpAdvertiseMode` |
| `GoogleComputeSecurityPolicyRule` | `match` | `ComputeSecurityPolicyRuleMatch` (reuses `SecurityPolicyRuleMatchVersionedExpr`) |
| `GoogleComputeSecurityPolicyRule` | `rateLimitOptions` | `ComputeSecurityPolicyRuleRateLimitOptions` / `ComputeSecurityPolicyRuleRateLimitEnforceOnKey` |
| `GoogleComputeRegionSecurityPolicyRule` | `match` / `rateLimitOptions` | `ComputeRegionSecurityPolicyRule*` types |
| `GoogleEventarcMessageBus` / `GoogleEventarcGoogleApiSource` / `GoogleEventarcPipeline` | `loggingConfig` | `EventarcMessageBusLoggingConfig` / `EventarcMessageBusLogSeverity` |
| `GoogleComputeInstance` | `networkPerformanceConfig.totalEgressBandwidthTier` | `ComputeInstanceNetworkPerformanceConfigTotalEgressBandwidthTier` |
| `GoogleComputeInstanceTemplate` | `networkPerformanceConfig.totalEgressBandwidthTier` | same enum (imported from instance wrapper) |
| `GoogleComputeBackendService` | `localityLbPolicies[].policy.name` | `LocalityLbPolicy` (nested builtin policy) |
| `GoogleComputeSecurityPolicyRule` / `GoogleComputeRegionSecurityPolicyRule` | `preconfiguredWafConfig` / `rateLimitOptions` | WAF exclusion + enforce-on-key helpers / `SecurityPolicyWafExclusionOperator` |
| `GoogleComputeRegionSecurityPolicy` | `rules` / `advancedOptionsConfig` / `ddosProtectionConfig` / `userDefinedFields` | `ComputeRegionSecurityPolicyRegionSecurityPolicy*` helpers |
| `GoogleComputeUrlMap` / `GoogleComputeRegionUrlMap` | `defaultRouteAction` / `routeAction.cachePolicy` / `metadataFilters` | `*UrlMapRouteAction` / `*UrlMapCacheMode` / `*UrlMapMetadataFilterMatchCriteria` |
| `GoogleDnsPolicy` | `alternativeNameServerConfig` | `DnsPolicyAlternativeNameServerConfig` (reuses `ForwardingPath`) |
| `GoogleDnsRecordSet` | `routingPolicy` | `DnsRecordSetRoutingPolicy*` / ILB enums |
| `GoogleDnsResponsePolicyRule` | `localData` | `DnsResponsePolicyRuleLocalData` / `DnsResponsePolicyRuleRecordType` |
| `GooglePubsubTopic` | `schemaSettings` / `ingestionDataSourceSettings` | `PubsubTopicSchemaSettings` / `PubsubTopicIngestionDataSourceSettings` |
| `GoogleGkeHubFleet` | `defaultClusterConfig` | `GkeHubFleetDefaultClusterConfig` + posture / binary-auth enums |
| `GoogleGkeBackupBackupPlan` | `backupSchedule` | `GkeBackupBackupPlanBackupSchedule` / `GkeBackupBackupPlanDayOfWeek` |
| `GoogleGkeBackupRestorePlan` | `restoreConfig` | `GkeBackupRestorePlanRestoreConfig` + conflict / restore-mode enums |
| `GoogleCloudRunV2WorkerPool` | `instanceSplits` / `scaling` / `template` | `CloudRunV2WorkerPool*` helpers (reuses `EmptyDirMedium` / `ScalingMode`) |
| `GoogleBigqueryDatapolicyDataPolicy` | `dataMaskingPolicy` | `BigqueryDatapolicyDataPolicyDataMaskingPolicy` / `BigqueryDatapolicyDataPolicyPredefinedExpression` |
| `GoogleArtifactRegistryRepository` | `remoteRepositoryConfig.aptRepository` / `yumRepository` | `ArtifactRegistryAptRepositoryBase` / `ArtifactRegistryYumRepositoryBase` |

```dart
// 0.12.9
dataPolicyType: TfArg.literal('DATA_MASKING_POLICY'),
connectionPreference: TfArg.literal('ACCEPT_AUTOMATIC'),

// 0.12.10
dataPolicyType: TfArg.literal(BigqueryDatapolicyDataPolicyType.dataMaskingPolicy),
connectionPreference:
    TfArg.literal(ServiceAttachmentConnectionPreference.acceptAutomatic),
```

## 0.12.2 → 0.12.3

**Breaking change** in `terradart_google` for users of
`GoogleIamWorkloadIdentityPoolProvider` (shipped in 0.12.2).

The trust-binding oneof (`oidc` / `aws` / `saml` / `x509`) is now a **sealed**
`IamWorkloadIdentityPoolProviderTrustSource` passed as required `trustSource`,
matching the convention used by `GoogleCloudSchedulerJob` and
`GoogleFirestoreBackupSchedule`.

```dart
// 0.12.2
GoogleIamWorkloadIdentityPoolProvider(
  // ...
  oidc: IamWorkloadIdentityPoolProviderOidc(
    issuerUri: TfArg.literal('https://token.actions.githubusercontent.com'),
  ),
);

// 0.12.3
GoogleIamWorkloadIdentityPoolProvider(
  // ...
  trustSource: IamWorkloadIdentityPoolProviderOidcTrust(
    issuerUri: TfArg.literal('https://token.actions.githubusercontent.com'),
  ),
);
```

Renamed helper types: `…Oidc` → `…OidcTrust`, `…Aws` → `…AwsTrust`,
`…Saml` → `…SamlTrust`, `…X509` → `…X509Trust`. Import from
`package:terradart_google/iam.dart`.

Bump lockstep:

```yaml
dependencies:
  terradart_core: ^0.12.3
  terradart_google: ^0.12.3
```

---

## Unreleased — `terradart codegen` removed

The `terradart codegen` CLI subcommand and `runCodegen` library export are **removed**.
Maintainer generation is **`terradart wrap` only** (`wrap-init`, `wrap-promote` unchanged).

**If you only consumed `terradart_google`:** no Stack changes required.

**If you ran `terradart codegen` locally:** stop using it. Import curated factories from
`terradart_google`, or open a feature issue to request a new curated resource.

`dart pub global activate terradart_codegen` remains valid for **maintainers** running
`terradart wrap` against the repo fixtures.

---

## 0.11.x → 0.12.x

There are **no breaking changes** to the `terradart_core` or `terradart_google`
public APIs compared with `0.11.0`. Bump all three pub packages in lockstep:

```yaml
dependencies:
  terradart_core: ^0.12.0
  terradart_google: ^0.12.0
```

```bash
dart pub global activate terradart_codegen ^0.12.0
```

(`0.12.1` / `0.12.2` are lockstep patches — same caret bump steps.)

### Additive in 0.12.2

- **`terradart_google`** — two new curated factories:
  `google_iam_workload_identity_pool_provider`,
  `google_iap_web_backend_service_iam_binding`, plus `package:terradart_google/iap.dart`.
  Catalog grows to **121 curated resource factories + 1 data source** (122 entries).
  No changes to existing factory signatures.

### Additive in 0.12.0

- **`terradart_google`** — static `terradartCatalog` in
  `package:terradart_google/catalog.dart` (metadata only; factory APIs unchanged).
  **118** curated resource factories + 1 data source at initial `0.12.0` ship
  (grew to **121** + 1 in `0.12.2`).
- **`terradart-mcp`** (optional) — MCP catalog server binary; not on pub.dev.
  See [Agent install](https://terradart.dev/docs/agent/install/).

### 0.12.1

- MCP `list_resources` / `list_barrels` return JSON objects, not bare arrays
  (strict MCP `structuredContent` clients).

No Stack source edits are required when upgrading from `0.11.0`.

---

# Migrating from terradart 0.10.0 to 0.11.0

This guide covers every breaking change introduced between `0.10.0` and
`0.11.0`. Two coordinated themes: the Stack API surface (§1, ADR-0017) and
the codegen identifier rename (§2, ADR-0016). All changes are mechanical;
none require an architectural rethink at the consumer.

`0.9.0` → `0.10.0` was additive (Firestore document curation) and required
no migration. The 0.9.0 migration guide is preserved below for archival
reference.

---

## Before you start

All three packages — `terradart_core`, `terradart_codegen`, and
`terradart_google` — must be bumped in lockstep:

```yaml
# pubspec.yaml
dependencies:
  terradart_core: ^0.11.0
  terradart_google: ^0.11.0
```

If you run codegen locally:

```bash
dart pub global activate terradart_codegen ^0.11.0
```

---

## 1. Stack API surface changes (ADR-0017)

### 1.1 `Stack.synth({required outDir})` split into `synth()` + `writeTo(outDir)`

`Stack.synth` no longer performs file IO. It is now a pure in-memory step
that returns a `SynthResult` carrying the encoded `tfJson` plus the optional
`dartConstants` source for AppExports. The new `Stack.writeTo(outDir)`
method is the file-IO wrapper that writes `main.tf.json` (and, when
`setAppExportsOutputPath` was called, the generated Dart constants file).

```dart
// BEFORE (0.10.0):
await stack.synth(outDir: 'tf-out');

// AFTER (0.11.0) — same end-to-end behaviour:
await stack.writeTo('tf-out');

// AFTER (0.11.0) — in-memory only, no disk write:
final result = stack.synth();
// result.tfJson, result.dartConstants
```

`writeTo` throws `StateError` atomically — **before any disk write** — when
`addExport` was called without `setAppExportsOutputPath`. v0.10.x silently
dropped the exports in that case; v0.11.x makes the misconfiguration fail
loudly at synth time.

### 1.2 `StackSynth` removed from the `terradart_core` public barrel

`StackSynth` is annotated `@internal` and is no longer re-exported from
`package:terradart_core/terradart_core.dart`. Call the public method on
your `Stack` instance instead.

```dart
// BEFORE (0.10.0):
import 'package:terradart_core/terradart_core.dart';
final result = StackSynth.synth(stack);

// AFTER (0.11.0):
final result = stack.synth();
```

If you really need the internal synth function (advanced cases — custom
tooling that drives synth without a `Stack` instance), import it via the
deep path; expect no semver protection on that surface:

```dart
// AFTER (0.11.0) — escape hatch, not recommended:
import 'package:terradart_core/src/synth/stack_synth.dart';
```

### 1.3 `Stack`, `Resource`, `Data` promoted to `abstract base class`

The three foundational classes are now `abstract base class` (Dart 3
class-modifier feature). Their state — dedup maps, lifecycle wiring — is
owned by the base class and must not be bypassed via `implements`.

```dart
// BEFORE (0.10.0):
class OrdersStack extends Stack { ... }

// AFTER (0.11.0):
final class OrdersStack extends Stack { ... }
// (or `base class` / `sealed class` if you have a subclass tree)
```

`implements Stack` / `implements Resource` / `implements Data` are now
compile errors. This was already a foot-gun in v0.10 — a class that
satisfied the interface without inheriting the state would silently break
synth — so the new constraint replaces a runtime hazard with a static
check.

---

## 2. Codegen identifier rename (ADR-0016)

The dollar-prefixed identifiers on `Resource` subclasses are renamed to
their canonical Dart names. External code that read them by `$`-prefixed
name must drop the prefix. The two getters are now annotated `@protected`
(from `package:meta`).

### 2.1 `$tfType` → `tfType`, `$sensitiveFields` → `sensitiveFields`, `$supportsDeletionProtection` → `supportsDeletionProtection`

```dart
// BEFORE (0.10.0):
final String type = MyResource.$tfType;
final Set<String> sensitive = myResource.$sensitiveFields;
final bool gated = myResource.$supportsDeletionProtection;

// AFTER (0.11.0):
final String type = MyResource.tfType;
// ignore: invalid_use_of_protected_member  // documenting the access pattern
final Set<String> sensitive = myResource.sensitiveFields;
// ignore: invalid_use_of_protected_member  // documenting the access pattern
final bool gated = myResource.supportsDeletionProtection;
```

The `@protected` annotation means that reads from outside the subclass
hierarchy trigger an analyzer warning. The synth-time path (`TfJsonEncoder`)
is the privileged in-library consumer the protected contract permits. If
you have a legitimate need to read these from outside (introspection,
custom diagnostics), add an `// ignore: invalid_use_of_protected_member`
directive **with a justification comment** at the read site.

Mechanical sed recipe for the rename (safe — it only matches the
`$`-prefixed forms):

```bash
find . -name '*.dart' \
  -exec sed -i.bak \
    -e 's/\$tfType\b/tfType/g' \
    -e 's/\$sensitiveFields\b/sensitiveFields/g' \
    -e 's/\$supportsDeletionProtection\b/supportsDeletionProtection/g' \
    {} \;
```

Then review each call site and either keep the bare read (if you're inside
a subclass) or add the `// ignore: invalid_use_of_protected_member`
directive (if you're outside).

### 2.2 `TerraformEnum` interface

`terradart_core` 0.11.0 introduces `abstract interface class TerraformEnum`
with a single `String get terraformValue` contract. `TfArgLiteral.toTfJson`
now routes enum dispatch through `if (v is TerraformEnum)` rather than the
previous duck-typed `dynamic.terraformValue` cast.

Codegen-emitted enums (everything in `terradart_google`) implement
`TerraformEnum` automatically — no consumer action needed.

If you hand-rolled a Terraform-mapped enum to pass to
`TfArg<MyEnum>.literal(...)`, add the `implements` clause and the
`@override` keyword:

```dart
// BEFORE (0.10.0):
enum CustomMode {
  fooBar('FOO_BAR'),
  bazQux('BAZ_QUX');

  const CustomMode(this.terraformValue);
  final String terraformValue;
}

// AFTER (0.11.0):
enum CustomMode implements TerraformEnum {
  fooBar('FOO_BAR'),
  bazQux('BAZ_QUX');

  const CustomMode(this.terraformValue);
  @override
  final String terraformValue;
}
```

Without the `implements TerraformEnum` clause, the `is TerraformEnum`
check at synth time will not recognise your enum and the value will fall
through to the generic `Object.toString()` path — almost certainly not
what you want.

---

## 3. Cookbook example

The [`terradart-cookbook`](https://github.com/nozomi-koborinai/terradart-cookbook)
repo's recipes will be regenerated against v0.11.0. If you cloned a recipe
before that update, apply the §1 + §2 changes above to the recipe's stack
file.

---

# Migrating from terradart 0.8.0-dev to 0.9.0

This guide covers every breaking change introduced between `0.8.0-dev` and
`0.9.0`. Work through the sections in order: the Stack API changes (§1) are
quick mechanical edits; the sensitive-field correctness fix (§2) may require
an architectural decision; the naming changes (§3) are the largest surface
but are mostly mechanical.

For the full machine-readable rename table see
`packages/terradart_codegen/test/codegen/naming_audit/rename_list.json`
(481 nested-helper renames, 199 TfArg-wrap field renames, 7 enum renames).

---

## Before you start

All four packages — `terradart_annotations`, `terradart_core`,
`terradart_codegen`, and `terradart_google` — must be bumped in lockstep.
Update all four in your `pubspec.yaml` at the same time.

---

## 1. Stack API surface changes

### 1.1 `Stack.synth` is now concrete

`Stack.synth` is no longer abstract. Remove the 11-line override that
`0.x` examples carried — the base class now handles writing `main.tf.json`:

```dart
// BEFORE (0.8.0-dev) — delete this override:
@override
Future<void> synth({required String outDir}) async {
  final result = StackSynth.synth(this);
  await Directory(outDir).create(recursive: true);
  final tfFile = File('$outDir/main.tf.json');
  await tfFile.writeAsString(
    const dart_convert.JsonEncoder.withIndent('  ').convert(result.tfJson),
  );
}

// AFTER (0.9.0) — nothing. The base implementation does the same thing.
```

If you need custom file layout (e.g. writing `SynthResult.dartConstants` as
well), override `writeTo` rather than `synth`: in v0.11.0+ `synth()` is the
in-memory step that returns a `SynthResult`, and `writeTo(outDir)` is the
file-IO wrapper. Calling `synth()` from your override gives you the same
`tfJson` / `dartConstants` payload to lay out however you need.

### 1.2 `JsonEncoder` → `TfJsonEncoder`

The public JSON encoder was renamed to avoid collision with `dart:convert`.
Drop the `dart:convert` workaround import and switch to the terradart type:

```dart
// BEFORE (0.8.0-dev):
import 'dart:convert' as dart_convert;
// ...
final encoded = const dart_convert.JsonEncoder.withIndent('  ').convert(map);

// AFTER (0.9.0):
// No import needed — TfJsonEncoder is re-exported from terradart_core.
// If you called it for encoding helpers, use the static methods directly:
final encoded = TfJsonEncoder.encodeArgMap(argMap);
```

Mechanical sed recipe (safe — it only targets the qualified form):

```bash
find . -name '*.dart' \
  -exec sed -i.bak 's/dart_convert\.JsonEncoder/TfJsonEncoder/g' {} \;
```

Check for and remove orphaned `import 'dart:convert' as dart_convert;` lines
after applying the above.

### 1.3 `LocalBackend` replaces handwritten `terraform.tf`

`0.8.x` examples wrote a separate `terraform.tf` file by hand for local-state
workflows. `0.9.0` ships a typed `LocalBackend`:

```dart
// BEFORE (0.8.0-dev) — handwritten file and no backend arg:
class MyStack extends Stack {
  MyStack() : super(providers: [...]);
}
// Separate tool/terraform.tf with: terraform { backend "local" {} }

// AFTER (0.9.0) — pass it to the constructor:
class MyStack extends Stack {
  MyStack()
      : super(
          providers: [...],
          backend: const LocalBackend(),
        );
}
```

Delete the handwritten `terraform.tf` (or `tf-out/terraform.tf`) file — it
is now superseded by the `LocalBackend` block emitted into `main.tf.json`.

**State migration note.** If you were previously using a GCS backend and are
switching to `LocalBackend` for a sample or dogfood stack, Terraform requires
explicit consent:

```bash
terraform init -migrate-state   # interactive prompt to copy state locally
# or, to start fresh with no state:
terraform init -reconfigure
```

### 1.4 `Stack(devMode: true)` for sample and dogfood stacks

`devMode` is a new constructor parameter that flips `deletion_protection` to
`false` on every resource that supports it — so `terraform destroy` works
without manual overrides in development. Production stacks leave it at the
default (`false`).

```dart
// Dogfood / sample stacks:
class SampleStack extends Stack {
  SampleStack() : super(providers: [...], devMode: true);
}

// Production stacks — omit the flag (defaults to false):
class ProdStack extends Stack {
  ProdStack() : super(providers: [...], backend: const GcsBackend(bucket: '...'));
}
```

---

## 2. Synth correctness changes (sensitive fields)

### 2.1 `SensitiveLiteralError` replaces silent masking

In `0.x`, passing a literal string to a `@Sensitive`-annotated field (e.g.
`password`) caused synth to emit an empty string — which Terraform then
rejected at `apply` time with an HTTP 400 error. That silent failure is now
replaced by a `SensitiveLiteralError` thrown at synth time.

**Recovery option A — variable (recommended for production):**

```dart
// BEFORE (0.8.0-dev) — would silently produce an empty password in output:
GoogleSqlUser(
  localName: 'app_user',
  instance: TfArg.ref(db.nameRef),
  name: TfArg.literal('app'),
  password: TfArg.literal('hunter2'),  // BAD — throws SensitiveLiteralError in v1.0
)

// AFTER (0.9.0):
GoogleSqlUser(
  localName: 'app_user',
  instance: TfArg.ref(db.nameRef),
  name: TfArg.literal('app'),
  password: TfArg.variable('db_password'),  // value supplied at apply time
)
```

Then declare the variable and pass it at apply time:

```hcl
# variables.tf (or inline in your Stack if you use Variable<T>):
variable "db_password" { sensitive = true }
```

```bash
terraform apply -var="db_password=hunter2"
# or via a .tfvars file — never commit the value.
```

**Recovery option B — write-only field (simpler for one-off secrets):**

Resources that expose a write-only variant (`<field>_wo`) accept literal
values; the `_wo` fields are write-once and exempt from the sensitive check:

```dart
GoogleSqlUser(
  localName: 'app_user',
  instance: TfArg.ref(db.nameRef),
  name: TfArg.literal('app'),
  passwordWo: TfArg.literal('hunter2'),  // write-only — exempt from check
)
```

The `_wo` option is convenient for secrets that never change after initial
provisioning. Use `TfArg.variable` when the value needs to be rotated.

### 2.2 `encodeArgMapWithSensitive` signature change

If you called `TfJsonEncoder.encodeArgMapWithSensitive` directly (uncommon
— only relevant if you built a custom resource wrapper), the signature is
unchanged but the function now **throws** instead of masking. Update callers
to handle `SensitiveLiteralError`.

---

## 3. Naming changes (Plan 3)

### 3.1 Nested helper class renames

Nested helper classes are now always prefixed with the parent resource's
class name to eliminate collision between helpers from different resources
(e.g. `Template` existed in both `cloud_run` and `cloud_build`).

The 15 most commonly encountered renames from cookbook rehearsal:

| Old (0.8.0-dev) | New (0.9.0) | Barrel |
|---|---|---|
| `Settings(` | `SqlDatabaseInstanceSettings(` | `sql` |
| `IpConfiguration(` | `SqlDatabaseInstanceIpConfiguration(` | `sql` |
| `DatabaseFlag(` | `SqlDatabaseInstanceDatabaseFlag(` | `sql` |
| `Replication.` | `SecretManagerSecretReplication.` | `secret_manager` |
| `Template(` | `CloudRunV2ServiceTemplate(` | `cloud_run` |
| `ServiceContainer(` | `CloudRunV2ServiceServiceContainer(` | `cloud_run` |
| `EnvVar(` | `CloudRunV2ServiceEnvVar(` | `cloud_run` |
| `EnvVarFromLiteral(` | `CloudRunV2ServiceEnvVarFromLiteral(` | `cloud_run` |
| `EnvVarFromSecret(` | `CloudRunV2ServiceEnvVarFromSecret(` | `cloud_run` |
| `PushConfig(` | `PubsubSubscriptionPushConfig(` | `pubsub` |
| `OidcToken(` | `PubsubSubscriptionOidcToken(` | `pubsub` |
| `AlertCondition(` | `MonitoringAlertPolicyAlertCondition(` | `monitoring` |
| `ConditionThreshold(` | `MonitoringAlertPolicyConditionThreshold(` | `monitoring` |
| `Aggregation(` | `MonitoringAlertPolicyAggregation(` | `monitoring` |
| `MonitoringUptimeCheckHttpCheck(` | `MonitoringUptimeCheckConfigMonitoringUptimeCheckHttpCheck(` | `monitoring` |

Additional high-frequency renames (Cloud Run Job, Monitoring UptimeCheck):

| Old | New |
|---|---|
| `JobTemplate(` | `CloudRunV2JobJobTemplate(` |
| `TaskTemplate(` | `CloudRunV2JobTaskTemplate(` |
| `MonitoringUptimeCheckMonitoredResource(` | `MonitoringUptimeCheckConfigMonitoringUptimeCheckMonitoredResource(` |
| `MonitoringUptimeCheckResourceGroup(` | `MonitoringUptimeCheckConfigMonitoringUptimeCheckResourceGroup(` |
| `VersionTemplate(` (KMS) | `KmsCryptoKeyVersionTemplate(` |

The complete list of all 481 nested-helper renames is in
`packages/terradart_codegen/test/codegen/naming_audit/rename_list.json`
under the `nested_helper_renames` key.

### 3.2 Getter renames

| Old (0.8.0-dev) | New (0.9.0) | Notes |
|---|---|---|
| `<serviceAccount>.member` | `<serviceAccount>.iamMember` | `GoogleServiceAccount` only |

New **additive** getters (no migration needed, but useful to know):

- `GoogleCloudRunV2Service.locationRef` — `TfRef<String>` for the service
  location, useful in `GoogleCloudRunV2ServiceIamMember(location: ...)`.
- `GoogleCloudRunV2Job.locationRef` — same for jobs.

### 3.3 Enum value renames (verbose-natural)

Short abbreviated names were replaced with self-documenting spellings.

**`Comparison` enum** (barrel: `monitoring`):

| Old | New |
|---|---|
| `Comparison.lt` | `Comparison.lessThan` |
| `Comparison.gt` | `Comparison.greaterThan` |
| `Comparison.le` | `Comparison.lessThanOrEqual` |
| `Comparison.ge` | `Comparison.greaterThanOrEqual` |
| `Comparison.eq` | `Comparison.equalTo` |
| `Comparison.ne` | `Comparison.notEqualTo` |

**`Aligner` enum** (barrel: `monitoring`):

| Old | New |
|---|---|
| `Aligner.nextOlder` | `Aligner.alignNextOlder` |

### 3.4 Non-mechanical pattern changes

These three patterns cannot be handled by a regex substitution — they require
reading context and making a judgment call.

**Pattern A: `name:` field now takes `TfArg<String>`**

`CloudRunV2ServiceEnvVar.name` (and the Job equivalent `CloudRunV2JobJobEnvVar.name`)
changed from bare `String` to `TfArg<String>`. Any bare string literal must
be wrapped:

```dart
// BEFORE (0.8.0-dev):
EnvVar(
  name: 'LOG_LEVEL',
  source: EnvVarFromLiteral(TfArg.literal('info')),
)

// AFTER (0.9.0):
CloudRunV2ServiceEnvVar(
  name: TfArg.literal('LOG_LEVEL'),  // wrap with TfArg.literal
  source: CloudRunV2ServiceEnvVarFromLiteral(TfArg.literal('info')),
)
```

**Pattern B: `const` removal for classes with `TfArg<T>` fields**

Classes whose fields changed from bare Dart types (`String`, `int`, `bool`) to
`TfArg<T>` are no longer `const`-constructible. Remove `const` from any call
site where the class now has `TfArg<T>` fields:

```dart
// BEFORE (0.8.0-dev) — field types were bare primitives:
const MonitoringUptimeCheckMonitoredResource(
  type: 'uptime_url',
  labels: {'host': 'example.com'},
)

// AFTER (0.9.0) — fields are TfArg<T>; drop const, wrap values:
MonitoringUptimeCheckConfigMonitoringUptimeCheckMonitoredResource(
  type: TfArg.literal('uptime_url'),
  labels: TfArg.literal({'host': 'example.com'}),
)
```

**Pattern C: `MonitoringUptimeCheckConfigMonitoringUptimeCheckMonitoredResource.type` is `TfArg<String>`**

Specifically — `type` was a required bare `String` and is now `TfArg<String>`.
Any use of this field needs `TfArg.literal(...)` wrapping (covered by Pattern B
above, but called out because it's a non-optional required field).

### 3.5 Bulk `find` / `sed` recipes

Run these from the root of your Dart project. The `-i.bak` flag creates
backup files (remove them with `find . -name '*.bak' -delete` afterwards).
Review the diff before committing — these are heuristic pattern substitutions,
not type-aware refactors.

```bash
# ---- SQL nested helpers ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bSettings(/SqlDatabaseInstanceSettings(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bIpConfiguration(/SqlDatabaseInstanceIpConfiguration(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bDatabaseFlag(/SqlDatabaseInstanceDatabaseFlag(/g' {} \;

# ---- Secret Manager ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bReplication\.\(auto\|userManaged\)/SecretManagerSecretReplication.\1/g' {} \;

# ---- Cloud Run v2 Service ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bTemplate(/CloudRunV2ServiceTemplate(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bServiceContainer(/CloudRunV2ServiceServiceContainer(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bEnvVar(/CloudRunV2ServiceEnvVar(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bEnvVarFromLiteral(/CloudRunV2ServiceEnvVarFromLiteral(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bEnvVarFromSecret(/CloudRunV2ServiceEnvVarFromSecret(/g' {} \;

# ---- Cloud Run v2 Job (apply after the Service renames above) ----
# Note: JobTemplate / TaskTemplate do not collide with the Service renames.
find . -name '*.dart' -exec sed -i.bak \
  's/\bJobTemplate(/CloudRunV2JobJobTemplate(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bTaskTemplate(/CloudRunV2JobTaskTemplate(/g' {} \;

# ---- Pub/Sub ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bPushConfig(/PubsubSubscriptionPushConfig(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bOidcToken(/PubsubSubscriptionOidcToken(/g' {} \;

# ---- Monitoring alert policy ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bAlertCondition(/MonitoringAlertPolicyAlertCondition(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bConditionThreshold(/MonitoringAlertPolicyConditionThreshold(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bAggregation(/MonitoringAlertPolicyAggregation(/g' {} \;

# ---- Monitoring uptime check (long names) ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bMonitoringUptimeCheckMonitoredResource(/MonitoringUptimeCheckConfigMonitoringUptimeCheckMonitoredResource(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bMonitoringUptimeCheckHttpCheck(/MonitoringUptimeCheckConfigMonitoringUptimeCheckHttpCheck(/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bMonitoringUptimeCheckResourceGroup(/MonitoringUptimeCheckConfigMonitoringUptimeCheckResourceGroup(/g' {} \;

# ---- IAM getter rename ----
# CAUTION: inspect the diff. Terraform's `member:` argument name on IAM
# binding resources is UNRELATED to the Dart getter and must NOT change.
# This recipe targets the getter call pattern `.member` (preceded by
# identifier chars, not a colon), which is safe in the vast majority of cases.
find . -name '*.dart' -exec sed -i.bak \
  's/\.member\b/.iamMember/g' {} \;

# ---- Enum: Comparison ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bComparison\.lt\b/Comparison.lessThan/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bComparison\.gt\b/Comparison.greaterThan/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bComparison\.le\b/Comparison.lessThanOrEqual/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bComparison\.ge\b/Comparison.greaterThanOrEqual/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bComparison\.eq\b/Comparison.equalTo/g' {} \;
find . -name '*.dart' -exec sed -i.bak \
  's/\bComparison\.ne\b/Comparison.notEqualTo/g' {} \;

# ---- Enum: Aligner ----
find . -name '*.dart' -exec sed -i.bak \
  's/\bAligner\.nextOlder\b/Aligner.alignNextOlder/g' {} \;

# ---- Cleanup backups ----
find . -name '*.bak' -delete
```

**After running the recipes:** run `dart analyze` and fix any remaining
errors. The recipes above cover the 15 most common renames; projects that
use Compute, Cloud Build, Firestore, or Cloud Functions helpers will also
need renames from the full JSON.

---

## 4. Cookbook example

The `terradart-cookbook` repository's `single-project-app` recipe has been
fully migrated to the v0.9.0 API surface. See the `v0.9.0` tag in that repo
for a working end-to-end reference, including:

- `Stack(devMode: true)` usage
- `LocalBackend` constructor arg instead of handwritten `terraform.tf`
- All nested helper class renames applied
- `TfArg.variable` for the database password

---

## Quick reference: what changed and why

| Change | Why |
|---|---|
| `Stack.synth` concrete | Removes boilerplate that every example duplicated |
| `JsonEncoder` → `TfJsonEncoder` | Avoids shadowing `dart:convert.JsonEncoder` |
| `LocalBackend` typed | Consistent with `GcsBackend`; eliminates handwritten HCL |
| `Stack(devMode: true)` | Keeps `deletion_protection` out of dogfood teardown loops |
| `SensitiveLiteralError` | v0.x silent empty-string masking caused apply-time 400s |
| Nested helper prefixes | Eliminates cross-barrel name collisions (e.g. `Template`) |
| `.member` → `.iamMember` | Avoids confusion with Terraform's `member:` argument |
| Verbose enum names | `Comparison.gt` is cryptic; `greaterThan` is self-documenting |
