// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../security/cloudflare_waf_payload_logging_key.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_waf_payload_logging_key`.
const Set<String> _cloudflareWafPayloadLoggingKeySensitive = <String>{};

/// Factory wrapper for `cloudflare_waf_payload_logging_key`.
final class DataCloudflareWafPayloadLoggingKey extends Data {
  DataCloudflareWafPayloadLoggingKey(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_waf_payload_logging_key';

  @override
  Set<String> get sensitiveFields => _cloudflareWafPayloadLoggingKeySensitive;

  /// A reference to the `cloudflare_waf_payload_logging_key` this data source reads, for
  /// arguments typed `RefTo<CloudflareWafPayloadLoggingKey>`.
  RefTo<CloudflareWafPayloadLoggingKey> get ref =>
      refAs<CloudflareWafPayloadLoggingKey>();

  /// Reference to `public_key` attribute.
  TfRef<String> get publicKey => TfRef.attribute<String>(this, 'public_key');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
