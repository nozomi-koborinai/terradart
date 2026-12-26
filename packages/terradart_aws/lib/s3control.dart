// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// AWS S3 Control (account-level S3).
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/aws_s3control_access_points.dart'
    show DataAwsS3controlAccessPoints;
export 'src/data/aws_s3control_multi_region_access_point.dart'
    show DataAwsS3controlMultiRegionAccessPoint;
export 'src/data/aws_s3control_multi_region_access_points.dart'
    show DataAwsS3controlMultiRegionAccessPoints;
export 'src/s3control/aws_s3control_access_grant.dart'
    show
        AwsS3controlAccessGrant,
        S3controlAccessGrantAccessGrantsLocationConfiguration,
        S3controlAccessGrantGrantee,
        S3controlAccessGrantGranteeType,
        S3controlAccessGrantPermission,
        S3controlAccessGrantS3PrefixType;
export 'src/s3control/aws_s3control_access_grants_instance.dart'
    show AwsS3controlAccessGrantsInstance;
export 'src/s3control/aws_s3control_access_grants_instance_resource_policy.dart'
    show AwsS3controlAccessGrantsInstanceResourcePolicy;
export 'src/s3control/aws_s3control_access_grants_location.dart'
    show AwsS3controlAccessGrantsLocation;
export 'src/s3control/aws_s3control_access_point_policy.dart'
    show AwsS3controlAccessPointPolicy;
export 'src/s3control/aws_s3control_bucket.dart' show AwsS3controlBucket;
export 'src/s3control/aws_s3control_bucket_lifecycle_configuration.dart'
    show
        AwsS3controlBucketLifecycleConfiguration,
        S3controlBucketLifecycleConfigurationAbortIncompleteMultipartUpload,
        S3controlBucketLifecycleConfigurationExpiration,
        S3controlBucketLifecycleConfigurationFilter,
        S3controlBucketLifecycleConfigurationRule;
export 'src/s3control/aws_s3control_bucket_policy.dart'
    show AwsS3controlBucketPolicy;
export 'src/s3control/aws_s3control_directory_bucket_access_point_scope.dart'
    show
        AwsS3controlDirectoryBucketAccessPointScope,
        S3controlDirectoryBucketAccessPointScope,
        S3controlDirectoryBucketAccessPointScopePermissions;
export 'src/s3control/aws_s3control_multi_region_access_point.dart'
    show
        AwsS3controlMultiRegionAccessPoint,
        S3controlMultiRegionAccessPointDetails,
        S3controlMultiRegionAccessPointDetailsRegion,
        S3controlMultiRegionAccessPointPublicAccessBlock;
export 'src/s3control/aws_s3control_multi_region_access_point_policy.dart'
    show
        AwsS3controlMultiRegionAccessPointPolicy,
        S3controlMultiRegionAccessPointPolicyDetails;
export 'src/s3control/aws_s3control_multi_region_access_point_routes.dart'
    show
        AwsS3controlMultiRegionAccessPointRoutes,
        S3controlMultiRegionAccessPointRoutesRoute;
export 'src/s3control/aws_s3control_object_lambda_access_point.dart'
    show
        AwsS3controlObjectLambdaAccessPoint,
        S3controlObjectLambdaAccessPointActions,
        S3controlObjectLambdaAccessPointAllowedFeatures,
        S3controlObjectLambdaAccessPointAwsLambda,
        S3controlObjectLambdaAccessPointConfiguration,
        S3controlObjectLambdaAccessPointContentTransformation,
        S3controlObjectLambdaAccessPointTransformationConfiguration;
export 'src/s3control/aws_s3control_object_lambda_access_point_policy.dart'
    show AwsS3controlObjectLambdaAccessPointPolicy;
export 'src/s3control/aws_s3control_storage_lens_configuration.dart'
    show
        AwsS3controlStorageLensConfiguration,
        S3controlStorageLensConfiguration,
        S3controlStorageLensConfigurationAccountLevel,
        S3controlStorageLensConfigurationActivityMetrics,
        S3controlStorageLensConfigurationAdvancedCostOptimizationMetrics,
        S3controlStorageLensConfigurationAdvancedDataProtectionMetrics,
        S3controlStorageLensConfigurationAdvancedPerformanceMetrics,
        S3controlStorageLensConfigurationAwsOrg,
        S3controlStorageLensConfigurationBucketLevel,
        S3controlStorageLensConfigurationCloudWatchMetrics,
        S3controlStorageLensConfigurationDataExport,
        S3controlStorageLensConfigurationDetailedStatusCodeMetrics,
        S3controlStorageLensConfigurationEncryption,
        S3controlStorageLensConfigurationExclude,
        S3controlStorageLensConfigurationExpandedPrefixesDataExport,
        S3controlStorageLensConfigurationFormat,
        S3controlStorageLensConfigurationInclude,
        S3controlStorageLensConfigurationOutputSchemaVersion,
        S3controlStorageLensConfigurationPrefixLevel,
        S3controlStorageLensConfigurationS3BucketDestination,
        S3controlStorageLensConfigurationSelectionCriteria,
        S3controlStorageLensConfigurationSseKms,
        S3controlStorageLensConfigurationSseS3,
        S3controlStorageLensConfigurationStorageLensTableDestination,
        S3controlStorageLensConfigurationStorageMetrics;
