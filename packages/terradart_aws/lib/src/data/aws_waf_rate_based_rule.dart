// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../waf/aws_waf_rate_based_rule.dart';

/// Sensitive field paths for `aws_waf_rate_based_rule`.
const Set<String> _awsWafRateBasedRuleSensitive = <String>{};

/// Factory wrapper for `aws_waf_rate_based_rule`.
final class DataAwsWafRateBasedRule extends Data {
  DataAwsWafRateBasedRule(
    super.localName, {
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name});

  static const String tfType = 'aws_waf_rate_based_rule';

  @override
  Set<String> get sensitiveFields => _awsWafRateBasedRuleSensitive;

  /// A reference to the `aws_waf_rate_based_rule` this data source reads, for
  /// arguments typed `RefTo<AwsWafRateBasedRule>`.
  RefTo<AwsWafRateBasedRule> get ref => refAs<AwsWafRateBasedRule>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
