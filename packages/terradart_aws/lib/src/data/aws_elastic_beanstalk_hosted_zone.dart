// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_elastic_beanstalk_hosted_zone`.
const Set<String> _awsElasticBeanstalkHostedZoneSensitive = <String>{};

/// Factory wrapper for `aws_elastic_beanstalk_hosted_zone`.
final class DataAwsElasticBeanstalkHostedZone extends Data {
  DataAwsElasticBeanstalkHostedZone(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_elastic_beanstalk_hosted_zone';

  @override
  Set<String> get sensitiveFields => _awsElasticBeanstalkHostedZoneSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
