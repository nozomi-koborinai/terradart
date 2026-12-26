// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../arcregionswitch/aws_arcregionswitch_plan.dart'
    show AwsArcregionswitchPlan;

/// Sensitive field paths for `aws_arcregionswitch_route53_health_checks`.
const Set<String> _awsArcregionswitchRoute53HealthChecksSensitive = <String>{};

/// Factory wrapper for `aws_arcregionswitch_route53_health_checks`.
final class DataAwsArcregionswitchRoute53HealthChecks extends Data {
  DataAwsArcregionswitchRoute53HealthChecks(
    super.localName, {
    required RefTo<AwsArcregionswitchPlan> planArn,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'plan_arn': planArn.encodeAs('arn'), 'region': ?region},
       );

  static const String tfType = 'aws_arcregionswitch_route53_health_checks';

  @override
  Set<String> get sensitiveFields =>
      _awsArcregionswitchRoute53HealthChecksSensitive;

  /// Reference to `health_checks` attribute.
  TfRef<List<Map<String, Object?>>> get healthChecks =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'health_checks');

  /// Reference to `plan_arn` attribute.
  TfRef<String> get planArn => TfRef.attribute<String>(this, 'plan_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
