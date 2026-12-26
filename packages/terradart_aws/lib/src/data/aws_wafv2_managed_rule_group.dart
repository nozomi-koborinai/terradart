// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_wafv2_managed_rule_group`.
const Set<String> _awsWafv2ManagedRuleGroupSensitive = <String>{};

/// Data Wafv2 Managed Rule Group enum for `scope`.
extension type const DataWafv2ManagedRuleGroupScope._(TfArg<String> _)
    implements TfArg<String> {
  DataWafv2ManagedRuleGroupScope.variable(String name)
    : this._(TfArg.variable(name));
  DataWafv2ManagedRuleGroupScope.expression(String template)
    : this._(TfArg.expression(template));
  const DataWafv2ManagedRuleGroupScope.arg(TfArg<String> arg) : this._(arg);

  static const cloudfront = DataWafv2ManagedRuleGroupScope._(
    TfArgLiteral('CLOUDFRONT'),
  );
  static const regional = DataWafv2ManagedRuleGroupScope._(
    TfArgLiteral('REGIONAL'),
  );

  static const List<DataWafv2ManagedRuleGroupScope> values = [
    cloudfront,
    regional,
  ];
}

/// Factory wrapper for `aws_wafv2_managed_rule_group`.
final class DataAwsWafv2ManagedRuleGroup extends Data {
  DataAwsWafv2ManagedRuleGroup(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required DataWafv2ManagedRuleGroupScope scope,
    required TfArg<String> vendorName,
    TfArg<String>? versionName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           'scope': scope,
           'vendor_name': vendorName,
           'version_name': ?versionName,
         },
       );

  static const String tfType = 'aws_wafv2_managed_rule_group';

  @override
  Set<String> get sensitiveFields => _awsWafv2ManagedRuleGroupSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `available_labels` attribute.
  TfRef<List<Map<String, Object?>>> get availableLabels =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'available_labels');

  /// Reference to `capacity` attribute.
  TfRef<num> get capacity => TfRef.attribute<num>(this, 'capacity');

  /// Reference to `consumed_labels` attribute.
  TfRef<List<Map<String, Object?>>> get consumedLabels =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'consumed_labels');

  /// Reference to `label_namespace` attribute.
  TfRef<String> get labelNamespace =>
      TfRef.attribute<String>(this, 'label_namespace');

  /// Reference to `rules` attribute.
  TfRef<List<Map<String, Object?>>> get rules =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rules');

  /// Reference to `sns_topic_arn` attribute.
  TfRef<String> get snsTopicArn =>
      TfRef.attribute<String>(this, 'sns_topic_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');

  /// Reference to `vendor_name` attribute.
  TfRef<String> get vendorName => TfRef.attribute<String>(this, 'vendor_name');

  /// Reference to `version_name` attribute.
  TfRef<String> get versionName =>
      TfRef.attribute<String>(this, 'version_name');
}
