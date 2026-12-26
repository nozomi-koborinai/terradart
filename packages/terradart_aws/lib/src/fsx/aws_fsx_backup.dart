// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../fsx/aws_fsx_ontap_volume.dart' show AwsFsxOntapVolume;

/// Sensitive field paths for `aws_fsx_backup`.
const Set<String> _awsFsxBackupSensitive = <String>{};

/// Factory wrapper for `aws_fsx_backup`.
final class AwsFsxBackup extends Resource {
  AwsFsxBackup(
    super.localName, {
    TfArg<String>? fileSystemId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    RefTo<AwsFsxOntapVolume>? volumeId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'file_system_id': ?fileSystemId,
           'region': ?region,
           'tags': ?tags,
           'volume_id': ?volumeId?.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_fsx_backup';

  @override
  Set<String> get sensitiveFields => _awsFsxBackupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsFsxBackup>`.
  RefTo<AwsFsxBackup> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `file_system_id` attribute.
  TfRef<String> get fileSystemId =>
      TfRef.attribute<String>(this, 'file_system_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `volume_id` attribute.
  TfRef<String> get volumeId => TfRef.attribute<String>(this, 'volume_id');
}
