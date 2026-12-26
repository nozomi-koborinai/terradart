// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../storagegateway/aws_storagegateway_gateway.dart'
    show AwsStoragegatewayGateway;

/// Sensitive field paths for `aws_storagegateway_nfs_file_share`.
const Set<String> _awsStoragegatewayNfsFileShareSensitive = <String>{};

/// Storagegateway Nfs File Share Default Storage enum for `default_storage_class`.
extension type const StoragegatewayNfsFileShareDefaultStorageClass._(
  TfArg<String> _
)
    implements TfArg<String> {
  StoragegatewayNfsFileShareDefaultStorageClass.variable(String name)
    : this._(TfArg.variable(name));
  StoragegatewayNfsFileShareDefaultStorageClass.expression(String template)
    : this._(TfArg.expression(template));
  const StoragegatewayNfsFileShareDefaultStorageClass.arg(TfArg<String> arg)
    : this._(arg);

  static const s3IntelligentTiering =
      StoragegatewayNfsFileShareDefaultStorageClass._(
        TfArgLiteral('S3_INTELLIGENT_TIERING'),
      );
  static const s3OnezoneIa = StoragegatewayNfsFileShareDefaultStorageClass._(
    TfArgLiteral('S3_ONEZONE_IA'),
  );
  static const s3Standard = StoragegatewayNfsFileShareDefaultStorageClass._(
    TfArgLiteral('S3_STANDARD'),
  );
  static const s3StandardIa = StoragegatewayNfsFileShareDefaultStorageClass._(
    TfArgLiteral('S3_STANDARD_IA'),
  );

  static const List<StoragegatewayNfsFileShareDefaultStorageClass> values = [
    s3IntelligentTiering,
    s3OnezoneIa,
    s3Standard,
    s3StandardIa,
  ];
}

/// Storagegateway Nfs File Share Object enum for `object_acl`.
extension type const StoragegatewayNfsFileShareObjectAcl._(TfArg<String> _)
    implements TfArg<String> {
  StoragegatewayNfsFileShareObjectAcl.variable(String name)
    : this._(TfArg.variable(name));
  StoragegatewayNfsFileShareObjectAcl.expression(String template)
    : this._(TfArg.expression(template));
  const StoragegatewayNfsFileShareObjectAcl.arg(TfArg<String> arg)
    : this._(arg);

  static const private = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('private'),
  );
  static const publicRead = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('public-read'),
  );
  static const publicReadWrite = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('public-read-write'),
  );
  static const authenticatedRead = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('authenticated-read'),
  );
  static const bucketOwnerRead = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('bucket-owner-read'),
  );
  static const bucketOwnerFullControl = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('bucket-owner-full-control'),
  );
  static const awsExecRead = StoragegatewayNfsFileShareObjectAcl._(
    TfArgLiteral('aws-exec-read'),
  );

  static const List<StoragegatewayNfsFileShareObjectAcl> values = [
    private,
    publicRead,
    publicReadWrite,
    authenticatedRead,
    bucketOwnerRead,
    bucketOwnerFullControl,
    awsExecRead,
  ];
}

/// Storagegateway Nfs File Share enum for `squash`.
extension type const StoragegatewayNfsFileShareSquash._(TfArg<String> _)
    implements TfArg<String> {
  StoragegatewayNfsFileShareSquash.variable(String name)
    : this._(TfArg.variable(name));
  StoragegatewayNfsFileShareSquash.expression(String template)
    : this._(TfArg.expression(template));
  const StoragegatewayNfsFileShareSquash.arg(TfArg<String> arg) : this._(arg);

  static const allsquash = StoragegatewayNfsFileShareSquash._(
    TfArgLiteral('AllSquash'),
  );
  static const nosquash = StoragegatewayNfsFileShareSquash._(
    TfArgLiteral('NoSquash'),
  );
  static const rootsquash = StoragegatewayNfsFileShareSquash._(
    TfArgLiteral('RootSquash'),
  );

  static const List<StoragegatewayNfsFileShareSquash> values = [
    allsquash,
    nosquash,
    rootsquash,
  ];
}

/// Typed helper for the `cache_attributes` block of
/// `aws_storagegateway_nfs_file_share` (derived from provider schema).
@immutable
final class StoragegatewayNfsFileShareCacheAttributes {
  const StoragegatewayNfsFileShareCacheAttributes({
    this.cacheStaleTimeoutInSeconds,
  });

  final TfArg<num>? cacheStaleTimeoutInSeconds;

  @internal
  Map<String, Object?> encode() => {
    'cache_stale_timeout_in_seconds': ?cacheStaleTimeoutInSeconds?.toTfJson(),
  };
}

/// Typed helper for the `nfs_file_share_defaults` block of
/// `aws_storagegateway_nfs_file_share` (derived from provider schema).
@immutable
final class StoragegatewayNfsFileShareDefaults {
  const StoragegatewayNfsFileShareDefaults({
    this.directoryMode,
    this.fileMode,
    this.groupId,
    this.ownerId,
  });

  final TfArg<String>? directoryMode;

  final TfArg<String>? fileMode;

  final TfArg<String>? groupId;

  final TfArg<String>? ownerId;

  @internal
  Map<String, Object?> encode() => {
    'directory_mode': ?directoryMode?.toTfJson(),
    'file_mode': ?fileMode?.toTfJson(),
    'group_id': ?groupId?.toTfJson(),
    'owner_id': ?ownerId?.toTfJson(),
  };
}

