// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// AWS DocumentDB.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/aws_docdb_engine_version.dart'
    show
        DataAwsDocdbEngineVersion,
        DataDocdbEngineVersionSelection,
        DataDocdbEngineVersionSelectionPreferredVersions,
        DataDocdbEngineVersionSelectionVersion;
export 'src/data/aws_docdb_orderable_db_instance.dart'
    show
        DataAwsDocdbOrderableDbInstance,
        DataDocdbOrderableDbInstanceSelection,
        DataDocdbOrderableDbInstanceSelectionInstanceClass,
        DataDocdbOrderableDbInstanceSelectionPreferredInstanceClasses;
export 'src/docdb/aws_docdb_cluster.dart'
    show
        AwsDocdbCluster,
        DocdbClusterEnabledCloudwatchLogsExports,
        DocdbClusterEngine,
        DocdbClusterIdentifier,
        DocdbClusterIdentifierChoice,
        DocdbClusterIdentifierPrefix,
        DocdbClusterMasterPassword,
        DocdbClusterMasterPasswordChoice,
        DocdbClusterMasterPasswordManageMasterUserPassword,
        DocdbClusterMasterPasswordWo,
        DocdbClusterNetworkType,
        DocdbClusterRestoreSource,
        DocdbClusterRestoreSourceRestoreToPointInTime,
        DocdbClusterRestoreSourceSnapshotIdentifier,
        DocdbClusterRestoreToPointInTime,
        DocdbClusterRestoreType,
        DocdbClusterServerlessV2ScalingConfiguration,
        DocdbClusterStorageType,
        DocdbClusterTarget,
        DocdbClusterTargetRestoreToTime,
        DocdbClusterTargetUseLatestRestorableTime;
export 'src/docdb/aws_docdb_cluster_instance.dart'
    show
        AwsDocdbClusterInstance,
        DocdbClusterInstanceEngine,
        DocdbClusterInstanceIdentifier,
        DocdbClusterInstanceIdentifierChoice,
        DocdbClusterInstanceIdentifierPrefix;
export 'src/docdb/aws_docdb_cluster_parameter_group.dart'
    show
        AwsDocdbClusterParameterGroup,
        DocdbClusterParameterGroupApplyMethod,
        DocdbClusterParameterGroupName,
        DocdbClusterParameterGroupNameChoice,
        DocdbClusterParameterGroupNamePrefix,
        DocdbClusterParameterGroupParameter;
export 'src/docdb/aws_docdb_cluster_snapshot.dart' show AwsDocdbClusterSnapshot;
export 'src/docdb/aws_docdb_event_subscription.dart'
    show
        AwsDocdbEventSubscription,
        DocdbEventSubscriptionName,
        DocdbEventSubscriptionNameChoice,
        DocdbEventSubscriptionNamePrefix;
export 'src/docdb/aws_docdb_global_cluster.dart'
    show
        AwsDocdbGlobalCluster,
        DocdbGlobalClusterEngine,
        DocdbGlobalClusterSource,
        DocdbGlobalClusterSourceDbClusterIdentifier,
        DocdbGlobalClusterSourceEngine;
export 'src/docdb/aws_docdb_subnet_group.dart'
    show
        AwsDocdbSubnetGroup,
        DocdbSubnetGroupName,
        DocdbSubnetGroupNameChoice,
        DocdbSubnetGroupNamePrefix;
