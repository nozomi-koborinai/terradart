// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../prometheus/aws_prometheus_scraper.dart' show AwsPrometheusScraper;

/// Sensitive field paths for `aws_prometheus_scraper_logging_configuration`.
const Set<String> _awsPrometheusScraperLoggingConfigurationSensitive =
    <String>{};

/// Prometheus Scraper Logging Configuration Scraper enum for `scraper_components`.
extension type const PrometheusScraperLoggingConfigurationScraperComponents._(
  TfArg<String> _
)
    implements TfArg<String> {
  PrometheusScraperLoggingConfigurationScraperComponents.variable(String name)
    : this._(TfArg.variable(name));
  PrometheusScraperLoggingConfigurationScraperComponents.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const PrometheusScraperLoggingConfigurationScraperComponents.arg(
    TfArg<String> arg,
  ) : this._(arg);
  PrometheusScraperLoggingConfigurationScraperComponents.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const serviceDiscovery =
      PrometheusScraperLoggingConfigurationScraperComponents._(
        TfArgLiteral('SERVICE_DISCOVERY'),
      );
  static const collector =
      PrometheusScraperLoggingConfigurationScraperComponents._(
        TfArgLiteral('COLLECTOR'),
      );
  static const exporter =
      PrometheusScraperLoggingConfigurationScraperComponents._(
        TfArgLiteral('EXPORTER'),
      );

  static const List<PrometheusScraperLoggingConfigurationScraperComponents>
  values = [serviceDiscovery, collector, exporter];
}

/// Typed helper for the `logging_destination` block of
/// `aws_prometheus_scraper_logging_configuration` (derived from provider schema).
@immutable
final class PrometheusScraperLoggingConfigurationLoggingDestination {
  const PrometheusScraperLoggingConfigurationLoggingDestination({
    this.cloudwatchLogs,
  });

  final List<PrometheusScraperLoggingConfigurationCloudwatchLogs>?
  cloudwatchLogs;

  @internal
  Map<String, Object?> encode() => {
    if (cloudwatchLogs != null)
      'cloudwatch_logs': [for (final e in cloudwatchLogs!) e.encode()],
  };
}

/// Typed helper for the `logging_destination.cloudwatch_logs` block of
/// `aws_prometheus_scraper_logging_configuration` (derived from provider schema).
@immutable
final class PrometheusScraperLoggingConfigurationCloudwatchLogs {
  const PrometheusScraperLoggingConfigurationCloudwatchLogs({
    required this.logGroupArn,
  });

  final RefTo<AwsCloudwatchLogGroup> logGroupArn;

  @internal
  Map<String, Object?> encode() => {
    'log_group_arn': logGroupArn.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_prometheus_scraper_logging_configuration`.
final class AwsPrometheusScraperLoggingConfiguration extends Resource {
  AwsPrometheusScraperLoggingConfiguration(
    super.localName, {
    TfArg<String>? region,
    List<PrometheusScraperLoggingConfigurationScraperComponents>?
    scraperComponents,
    required RefTo<AwsPrometheusScraper> scraperId,
    List<PrometheusScraperLoggingConfigurationLoggingDestination>?
    loggingDestination,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'scraper_components': ?scraperComponents?.encode(),
           'scraper_id': scraperId.encodeAs('id'),
           if (loggingDestination != null)
             'logging_destination': TfArg.literal([
               for (final e in loggingDestination) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_prometheus_scraper_logging_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsPrometheusScraperLoggingConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPrometheusScraperLoggingConfiguration>`.
  RefTo<AwsPrometheusScraperLoggingConfiguration> get ref => RefTo.of(this);

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scraper_components` attribute.
  TfRef<List<String>> get scraperComponents =>
      TfRef.attribute<List<String>>(this, 'scraper_components');

  /// Reference to `scraper_id` attribute.
  TfRef<String> get scraperId => TfRef.attribute<String>(this, 'scraper_id');
}
