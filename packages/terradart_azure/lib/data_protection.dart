// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Azure Resource Manager data protection resources.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/azurerm_data_protection_backup_vault.dart'
    show DataAzurermDataProtectionBackupVault;
export 'src/data_protection/azurerm_data_protection_backup_instance_blob_storage.dart'
    show AzurermDataProtectionBackupInstanceBlobStorage;
export 'src/data_protection/azurerm_data_protection_backup_instance_cosmosdb_account.dart'
    show AzurermDataProtectionBackupInstanceCosmosdbAccount;
export 'src/data_protection/azurerm_data_protection_backup_instance_data_lake_storage.dart'
    show AzurermDataProtectionBackupInstanceDataLakeStorage;
export 'src/data_protection/azurerm_data_protection_backup_instance_disk.dart'
    show AzurermDataProtectionBackupInstanceDisk;
export 'src/data_protection/azurerm_data_protection_backup_instance_kubernetes_cluster.dart'
    show
        AzurermDataProtectionBackupInstanceKubernetesCluster,
        DataProtectionBackupInstanceKubernetesClusterBackupDatasourceParameters;
export 'src/data_protection/azurerm_data_protection_backup_instance_mysql_flexible_server.dart'
    show AzurermDataProtectionBackupInstanceMysqlFlexibleServer;
export 'src/data_protection/azurerm_data_protection_backup_instance_postgresql_flexible_server.dart'
    show AzurermDataProtectionBackupInstancePostgresqlFlexibleServer;
export 'src/data_protection/azurerm_data_protection_backup_policy_blob_storage.dart'
    show
        AzurermDataProtectionBackupPolicyBlobStorage,
        DataProtectionBackupPolicyBlobStorageAbsoluteCriteria,
        DataProtectionBackupPolicyBlobStorageCriteria,
        DataProtectionBackupPolicyBlobStorageDataStoreType,
        DataProtectionBackupPolicyBlobStorageLifeCycle,
        DataProtectionBackupPolicyBlobStorageRetentionRule,
        DataProtectionBackupPolicyBlobStorageWeeksOfMonth;
export 'src/data_protection/azurerm_data_protection_backup_policy_cosmosdb_account.dart'
    show
        AzurermDataProtectionBackupPolicyCosmosdbAccount,
        DataProtectionBackupPolicyCosmosdbAccountBackupFrequency,
        DataProtectionBackupPolicyCosmosdbAccountDaysOfWeek,
        DataProtectionBackupPolicyCosmosdbAccountMonthlyRetentionRule,
        DataProtectionBackupPolicyCosmosdbAccountMonthsOfYear,
        DataProtectionBackupPolicyCosmosdbAccountWeeklyRetentionRule,
        DataProtectionBackupPolicyCosmosdbAccountWeeksOfMonth,
        DataProtectionBackupPolicyCosmosdbAccountYearlyRetentionRule;
export 'src/data_protection/azurerm_data_protection_backup_policy_data_lake_storage.dart'
    show
        AzurermDataProtectionBackupPolicyDataLakeStorage,
        DataProtectionBackupPolicyDataLakeStorageAbsoluteCriteria,
        DataProtectionBackupPolicyDataLakeStorageDaysOfWeek,
        DataProtectionBackupPolicyDataLakeStorageMonthsOfYear,
        DataProtectionBackupPolicyDataLakeStorageRetentionRule,
        DataProtectionBackupPolicyDataLakeStorageWeeksOfMonth;
export 'src/data_protection/azurerm_data_protection_backup_policy_disk.dart'
    show
        AzurermDataProtectionBackupPolicyDisk,
        DataProtectionBackupPolicyDiskAbsoluteCriteria,
        DataProtectionBackupPolicyDiskCriteria,
        DataProtectionBackupPolicyDiskRetentionRule;
export 'src/data_protection/azurerm_data_protection_backup_policy_kubernetes_cluster.dart'
    show
        AzurermDataProtectionBackupPolicyKubernetesCluster,
        DataProtectionBackupPolicyKubernetesClusterAbsoluteCriteria,
        DataProtectionBackupPolicyKubernetesClusterCriteria,
        DataProtectionBackupPolicyKubernetesClusterDataStoreType,
        DataProtectionBackupPolicyKubernetesClusterDefaultRetentionRule,
        DataProtectionBackupPolicyKubernetesClusterLifeCycle,
        DataProtectionBackupPolicyKubernetesClusterRetentionRule,
        DataProtectionBackupPolicyKubernetesClusterWeeksOfMonth;
export 'src/data_protection/azurerm_data_protection_backup_policy_mysql_flexible_server.dart'
    show
        AzurermDataProtectionBackupPolicyMysqlFlexibleServer,
        DataProtectionBackupPolicyMysqlFlexibleServerAbsoluteCriteria,
        DataProtectionBackupPolicyMysqlFlexibleServerCriteria,
        DataProtectionBackupPolicyMysqlFlexibleServerDataStoreType,
        DataProtectionBackupPolicyMysqlFlexibleServerDaysOfWeek,
        DataProtectionBackupPolicyMysqlFlexibleServerDefaultRetentionRule,
        DataProtectionBackupPolicyMysqlFlexibleServerLifeCycle,
        DataProtectionBackupPolicyMysqlFlexibleServerMonthsOfYear,
        DataProtectionBackupPolicyMysqlFlexibleServerRetentionRule,
        DataProtectionBackupPolicyMysqlFlexibleServerWeeksOfMonth;
export 'src/data_protection/azurerm_data_protection_backup_policy_postgresql_flexible_server.dart'
    show
        AzurermDataProtectionBackupPolicyPostgresqlFlexibleServer,
        DataProtectionBackupPolicyPostgresqlFlexibleServerAbsoluteCriteria,
        DataProtectionBackupPolicyPostgresqlFlexibleServerCriteria,
        DataProtectionBackupPolicyPostgresqlFlexibleServerDataStoreType,
        DataProtectionBackupPolicyPostgresqlFlexibleServerDaysOfWeek,
        DataProtectionBackupPolicyPostgresqlFlexibleServerDefaultRetentionRule,
        DataProtectionBackupPolicyPostgresqlFlexibleServerLifeCycle,
        DataProtectionBackupPolicyPostgresqlFlexibleServerMonthsOfYear,
        DataProtectionBackupPolicyPostgresqlFlexibleServerRetentionRule,
        DataProtectionBackupPolicyPostgresqlFlexibleServerWeeksOfMonth;
export 'src/data_protection/azurerm_data_protection_backup_vault.dart'
    show
        AzurermDataProtectionBackupVault,
        DataProtectionBackupVaultDatastoreType,
        DataProtectionBackupVaultIdentity,
        DataProtectionBackupVaultImmutability,
        DataProtectionBackupVaultRedundancy,
        DataProtectionBackupVaultSoftDelete,
        DataProtectionBackupVaultType;
export 'src/data_protection/azurerm_data_protection_backup_vault_customer_managed_key.dart'
    show AzurermDataProtectionBackupVaultCustomerManagedKey;
export 'src/data_protection/azurerm_data_protection_backup_vault_resource_guard_association.dart'
    show AzurermDataProtectionBackupVaultResourceGuardAssociation;
export 'src/data_protection/azurerm_data_protection_resource_guard.dart'
    show AzurermDataProtectionResourceGuard;
