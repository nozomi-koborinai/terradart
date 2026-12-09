// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_waf_payload_logging_key`.
const Set<String> _cloudflareWafPayloadLoggingKeySensitive = <String>{};

/// Factory wrapper for `cloudflare_waf_payload_logging_key`.
final class CloudflareWafPayloadLoggingKey extends Resource {
  static const String tfType = 'cloudflare_waf_payload_logging_key';

  CloudflareWafPayloadLoggingKey(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required TfArg<String> publicKey,
    RefTo<CloudflareZone>? zoneId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'public_key': publicKey,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareWafPayloadLoggingKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareWafPayloadLoggingKey>`.
  RefTo<CloudflareWafPayloadLoggingKey> get ref => RefTo.of(this);

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `public_key` attribute.
  TfRef<String> get publicKey => TfRef.attribute<String>(this, 'public_key');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
