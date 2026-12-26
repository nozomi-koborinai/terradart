// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kinesis/aws_kinesis_firehose_delivery_stream.dart'
    show AwsKinesisFirehoseDeliveryStream;

/// Sensitive field paths for `aws_cloudwatch_metric_stream`.
const Set<String> _awsCloudwatchMetricStreamSensitive = <String>{};

/// Cloudwatch Metric Stream Output enum for `output_format`.
extension type const CloudwatchMetricStreamOutputFormat._(TfArg<String> _)
    implements TfArg<String> {
  CloudwatchMetricStreamOutputFormat.variable(String name)
    : this._(TfArg.variable(name));
  CloudwatchMetricStreamOutputFormat.expression(String template)
    : this._(TfArg.expression(template));
  const CloudwatchMetricStreamOutputFormat.arg(TfArg<String> arg) : this._(arg);

  static const json = CloudwatchMetricStreamOutputFormat._(
    TfArgLiteral('json'),
  );
  static const opentelemetry0p7 = CloudwatchMetricStreamOutputFormat._(
    TfArgLiteral('opentelemetry0.7'),
  );
  static const opentelemetry1p0 = CloudwatchMetricStreamOutputFormat._(
    TfArgLiteral('opentelemetry1.0'),
  );

  static const List<CloudwatchMetricStreamOutputFormat> values = [
    json,
    opentelemetry0p7,
    opentelemetry1p0,
  ];
}

/// At most one of `exclude_filter`, `include_filter` on `aws_cloudwatch_metric_stream`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.excludeFilter(...)`.
sealed class CloudwatchMetricStreamFilter {
  const CloudwatchMetricStreamFilter();

  /// Sets `exclude_filter`.
  const factory CloudwatchMetricStreamFilter.excludeFilter(
    List<CloudwatchMetricStreamExcludeFilter> excludeFilter,
  ) = CloudwatchMetricStreamExcludeFilterChoice;

