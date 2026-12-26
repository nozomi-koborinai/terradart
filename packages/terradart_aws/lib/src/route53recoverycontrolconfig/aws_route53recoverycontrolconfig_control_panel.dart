// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53recoverycontrolconfig/aws_route53recoverycontrolconfig_cluster.dart'
    show AwsRoute53recoverycontrolconfigCluster;

/// Sensitive field paths for `aws_route53recoverycontrolconfig_control_panel`.
const Set<String> _awsRoute53recoverycontrolconfigControlPanelSensitive =
    <String>{};

/// Factory wrapper for `aws_route53recoverycontrolconfig_control_panel`.
final class AwsRoute53recoverycontrolconfigControlPanel extends Resource {
  AwsRoute53recoverycontrolconfigControlPanel(
    super.localName, {
    required RefTo<AwsRoute53recoverycontrolconfigCluster> clusterArn,
    required TfArg<String> name,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_arn': clusterArn.encodeAs('arn'),
           'name': name,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_route53recoverycontrolconfig_control_panel';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53recoverycontrolconfigControlPanelSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53recoverycontrolconfigControlPanel>`.
  RefTo<AwsRoute53recoverycontrolconfigControlPanel> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `default_control_panel` attribute.
  TfRef<bool> get defaultControlPanel =>
      TfRef.attribute<bool>(this, 'default_control_panel');

  /// Reference to `routing_control_count` attribute.
  TfRef<num> get routingControlCount =>
      TfRef.attribute<num>(this, 'routing_control_count');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `cluster_arn` attribute.
  TfRef<String> get clusterArn => TfRef.attribute<String>(this, 'cluster_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
