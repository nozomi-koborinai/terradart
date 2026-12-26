// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3tables/aws_s3tables_table_bucket.dart' show AwsS3tablesTableBucket;

/// Sensitive field paths for `aws_s3tables_table_bucket_policy`.
const Set<String> _awsS3tablesTableBucketPolicySensitive = <String>{};

/// Factory wrapper for `aws_s3tables_table_bucket_policy`.
final class AwsS3tablesTableBucketPolicy extends Resource {
  AwsS3tablesTableBucketPolicy(
    super.localName, {
    TfArg<String>? region,
    required TfArg<String> resourcePolicy,
    required RefTo<AwsS3tablesTableBucket> tableBucketArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'resource_policy': resourcePolicy,
           'table_bucket_arn': tableBucketArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_s3tables_table_bucket_policy';

  @override
  Set<String> get sensitiveFields => _awsS3tablesTableBucketPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3tablesTableBucketPolicy>`.
  RefTo<AwsS3tablesTableBucketPolicy> get ref => RefTo.of(this);

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_policy` attribute.
  TfRef<String> get resourcePolicy =>
      TfRef.attribute<String>(this, 'resource_policy');

  /// Reference to `table_bucket_arn` attribute.
  TfRef<String> get tableBucketArn =>
      TfRef.attribute<String>(this, 'table_bucket_arn');
}
