// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elb/aws_lb_target_group.dart' show AwsLbTargetGroup;

/// Sensitive field paths for `aws_alb_target_group_attachment`.
const Set<String> _awsAlbTargetGroupAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_alb_target_group_attachment`.
final class AwsAlbTargetGroupAttachment extends Resource {
  AwsAlbTargetGroupAttachment(
    super.localName, {
    TfArg<String>? availabilityZone,
    TfArg<num>? port,
    TfArg<String>? quicServerId,
    TfArg<String>? region,
    required RefTo<AwsLbTargetGroup> targetGroupArn,
    required TfArg<String> targetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'availability_zone': ?availabilityZone,
           'port': ?port,
           'quic_server_id': ?quicServerId,
           'region': ?region,
           'target_group_arn': targetGroupArn.encodeAs('arn'),
           'target_id': targetId,
         },
       );

  static const String tfType = 'aws_alb_target_group_attachment';

  @override
  Set<String> get sensitiveFields => _awsAlbTargetGroupAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAlbTargetGroupAttachment>`.
  RefTo<AwsAlbTargetGroupAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `quic_server_id` attribute.
  TfRef<String> get quicServerId =>
      TfRef.attribute<String>(this, 'quic_server_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target_group_arn` attribute.
  TfRef<String> get targetGroupArn =>
      TfRef.attribute<String>(this, 'target_group_arn');

  /// Reference to `target_id` attribute.
  TfRef<String> get targetId => TfRef.attribute<String>(this, 'target_id');
}
