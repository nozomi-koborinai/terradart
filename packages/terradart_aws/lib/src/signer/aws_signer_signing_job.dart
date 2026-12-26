// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart' show AwsS3Object;
import '../signer/aws_signer_signing_profile.dart' show AwsSignerSigningProfile;

/// Sensitive field paths for `aws_signer_signing_job`.
const Set<String> _awsSignerSigningJobSensitive = <String>{};

/// Typed helper for the `destination` block of
/// `aws_signer_signing_job` (derived from provider schema).
@immutable
final class SignerSigningJobDestination {
  const SignerSigningJobDestination({required this.s3});

  final SignerSigningJobDestinationS3 s3;

  @internal
  Map<String, Object?> encode() => {'s3': s3.encode()};
}

/// Typed helper for the `destination.s3` block of
/// `aws_signer_signing_job` (derived from provider schema).
@immutable
final class SignerSigningJobDestinationS3 {
  const SignerSigningJobDestinationS3({required this.bucket, this.prefix});

  final RefTo<AwsS3Bucket> bucket;

  final TfArg<String>? prefix;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'prefix': ?prefix?.toTfJson(),
  };
}

/// Typed helper for the `source` block of
/// `aws_signer_signing_job` (derived from provider schema).
@immutable
final class SignerSigningJobSource {
  const SignerSigningJobSource({required this.s3});

  final SignerSigningJobSourceS3 s3;

  @internal
  Map<String, Object?> encode() => {'s3': s3.encode()};
}

/// Typed helper for the `source.s3` block of
/// `aws_signer_signing_job` (derived from provider schema).
@immutable
final class SignerSigningJobSourceS3 {
  const SignerSigningJobSourceS3({
    required this.bucket,
    required this.key,
    required this.version,
  });

  final RefTo<AwsS3Bucket> bucket;

  final RefTo<AwsS3Object> key;

  final RefTo<AwsS3Object> version;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'key': key.encodeAs('key').toTfJson(),
    'version': version.encodeAs('version_id').toTfJson(),
  };
}

/// Factory wrapper for `aws_signer_signing_job`.
final class AwsSignerSigningJob extends Resource {
  AwsSignerSigningJob(
    super.localName, {
    TfArg<bool>? ignoreSigningJobFailure,
    required RefTo<AwsSignerSigningProfile> profileName,
    TfArg<String>? region,
    required SignerSigningJobDestination destination,
    required SignerSigningJobSource source,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ignore_signing_job_failure': ?ignoreSigningJobFailure,
           'profile_name': profileName.encodeAs('name'),
           'region': ?region,
           'destination': TfArg.literal(destination.encode()),
           'source': TfArg.literal(source.encode()),
         },
       );

  static const String tfType = 'aws_signer_signing_job';

  @override
  Set<String> get sensitiveFields => _awsSignerSigningJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSignerSigningJob>`.
  RefTo<AwsSignerSigningJob> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `completed_at` attribute.
  TfRef<String> get completedAt =>
      TfRef.attribute<String>(this, 'completed_at');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `job_id` attribute.
  TfRef<String> get jobId => TfRef.attribute<String>(this, 'job_id');

  /// Reference to `job_invoker` attribute.
  TfRef<String> get jobInvoker => TfRef.attribute<String>(this, 'job_invoker');

  /// Reference to `job_owner` attribute.
  TfRef<String> get jobOwner => TfRef.attribute<String>(this, 'job_owner');

  /// Reference to `platform_display_name` attribute.
  TfRef<String> get platformDisplayName =>
      TfRef.attribute<String>(this, 'platform_display_name');

  /// Reference to `platform_id` attribute.
  TfRef<String> get platformId => TfRef.attribute<String>(this, 'platform_id');

  /// Reference to `profile_version` attribute.
  TfRef<String> get profileVersion =>
      TfRef.attribute<String>(this, 'profile_version');

  /// Reference to `requested_by` attribute.
  TfRef<String> get requestedBy =>
      TfRef.attribute<String>(this, 'requested_by');

  /// Reference to `revocation_record` attribute.
  TfRef<List<Map<String, Object?>>> get revocationRecord =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'revocation_record');

  /// Reference to `signature_expires_at` attribute.
  TfRef<String> get signatureExpiresAt =>
      TfRef.attribute<String>(this, 'signature_expires_at');

  /// Reference to `signed_object` attribute.
  TfRef<List<Map<String, Object?>>> get signedObject =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'signed_object');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_reason` attribute.
  TfRef<String> get statusReason =>
      TfRef.attribute<String>(this, 'status_reason');

  /// Reference to `ignore_signing_job_failure` attribute.
  TfRef<bool> get ignoreSigningJobFailure =>
      TfRef.attribute<bool>(this, 'ignore_signing_job_failure');

  /// Reference to `profile_name` attribute.
  TfRef<String> get profileName =>
      TfRef.attribute<String>(this, 'profile_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
