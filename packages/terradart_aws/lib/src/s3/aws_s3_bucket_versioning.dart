// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_s3_bucket_versioning`.
const Set<String> _awsS3BucketVersioningSensitive = <String>{};

/// Typed helper for the `versioning_configuration` block of
/// `aws_s3_bucket_versioning` (derived from provider schema).
@immutable
final class S3BucketVersioningConfiguration {
  const S3BucketVersioningConfiguration({this.mfaDelete, required this.status});

  final S3BucketVersioningMfaDelete? mfaDelete;

  final S3BucketVersioningStatus status;

  @internal
  Map<String, Object?> encode() => {
    'mfa_delete': ?mfaDelete?.toTfJson(),
    'status': status.toTfJson(),
  };
}

/// `mfa_delete` — derived from the provider schema description.
extension type const S3BucketVersioningMfaDelete._(TfArg<String> _)
    implements TfArg<String> {
  S3BucketVersioningMfaDelete.variable(String name)
    : this._(TfArg.variable(name));
  S3BucketVersioningMfaDelete.expression(String template)
    : this._(TfArg.expression(template));
  const S3BucketVersioningMfaDelete.arg(TfArg<String> arg) : this._(arg);

  static const enabled = S3BucketVersioningMfaDelete._(TfArgLiteral('Enabled'));
  static const disabled = S3BucketVersioningMfaDelete._(
    TfArgLiteral('Disabled'),
  );

  static const List<S3BucketVersioningMfaDelete> values = [enabled, disabled];
}

/// `status` — derived from the provider schema description.
extension type const S3BucketVersioningStatus._(TfArg<String> _)
    implements TfArg<String> {
  S3BucketVersioningStatus.variable(String name) : this._(TfArg.variable(name));
  S3BucketVersioningStatus.expression(String template)
    : this._(TfArg.expression(template));
  const S3BucketVersioningStatus.arg(TfArg<String> arg) : this._(arg);

  static const enabled = S3BucketVersioningStatus._(TfArgLiteral('Enabled'));
  static const suspended = S3BucketVersioningStatus._(
    TfArgLiteral('Suspended'),
  );
  static const disabled = S3BucketVersioningStatus._(TfArgLiteral('Disabled'));

  static const List<S3BucketVersioningStatus> values = [
    enabled,
    suspended,
    disabled,
  ];
}

/// Factory wrapper for `aws_s3_bucket_versioning`.
final class AwsS3BucketVersioning extends Resource {
  AwsS3BucketVersioning(
    super.localName, {
    required RefTo<AwsS3Bucket> bucket,
    TfArg<String>? expectedBucketOwner,
    TfArg<String>? mfa,
    TfArg<String>? region,
    required S3BucketVersioningConfiguration versioningConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('id'),
           'expected_bucket_owner': ?expectedBucketOwner,
           'mfa': ?mfa,
           'region': ?region,
           'versioning_configuration': TfArg.literal(
             versioningConfiguration.encode(),
           ),
         },
       );

  static const String tfType = 'aws_s3_bucket_versioning';

  @override
  Set<String> get sensitiveFields => _awsS3BucketVersioningSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3BucketVersioning>`.
  RefTo<AwsS3BucketVersioning> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `expected_bucket_owner` attribute.
  TfRef<String> get expectedBucketOwner =>
      TfRef.attribute<String>(this, 'expected_bucket_owner');

  /// Reference to `mfa` attribute.
  TfRef<String> get mfa => TfRef.attribute<String>(this, 'mfa');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
