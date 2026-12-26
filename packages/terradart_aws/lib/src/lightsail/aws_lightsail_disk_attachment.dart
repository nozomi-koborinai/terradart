// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_disk.dart' show AwsLightsailDisk;
import '../lightsail/aws_lightsail_instance.dart' show AwsLightsailInstance;

/// Sensitive field paths for `aws_lightsail_disk_attachment`.
const Set<String> _awsLightsailDiskAttachmentSensitive = <String>{};

/// Factory wrapper for `aws_lightsail_disk_attachment`.
final class AwsLightsailDiskAttachment extends Resource {
  AwsLightsailDiskAttachment(
    super.localName, {
    required RefTo<AwsLightsailDisk> diskName,
    required TfArg<String> diskPath,
    required RefTo<AwsLightsailInstance> instanceName,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'disk_name': diskName.encodeAs('name'),
           'disk_path': diskPath,
           'instance_name': instanceName.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_lightsail_disk_attachment';

  @override
  Set<String> get sensitiveFields => _awsLightsailDiskAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailDiskAttachment>`.
  RefTo<AwsLightsailDiskAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `disk_name` attribute.
  TfRef<String> get diskName => TfRef.attribute<String>(this, 'disk_name');

  /// Reference to `disk_path` attribute.
  TfRef<String> get diskPath => TfRef.attribute<String>(this, 'disk_path');

  /// Reference to `instance_name` attribute.
  TfRef<String> get instanceName =>
      TfRef.attribute<String>(this, 'instance_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
