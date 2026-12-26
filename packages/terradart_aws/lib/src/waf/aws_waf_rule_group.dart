// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../waf/aws_waf_rule.dart' show AwsWafRule;

/// Sensitive field paths for `aws_waf_rule_group`.
const Set<String> _awsWafRuleGroupSensitive = <String>{};

/// Typed helper for the `activated_rule` block of
/// `aws_waf_rule_group` (derived from provider schema).
@immutable
final class WafRuleGroupActivatedRule {
  const WafRuleGroupActivatedRule({
    required this.priority,
    required this.ruleId,
    this.type,
    required this.action,
  });

  final TfArg<num> priority;

  final RefTo<AwsWafRule> ruleId;

  final TfArg<String>? type;

  final WafRuleGroupAction action;

  @internal
  Map<String, Object?> encode() => {
    'priority': priority.toTfJson(),
    'rule_id': ruleId.encodeAs('id').toTfJson(),
    'type': ?type?.toTfJson(),
    'action': action.encode(),
  };
}

/// Typed helper for the `activated_rule.action` block of
/// `aws_waf_rule_group` (derived from provider schema).
@immutable
final class WafRuleGroupAction {
  const WafRuleGroupAction({required this.type});

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// Factory wrapper for `aws_waf_rule_group`.
final class AwsWafRuleGroup extends Resource {
  AwsWafRuleGroup(
    super.localName, {
    required TfArg<String> metricName,
    required TfArg<String> name,
    TfArg<Map<String, String>>? tags,
    List<WafRuleGroupActivatedRule>? activatedRule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'metric_name': metricName,
           'name': name,
           'tags': ?tags,
           if (activatedRule != null)
             'activated_rule': TfArg.literal([
               for (final e in activatedRule) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_waf_rule_group';

  @override
  Set<String> get sensitiveFields => _awsWafRuleGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWafRuleGroup>`.
  RefTo<AwsWafRuleGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `metric_name` attribute.
  TfRef<String> get metricName => TfRef.attribute<String>(this, 'metric_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
