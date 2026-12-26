// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_shield/cloudflare_api_shield_operation.dart'
    show CloudflareApiShieldOperation;
import '../api_shield/cloudflare_api_shield_operation_schema_validation_settings.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_api_shield_operation_schema_validation_settings`.
const Set<String>
_cloudflareApiShieldOperationSchemaValidationSettingsSensitive = <String>{};

/// Factory wrapper for `cloudflare_api_shield_operation_schema_validation_settings`.
///
/// Accepted Permissions
///
/// - `Account API Gateway` - `Account API Gateway Read` - `Domain API Gateway`
/// - `Domain API Gateway Read`
final class DataCloudflareApiShieldOperationSchemaValidationSettings
    extends Data {
  DataCloudflareApiShieldOperationSchemaValidationSettings(
    super.localName, {
    required RefTo<CloudflareApiShieldOperation> operationId,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'operation_id': operationId.encodeAs('id'),
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType =
      'cloudflare_api_shield_operation_schema_validation_settings';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareApiShieldOperationSchemaValidationSettingsSensitive;

  /// A reference to the `cloudflare_api_shield_operation_schema_validation_settings` this data source reads, for
  /// arguments typed `RefTo<CloudflareApiShieldOperationSchemaValidationSettings>`.
  RefTo<CloudflareApiShieldOperationSchemaValidationSettings> get ref =>
      refAs<CloudflareApiShieldOperationSchemaValidationSettings>();

  /// Reference to `mitigation_action` attribute.
  TfRef<String> get mitigationAction =>
      TfRef.attribute<String>(this, 'mitigation_action');

  /// Reference to `operation_id` attribute.
  TfRef<String> get operationId =>
      TfRef.attribute<String>(this, 'operation_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
