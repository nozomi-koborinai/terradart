// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_instance.dart' show AwsLightsailInstance;
import '../lightsail/aws_lightsail_lb.dart' show AwsLightsailLb;

/// Sensitive field paths for `aws_lightsail_lb_attachment`.
const Set<String> _awsLightsailLbAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_lightsail_lb_attachment`.
final class AwsLightsailLbAttachment extends Resource {
  AwsLightsailLbAttachment(
    super.localName, {
    required RefTo<AwsLightsailInstance> instanceName,
    required RefTo<AwsLightsailLb> lbName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_name': instanceName.encodeAs('name'),
           'lb_name': lbName.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_lightsail_lb_attachment';

  @override
  Set<String> get sensitiveFields => _awsLightsailLbAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailLbAttachment>`.
  RefTo<AwsLightsailLbAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_name` attribute.
  TfRef<String> get instanceName =>
      TfRef.attribute<String>(this, 'instance_name');

  /// Reference to `lb_name` attribute.
  TfRef<String> get lbName => TfRef.attribute<String>(this, 'lb_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
