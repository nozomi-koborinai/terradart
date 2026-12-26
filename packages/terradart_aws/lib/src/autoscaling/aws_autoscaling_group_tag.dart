// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../autoscaling/aws_autoscaling_group.dart' show AwsAutoscalingGroup;

/// Sensitive field paths for `aws_autoscaling_group_tag`.
const Set<String> _awsAutoscalingGroupTagSensitive = <String>{};

/// Typed helper for the `tag` block of
/// `aws_autoscaling_group_tag` (derived from provider schema).
@immutable
final class AutoscalingGroupTagTag {
  const AutoscalingGroupTagTag({
    required this.key,
    required this.propagateAtLaunch,
    required this.value,
  });

  final TfArg<String> key;

  final TfArg<bool> propagateAtLaunch;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'propagate_at_launch': propagateAtLaunch.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `aws_autoscaling_group_tag`.
final class AwsAutoscalingGroupTag extends Resource {
  AwsAutoscalingGroupTag(
    super.localName, {
    required RefTo<AwsAutoscalingGroup> autoscalingGroupName,
    TfArg<String>? region,
    required AutoscalingGroupTagTag tag,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'autoscaling_group_name': autoscalingGroupName.encodeAs('name'),
           'region': ?region,
           'tag': TfArg.literal(tag.encode()),
         },
       );

  static const String tfType = 'aws_autoscaling_group_tag';

  @override
  Set<String> get sensitiveFields => _awsAutoscalingGroupTagSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAutoscalingGroupTag>`.
  RefTo<AwsAutoscalingGroupTag> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `autoscaling_group_name` attribute.
  TfRef<String> get autoscalingGroupName =>
      TfRef.attribute<String>(this, 'autoscaling_group_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
