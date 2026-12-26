// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../vpclattice/aws_vpclattice_target_group.dart'
    show AwsVpclatticeTargetGroup;

/// Sensitive field paths for `aws_vpclattice_target_group_attachment`.
const Set<String> _awsVpclatticeTargetGroupAttachmentSensitive = <String>{};

/// Typed helper for the `target` block of
/// `aws_vpclattice_target_group_attachment` (derived from provider schema).
@immutable
final class VpclatticeTargetGroupAttachmentTarget {
  const VpclatticeTargetGroupAttachmentTarget({required this.id, this.port});

  final TfArg<String> id;

  final TfArg<num>? port;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'port': ?port?.toTfJson(),
  };
}

/// Factory wrapper for `aws_vpclattice_target_group_attachment`.
final class AwsVpclatticeTargetGroupAttachment extends Resource {
  AwsVpclatticeTargetGroupAttachment(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpclatticeTargetGroup> targetGroupIdentifier,
    required VpclatticeTargetGroupAttachmentTarget target,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'target_group_identifier': targetGroupIdentifier.encodeAs('id'),
           'target': TfArg.literal(target.encode()),
         },
       );

  static const String tfType = 'aws_vpclattice_target_group_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsVpclatticeTargetGroupAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpclatticeTargetGroupAttachment>`.
  RefTo<AwsVpclatticeTargetGroupAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target_group_identifier` attribute.
  TfRef<String> get targetGroupIdentifier =>
      TfRef.attribute<String>(this, 'target_group_identifier');
}
