// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storagegateway/aws_storagegateway_gateway.dart'
    show AwsStoragegatewayGateway;

/// Sensitive field paths for `aws_storagegateway_working_storage`.
const Set<String> _awsStoragegatewayWorkingStorageSensitive = <String>{};

/// Factory wrapper for `aws_storagegateway_working_storage`.
final class AwsStoragegatewayWorkingStorage extends Resource {
  AwsStoragegatewayWorkingStorage(
    super.localName, {
    required TfArg<String> diskId,
    required RefTo<AwsStoragegatewayGateway> gatewayArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'disk_id': diskId,
           'gateway_arn': gatewayArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_storagegateway_working_storage';

  @override
  Set<String> get sensitiveFields => _awsStoragegatewayWorkingStorageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsStoragegatewayWorkingStorage>`.
  RefTo<AwsStoragegatewayWorkingStorage> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `disk_id` attribute.
  TfRef<String> get diskId => TfRef.attribute<String>(this, 'disk_id');

  /// Reference to `gateway_arn` attribute.
  TfRef<String> get gatewayArn => TfRef.attribute<String>(this, 'gateway_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
