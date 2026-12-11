// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_prometheus_default_scraper_configuration`.
const Set<String> _awsPrometheusDefaultScraperConfigurationSensitive =
    <String>{};

/// Factory wrapper for `aws_prometheus_default_scraper_configuration`.
final class DataAwsPrometheusDefaultScraperConfiguration extends Data {
  DataAwsPrometheusDefaultScraperConfiguration(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_prometheus_default_scraper_configuration';

  @override
  Set<String> get sensitiveFields =>
      _awsPrometheusDefaultScraperConfigurationSensitive;

  /// Reference to `configuration` attribute.
  TfRef<String> get configuration =>
      TfRef.attribute<String>(this, 'configuration');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