  /// Sets `include_filter`.
  const factory CloudwatchMetricStreamFilter.includeFilter(
    List<CloudwatchMetricStreamIncludeFilter> includeFilter,
  ) = CloudwatchMetricStreamIncludeFilterChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [CloudwatchMetricStreamFilter.excludeFilter] choice: sets `exclude_filter`.
final class CloudwatchMetricStreamExcludeFilterChoice
    extends CloudwatchMetricStreamFilter {
  const CloudwatchMetricStreamExcludeFilterChoice(this.excludeFilter);

  final List<CloudwatchMetricStreamExcludeFilter> excludeFilter;

  @internal
  @override
  String get blockKey => 'exclude_filter';

  @internal
  @override
  Map<String, Object?> encode() => {
    'exclude_filter': [for (final e in excludeFilter) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'exclude_filter': TfArg.literal([
      for (final e in excludeFilter) e.encode(),
    ]),
  };
}

/// The [CloudwatchMetricStreamFilter.includeFilter] choice: sets `include_filter`.
final class CloudwatchMetricStreamIncludeFilterChoice
    extends CloudwatchMetricStreamFilter {
  const CloudwatchMetricStreamIncludeFilterChoice(this.includeFilter);

  final List<CloudwatchMetricStreamIncludeFilter> includeFilter;

  @internal
  @override
  String get blockKey => 'include_filter';

  @internal
  @override
  Map<String, Object?> encode() => {
    'include_filter': [for (final e in includeFilter) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'include_filter': TfArg.literal([
      for (final e in includeFilter) e.encode(),
    ]),
  };
}

/// At most one of `name`, `name_prefix` on `aws_cloudwatch_metric_stream`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class CloudwatchMetricStreamName {
  const CloudwatchMetricStreamName();

  /// Sets `name`.
  const factory CloudwatchMetricStreamName.name(TfArg<String> name) =
      CloudwatchMetricStreamNameChoice;

  /// Sets `name_prefix`.
  const factory CloudwatchMetricStreamName.namePrefix(
    TfArg<String> namePrefix,
  ) = CloudwatchMetricStreamNamePrefix;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [CloudwatchMetricStreamName.name] choice: sets `name`.
final class CloudwatchMetricStreamNameChoice
    extends CloudwatchMetricStreamName {
  const CloudwatchMetricStreamNameChoice(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [CloudwatchMetricStreamName.namePrefix] choice: sets `name_prefix`.
final class CloudwatchMetricStreamNamePrefix
    extends CloudwatchMetricStreamName {
  const CloudwatchMetricStreamNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// Typed helper for the `exclude_filter` block of
/// `aws_cloudwatch_metric_stream` (derived from provider schema).
@immutable
final class CloudwatchMetricStreamExcludeFilter {
  const CloudwatchMetricStreamExcludeFilter({
    this.metricNames,
    required this.namespace,
  });

  final TfArg<List<String>>? metricNames;

  final TfArg<String> namespace;

  @internal
  Map<String, Object?> encode() => {
    'metric_names': ?metricNames?.toTfJson(),
    'namespace': namespace.toTfJson(),
  };
}

/// Typed helper for the `include_filter` block of
/// `aws_cloudwatch_metric_stream` (derived from provider schema).
@immutable
final class CloudwatchMetricStreamIncludeFilter {
  const CloudwatchMetricStreamIncludeFilter({
    this.metricNames,
    required this.namespace,
  });

  final TfArg<List<String>>? metricNames;

  final TfArg<String> namespace;

  @internal
  Map<String, Object?> encode() => {
    'metric_names': ?metricNames?.toTfJson(),
    'namespace': namespace.toTfJson(),
  };
}

/// Typed helper for the `statistics_configuration` block of
/// `aws_cloudwatch_metric_stream` (derived from provider schema).
@immutable
final class CloudwatchMetricStreamStatisticsConfiguration {
  const CloudwatchMetricStreamStatisticsConfiguration({
    required this.additionalStatistics,
    required this.includeMetric,
  });

  final TfArg<List<String>> additionalStatistics;

  final List<CloudwatchMetricStreamIncludeMetric> includeMetric;

  @internal
  Map<String, Object?> encode() => {
    'additional_statistics': additionalStatistics.toTfJson(),
    'include_metric': [for (final e in includeMetric) e.encode()],
  };
}

/// Typed helper for the `statistics_configuration.include_metric` block of
/// `aws_cloudwatch_metric_stream` (derived from provider schema).
@immutable
final class CloudwatchMetricStreamIncludeMetric {
  const CloudwatchMetricStreamIncludeMetric({
    required this.metricName,
    required this.namespace,
  });

  final TfArg<String> metricName;

  final TfArg<String> namespace;

  @internal
  Map<String, Object?> encode() => {
    'metric_name': metricName.toTfJson(),
    'namespace': namespace.toTfJson(),
  };
}

/// Factory wrapper for `aws_cloudwatch_metric_stream`.
final class AwsCloudwatchMetricStream extends Resource {
  AwsCloudwatchMetricStream(
    super.localName, {
    required RefTo<AwsKinesisFirehoseDeliveryStream> firehoseArn,
    TfArg<bool>? includeLinkedAccountsMetrics,
    CloudwatchMetricStreamName? name,
    required CloudwatchMetricStreamOutputFormat outputFormat,
    TfArg<String>? region,
    required RefTo<AwsIamRole> roleArn,
    TfArg<Map<String, String>>? tags,
    CloudwatchMetricStreamFilter? filter,
    List<CloudwatchMetricStreamStatisticsConfiguration>?
    statisticsConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'firehose_arn': firehoseArn.encodeAs('arn'),
           'include_linked_accounts_metrics': ?includeLinkedAccountsMetrics,
           ...?name?.argMap,
           'output_format': outputFormat,
           'region': ?region,
           'role_arn': roleArn.encodeAs('arn'),
           'tags': ?tags,
           ...?filter?.argMap,
           if (statisticsConfiguration != null)
             'statistics_configuration': TfArg.literal([
               for (final e in statisticsConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_cloudwatch_metric_stream';

  @override
  Set<String> get sensitiveFields => _awsCloudwatchMetricStreamSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchMetricStream>`.
  RefTo<AwsCloudwatchMetricStream> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `last_update_date` attribute.
  TfRef<String> get lastUpdateDate =>
      TfRef.attribute<String>(this, 'last_update_date');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `firehose_arn` attribute.
  TfRef<String> get firehoseArn =>
      TfRef.attribute<String>(this, 'firehose_arn');

  /// Reference to `include_linked_accounts_metrics` attribute.
  TfRef<bool> get includeLinkedAccountsMetrics =>
      TfRef.attribute<bool>(this, 'include_linked_accounts_metrics');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `output_format` attribute.
  TfRef<String> get outputFormat =>
      TfRef.attribute<String>(this, 'output_format');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
