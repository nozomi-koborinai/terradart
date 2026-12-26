// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3control/aws_s3control_bucket.dart' show AwsS3controlBucket;

/// Sensitive field paths for `aws_s3control_bucket_lifecycle_configuration`.
const Set<String> _awsS3controlBucketLifecycleConfigurationSensitive =
    <String>{};

/// Typed helper for the `rule` block of
/// `aws_s3control_bucket_lifecycle_configuration` (derived from provider schema).
@immutable
final class S3controlBucketLifecycleConfigurationRule {
  const S3controlBucketLifecycleConfigurationRule({
    required this.id,
    this.status,
    this.abortIncompleteMultipartUpload,
    this.expiration,
    this.filter,
  });

  final TfArg<String> id;

  final TfArg<String>? status;

  final S3controlBucketLifecycleConfigurationAbortIncompleteMultipartUpload?
  abortIncompleteMultipartUpload;

  final S3controlBucketLifecycleConfigurationExpiration? expiration;

  final S3controlBucketLifecycleConfigurationFilter? filter;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'status': ?status?.toTfJson(),
    'abort_incomplete_multipart_upload': ?abortIncompleteMultipartUpload
        ?.encode(),
    'expiration': ?expiration?.encode(),
    'filter': ?filter?.encode(),
  };
}

/// Typed helper for the `rule.abort_incomplete_multipart_upload` block of
/// `aws_s3control_bucket_lifecycle_configuration` (derived from provider schema).
@immutable
final class S3controlBucketLifecycleConfigurationAbortIncompleteMultipartUpload {
  const S3controlBucketLifecycleConfigurationAbortIncompleteMultipartUpload({
    required this.daysAfterInitiation,
  });

  final TfArg<num> daysAfterInitiation;

  @internal
  Map<String, Object?> encode() => {
    'days_after_initiation': daysAfterInitiation.toTfJson(),
  };
}

/// Typed helper for the `rule.expiration` block of
/// `aws_s3control_bucket_lifecycle_configuration` (derived from provider schema).
@immutable
final class S3controlBucketLifecycleConfigurationExpiration {
  const S3controlBucketLifecycleConfigurationExpiration({
    this.date,
    this.days,
    this.expiredObjectDeleteMarker,
  });

  final TfArg<String>? date;

  final TfArg<num>? days;

  final TfArg<bool>? expiredObjectDeleteMarker;

  @internal
  Map<String, Object?> encode() => {
    'date': ?date?.toTfJson(),
    'days': ?days?.toTfJson(),
    'expired_object_delete_marker': ?expiredObjectDeleteMarker?.toTfJson(),
  };
}

/// Typed helper for the `rule.filter` block of
/// `aws_s3control_bucket_lifecycle_configuration` (derived from provider schema).
@immutable
final class S3controlBucketLifecycleConfigurationFilter {
  const S3controlBucketLifecycleConfigurationFilter({this.prefix, this.tags});

  final TfArg<String>? prefix;

  final TfArg<Map<String, String>>? tags;

  @internal
  Map<String, Object?> encode() => {
    'prefix': ?prefix?.toTfJson(),
    'tags': ?tags?.toTfJson(),
  };
}

/// Factory wrapper for `aws_s3control_bucket_lifecycle_configuration`.
final class AwsS3controlBucketLifecycleConfiguration extends Resource {
  AwsS3controlBucketLifecycleConfiguration(
    super.localName, {
    required RefTo<AwsS3controlBucket> bucket,
    TfArg<String>? region,
    required List<S3controlBucketLifecycleConfigurationRule> rule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('arn'),
           'region': ?region,
           'rule': TfArg.literal([for (final e in rule) e.encode()]),
         },
       );

  static const String tfType = 'aws_s3control_bucket_lifecycle_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsS3controlBucketLifecycleConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3controlBucketLifecycleConfiguration>`.
  RefTo<AwsS3controlBucketLifecycleConfiguration> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
