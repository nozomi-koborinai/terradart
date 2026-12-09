// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_page_assets`.
const Set<String> _cloudflareCustomPageAssetsSensitive = <String>{};

/// Factory wrapper for `cloudflare_custom_page_assets`.
///
/// Accepted Permissions
///
/// - `Account Custom Asset Read` - `Account Custom Asset Write` - `Account
/// Custom Error Rules Read` - `Account Custom Error Rules Write` - `Account
/// Custom Pages Read` - `Account Custom Pages Write`
final class DataCloudflareCustomPageAssets extends Data {
  static const String tfType = 'cloudflare_custom_page_assets';

  DataCloudflareCustomPageAssets(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareCustomPageAssetsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
