// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart';

/// Sensitive field paths for `aws_s3_object`.
const Set<String> _awsS3ObjectSensitive = <String>{};

/// Data S3 Object Checksum enum for `checksum_mode`.
extension type const DataS3ObjectChecksumMode._(TfArg<String> _)
    implements TfArg<String> {
  DataS3ObjectChecksumMode.variable(String name) : this._(TfArg.variable(name));
  DataS3ObjectChecksumMode.expression(String template)
    : this._(TfArg.expression(template));
  const DataS3ObjectChecksumMode.arg(TfArg<String> arg) : this._(arg);

  static const enabled = DataS3ObjectChecksumMode._(TfArgLiteral('ENABLED'));

  static const List<DataS3ObjectChecksumMode> values = [enabled];
}

/// Factory wrapper for `aws_s3_object`.
final class DataAwsS3Object extends Data {
  DataAwsS3Object(
    super.localName, {
    required RefTo<AwsS3Bucket> bucket,
    DataS3ObjectChecksumMode? checksumMode,
    TfArg<String>? downloadBody,
    required TfArg<String> key,
    TfArg<String>? range,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? versionId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('id'),
           'checksum_mode': ?checksumMode,
           'download_body': ?downloadBody,
           'key': key,
           'range': ?range,
           'region': ?region,
           'tags': ?tags,
           'version_id': ?versionId,
         },
       );

  static const String tfType = 'aws_s3_object';

  @override
  Set<String> get sensitiveFields => _awsS3ObjectSensitive;

  /// A reference to the `aws_s3_object` this data source reads, for
  /// arguments typed `RefTo<AwsS3Object>`.
  RefTo<AwsS3Object> get ref => refAs<AwsS3Object>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `body_base64` attribute.
  TfRef<String> get bodyBase64 => TfRef.attribute<String>(this, 'body_base64');

  /// Reference to `bucket_key_enabled` attribute.
  TfRef<bool> get bucketKeyEnabled =>
      TfRef.attribute<bool>(this, 'bucket_key_enabled');

  /// Reference to `cache_control` attribute.
  TfRef<String> get cacheControl =>
      TfRef.attribute<String>(this, 'cache_control');

  /// Reference to `checksum_crc32` attribute.
  TfRef<String> get checksumCrc32 =>
      TfRef.attribute<String>(this, 'checksum_crc32');

  /// Reference to `checksum_crc32c` attribute.
  TfRef<String> get checksumCrc32c =>
      TfRef.attribute<String>(this, 'checksum_crc32c');

  /// Reference to `checksum_crc64nvme` attribute.
  TfRef<String> get checksumCrc64nvme =>
      TfRef.attribute<String>(this, 'checksum_crc64nvme');

  /// Reference to `checksum_sha1` attribute.
  TfRef<String> get checksumSha1 =>
      TfRef.attribute<String>(this, 'checksum_sha1');

  /// Reference to `checksum_sha256` attribute.
  TfRef<String> get checksumSha256 =>
      TfRef.attribute<String>(this, 'checksum_sha256');

  /// Reference to `content_disposition` attribute.
  TfRef<String> get contentDisposition =>
      TfRef.attribute<String>(this, 'content_disposition');

  /// Reference to `content_encoding` attribute.
  TfRef<String> get contentEncoding =>
      TfRef.attribute<String>(this, 'content_encoding');

  /// Reference to `content_language` attribute.
  TfRef<String> get contentLanguage =>
      TfRef.attribute<String>(this, 'content_language');

  /// Reference to `content_length` attribute.
  TfRef<num> get contentLength => TfRef.attribute<num>(this, 'content_length');

  /// Reference to `content_type` attribute.
  TfRef<String> get contentType =>
      TfRef.attribute<String>(this, 'content_type');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `expiration` attribute.
  TfRef<String> get expiration => TfRef.attribute<String>(this, 'expiration');

  /// Reference to `expires` attribute.
  TfRef<String> get expires => TfRef.attribute<String>(this, 'expires');

  /// Reference to `last_modified` attribute.
  TfRef<String> get lastModified =>
      TfRef.attribute<String>(this, 'last_modified');

  /// Reference to `metadata` attribute.
  TfRef<Map<String, String>> get metadata =>
      TfRef.attribute<Map<String, String>>(this, 'metadata');

  /// Reference to `object_lock_event_hold` attribute.
  TfRef<String> get objectLockEventHold =>
      TfRef.attribute<String>(this, 'object_lock_event_hold');

  /// Reference to `object_lock_event_hold_duration_days` attribute.
  TfRef<num> get objectLockEventHoldDurationDays =>
      TfRef.attribute<num>(this, 'object_lock_event_hold_duration_days');

  /// Reference to `object_lock_event_hold_duration_years` attribute.
  TfRef<num> get objectLockEventHoldDurationYears =>
      TfRef.attribute<num>(this, 'object_lock_event_hold_duration_years');

  /// Reference to `object_lock_legal_hold_status` attribute.
  TfRef<String> get objectLockLegalHoldStatus =>
      TfRef.attribute<String>(this, 'object_lock_legal_hold_status');

  /// Reference to `object_lock_mode` attribute.
  TfRef<String> get objectLockMode =>
      TfRef.attribute<String>(this, 'object_lock_mode');

  /// Reference to `object_lock_retain_until_date` attribute.
  TfRef<String> get objectLockRetainUntilDate =>
      TfRef.attribute<String>(this, 'object_lock_retain_until_date');

  /// Reference to `server_side_encryption` attribute.
  TfRef<String> get serverSideEncryption =>
      TfRef.attribute<String>(this, 'server_side_encryption');

  /// Reference to `sse_kms_key_id` attribute.
  TfRef<String> get sseKmsKeyId =>
      TfRef.attribute<String>(this, 'sse_kms_key_id');

  /// Reference to `storage_class` attribute.
  TfRef<String> get storageClass =>
      TfRef.attribute<String>(this, 'storage_class');

  /// Reference to `website_redirect_location` attribute.
  TfRef<String> get websiteRedirectLocation =>
      TfRef.attribute<String>(this, 'website_redirect_location');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `checksum_mode` attribute.
  TfRef<String> get checksumMode =>
      TfRef.attribute<String>(this, 'checksum_mode');

  /// Reference to `download_body` attribute.
  TfRef<String> get downloadBody =>
      TfRef.attribute<String>(this, 'download_body');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `range` attribute.
  TfRef<String> get range => TfRef.attribute<String>(this, 'range');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `version_id` attribute.
  TfRef<String> get versionId => TfRef.attribute<String>(this, 'version_id');
}
