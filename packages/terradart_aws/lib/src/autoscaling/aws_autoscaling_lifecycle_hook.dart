// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../autoscaling/aws_autoscaling_group.dart' show AwsAutoscalingGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../sqs/aws_sqs_queue.dart' show AwsSqsQueue;

/// Sensitive field paths for `aws_autoscaling_lifecycle_hook`.
const Set<String> _awsAutoscalingLifecycleHookSensitive = <String>{};

/// Autoscaling Lifecycle Hook Default enum for `default_result`.
extension type const AutoscalingLifecycleHookDefaultResult._(TfArg<String> _)
    implements TfArg<String> {
  AutoscalingLifecycleHookDefaultResult.variable(String name)
    : this._(TfArg.variable(name));
  AutoscalingLifecycleHookDefaultResult.expression(String template)
    : this._(TfArg.expression(template));
  const AutoscalingLifecycleHookDefaultResult.arg(TfArg<String> arg)
    : this._(arg);

  static const abandon = AutoscalingLifecycleHookDefaultResult._(
    TfArgLiteral('ABANDON'),
  );
  static const continueCase = AutoscalingLifecycleHookDefaultResult._(
    TfArgLiteral('CONTINUE'),
  );

  static const List<AutoscalingLifecycleHookDefaultResult> values = [
    abandon,
    continueCase,
  ];
}

/// Autoscaling Lifecycle Hook Lifecycle enum for `lifecycle_transition`.
extension type const AutoscalingLifecycleHookLifecycleTransition._(
  TfArg<String> _
)
    implements TfArg<String> {
  AutoscalingLifecycleHookLifecycleTransition.variable(String name)
    : this._(TfArg.variable(name));
  AutoscalingLifecycleHookLifecycleTransition.expression(String template)
    : this._(TfArg.expression(template));
  const AutoscalingLifecycleHookLifecycleTransition.arg(TfArg<String> arg)
    : this._(arg);

  static const autoscalingEc2InstanceLaunching =
      AutoscalingLifecycleHookLifecycleTransition._(
        TfArgLiteral('autoscaling:EC2_INSTANCE_LAUNCHING'),
      );
  static const autoscalingEc2InstanceTerminating =
      AutoscalingLifecycleHookLifecycleTransition._(
        TfArgLiteral('autoscaling:EC2_INSTANCE_TERMINATING'),
      );

  static const List<AutoscalingLifecycleHookLifecycleTransition> values = [
    autoscalingEc2InstanceLaunching,
    autoscalingEc2InstanceTerminating,
  ];
}

/// Factory wrapper for `aws_autoscaling_lifecycle_hook`.
final class AwsAutoscalingLifecycleHook extends Resource {
  AwsAutoscalingLifecycleHook(
    super.localName, {
    required RefTo<AwsAutoscalingGroup> autoscalingGroupName,
    AutoscalingLifecycleHookDefaultResult? defaultResult,
    TfArg<num>? heartbeatTimeout,
    required AutoscalingLifecycleHookLifecycleTransition lifecycleTransition,
    required TfArg<String> name,
    TfArg<String>? notificationMetadata,
    RefTo<AwsSqsQueue>? notificationTargetArn,
    TfArg<String>? region,
    RefTo<AwsIamRole>? roleArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'autoscaling_group_name': autoscalingGroupName.encodeAs('name'),
           'default_result': ?defaultResult,
           'heartbeat_timeout': ?heartbeatTimeout,
           'lifecycle_transition': lifecycleTransition,
           'name': name,
           'notification_metadata': ?notificationMetadata,
           'notification_target_arn': ?notificationTargetArn?.encodeAs('arn'),
           'region': ?region,
           'role_arn': ?roleArn?.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_autoscaling_lifecycle_hook';

  @override
  Set<String> get sensitiveFields => _awsAutoscalingLifecycleHookSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAutoscalingLifecycleHook>`.
  RefTo<AwsAutoscalingLifecycleHook> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `autoscaling_group_name` attribute.
  TfRef<String> get autoscalingGroupName =>
      TfRef.attribute<String>(this, 'autoscaling_group_name');

  /// Reference to `default_result` attribute.
  TfRef<String> get defaultResult =>
      TfRef.attribute<String>(this, 'default_result');

  /// Reference to `heartbeat_timeout` attribute.
  TfRef<num> get heartbeatTimeout =>
      TfRef.attribute<num>(this, 'heartbeat_timeout');

  /// Reference to `lifecycle_transition` attribute.
  TfRef<String> get lifecycleTransition =>
      TfRef.attribute<String>(this, 'lifecycle_transition');

  /// Reference to `notification_metadata` attribute.
  TfRef<String> get notificationMetadata =>
      TfRef.attribute<String>(this, 'notification_metadata');

  /// Reference to `notification_target_arn` attribute.
  TfRef<String> get notificationTargetArn =>
      TfRef.attribute<String>(this, 'notification_target_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');
}
