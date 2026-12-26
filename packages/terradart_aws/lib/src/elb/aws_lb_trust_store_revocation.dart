// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elb/aws_lb_trust_store.dart' show AwsLbTrustStore;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart' show AwsS3Object;

/// Sensitive field paths for `aws_lb_trust_store_revocation`.
const Set<String> _awsLbTrustStoreRevocationSensitive = <String>{};

/// Factory wrapper for `aws_lb_trust_store_revocation`.
final class AwsLbTrustStoreRevocation extends Resource {
  AwsLbTrustStoreRevocation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsS3Bucket> revocationsS3Bucket,
    required RefTo<AwsS3Object> revocationsS3Key,
    TfArg<String>? revocationsS3ObjectVersion,
    required RefTo<AwsLbTrustStore> trustStoreArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'revocations_s3_bucket': revocationsS3Bucket.encodeAs('bucket'),
           'revocations_s3_key': revocationsS3Key.encodeAs('key'),
           'revocations_s3_object_version': ?revocationsS3ObjectVersion,
           'trust_store_arn': trustStoreArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_lb_trust_store_revocation';

  @override
  Set<String> get sensitiveFields => _awsLbTrustStoreRevocationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLbTrustStoreRevocation>`.
  RefTo<AwsLbTrustStoreRevocation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `revocation_id` attribute.
  TfRef<num> get revocationId => TfRef.attribute<num>(this, 'revocation_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `revocations_s3_bucket` attribute.
  TfRef<String> get revocationsS3Bucket =>
      TfRef.attribute<String>(this, 'revocations_s3_bucket');

  /// Reference to `revocations_s3_key` attribute.
  TfRef<String> get revocationsS3Key =>
      TfRef.attribute<String>(this, 'revocations_s3_key');

  /// Reference to `revocations_s3_object_version` attribute.
  TfRef<String> get revocationsS3ObjectVersion =>
      TfRef.attribute<String>(this, 'revocations_s3_object_version');

  /// Reference to `trust_store_arn` attribute.
  TfRef<String> get trustStoreArn =>
      TfRef.attribute<String>(this, 'trust_store_arn');
}
