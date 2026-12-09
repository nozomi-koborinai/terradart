// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_access_policies`.
const Set<String> _cloudflareZeroTrustAccessPoliciesSensitive = <String>{};

/// Factory wrapper for `cloudflare_zero_trust_access_policies`.
///
/// Accepted Permissions
///
/// - `Access: Apps and Policies Read` - `Access: Apps and Policies Write` -
/// `Access: Policies Read` - `Access: Policies Write` - `Individual Access
/// Policy Admin` - `Individual Access Policy Read` - `Zero Trust Read` - `Zero
/// Trust Write`
final class DataCloudflareZeroTrustAccessPolicies extends Data {
  static const String tfType = 'cloudflare_zero_trust_access_policies';

  DataCloudflareZeroTrustAccessPolicies(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessPoliciesSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
