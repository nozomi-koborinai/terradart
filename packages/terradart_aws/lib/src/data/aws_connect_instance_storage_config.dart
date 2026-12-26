// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_instance_storage_config.dart';

/// Sensitive field paths for `aws_connect_instance_storage_config`.
const Set<String> _awsConnectInstanceStorageConfigSensitive = <String>{};

/// Factory wrapper for `aws_connect_instance_storage_config`.
final class DataAwsConnectInstanceStorageConfig extends Data {
  DataAwsConnectInstanceStorageConfig(
    super.localName, {
    required TfArg<String> associationId,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    required TfArg<String> resourceType,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'association_id': associationId,
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
           'resource_type': resourceType,
         },
       );

  static const String tfType = 'aws_connect_instance_storage_config';

  @override
  Set<String> get sensitiveFields => _awsConnectInstanceStorageConfigSensitive;

  /// A reference to the `aws_connect_instance_storage_config` this data source reads, for
  /// arguments typed `RefTo<AwsConnectInstanceStorageConfig>`.
  RefTo<AwsConnectInstanceStorageConfig> get ref =>
      refAs<AwsConnectInstanceStorageConfig>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `storage_config` attribute.
  TfRef<List<Map<String, Object?>>> get storageConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'storage_config');

  /// Reference to `association_id` attribute.
  TfRef<String> get associationId =>
      TfRef.attribute<String>(this, 'association_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');
}
