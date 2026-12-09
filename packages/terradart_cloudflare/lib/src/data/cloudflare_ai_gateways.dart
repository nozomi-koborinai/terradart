// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_ai_gateways`.
const Set<String> _cloudflareAiGatewaysSensitive = <String>{};

/// Factory wrapper for `cloudflare_ai_gateways`.
///
/// Accepted Permissions
///
/// - `AI Gateway Metadata Read` - `AI Gateway Read` - `AI Gateway Write` - `AI
/// Search Index Engine` - `Auto Rag Write Run Engine`
final class DataCloudflareAiGateways extends Data {
  static const String tfType = 'cloudflare_ai_gateways';

  DataCloudflareAiGateways(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    TfArg<String>? search,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
           'search': ?search,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareAiGatewaysSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `search` attribute.
  TfRef<String> get search => TfRef.attribute<String>(this, 'search');
}
