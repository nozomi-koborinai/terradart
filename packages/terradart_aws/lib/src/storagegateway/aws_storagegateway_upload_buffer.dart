// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../storagegateway/aws_storagegateway_gateway.dart'
    show AwsStoragegatewayGateway;

/// Sensitive field paths for `aws_storagegateway_upload_buffer`.
const Set<String> _awsStoragegatewayUploadBufferSensitive = <String>{};

/// Exactly one of `disk_id`, `disk_path` on `aws_storagegateway_upload_buffer`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.diskId(...)`.
sealed class StoragegatewayUploadBufferDisk {
  const StoragegatewayUploadBufferDisk();

  /// Sets `disk_id`.
  const factory StoragegatewayUploadBufferDisk.diskId(TfArg<String> diskId) =
      StoragegatewayUploadBufferDiskId;

  /// Sets `disk_path`.
  const factory StoragegatewayUploadBufferDisk.diskPath(
    TfArg<String> diskPath,
  ) = StoragegatewayUploadBufferDiskPath;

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

/// The [StoragegatewayUploadBufferDisk.diskId] choice: sets `disk_id`.
final class StoragegatewayUploadBufferDiskId
    extends StoragegatewayUploadBufferDisk {
  const StoragegatewayUploadBufferDiskId(this.diskId);

  final TfArg<String> diskId;

  @internal
  @override
  String get blockKey => 'disk_id';

  @internal
  @override
  Map<String, Object?> encode() => {'disk_id': diskId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'disk_id': diskId};
}

/// The [StoragegatewayUploadBufferDisk.diskPath] choice: sets `disk_path`.
final class StoragegatewayUploadBufferDiskPath
    extends StoragegatewayUploadBufferDisk {
  const StoragegatewayUploadBufferDiskPath(this.diskPath);

  final TfArg<String> diskPath;

  @internal
  @override
  String get blockKey => 'disk_path';

  @internal
  @override
  Map<String, Object?> encode() => {'disk_path': diskPath.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'disk_path': diskPath};
}

/// Factory wrapper for `aws_storagegateway_upload_buffer`.
final class AwsStoragegatewayUploadBuffer extends Resource {
  AwsStoragegatewayUploadBuffer(
    super.localName, {
    required StoragegatewayUploadBufferDisk disk,
    required RefTo<AwsStoragegatewayGateway> gatewayArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...disk.argMap,
           'gateway_arn': gatewayArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_storagegateway_upload_buffer';

  @override
  Set<String> get sensitiveFields => _awsStoragegatewayUploadBufferSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsStoragegatewayUploadBuffer>`.
  RefTo<AwsStoragegatewayUploadBuffer> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `disk_id` attribute.
  TfRef<String> get diskId => TfRef.attribute<String>(this, 'disk_id');

  /// Reference to `disk_path` attribute.
  TfRef<String> get diskPath => TfRef.attribute<String>(this, 'disk_path');

  /// Reference to `gateway_arn` attribute.
  TfRef<String> get gatewayArn => TfRef.attribute<String>(this, 'gateway_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
