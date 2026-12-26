// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_gateway.dart' show CloudflareAiGateway;
import '../ai/cloudflare_ai_gateway_dynamic_routing.dart';

/// Sensitive field paths for `cloudflare_ai_gateway_dynamic_routing`.
const Set<String> _cloudflareAiGatewayDynamicRoutingSensitive = <String>{};

/// Factory wrapper for `cloudflare_ai_gateway_dynamic_routing`.
///
/// Accepted Permissions
///
/// - `AI Gateway Metadata Read` - `AI Gateway Read` - `AI Gateway Write` - `AI
/// Search Index Engine` - `Auto Rag Write Run Engine`
final class DataCloudflareAiGatewayDynamicRouting extends Data {
  DataCloudflareAiGatewayDynamicRouting(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required RefTo<CloudflareAiGateway> gatewayId,
    required TfArg<String> id,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'gateway_id': gatewayId.encodeAs('id'),
           'id': id,
         },
       );

  static const String tfType = 'cloudflare_ai_gateway_dynamic_routing';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareAiGatewayDynamicRoutingSensitive;

  /// A reference to the `cloudflare_ai_gateway_dynamic_routing` this data source reads, for
  /// arguments typed `RefTo<CloudflareAiGatewayDynamicRouting>`.
  RefTo<CloudflareAiGatewayDynamicRouting> get ref =>
      refAs<CloudflareAiGatewayDynamicRouting>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `gateway_id` attribute.
  TfRef<String> get gatewayId => TfRef.attribute<String>(this, 'gateway_id');
}
