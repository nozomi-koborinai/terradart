// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_bucket_replication_configuration.dart';

/// Sensitive field paths for `aws_s3_bucket_replication_configuration`.
const Set<String> _awsS3BucketReplicationConfigurationSensitive = <String>{};

/// Factory wrapper for `aws_s3_bucket_replication_configuration`.
final class DataAwsS3BucketReplicationConfiguration extends Data {
  DataAwsS3BucketReplicationConfiguration(
    super.localName, {
    required RefTo<AwsS3Bucket> bucket,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'bucket': bucket.encodeAs('id'), 'region': ?region},
       );

  static const String tfType = 'aws_s3_bucket_replication_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsS3BucketReplicationConfigurationSensitive;

  /// A reference to the `aws_s3_bucket_replication_configuration` this data source reads, for
  /// arguments typed `RefTo<AwsS3BucketReplicationConfiguration>`.
  RefTo<AwsS3BucketReplicationConfiguration> get ref =>
      refAs<AwsS3BucketReplicationConfiguration>();

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');

  /// Reference to `rule` attribute.
  TfRef<List<Map<String, Object?>>> get rule =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rule');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
