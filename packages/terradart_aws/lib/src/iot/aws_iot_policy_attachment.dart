// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iot/aws_iot_policy.dart' show AwsIotPolicy;

/// Sensitive field paths for `aws_iot_policy_attachment`.
const Set<String> _awsIotPolicyAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_iot_policy_attachment`.
final class AwsIotPolicyAttachment extends Resource {
  AwsIotPolicyAttachment(
    super.localName, {
    required RefTo<AwsIotPolicy> policy,
    TfArg<String>? region,
    required TfArg<String> target,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': policy.encodeAs('name'),
           'region': ?region,
           'target': target,
         },
       );

  static const String tfType = 'aws_iot_policy_attachment';

  @override
  Set<String> get sensitiveFields => _awsIotPolicyAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIotPolicyAttachment>`.
  RefTo<AwsIotPolicyAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target` attribute.
  TfRef<String> get target => TfRef.attribute<String>(this, 'target');
}
