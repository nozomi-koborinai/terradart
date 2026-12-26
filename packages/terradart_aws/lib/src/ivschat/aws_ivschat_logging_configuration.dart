// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../kinesis/aws_kinesis_firehose_delivery_stream.dart'
    show AwsKinesisFirehoseDeliveryStream;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_ivschat_logging_configuration`.
const Set<String> _awsIvschatLoggingConfigurationSensitive = <String>{};

/// Exactly one of `cloudwatch_logs`, `firehose`, `s3` on the `destination_configuration` block of `aws_ivschat_logging_configuration`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.cloudwatchLogs(...)`.
sealed class IvschatLoggingConfigurationDestinationConfiguration {
  const IvschatLoggingConfigurationDestinationConfiguration();

  /// Sets `cloudwatch_logs`.
  const factory IvschatLoggingConfigurationDestinationConfiguration.cloudwatchLogs(
    IvschatLoggingConfigurationCloudwatchLogs cloudwatchLogs,
  ) = IvschatLoggingConfigurationDestinationConfigurationCloudwatchLogs;

  /// Sets `firehose`.
  const factory IvschatLoggingConfigurationDestinationConfiguration.firehose(
    IvschatLoggingConfigurationFirehose firehose,
  ) = IvschatLoggingConfigurationDestinationConfigurationFirehose;

  /// Sets `s3`.
  const factory IvschatLoggingConfigurationDestinationConfiguration.s3(
    IvschatLoggingConfigurationS3 s3,
  ) = IvschatLoggingConfigurationDestinationConfigurationS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [IvschatLoggingConfigurationDestinationConfiguration.cloudwatchLogs] choice: sets `cloudwatch_logs`.
final class IvschatLoggingConfigurationDestinationConfigurationCloudwatchLogs
    extends IvschatLoggingConfigurationDestinationConfiguration {
  const IvschatLoggingConfigurationDestinationConfigurationCloudwatchLogs(
    this.cloudwatchLogs,
  );

  final IvschatLoggingConfigurationCloudwatchLogs cloudwatchLogs;

  @internal
  @override
  String get blockKey => 'cloudwatch_logs';

  @internal
  @override
  Map<String, Object?> encode() => {'cloudwatch_logs': cloudwatchLogs.encode()};
}

/// The [IvschatLoggingConfigurationDestinationConfiguration.firehose] choice: sets `firehose`.
final class IvschatLoggingConfigurationDestinationConfigurationFirehose
    extends IvschatLoggingConfigurationDestinationConfiguration {
  const IvschatLoggingConfigurationDestinationConfigurationFirehose(
    this.firehose,
  );

  final IvschatLoggingConfigurationFirehose firehose;

  @internal
  @override
  String get blockKey => 'firehose';

  @internal
  @override
  Map<String, Object?> encode() => {'firehose': firehose.encode()};
}

/// The [IvschatLoggingConfigurationDestinationConfiguration.s3] choice: sets `s3`.
final class IvschatLoggingConfigurationDestinationConfigurationS3
    extends IvschatLoggingConfigurationDestinationConfiguration {
  const IvschatLoggingConfigurationDestinationConfigurationS3(this.s3);

  final IvschatLoggingConfigurationS3 s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {'s3': s3.encode()};
}

/// Typed helper for the `destination_configuration.cloudwatch_logs` block of
/// `aws_ivschat_logging_configuration` (derived from provider schema).
@immutable
final class IvschatLoggingConfigurationCloudwatchLogs {
  const IvschatLoggingConfigurationCloudwatchLogs({required this.logGroupName});

  final RefTo<AwsCloudwatchLogGroup> logGroupName;

  @internal
  Map<String, Object?> encode() => {
    'log_group_name': logGroupName.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `destination_configuration.firehose` block of
/// `aws_ivschat_logging_configuration` (derived from provider schema).
@immutable
final class IvschatLoggingConfigurationFirehose {
  const IvschatLoggingConfigurationFirehose({required this.deliveryStreamName});

  final RefTo<AwsKinesisFirehoseDeliveryStream> deliveryStreamName;

  @internal
  Map<String, Object?> encode() => {
    'delivery_stream_name': deliveryStreamName.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `destination_configuration.s3` block of
/// `aws_ivschat_logging_configuration` (derived from provider schema).
@immutable
final class IvschatLoggingConfigurationS3 {
  const IvschatLoggingConfigurationS3({required this.bucketName});

  final RefTo<AwsS3Bucket> bucketName;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': bucketName.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_ivschat_logging_configuration`.
final class AwsIvschatLoggingConfiguration extends Resource {
  AwsIvschatLoggingConfiguration(
    super.localName, {
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    IvschatLoggingConfigurationDestinationConfiguration?
    destinationConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'region': ?region,
           'tags': ?tags,
           if (destinationConfiguration != null)
             'destination_configuration': TfArg.literal(
               destinationConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_ivschat_logging_configuration';

  @override
  Set<String> get sensitiveFields => _awsIvschatLoggingConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIvschatLoggingConfiguration>`.
  RefTo<AwsIvschatLoggingConfiguration> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
