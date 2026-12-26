// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../prometheus/aws_prometheus_workspace.dart'
    show AwsPrometheusWorkspace;

/// Sensitive field paths for `aws_prometheus_alert_manager_definition`.
const Set<String> _awsPrometheusAlertManagerDefinitionSensitive = <String>{};

/// Factory wrapper for `aws_prometheus_alert_manager_definition`.
final class AwsPrometheusAlertManagerDefinition extends Resource {
  AwsPrometheusAlertManagerDefinition(
    super.localName, {
    required TfArg<String> definition,
    TfArg<String>? region,
    required RefTo<AwsPrometheusWorkspace> workspaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'definition': definition,
           'region': ?region,
           'workspace_id': workspaceId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_prometheus_alert_manager_definition';

  @override
  Set<String> get sensitiveFields =>
      _awsPrometheusAlertManagerDefinitionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPrometheusAlertManagerDefinition>`.
  RefTo<AwsPrometheusAlertManagerDefinition> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `definition` attribute.
  TfRef<String> get definition => TfRef.attribute<String>(this, 'definition');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
