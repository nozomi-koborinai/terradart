// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3vectors/aws_s3vectors_vector_bucket.dart'
    show AwsS3vectorsVectorBucket;

/// Sensitive field paths for `aws_s3vectors_vector_bucket_policy`.
const Set<String> _awsS3vectorsVectorBucketPolicySensitive = <String>{};

/// Factory wrapper for `aws_s3vectors_vector_bucket_policy`.
final class AwsS3vectorsVectorBucketPolicy extends Resource {
  AwsS3vectorsVectorBucketPolicy(
    super.localName, {
    required TfArg<String> policy,
    TfArg<String>? region,
    required RefTo<AwsS3vectorsVectorBucket> vectorBucketArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': policy,
           'region': ?region,
           'vector_bucket_arn': vectorBucketArn.encodeAs('vector_bucket_arn'),
         },
       );

  static const String tfType = 'aws_s3vectors_vector_bucket_policy';

  @override
  Set<String> get sensitiveFields => _awsS3vectorsVectorBucketPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3vectorsVectorBucketPolicy>`.
  RefTo<AwsS3vectorsVectorBucketPolicy> get ref => RefTo.of(this);

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vector_bucket_arn` attribute.
  TfRef<String> get vectorBucketArn =>
      TfRef.attribute<String>(this, 'vector_bucket_arn');
}
