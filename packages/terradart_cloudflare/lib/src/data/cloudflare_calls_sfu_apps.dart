// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_calls_sfu_apps`.
const Set<String> _cloudflareCallsSfuAppsSensitive = <String>{};

/// Factory wrapper for `cloudflare_calls_sfu_apps`.
///
/// Accepted Permissions
///
/// - `Calls Read` - `Calls Write` - `Realtime` - `Realtime Admin` - `Realtime
/// Read`
final class DataCloudflareCallsSfuApps extends Data {
  static const String tfType = 'cloudflare_calls_sfu_apps';

  DataCloudflareCallsSfuApps(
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
  Set<String> get sensitiveFields => _cloudflareCallsSfuAppsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
