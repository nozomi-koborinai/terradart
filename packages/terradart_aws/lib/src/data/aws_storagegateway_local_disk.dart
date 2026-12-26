// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storagegateway/aws_storagegateway_gateway.dart'
    show AwsStoragegatewayGateway;

/// Sensitive field paths for `aws_storagegateway_local_disk`.
const Set<String> _awsStoragegatewayLocalDiskSensitive = <String>{};

/// Factory wrapper for `aws_storagegateway_local_disk`.
final class DataAwsStoragegatewayLocalDisk extends Data {
  DataAwsStoragegatewayLocalDisk(
    super.localName, {
    TfArg<String>? diskNode,
    TfArg<String>? diskPath,
    required RefTo<AwsStoragegatewayGateway> gatewayArn,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'disk_node': ?diskNode,
           'disk_path': ?diskPath,
           'gateway_arn': gatewayArn.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_storagegateway_local_disk';

  @override
  Set<String> get sensitiveFields => _awsStoragegatewayLocalDiskSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `disk_id` attribute.
  TfRef<String> get diskId => TfRef.attribute<String>(this, 'disk_id');

  /// Reference to `disk_node` attribute.
  TfRef<String> get diskNode => TfRef.attribute<String>(this, 'disk_node');

  /// Reference to `disk_path` attribute.
  TfRef<String> get diskPath => TfRef.attribute<String>(this, 'disk_path');

  /// Reference to `gateway_arn` attribute.
  TfRef<String> get gatewayArn => TfRef.attribute<String>(this, 'gateway_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
