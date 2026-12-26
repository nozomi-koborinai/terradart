// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../wafregional/aws_wafregional_rule.dart' show AwsWafregionalRule;

/// Sensitive field paths for `aws_wafregional_rule_group`.
const Set<String> _awsWafregionalRuleGroupSensitive = <String>{};

/// Typed helper for the `activated_rule` block of
/// `aws_wafregional_rule_group` (derived from provider schema).
@immutable
final class WafregionalRuleGroupActivatedRule {
  const WafregionalRuleGroupActivatedRule({
    required this.priority,
    required this.ruleId,
    this.type,
    required this.action,
  });

  final TfArg<num> priority;

  final RefTo<AwsWafregionalRule> ruleId;

  final TfArg<String>? type;

  final WafregionalRuleGroupAction action;

  @internal
  Map<String, Object?> encode() => {
    'priority': priority.toTfJson(),
    'rule_id': ruleId.encodeAs('id').toTfJson(),
    'type': ?type?.toTfJson(),
    'action': action.encode(),
  };
}

/// Typed helper for the `activated_rule.action` block of
/// `aws_wafregional_rule_group` (derived from provider schema).
@immutable
final class WafregionalRuleGroupAction {
  const WafregionalRuleGroupAction({required this.type});

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// Factory wrapper for `aws_wafregional_rule_group`.
final class AwsWafregionalRuleGroup extends Resource {
  AwsWafregionalRuleGroup(
    super.localName, {
    required TfArg<String> metricName,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<WafregionalRuleGroupActivatedRule>? activatedRule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'metric_name': metricName,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (activatedRule != null)
             'activated_rule': TfArg.literal([
               for (final e in activatedRule) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_wafregional_rule_group';

  @override
  Set<String> get sensitiveFields => _awsWafregionalRuleGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWafregionalRuleGroup>`.
  RefTo<AwsWafregionalRuleGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `metric_name` attribute.
  TfRef<String> get metricName => TfRef.attribute<String>(this, 'metric_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
