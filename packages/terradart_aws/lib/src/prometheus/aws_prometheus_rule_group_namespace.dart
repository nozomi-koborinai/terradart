// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../prometheus/aws_prometheus_workspace.dart'
    show AwsPrometheusWorkspace;

/// Sensitive field paths for `aws_prometheus_rule_group_namespace`.
const Set<String> _awsPrometheusRuleGroupNamespaceSensitive = <String>{};

/// Factory wrapper for `aws_prometheus_rule_group_namespace`.
final class AwsPrometheusRuleGroupNamespace extends Resource {
  AwsPrometheusRuleGroupNamespace(
    super.localName, {
    required TfArg<String> data,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsPrometheusWorkspace> workspaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data': data,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           'workspace_id': workspaceId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_prometheus_rule_group_namespace';

  @override
  Set<String> get sensitiveFields => _awsPrometheusRuleGroupNamespaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPrometheusRuleGroupNamespace>`.
  RefTo<AwsPrometheusRuleGroupNamespace> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `data` attribute.
  TfRef<String> get data => TfRef.attribute<String>(this, 'data');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
