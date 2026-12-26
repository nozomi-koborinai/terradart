// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_vpc_security_group_egress_rule.dart'
    show AwsVpcSecurityGroupEgressRule;
import '../ec2/aws_vpc_security_group_ingress_rule.dart'
    show AwsVpcSecurityGroupIngressRule;

/// Sensitive field paths for `aws_vpc_security_group_rules_exclusive`.
const Set<String> _awsVpcSecurityGroupRulesExclusiveSensitive = <String>{};

/// Factory wrapper for `aws_vpc_security_group_rules_exclusive`.
final class AwsVpcSecurityGroupRulesExclusive extends Resource {
  AwsVpcSecurityGroupRulesExclusive(
    super.localName, {
    required TfArg<List<RefTo<AwsVpcSecurityGroupEgressRule>>> egressRuleIds,
    required TfArg<List<RefTo<AwsVpcSecurityGroupIngressRule>>> ingressRuleIds,
    TfArg<String>? region,
    required RefTo<AwsSecurityGroup> securityGroupId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'egress_rule_ids': egressRuleIds.encodeAs('id'),
           'ingress_rule_ids': ingressRuleIds.encodeAs('id'),
           'region': ?region,
           'security_group_id': securityGroupId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_security_group_rules_exclusive';

  @override
  Set<String> get sensitiveFields =>
      _awsVpcSecurityGroupRulesExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcSecurityGroupRulesExclusive>`.
  RefTo<AwsVpcSecurityGroupRulesExclusive> get ref => RefTo.of(this);

  /// Reference to `egress_rule_ids` attribute.
  TfRef<List<String>> get egressRuleIds =>
      TfRef.attribute<List<String>>(this, 'egress_rule_ids');

  /// Reference to `ingress_rule_ids` attribute.
  TfRef<List<String>> get ingressRuleIds =>
      TfRef.attribute<List<String>>(this, 'ingress_rule_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_group_id` attribute.
  TfRef<String> get securityGroupId =>
      TfRef.attribute<String>(this, 'security_group_id');
}
