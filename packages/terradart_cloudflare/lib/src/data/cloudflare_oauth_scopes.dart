// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `cloudflare_oauth_scopes`.
const Set<String> _cloudflareOauthScopesSensitive = <String>{};

/// Factory wrapper for `cloudflare_oauth_scopes`.
final class DataCloudflareOauthScopes extends Data {
  DataCloudflareOauthScopes(
    super.localName, {
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'max_items': ?maxItems});

  static const String tfType = 'cloudflare_oauth_scopes';

  @override
  Set<String> get sensitiveFields => _cloudflareOauthScopesSensitive;

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
