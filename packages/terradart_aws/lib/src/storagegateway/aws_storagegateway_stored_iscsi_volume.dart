// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ebs_snapshot.dart' show AwsEbsSnapshot;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../storagegateway/aws_storagegateway_gateway.dart'
    show AwsStoragegatewayGateway;

/// Sensitive field paths for `aws_storagegateway_stored_iscsi_volume`.
const Set<String> _awsStoragegatewayStoredIscsiVolumeSensitive = <String>{};

/// Factory wrapper for `aws_storagegateway_stored_iscsi_volume`.
final class AwsStoragegatewayStoredIscsiVolume extends Resource {
  AwsStoragegatewayStoredIscsiVolume(
    super.localName, {
    required TfArg<String> diskId,
    required RefTo<AwsStoragegatewayGateway> gatewayArn,
    TfArg<bool>? kmsEncrypted,
    RefTo<AwsKmsKey>? kmsKey,
    required TfArg<String> networkInterfaceId,
    required TfArg<bool> preserveExistingData,
    TfArg<String>? region,
    RefTo<AwsEbsSnapshot>? snapshotId,
    TfArg<Map<String, String>>? tags,
    required TfArg<String> targetName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'disk_id': diskId,
           'gateway_arn': gatewayArn.encodeAs('arn'),
           'kms_encrypted': ?kmsEncrypted,
           'kms_key': ?kmsKey?.encodeAs('arn'),
           'network_interface_id': networkInterfaceId,
           'preserve_existing_data': preserveExistingData,
           'region': ?region,
           'snapshot_id': ?snapshotId?.encodeAs('id'),
           'tags': ?tags,
           'target_name': targetName,
         },
       );

  static const String tfType = 'aws_storagegateway_stored_iscsi_volume';

  @override
  Set<String> get sensitiveFields =>
      _awsStoragegatewayStoredIscsiVolumeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsStoragegatewayStoredIscsiVolume>`.
  RefTo<AwsStoragegatewayStoredIscsiVolume> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `chap_enabled` attribute.
  TfRef<bool> get chapEnabled => TfRef.attribute<bool>(this, 'chap_enabled');

  /// Reference to `lun_number` attribute.
  TfRef<num> get lunNumber => TfRef.attribute<num>(this, 'lun_number');

  /// Reference to `network_interface_port` attribute.
  TfRef<num> get networkInterfacePort =>
      TfRef.attribute<num>(this, 'network_interface_port');

  /// Reference to `target_arn` attribute.
  TfRef<String> get targetArn => TfRef.attribute<String>(this, 'target_arn');

  /// Reference to `volume_attachment_status` attribute.
  TfRef<String> get volumeAttachmentStatus =>
      TfRef.attribute<String>(this, 'volume_attachment_status');

  /// Reference to `volume_id` attribute.
  TfRef<String> get volumeId => TfRef.attribute<String>(this, 'volume_id');

  /// Reference to `volume_size_in_bytes` attribute.
  TfRef<num> get volumeSizeInBytes =>
      TfRef.attribute<num>(this, 'volume_size_in_bytes');

  /// Reference to `volume_status` attribute.
  TfRef<String> get volumeStatus =>
      TfRef.attribute<String>(this, 'volume_status');

  /// Reference to `volume_type` attribute.
  TfRef<String> get volumeType => TfRef.attribute<String>(this, 'volume_type');

  /// Reference to `disk_id` attribute.
  TfRef<String> get diskId => TfRef.attribute<String>(this, 'disk_id');

  /// Reference to `gateway_arn` attribute.
  TfRef<String> get gatewayArn => TfRef.attribute<String>(this, 'gateway_arn');

  /// Reference to `kms_encrypted` attribute.
  TfRef<bool> get kmsEncrypted => TfRef.attribute<bool>(this, 'kms_encrypted');

  /// Reference to `kms_key` attribute.
  TfRef<String> get kmsKey => TfRef.attribute<String>(this, 'kms_key');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');

  /// Reference to `preserve_existing_data` attribute.
  TfRef<bool> get preserveExistingData =>
      TfRef.attribute<bool>(this, 'preserve_existing_data');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `snapshot_id` attribute.
  TfRef<String> get snapshotId => TfRef.attribute<String>(this, 'snapshot_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_name` attribute.
  TfRef<String> get targetName => TfRef.attribute<String>(this, 'target_name');
}
