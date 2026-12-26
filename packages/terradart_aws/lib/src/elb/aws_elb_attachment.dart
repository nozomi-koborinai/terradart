// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_instance.dart' show AwsInstance;
import '../elb/aws_elb.dart' show AwsElb;

/// Sensitive field paths for `aws_elb_attachment`.
const Set<String> _awsElbAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_elb_attachment`.
final class AwsElbAttachment extends Resource {
  AwsElbAttachment(
    super.localName, {
    required RefTo<AwsElb> elb,
    required RefTo<AwsInstance> instance,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'elb': elb.encodeAs('id'),
           'instance': instance.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_elb_attachment';

  @override
  Set<String> get sensitiveFields => _awsElbAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsElbAttachment>`.
  RefTo<AwsElbAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `elb` attribute.
  TfRef<String> get elb => TfRef.attribute<String>(this, 'elb');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
