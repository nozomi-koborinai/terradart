// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_resolver_firewall_rule_group.dart'
    show AwsRoute53ResolverFirewallRuleGroup;

/// Sensitive field paths for `aws_route53_resolver_firewall_rules`.
const Set<String> _awsRoute53ResolverFirewallRulesSensitive = <String>{};

/// Factory wrapper for `aws_route53_resolver_firewall_rules`.
final class DataAwsRoute53ResolverFirewallRules extends Data {
  DataAwsRoute53ResolverFirewallRules(
    super.localName, {
    TfArg<String>? action,
    required RefTo<AwsRoute53ResolverFirewallRuleGroup> firewallRuleGroupId,
    TfArg<num>? priority,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'action': ?action,
           'firewall_rule_group_id': firewallRuleGroupId.encodeAs('id'),
           'priority': ?priority,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_route53_resolver_firewall_rules';

  @override
  Set<String> get sensitiveFields => _awsRoute53ResolverFirewallRulesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `firewall_rules` attribute.
  TfRef<List<Map<String, Object?>>> get firewallRules =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'firewall_rules');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `firewall_rule_group_id` attribute.
  TfRef<String> get firewallRuleGroupId =>
      TfRef.attribute<String>(this, 'firewall_rule_group_id');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
