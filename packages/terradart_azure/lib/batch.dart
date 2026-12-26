// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Azure Resource Manager batch resources.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/batch/azurerm_batch_account.dart'
    show
        AzurermBatchAccount,
        BatchAccountAccess,
        BatchAccountAction,
        BatchAccountAllowedAuthenticationModes,
        BatchAccountDefaultAction,
        BatchAccountIdentity,
        BatchAccountIpRule,
        BatchAccountKeyVaultReference,
        BatchAccountNetworkProfile,
        BatchAccountNodeManagementAccess,
        BatchAccountPoolAllocationMode,
        BatchAccountStorageAccountAuthenticationMode,
        BatchAccountType;
export 'src/batch/azurerm_batch_application.dart' show AzurermBatchApplication;
export 'src/batch/azurerm_batch_job.dart' show AzurermBatchJob;
export 'src/batch/azurerm_batch_pool.dart'
    show
        AzurermBatchPool,
        BatchPoolAccess,
        BatchPoolAutoScale,
        BatchPoolAutoUser,
        BatchPoolAzureBlobFileSystem,
        BatchPoolAzureFileShare,
        BatchPoolCaching,
        BatchPoolCifsMount,
        BatchPoolContainer,
        BatchPoolContainerConfiguration,
        BatchPoolDataDisks,
        BatchPoolDiskEncryption,
        BatchPoolDiskEncryptionTarget,
        BatchPoolDynamicVnetAssignmentScope,
        BatchPoolElevationLevel,
        BatchPoolEndpointConfiguration,
        BatchPoolExtensions,
        BatchPoolFixedScale,
        BatchPoolIdentity,
        BatchPoolInterNodeCommunication,
        BatchPoolLinuxUserConfiguration,
        BatchPoolLoginMode,
        BatchPoolMount,
        BatchPoolNetworkConfiguration,
        BatchPoolNetworkSecurityGroupRules,
        BatchPoolNfsMount,
        BatchPoolNodeDeallocationMethod,
        BatchPoolNodeFillType,
        BatchPoolNodePlacement,
        BatchPoolOsDiskPlacement,
        BatchPoolPolicy,
        BatchPoolProtocol,
        BatchPoolPublicAddressProvisioningType,
        BatchPoolRegistry,
        BatchPoolResourceFile,
        BatchPoolScope,
        BatchPoolSecurityProfile,
        BatchPoolSecurityType,
        BatchPoolStartTask,
        BatchPoolStorageAccountType,
        BatchPoolStorageImageReference,
        BatchPoolTargetNodeCommunicationMode,
        BatchPoolTaskSchedulingPolicy,
        BatchPoolType,
        BatchPoolUserAccounts,
        BatchPoolUserIdentity,
        BatchPoolWindows,
        BatchPoolWindowsUserConfiguration,
        BatchPoolWorkingDirectory;
export 'src/data/azurerm_batch_account.dart' show DataAzurermBatchAccount;
export 'src/data/azurerm_batch_application.dart'
    show DataAzurermBatchApplication;
export 'src/data/azurerm_batch_pool.dart' show DataAzurermBatchPool;
