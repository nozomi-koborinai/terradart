// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../kinesis/aws_kinesis_firehose_delivery_stream.dart'
    show AwsKinesisFirehoseDeliveryStream;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../verifiedaccess/aws_verifiedaccess_instance.dart'
    show AwsVerifiedaccessInstance;

/// Sensitive field paths for `aws_verifiedaccess_instance_logging_configuration`.
const Set<String> _awsVerifiedaccessInstanceLoggingConfigurationSensitive =
    <String>{};

/// Typed helper for the `access_logs` block of
/// `aws_verifiedaccess_instance_logging_configuration` (derived from provider schema).
@immutable
final class VerifiedaccessInstanceLoggingConfigurationAccessLogs {
  const VerifiedaccessInstanceLoggingConfigurationAccessLogs({
    this.includeTrustContext,
    this.logVersion,
    this.cloudwatchLogs,
    this.kinesisDataFirehose,
    this.s3,
  });

  final TfArg<bool>? includeTrustContext;

  final TfArg<String>? logVersion;

  final VerifiedaccessInstanceLoggingConfigurationCloudwatchLogs?
  cloudwatchLogs;

  final VerifiedaccessInstanceLoggingConfigurationKinesisDataFirehose?
  kinesisDataFirehose;

  final VerifiedaccessInstanceLoggingConfigurationS3? s3;

  @internal
  Map<String, Object?> encode() => {
    'include_trust_context': ?includeTrustContext?.toTfJson(),
    'log_version': ?logVersion?.toTfJson(),
    'cloudwatch_logs': ?cloudwatchLogs?.encode(),
    'kinesis_data_firehose': ?kinesisDataFirehose?.encode(),
    's3': ?s3?.encode(),
  };
}

/// Typed helper for the `access_logs.cloudwatch_logs` block of
/// `aws_verifiedaccess_instance_logging_configuration` (derived from provider schema).
@immutable
final class VerifiedaccessInstanceLoggingConfigurationCloudwatchLogs {
  const VerifiedaccessInstanceLoggingConfigurationCloudwatchLogs({
    required this.enabled,
    this.logGroup,
  });

  final TfArg<bool> enabled;

  final RefTo<AwsCloudwatchLogGroup>? logGroup;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'log_group': ?logGroup?.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `access_logs.kinesis_data_firehose` block of
/// `aws_verifiedaccess_instance_logging_configuration` (derived from provider schema).
@immutable
final class VerifiedaccessInstanceLoggingConfigurationKinesisDataFirehose {
  const VerifiedaccessInstanceLoggingConfigurationKinesisDataFirehose({
    this.deliveryStream,
    required this.enabled,
  });

  final RefTo<AwsKinesisFirehoseDeliveryStream>? deliveryStream;

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {
    'delivery_stream': ?deliveryStream?.encodeAs('name').toTfJson(),
    'enabled': enabled.toTfJson(),
  };
}

/// Typed helper for the `access_logs.s3` block of
/// `aws_verifiedaccess_instance_logging_configuration` (derived from provider schema).
@immutable
final class VerifiedaccessInstanceLoggingConfigurationS3 {
  const VerifiedaccessInstanceLoggingConfigurationS3({
    this.bucketName,
    this.bucketOwner,
    required this.enabled,
    this.prefix,
  });

  final RefTo<AwsS3Bucket>? bucketName;

  final TfArg<String>? bucketOwner;

  final TfArg<bool> enabled;

  final TfArg<String>? prefix;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': ?bucketName?.encodeAs('id').toTfJson(),
    'bucket_owner': ?bucketOwner?.toTfJson(),
    'enabled': enabled.toTfJson(),
    'prefix': ?prefix?.toTfJson(),
  };
}

/// Factory wrapper for `aws_verifiedaccess_instance_logging_configuration`.
final class AwsVerifiedaccessInstanceLoggingConfiguration extends Resource {
  AwsVerifiedaccessInstanceLoggingConfiguration(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVerifiedaccessInstance> verifiedaccessInstanceId,
    required VerifiedaccessInstanceLoggingConfigurationAccessLogs accessLogs,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'verifiedaccess_instance_id': verifiedaccessInstanceId.encodeAs(
             'id',
           ),
           'access_logs': TfArg.literal(accessLogs.encode()),
         },
       );

  static const String tfType =
      'aws_verifiedaccess_instance_logging_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsVerifiedaccessInstanceLoggingConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVerifiedaccessInstanceLoggingConfiguration>`.
  RefTo<AwsVerifiedaccessInstanceLoggingConfiguration> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `verifiedaccess_instance_id` attribute.
  TfRef<String> get verifiedaccessInstanceId =>
      TfRef.attribute<String>(this, 'verifiedaccess_instance_id');
}
