// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../machine_learning/azurerm_machine_learning_workspace.dart'
    show AzurermMachineLearningWorkspace;

/// Sensitive field paths for `azurerm_machine_learning_workspace_network_outbound_rule_service_tag`.
const Set<String>
_azurermMachineLearningWorkspaceNetworkOutboundRuleServiceTagSensitive =
    <String>{};

/// Machine Learning Workspace Network Outbound Rule Service Tag enum for `protocol`.
extension type const MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol._(
  TfArg<String> _
)
    implements TfArg<String> {
  MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol.variable(
    String name,
  ) : this._(TfArg.variable(name));
  MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const value =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol._(
        TfArgLiteral('*'),
      );
  static const tcp =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol._(
        TfArgLiteral('TCP'),
      );
  static const udp =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol._(
        TfArgLiteral('UDP'),
      );
  static const icmp =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol._(
        TfArgLiteral('ICMP'),
      );

  static const List<
    MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol
  >
  values = [value, tcp, udp, icmp];
}

/// Machine Learning Workspace Network Outbound Rule Service enum for `service_tag`.
extension type const MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
  TfArg<String> _
)
    implements TfArg<String> {
  MachineLearningWorkspaceNetworkOutboundRuleServiceTag.variable(String name)
    : this._(TfArg.variable(name));
  MachineLearningWorkspaceNetworkOutboundRuleServiceTag.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MachineLearningWorkspaceNetworkOutboundRuleServiceTag.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const appConfiguration =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AppConfiguration'),
      );
  static const appService =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AppService'),
      );
  static const azureActiveDirectory =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureActiveDirectory'),
      );
  static const azureAdvancedThreatProtection =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureAdvancedThreatProtection'),
      );
  static const azureArcInfrastructure =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureArcInfrastructure'),
      );
  static const azureAttestation =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureAttestation'),
      );
  static const azureBackup =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureBackup'),
      );
  static const azureBotService =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureBotService'),
      );
  static const azureContainerRegistry =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureContainerRegistry'),
      );
  static const azureCosmosDb =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureCosmosDB'),
      );
  static const azureDataLake =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureDataLake'),
      );
  static const azureDevSpaces =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureDevSpaces'),
      );
  static const azureInformationProtection =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureInformationProtection'),
      );
  static const azureIoThub =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureIoTHub'),
      );
  static const azureKeyVault =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureKeyVault'),
      );
  static const azureManagedGrafana =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureManagedGrafana'),
      );
  static const azureMonitor =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureMonitor'),
      );
  static const azureOpenDatasets =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureOpenDatasets'),
      );
  static const azurePlatformDns =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzurePlatformDNS'),
      );
  static const azurePlatformImds =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzurePlatformIMDS'),
      );
  static const azurePlatformLkm =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzurePlatformLKM'),
      );
  static const azureResourceManager =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureResourceManager'),
      );
  static const azureSignalR =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureSignalR'),
      );
  static const azureSiteRecovery =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureSiteRecovery'),
      );
  static const azureSpringCloud =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureSpringCloud'),
      );
  static const azureStack =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureStack'),
      );
  static const azureUpdateDelivery =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureUpdateDelivery'),
      );
  static const dataFactoryManagement =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('DataFactoryManagement'),
      );
  static const eventHub =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('EventHub'),
      );
  static const guestAndHybridManagement =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('GuestAndHybridManagement'),
      );
  static const m365managementActivityApi =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('M365ManagementActivityApi'),
      );
  static const m365managementActivityApi2 =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('M365ManagementActivityApi'),
      );
  static const microsoftAzureFluidRelay =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('MicrosoftAzureFluidRelay'),
      );
  static const microsoftCloudAppSecurity =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('MicrosoftCloudAppSecurity'),
      );
  static const microsoftContainerRegistry =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('MicrosoftContainerRegistry'),
      );
  static const powerPlatformInfra =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('PowerPlatformInfra'),
      );
  static const serviceBus =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('ServiceBus'),
      );
  static const sql = MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
    TfArgLiteral('Sql'),
  );
  static const storage =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('Storage'),
      );
  static const windowsAdminCenter =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('WindowsAdminCenter'),
      );
  static const appServiceManagement =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AppServiceManagement'),
      );
  static const autonomousDevelopmentPlatform =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AutonomousDevelopmentPlatform'),
      );
  static const azureActiveDirectoryDomainServices =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureActiveDirectoryDomainServices'),
      );
  static const azureCloud =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureCloud'),
      );
  static const azureConnectors =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureConnectors'),
      );
  static const azureContainerAppsService =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureContainerAppsService'),
      );
  static const azureDatabricks =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureDatabricks'),
      );
  static const azureDeviceUpdate =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureDeviceUpdate'),
      );
  static const azureEventGrid =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureEventGrid'),
      );
  static const azureFrontDoorFrontend =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureFrontDoor.Frontend'),
      );
  static const azureFrontDoorBackend =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureFrontDoor.Backend'),
      );
  static const azureFrontDoorFirstParty =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureFrontDoor.FirstParty'),
      );
  static const azureHealthcareApis =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureHealthcareAPIs'),
      );
  static const azureLoadBalancer =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureLoadBalancer'),
      );
  static const azureMachineLearning =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureMachineLearning'),
      );
  static const azureSphere =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureSphere'),
      );
  static const azureWebPubSub =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('AzureWebPubSub'),
      );
  static const batchNodeManagement =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('BatchNodeManagement'),
      );
  static const chaosStudio =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('ChaosStudio'),
      );
  static const cognitiveServicesFrontend =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('CognitiveServicesFrontend'),
      );
  static const cognitiveServicesManagement =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('CognitiveServicesManagement'),
      );
  static const dataFactory =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('DataFactory'),
      );
  static const dynamics365forMarketingEmail =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('Dynamics365ForMarketingEmail'),
      );
  static const dynamics365businessCentral =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('Dynamics365BusinessCentral'),
      );
  static const eopexternalPublishedIps =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('EOPExternalPublishedIPs'),
      );
  static const internet =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('Internet'),
      );
  static const logicApps =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('LogicApps'),
      );
  static const marketplace =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('Marketplace'),
      );
  static const microsoftDefenderForEndpoint =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('MicrosoftDefenderForEndpoint'),
      );
  static const powerBi =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('PowerBI'),
      );
  static const powerQueryOnline =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('PowerQueryOnline'),
      );
  static const serviceFabric =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('ServiceFabric'),
      );
  static const sqlManagement =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('SqlManagement'),
      );
  static const storageSyncService =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('StorageSyncService'),
      );
  static const windowsVirtualDesktop =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('WindowsVirtualDesktop'),
      );
  static const virtualNetwork =
      MachineLearningWorkspaceNetworkOutboundRuleServiceTag._(
        TfArgLiteral('VirtualNetwork'),
      );

  static const List<MachineLearningWorkspaceNetworkOutboundRuleServiceTag>
  values = [
    appConfiguration,
    appService,
    azureActiveDirectory,
    azureAdvancedThreatProtection,
    azureArcInfrastructure,
    azureAttestation,
    azureBackup,
    azureBotService,
    azureContainerRegistry,
    azureCosmosDb,
    azureDataLake,
    azureDevSpaces,
    azureInformationProtection,
    azureIoThub,
    azureKeyVault,
    azureManagedGrafana,
    azureMonitor,
    azureOpenDatasets,
    azurePlatformDns,
    azurePlatformImds,
    azurePlatformLkm,
    azureResourceManager,
    azureSignalR,
    azureSiteRecovery,
    azureSpringCloud,
    azureStack,
    azureUpdateDelivery,
    dataFactoryManagement,
    eventHub,
    guestAndHybridManagement,
    m365managementActivityApi,
    m365managementActivityApi2,
    microsoftAzureFluidRelay,
    microsoftCloudAppSecurity,
    microsoftContainerRegistry,
    powerPlatformInfra,
    serviceBus,
    sql,
    storage,
    windowsAdminCenter,
    appServiceManagement,
    autonomousDevelopmentPlatform,
    azureActiveDirectoryDomainServices,
    azureCloud,
    azureConnectors,
    azureContainerAppsService,
    azureDatabricks,
    azureDeviceUpdate,
    azureEventGrid,
    azureFrontDoorFrontend,
    azureFrontDoorBackend,
    azureFrontDoorFirstParty,
    azureHealthcareApis,
    azureLoadBalancer,
    azureMachineLearning,
    azureSphere,
    azureWebPubSub,
    batchNodeManagement,
    chaosStudio,
    cognitiveServicesFrontend,
    cognitiveServicesManagement,
    dataFactory,
    dynamics365forMarketingEmail,
    dynamics365businessCentral,
    eopexternalPublishedIps,
    internet,
    logicApps,
    marketplace,
    microsoftDefenderForEndpoint,
    powerBi,
    powerQueryOnline,
    serviceFabric,
    sqlManagement,
    storageSyncService,
    windowsVirtualDesktop,
    virtualNetwork,
  ];
}

