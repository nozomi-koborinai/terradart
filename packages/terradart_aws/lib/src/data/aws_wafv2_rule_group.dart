// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../wafv2/aws_wafv2_rule_group.dart';

/// Sensitive field paths for `aws_wafv2_rule_group`.
const Set<String> _awsWafv2RuleGroupSensitive = <String>{};

/// Data Wafv2 Rule Group enum for `scope`.
extension type const DataWafv2RuleGroupScope._(TfArg<String> _)
    implements TfArg<String> {
  DataWafv2RuleGroupScope.variable(String name) : this._(TfArg.variable(name));
  DataWafv2RuleGroupScope.expression(String template)
    : this._(TfArg.expression(template));
  const DataWafv2RuleGroupScope.arg(TfArg<String> arg) : this._(arg);

  static const cloudfront = DataWafv2RuleGroupScope._(
    TfArgLiteral('CLOUDFRONT'),
  );
  static const regional = DataWafv2RuleGroupScope._(TfArgLiteral('REGIONAL'));

  static const List<DataWafv2RuleGroupScope> values = [cloudfront, regional];
}

/// Factory wrapper for `aws_wafv2_rule_group`.
final class DataAwsWafv2RuleGroup extends Data {
  DataAwsWafv2RuleGroup(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required DataWafv2RuleGroupScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'region': ?region, 'scope': scope},
       );

  static const String tfType = 'aws_wafv2_rule_group';

  @override
  Set<String> get sensitiveFields => _awsWafv2RuleGroupSensitive;

  /// A reference to the `aws_wafv2_rule_group` this data source reads, for
  /// arguments typed `RefTo<AwsWafv2RuleGroup>`.
  RefTo<AwsWafv2RuleGroup> get ref => refAs<AwsWafv2RuleGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');
}
