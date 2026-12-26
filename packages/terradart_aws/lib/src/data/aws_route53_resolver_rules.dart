// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53/aws_route53_resolver_endpoint.dart'
    show AwsRoute53ResolverEndpoint;

/// Sensitive field paths for `aws_route53_resolver_rules`.
const Set<String> _awsRoute53ResolverRulesSensitive = <String>{};

/// Data Route53 Resolver Rules Rule enum for `rule_type`.
extension type const DataRoute53ResolverRulesRuleType._(TfArg<String> _)
    implements TfArg<String> {
  DataRoute53ResolverRulesRuleType.variable(String name)
    : this._(TfArg.variable(name));
  DataRoute53ResolverRulesRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const DataRoute53ResolverRulesRuleType.arg(TfArg<String> arg) : this._(arg);

  static const forward = DataRoute53ResolverRulesRuleType._(
    TfArgLiteral('FORWARD'),
  );
  static const system = DataRoute53ResolverRulesRuleType._(
    TfArgLiteral('SYSTEM'),
  );
  static const recursive = DataRoute53ResolverRulesRuleType._(
    TfArgLiteral('RECURSIVE'),
  );
  static const delegate = DataRoute53ResolverRulesRuleType._(
    TfArgLiteral('DELEGATE'),
  );

  static const List<DataRoute53ResolverRulesRuleType> values = [
    forward,
    system,
    recursive,
    delegate,
  ];
}

/// Data Route53 Resolver Rules Share enum for `share_status`.
extension type const DataRoute53ResolverRulesShareStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataRoute53ResolverRulesShareStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataRoute53ResolverRulesShareStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataRoute53ResolverRulesShareStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const notShared = DataRoute53ResolverRulesShareStatus._(
    TfArgLiteral('NOT_SHARED'),
  );
  static const sharedWithMe = DataRoute53ResolverRulesShareStatus._(
    TfArgLiteral('SHARED_WITH_ME'),
  );
  static const sharedByMe = DataRoute53ResolverRulesShareStatus._(
    TfArgLiteral('SHARED_BY_ME'),
  );

  static const List<DataRoute53ResolverRulesShareStatus> values = [
    notShared,
    sharedWithMe,
    sharedByMe,
  ];
}

/// Factory wrapper for `aws_route53_resolver_rules`.
final class DataAwsRoute53ResolverRules extends Data {
  DataAwsRoute53ResolverRules(
    super.localName, {
    TfArg<String>? nameRegex,
    TfArg<String>? ownerId,
    TfArg<String>? region,
    RefTo<AwsRoute53ResolverEndpoint>? resolverEndpointId,
    DataRoute53ResolverRulesRuleType? ruleType,
    DataRoute53ResolverRulesShareStatus? shareStatus,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name_regex': ?nameRegex,
           'owner_id': ?ownerId,
           'region': ?region,
           'resolver_endpoint_id': ?resolverEndpointId?.encodeAs('id'),
           'rule_type': ?ruleType,
           'share_status': ?shareStatus,
         },
       );

  static const String tfType = 'aws_route53_resolver_rules';

  @override
  Set<String> get sensitiveFields => _awsRoute53ResolverRulesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resolver_rule_ids` attribute.
  TfRef<List<String>> get resolverRuleIds =>
      TfRef.attribute<List<String>>(this, 'resolver_rule_ids');

  /// Reference to `name_regex` attribute.
  TfRef<String> get nameRegex => TfRef.attribute<String>(this, 'name_regex');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resolver_endpoint_id` attribute.
  TfRef<String> get resolverEndpointId =>
      TfRef.attribute<String>(this, 'resolver_endpoint_id');

  /// Reference to `rule_type` attribute.
  TfRef<String> get ruleType => TfRef.attribute<String>(this, 'rule_type');

  /// Reference to `share_status` attribute.
  TfRef<String> get shareStatus =>
      TfRef.attribute<String>(this, 'share_status');
}
