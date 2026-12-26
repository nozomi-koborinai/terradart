// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resourcegroups/aws_resourcegroups_group.dart'
    show AwsResourcegroupsGroup;

/// Sensitive field paths for `aws_applicationinsights_application`.
const Set<String> _awsApplicationinsightsApplicationSensitive = <String>{};

/// Applicationinsights Application Grouping enum for `grouping_type`.
extension type const ApplicationinsightsApplicationGroupingType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ApplicationinsightsApplicationGroupingType.variable(String name)
    : this._(TfArg.variable(name));
  ApplicationinsightsApplicationGroupingType.expression(String template)
    : this._(TfArg.expression(template));
  const ApplicationinsightsApplicationGroupingType.arg(TfArg<String> arg)
    : this._(arg);

  static const accountBased = ApplicationinsightsApplicationGroupingType._(
    TfArgLiteral('ACCOUNT_BASED'),
  );

  static const List<ApplicationinsightsApplicationGroupingType> values = [
    accountBased,
  ];
}

/// Factory wrapper for `aws_applicationinsights_application`.
final class AwsApplicationinsightsApplication extends Resource {
  AwsApplicationinsightsApplication(
    super.localName, {
    TfArg<bool>? autoConfigEnabled,
    TfArg<bool>? autoCreate,
    TfArg<bool>? cweMonitorEnabled,
    ApplicationinsightsApplicationGroupingType? groupingType,
    TfArg<bool>? opsCenterEnabled,
    TfArg<String>? opsItemSnsTopicArn,
    TfArg<String>? region,
    required RefTo<AwsResourcegroupsGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_config_enabled': ?autoConfigEnabled,
           'auto_create': ?autoCreate,
           'cwe_monitor_enabled': ?cweMonitorEnabled,
           'grouping_type': ?groupingType,
           'ops_center_enabled': ?opsCenterEnabled,
           'ops_item_sns_topic_arn': ?opsItemSnsTopicArn,
           'region': ?region,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_applicationinsights_application';

  @override
  Set<String> get sensitiveFields =>
      _awsApplicationinsightsApplicationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApplicationinsightsApplication>`.
  RefTo<AwsApplicationinsightsApplication> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `auto_config_enabled` attribute.
  TfRef<bool> get autoConfigEnabled =>
      TfRef.attribute<bool>(this, 'auto_config_enabled');

  /// Reference to `auto_create` attribute.
  TfRef<bool> get autoCreate => TfRef.attribute<bool>(this, 'auto_create');

  /// Reference to `cwe_monitor_enabled` attribute.
  TfRef<bool> get cweMonitorEnabled =>
      TfRef.attribute<bool>(this, 'cwe_monitor_enabled');

  /// Reference to `grouping_type` attribute.
  TfRef<String> get groupingType =>
      TfRef.attribute<String>(this, 'grouping_type');

  /// Reference to `ops_center_enabled` attribute.
  TfRef<bool> get opsCenterEnabled =>
      TfRef.attribute<bool>(this, 'ops_center_enabled');

  /// Reference to `ops_item_sns_topic_arn` attribute.
  TfRef<String> get opsItemSnsTopicArn =>
      TfRef.attribute<String>(this, 'ops_item_sns_topic_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
