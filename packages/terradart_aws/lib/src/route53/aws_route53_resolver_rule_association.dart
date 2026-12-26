// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc.dart' show AwsVpc;
import '../route53/aws_route53_resolver_rule.dart' show AwsRoute53ResolverRule;

/// Sensitive field paths for `aws_route53_resolver_rule_association`.
const Set<String> _awsRoute53ResolverRuleAssociationSensitive = <String>{};

/// Factory wrapper for `aws_route53_resolver_rule_association`.
final class AwsRoute53ResolverRuleAssociation extends Resource {
  AwsRoute53ResolverRuleAssociation(
    super.localName, {
    TfArg<String>? name,
    TfArg<String>? region,
    required RefTo<AwsRoute53ResolverRule> resolverRuleId,
    required RefTo<AwsVpc> vpcId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'region': ?region,
           'resolver_rule_id': resolverRuleId.encodeAs('id'),
           'vpc_id': vpcId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_route53_resolver_rule_association';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53ResolverRuleAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53ResolverRuleAssociation>`.
  RefTo<AwsRoute53ResolverRuleAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resolver_rule_id` attribute.
  TfRef<String> get resolverRuleId =>
      TfRef.attribute<String>(this, 'resolver_rule_id');

  /// Reference to `vpc_id` attribute.
  TfRef<String> get vpcId => TfRef.attribute<String>(this, 'vpc_id');
}
