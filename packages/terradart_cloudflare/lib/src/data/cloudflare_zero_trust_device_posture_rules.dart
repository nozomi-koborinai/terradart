// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_device_posture_rules`.
const Set<String> _cloudflareZeroTrustDevicePostureRulesSensitive = <String>{};

/// Factory wrapper for `cloudflare_zero_trust_device_posture_rules`.
final class DataCloudflareZeroTrustDevicePostureRules extends Data {
  DataCloudflareZeroTrustDevicePostureRules(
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

  static const String tfType = 'cloudflare_zero_trust_device_posture_rules';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDevicePostureRulesSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
