// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../account/cloudflare_api_token.dart' show CloudflareApiToken;

/// Sensitive field paths for `cloudflare_ai_search_token`.
const Set<String> _cloudflareAiSearchTokenSensitive = <String>{'cf_api_key'};

/// Factory wrapper for `cloudflare_ai_search_token`.
///
/// Accepted Permissions
///
/// - `AI Search Metadata Read` - `AI Search Read` - `AI Search Write` - `Auto
/// Rag Read` - `Auto Rag Write`
final class CloudflareAiSearchToken extends Resource {
  CloudflareAiSearchToken(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareApiToken> cfApiId,
    required Sensitive<String> cfApiKey,
    TfArg<bool>? legacy,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'cf_api_id': cfApiId.encodeAs('id'),
           'cf_api_key': cfApiKey,
           'legacy': ?legacy,
           'name': name,
         },
       );

  static const String tfType = 'cloudflare_ai_search_token';

  @override
  Set<String> get sensitiveFields => _cloudflareAiSearchTokenSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareAiSearchToken>`.
  RefTo<CloudflareAiSearchToken> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `cf_api_id` attribute.
  TfRef<String> get cfApiId => TfRef.attribute<String>(this, 'cf_api_id');

  /// Reference to `cf_api_key` attribute.
  TfRef<String> get cfApiKey => TfRef.attribute<String>(this, 'cf_api_key');

  /// Reference to `legacy` attribute.
  TfRef<bool> get legacy => TfRef.attribute<bool>(this, 'legacy');
}