/// Factory wrapper for `azurerm_machine_learning_workspace_network_outbound_rule_service_tag`.
final class AzurermMachineLearningWorkspaceNetworkOutboundRuleServiceTag
    extends Resource {
  AzurermMachineLearningWorkspaceNetworkOutboundRuleServiceTag(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> portRanges,
    required MachineLearningWorkspaceNetworkOutboundRuleServiceTagProtocol
    protocol,
    required MachineLearningWorkspaceNetworkOutboundRuleServiceTag serviceTag,
    required RefTo<AzurermMachineLearningWorkspace> workspaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'port_ranges': portRanges,
           'protocol': protocol,
           'service_tag': serviceTag,
           'workspace_id': workspaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_machine_learning_workspace_network_outbound_rule_service_tag';

  @override
  Set<String> get sensitiveFields =>
      _azurermMachineLearningWorkspaceNetworkOutboundRuleServiceTagSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMachineLearningWorkspaceNetworkOutboundRuleServiceTag>`.
  RefTo<AzurermMachineLearningWorkspaceNetworkOutboundRuleServiceTag> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `port_ranges` attribute.
  TfRef<String> get portRanges => TfRef.attribute<String>(this, 'port_ranges');

  /// Reference to `protocol` attribute.
  TfRef<String> get protocol => TfRef.attribute<String>(this, 'protocol');

  /// Reference to `service_tag` attribute.
  TfRef<String> get serviceTag => TfRef.attribute<String>(this, 'service_tag');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
