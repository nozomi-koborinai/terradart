// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../autoscaling/aws_autoscaling_group.dart' show AwsAutoscalingGroup;
import '../elb/aws_elb.dart' show AwsElb;
import '../elb/aws_lb_target_group.dart' show AwsLbTargetGroup;

/// Sensitive field paths for `aws_autoscaling_attachment`.
const Set<String> _awsAutoscalingAttachmentSensitive = <String>{};

/// Exactly one of `elb`, `lb_target_group_arn` on `aws_autoscaling_attachment`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.elb(...)`.
sealed class AutoscalingAttachmentTarget {
  const AutoscalingAttachmentTarget();

  /// Sets `elb`.
  const factory AutoscalingAttachmentTarget.elb(RefTo<AwsElb> elb) =
      AutoscalingAttachmentTargetElb;

  /// Sets `lb_target_group_arn`.
  const factory AutoscalingAttachmentTarget.lbTargetGroupArn(
    RefTo<AwsLbTargetGroup> lbTargetGroupArn,
  ) = AutoscalingAttachmentTargetLbTargetGroupArn;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [AutoscalingAttachmentTarget.elb] choice: sets `elb`.
final class AutoscalingAttachmentTargetElb extends AutoscalingAttachmentTarget {
  const AutoscalingAttachmentTargetElb(this.elb);

  final RefTo<AwsElb> elb;

  @internal
  @override
  String get blockKey => 'elb';

  @internal
  @override
  Map<String, Object?> encode() => {'elb': elb.encodeAs('id').toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'elb': elb.encodeAs('id')};
}

/// The [AutoscalingAttachmentTarget.lbTargetGroupArn] choice: sets `lb_target_group_arn`.
final class AutoscalingAttachmentTargetLbTargetGroupArn
    extends AutoscalingAttachmentTarget {
  const AutoscalingAttachmentTargetLbTargetGroupArn(this.lbTargetGroupArn);

  final RefTo<AwsLbTargetGroup> lbTargetGroupArn;

  @internal
  @override
  String get blockKey => 'lb_target_group_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'lb_target_group_arn': lbTargetGroupArn.encodeAs('arn').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'lb_target_group_arn': lbTargetGroupArn.encodeAs('arn'),
  };
}

/// Factory wrapper for `aws_autoscaling_attachment`.
final class AwsAutoscalingAttachment extends Resource {
  AwsAutoscalingAttachment(
    super.localName, {
    required RefTo<AwsAutoscalingGroup> autoscalingGroupName,
    required AutoscalingAttachmentTarget target,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'autoscaling_group_name': autoscalingGroupName.encodeAs('id'),
           ...target.argMap,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_autoscaling_attachment';

  @override
  Set<String> get sensitiveFields => _awsAutoscalingAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAutoscalingAttachment>`.
  RefTo<AwsAutoscalingAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `autoscaling_group_name` attribute.
  TfRef<String> get autoscalingGroupName =>
      TfRef.attribute<String>(this, 'autoscaling_group_name');

  /// Reference to `elb` attribute.
  TfRef<String> get elb => TfRef.attribute<String>(this, 'elb');

  /// Reference to `lb_target_group_arn` attribute.
  TfRef<String> get lbTargetGroupArn =>
      TfRef.attribute<String>(this, 'lb_target_group_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
