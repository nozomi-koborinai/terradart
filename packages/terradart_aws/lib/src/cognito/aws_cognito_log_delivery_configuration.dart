// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;
import '../kinesis/aws_kinesis_firehose_delivery_stream.dart'
    show AwsKinesisFirehoseDeliveryStream;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_cognito_log_delivery_configuration`.
const Set<String> _awsCognitoLogDeliveryConfigurationSensitive = <String>{};

/// Typed helper for the `log_configurations` block of
/// `aws_cognito_log_delivery_configuration` (derived from provider schema).
@immutable
final class CognitoLogDeliveryConfigurationLogConfigurations {
  const CognitoLogDeliveryConfigurationLogConfigurations({
    required this.eventSource,
    required this.logLevel,
    this.cloudWatchLogsConfiguration,
    this.firehoseConfiguration,
    this.s3Configuration,
  });

  final CognitoLogDeliveryConfigurationEventSource eventSource;

  final CognitoLogDeliveryConfigurationLogLevel logLevel;

  final List<CognitoLogDeliveryConfigurationCloudWatchLogsConfiguration>?
  cloudWatchLogsConfiguration;

  final List<CognitoLogDeliveryConfigurationFirehoseConfiguration>?
  firehoseConfiguration;

  final List<CognitoLogDeliveryConfigurationS3Configuration>? s3Configuration;

  @internal
  Map<String, Object?> encode() => {
    'event_source': eventSource.toTfJson(),
    'log_level': logLevel.toTfJson(),
    if (cloudWatchLogsConfiguration != null)
      'cloud_watch_logs_configuration': [
        for (final e in cloudWatchLogsConfiguration!) e.encode(),
      ],
    if (firehoseConfiguration != null)
      'firehose_configuration': [
        for (final e in firehoseConfiguration!) e.encode(),
      ],
    if (s3Configuration != null)
      's3_configuration': [for (final e in s3Configuration!) e.encode()],
  };
}

/// `event_source` — derived from the provider schema description.
extension type const CognitoLogDeliveryConfigurationEventSource._(
  TfArg<String> _
)
    implements TfArg<String> {
  CognitoLogDeliveryConfigurationEventSource.variable(String name)
    : this._(TfArg.variable(name));
  CognitoLogDeliveryConfigurationEventSource.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoLogDeliveryConfigurationEventSource.arg(TfArg<String> arg)
    : this._(arg);

  static const userNotification = CognitoLogDeliveryConfigurationEventSource._(
    TfArgLiteral('userNotification'),
  );
  static const userAuthEvents = CognitoLogDeliveryConfigurationEventSource._(
    TfArgLiteral('userAuthEvents'),
  );

  static const List<CognitoLogDeliveryConfigurationEventSource> values = [
    userNotification,
    userAuthEvents,
  ];
}

/// `log_level` — derived from the provider schema description.
extension type const CognitoLogDeliveryConfigurationLogLevel._(TfArg<String> _)
    implements TfArg<String> {
  CognitoLogDeliveryConfigurationLogLevel.variable(String name)
    : this._(TfArg.variable(name));
  CognitoLogDeliveryConfigurationLogLevel.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoLogDeliveryConfigurationLogLevel.arg(TfArg<String> arg)
    : this._(arg);

  static const error = CognitoLogDeliveryConfigurationLogLevel._(
    TfArgLiteral('ERROR'),
  );
  static const info = CognitoLogDeliveryConfigurationLogLevel._(
    TfArgLiteral('INFO'),
  );

  static const List<CognitoLogDeliveryConfigurationLogLevel> values = [
    error,
    info,
  ];
}

/// Typed helper for the `log_configurations.cloud_watch_logs_configuration` block of
/// `aws_cognito_log_delivery_configuration` (derived from provider schema).
@immutable
final class CognitoLogDeliveryConfigurationCloudWatchLogsConfiguration {
  const CognitoLogDeliveryConfigurationCloudWatchLogsConfiguration({
    this.logGroupArn,
  });

  final RefTo<AwsCloudwatchLogGroup>? logGroupArn;

  @internal
  Map<String, Object?> encode() => {
    'log_group_arn': ?logGroupArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `log_configurations.firehose_configuration` block of
/// `aws_cognito_log_delivery_configuration` (derived from provider schema).
@immutable
final class CognitoLogDeliveryConfigurationFirehoseConfiguration {
  const CognitoLogDeliveryConfigurationFirehoseConfiguration({this.streamArn});

  final RefTo<AwsKinesisFirehoseDeliveryStream>? streamArn;

  @internal
  Map<String, Object?> encode() => {
    'stream_arn': ?streamArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `log_configurations.s3_configuration` block of
/// `aws_cognito_log_delivery_configuration` (derived from provider schema).
@immutable
final class CognitoLogDeliveryConfigurationS3Configuration {
  const CognitoLogDeliveryConfigurationS3Configuration({this.bucketArn});

  final RefTo<AwsS3Bucket>? bucketArn;

  @internal
  Map<String, Object?> encode() => {
    'bucket_arn': ?bucketArn?.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_cognito_log_delivery_configuration`.
final class AwsCognitoLogDeliveryConfiguration extends Resource {
  AwsCognitoLogDeliveryConfiguration(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsCognitoUserPool> userPoolId,
    List<CognitoLogDeliveryConfigurationLogConfigurations>? logConfigurations,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'user_pool_id': userPoolId.encodeAs('id'),
           if (logConfigurations != null)
             'log_configurations': TfArg.literal([
               for (final e in logConfigurations) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_cognito_log_delivery_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsCognitoLogDeliveryConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCognitoLogDeliveryConfiguration>`.
  RefTo<AwsCognitoLogDeliveryConfiguration> get ref => RefTo.of(this);

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');
}
