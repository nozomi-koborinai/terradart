// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_waf_subscribed_rule_group`.
const Set<String> _awsWafSubscribedRuleGroupSensitive = <String>{};

/// Factory wrapper for `aws_waf_subscribed_rule_group`.
final class DataAwsWafSubscribedRuleGroup extends Data {
  DataAwsWafSubscribedRuleGroup(
    super.localName, {
    TfArg<String>? metricName,
    TfArg<String>? name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'metric_name': ?metricName, 'name': ?name},
       );

  static const String tfType = 'aws_waf_subscribed_rule_group';

  @override
  Set<String> get sensitiveFields => _awsWafSubscribedRuleGroupSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `metric_name` attribute.
  TfRef<String> get metricName => TfRef.attribute<String>(this, 'metric_name');
}
