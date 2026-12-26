// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../flagship/cloudflare_flagship_app.dart' show CloudflareFlagshipApp;

/// Sensitive field paths for `cloudflare_flagship_flags`.
const Set<String> _cloudflareFlagshipFlagsSensitive = <String>{};

/// Factory wrapper for `cloudflare_flagship_flags`.
///
/// Accepted Permissions
///
/// - `Flagship Read`
final class DataCloudflareFlagshipFlags extends Data {
  DataCloudflareFlagshipFlags(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareFlagshipApp> appId,
    TfArg<num>? limit,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'app_id': appId.encodeAs('id'),
           'limit': ?limit,
           'max_items': ?maxItems,
         },
       );

  static const String tfType = 'cloudflare_flagship_flags';

  @override
  Set<String> get sensitiveFields => _cloudflareFlagshipFlagsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `limit` attribute.
  TfRef<num> get limit => TfRef.attribute<num>(this, 'limit');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
