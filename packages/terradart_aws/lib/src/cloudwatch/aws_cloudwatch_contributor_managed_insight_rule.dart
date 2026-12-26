// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_cloudwatch_contributor_managed_insight_rule`.
const Set<String> _awsCloudwatchContributorManagedInsightRuleSensitive =
    <String>{};

/// Cloudwatch Contributor Managed Insight Rule enum for `state`.
extension type const CloudwatchContributorManagedInsightRuleState._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudwatchContributorManagedInsightRuleState.variable(String name)
    : this._(TfArg.variable(name));
  CloudwatchContributorManagedInsightRuleState.expression(String template)
    : this._(TfArg.expression(template));
  const CloudwatchContributorManagedInsightRuleState.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = CloudwatchContributorManagedInsightRuleState._(
    TfArgLiteral('ENABLED'),
  );
  static const disabled = CloudwatchContributorManagedInsightRuleState._(
    TfArgLiteral('DISABLED'),
  );

  static const List<CloudwatchContributorManagedInsightRuleState> values = [
    enabled,
    disabled,
  ];
}

/// Factory wrapper for `aws_cloudwatch_contributor_managed_insight_rule`.
final class AwsCloudwatchContributorManagedInsightRule extends Resource {
  AwsCloudwatchContributorManagedInsightRule(
    super.localName, {
    TfArg<String>? region,
    required TfArg<String> resourceArn,
    CloudwatchContributorManagedInsightRuleState? state,
    TfArg<Map<String, String>>? tags,
    required TfArg<String> templateName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'resource_arn': resourceArn,
           'state': ?state,
           'tags': ?tags,
           'template_name': templateName,
         },
       );

  static const String tfType =
      'aws_cloudwatch_contributor_managed_insight_rule';

  @override
  Set<String> get sensitiveFields =>
      _awsCloudwatchContributorManagedInsightRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchContributorManagedInsightRule>`.
  RefTo<AwsCloudwatchContributorManagedInsightRule> get ref => RefTo.of(this);

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `rule_name` attribute.
  TfRef<String> get ruleName => TfRef.attribute<String>(this, 'rule_name');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `template_name` attribute.
  TfRef<String> get templateName =>
      TfRef.attribute<String>(this, 'template_name');
}
