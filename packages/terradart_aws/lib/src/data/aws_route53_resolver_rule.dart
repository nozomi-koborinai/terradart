// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_resolver_endpoint.dart'
    show AwsRoute53ResolverEndpoint;
import '../route53/aws_route53_resolver_rule.dart';

/// Sensitive field paths for `aws_route53_resolver_rule`.
const Set<String> _awsRoute53ResolverRuleSensitive = <String>{};

/// Data Route53 Resolver Rule enum for `rule_type`.
extension type const DataRoute53ResolverRuleType._(TfArg<String> _)
    implements TfArg<String> {
  DataRoute53ResolverRuleType.variable(String name)
    : this._(TfArg.variable(name));
  DataRoute53ResolverRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const DataRoute53ResolverRuleType.arg(TfArg<String> arg) : this._(arg);

  static const forward = DataRoute53ResolverRuleType._(TfArgLiteral('FORWARD'));
  static const system = DataRoute53ResolverRuleType._(TfArgLiteral('SYSTEM'));
  static const recursive = DataRoute53ResolverRuleType._(
    TfArgLiteral('RECURSIVE'),
  );
  static const delegate = DataRoute53ResolverRuleType._(
    TfArgLiteral('DELEGATE'),
  );

  static const List<DataRoute53ResolverRuleType> values = [
    forward,
    system,
    recursive,
    delegate,
  ];
}

/// Factory wrapper for `aws_route53_resolver_rule`.
final class DataAwsRoute53ResolverRule extends Data {
  DataAwsRoute53ResolverRule(
    super.localName, {
    TfArg<String>? domainName,
    TfArg<String>? name,
    TfArg<String>? region,
    RefTo<AwsRoute53ResolverEndpoint>? resolverEndpointId,
    TfArg<String>? resolverRuleId,
    DataRoute53ResolverRuleType? ruleType,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': ?domainName,
           'name': ?name,
           'region': ?region,
           'resolver_endpoint_id': ?resolverEndpointId?.encodeAs('id'),
           'resolver_rule_id': ?resolverRuleId,
           'rule_type': ?ruleType,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_route53_resolver_rule';

  @override
  Set<String> get sensitiveFields => _awsRoute53ResolverRuleSensitive;

  /// A reference to the `aws_route53_resolver_rule` this data source reads, for
  /// arguments typed `RefTo<AwsRoute53ResolverRule>`.
  RefTo<AwsRoute53ResolverRule> get ref => refAs<AwsRoute53ResolverRule>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `share_status` attribute.
  TfRef<String> get shareStatus =>
      TfRef.attribute<String>(this, 'share_status');

  /// Reference to `target_ips` attribute.
  TfRef<List<Map<String, Object?>>> get targetIps =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'target_ips');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resolver_endpoint_id` attribute.
  TfRef<String> get resolverEndpointId =>
      TfRef.attribute<String>(this, 'resolver_endpoint_id');

  /// Reference to `resolver_rule_id` attribute.
  TfRef<String> get resolverRuleId =>
      TfRef.attribute<String>(this, 'resolver_rule_id');

  /// Reference to `rule_type` attribute.
  TfRef<String> get ruleType => TfRef.attribute<String>(this, 'rule_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
