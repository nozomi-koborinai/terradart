// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../fsx/aws_fsx_windows_file_system.dart' show AwsFsxWindowsFileSystem;
import '../storagegateway/aws_storagegateway_gateway.dart'
    show AwsStoragegatewayGateway;

/// Sensitive field paths for `aws_storagegateway_file_system_association`.
const Set<String> _awsStoragegatewayFileSystemAssociationSensitive = <String>{
  'password',
};

/// Typed helper for the `cache_attributes` block of
/// `aws_storagegateway_file_system_association` (derived from provider schema).
@immutable
final class StoragegatewayFileSystemAssociationCacheAttributes {
  const StoragegatewayFileSystemAssociationCacheAttributes({
    this.cacheStaleTimeoutInSeconds,
  });

  final TfArg<num>? cacheStaleTimeoutInSeconds;

  @internal
  Map<String, Object?> encode() => {
    'cache_stale_timeout_in_seconds': ?cacheStaleTimeoutInSeconds?.toTfJson(),
  };
}

/// Factory wrapper for `aws_storagegateway_file_system_association`.
final class AwsStoragegatewayFileSystemAssociation extends Resource {
  AwsStoragegatewayFileSystemAssociation(
    super.localName, {
    TfArg<String>? auditDestinationArn,
    required RefTo<AwsStoragegatewayGateway> gatewayArn,
    required RefTo<AwsFsxWindowsFileSystem> locationArn,
    required Sensitive<String> password,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required TfArg<String> username,
    StoragegatewayFileSystemAssociationCacheAttributes? cacheAttributes,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'audit_destination_arn': ?auditDestinationArn,
           'gateway_arn': gatewayArn.encodeAs('arn'),
           'location_arn': locationArn.encodeAs('arn'),
           'password': password,
           'region': ?region,
           'tags': ?tags,
           'username': username,
           if (cacheAttributes != null)
             'cache_attributes': TfArg.literal(cacheAttributes.encode()),
         },
       );

  static const String tfType = 'aws_storagegateway_file_system_association';

  @override
  Set<String> get sensitiveFields =>
      _awsStoragegatewayFileSystemAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsStoragegatewayFileSystemAssociation>`.
  RefTo<AwsStoragegatewayFileSystemAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `audit_destination_arn` attribute.
  TfRef<String> get auditDestinationArn =>
      TfRef.attribute<String>(this, 'audit_destination_arn');

  /// Reference to `gateway_arn` attribute.
  TfRef<String> get gatewayArn => TfRef.attribute<String>(this, 'gateway_arn');

  /// Reference to `location_arn` attribute.
  TfRef<String> get locationArn =>
      TfRef.attribute<String>(this, 'location_arn');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');
}