/// Factory wrapper for `aws_storagegateway_nfs_file_share`.
final class AwsStoragegatewayNfsFileShare extends Resource {
  AwsStoragegatewayNfsFileShare(
    super.localName, {
    TfArg<String>? auditDestinationArn,
    TfArg<String>? bucketRegion,
    required TfArg<List<String>> clientList,
    StoragegatewayNfsFileShareDefaultStorageClass? defaultStorageClass,
    TfArg<String>? fileShareName,
    required RefTo<AwsStoragegatewayGateway> gatewayArn,
    TfArg<bool>? guessMimeTypeEnabled,
    TfArg<bool>? kmsEncrypted,
    RefTo<AwsKmsKey>? kmsKeyArn,
    required TfArg<String> locationArn,
    TfArg<String>? notificationPolicy,
    StoragegatewayNfsFileShareObjectAcl? objectAcl,
    TfArg<bool>? readOnly,
    TfArg<String>? region,
    TfArg<bool>? requesterPays,
    required RefTo<AwsIamRole> roleArn,
    StoragegatewayNfsFileShareSquash? squash,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? vpcEndpointDnsName,
    StoragegatewayNfsFileShareCacheAttributes? cacheAttributes,
    StoragegatewayNfsFileShareDefaults? nfsFileShareDefaults,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'audit_destination_arn': ?auditDestinationArn,
           'bucket_region': ?bucketRegion,
           'client_list': clientList,
           'default_storage_class': ?defaultStorageClass,
           'file_share_name': ?fileShareName,
           'gateway_arn': gatewayArn.encodeAs('arn'),
           'guess_mime_type_enabled': ?guessMimeTypeEnabled,
           'kms_encrypted': ?kmsEncrypted,
           'kms_key_arn': ?kmsKeyArn?.encodeAs('arn'),
           'location_arn': locationArn,
           'notification_policy': ?notificationPolicy,
           'object_acl': ?objectAcl,
           'read_only': ?readOnly,
           'region': ?region,
           'requester_pays': ?requesterPays,
           'role_arn': roleArn.encodeAs('arn'),
           'squash': ?squash,
           'tags': ?tags,
           'vpc_endpoint_dns_name': ?vpcEndpointDnsName,
           if (cacheAttributes != null)
             'cache_attributes': TfArg.literal(cacheAttributes.encode()),
           if (nfsFileShareDefaults != null)
             'nfs_file_share_defaults': TfArg.literal(
               nfsFileShareDefaults.encode(),
             ),
         },
       );

  static const String tfType = 'aws_storagegateway_nfs_file_share';

  @override
  Set<String> get sensitiveFields => _awsStoragegatewayNfsFileShareSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsStoragegatewayNfsFileShare>`.
  RefTo<AwsStoragegatewayNfsFileShare> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `fileshare_id` attribute.
  TfRef<String> get fileshareId =>
      TfRef.attribute<String>(this, 'fileshare_id');

  /// Reference to `path` attribute.
  TfRef<String> get path => TfRef.attribute<String>(this, 'path');

  /// Reference to `audit_destination_arn` attribute.
  TfRef<String> get auditDestinationArn =>
      TfRef.attribute<String>(this, 'audit_destination_arn');

  /// Reference to `bucket_region` attribute.
  TfRef<String> get bucketRegion =>
      TfRef.attribute<String>(this, 'bucket_region');

  /// Reference to `client_list` attribute.
  TfRef<List<String>> get clientList =>
      TfRef.attribute<List<String>>(this, 'client_list');

  /// Reference to `default_storage_class` attribute.
  TfRef<String> get defaultStorageClass =>
      TfRef.attribute<String>(this, 'default_storage_class');

  /// Reference to `file_share_name` attribute.
  TfRef<String> get fileShareName =>
      TfRef.attribute<String>(this, 'file_share_name');

  /// Reference to `gateway_arn` attribute.
  TfRef<String> get gatewayArn => TfRef.attribute<String>(this, 'gateway_arn');

  /// Reference to `guess_mime_type_enabled` attribute.
  TfRef<bool> get guessMimeTypeEnabled =>
      TfRef.attribute<bool>(this, 'guess_mime_type_enabled');

  /// Reference to `kms_encrypted` attribute.
  TfRef<bool> get kmsEncrypted => TfRef.attribute<bool>(this, 'kms_encrypted');

  /// Reference to `kms_key_arn` attribute.
  TfRef<String> get kmsKeyArn => TfRef.attribute<String>(this, 'kms_key_arn');

  /// Reference to `location_arn` attribute.
  TfRef<String> get locationArn =>
      TfRef.attribute<String>(this, 'location_arn');

  /// Reference to `notification_policy` attribute.
  TfRef<String> get notificationPolicy =>
      TfRef.attribute<String>(this, 'notification_policy');

  /// Reference to `object_acl` attribute.
  TfRef<String> get objectAcl => TfRef.attribute<String>(this, 'object_acl');

  /// Reference to `read_only` attribute.
  TfRef<bool> get readOnly => TfRef.attribute<bool>(this, 'read_only');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `requester_pays` attribute.
  TfRef<bool> get requesterPays =>
      TfRef.attribute<bool>(this, 'requester_pays');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `squash` attribute.
  TfRef<String> get squash => TfRef.attribute<String>(this, 'squash');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vpc_endpoint_dns_name` attribute.
  TfRef<String> get vpcEndpointDnsName =>
      TfRef.attribute<String>(this, 'vpc_endpoint_dns_name');
}
