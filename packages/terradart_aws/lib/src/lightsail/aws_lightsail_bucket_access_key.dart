// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_bucket.dart' show AwsLightsailBucket;

/// Sensitive field paths for `aws_lightsail_bucket_access_key`.
const Set<String> _awsLightsailBucketAccessKeySensitive = <String>{
  'secret_access_key',
};

/// Factory wrapper for `aws_lightsail_bucket_access_key`.
final class AwsLightsailBucketAccessKey extends Resource {
  AwsLightsailBucketAccessKey(
    super.localName, {
    required RefTo<AwsLightsailBucket> bucketName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'bucket_name': bucketName.encodeAs('id'), 'region': ?region},
       );

  static const String tfType = 'aws_lightsail_bucket_access_key';

  @override
  Set<String> get sensitiveFields => _awsLightsailBucketAccessKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailBucketAccessKey>`.
  RefTo<AwsLightsailBucketAccessKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `access_key_id` attribute.
  TfRef<String> get accessKeyId =>
      TfRef.attribute<String>(this, 'access_key_id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `secret_access_key` attribute.
  TfRef<String> get secretAccessKey =>
      TfRef.attribute<String>(this, 'secret_access_key');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
