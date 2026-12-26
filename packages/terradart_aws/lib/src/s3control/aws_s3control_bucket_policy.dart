// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3control/aws_s3control_bucket.dart' show AwsS3controlBucket;

/// Sensitive field paths for `aws_s3control_bucket_policy`.
const Set<String> _awsS3controlBucketPolicySensitive = <String>{};

/// Factory wrapper for `aws_s3control_bucket_policy`.
final class AwsS3controlBucketPolicy extends Resource {
  AwsS3controlBucketPolicy(
    super.localName, {
    required RefTo<AwsS3controlBucket> bucket,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('arn'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_s3control_bucket_policy';

  @override
  Set<String> get sensitiveFields => _awsS3controlBucketPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3controlBucketPolicy>`.
  RefTo<AwsS3controlBucketPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
