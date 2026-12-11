// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_risk_behavior.dart';

/// Sensitive field paths for `cloudflare_zero_trust_risk_behavior`.
const Set<String> _cloudflareZeroTrustRiskBehaviorSensitive = <String>{};

/// Factory wrapper for `cloudflare_zero_trust_risk_behavior`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustRiskBehavior extends Data {
  DataCloudflareZeroTrustRiskBehavior(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_zero_trust_risk_behavior';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustRiskBehaviorSensitive;

  /// A reference to the `cloudflare_zero_trust_risk_behavior` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustRiskBehavior>`.
  RefTo<CloudflareZeroTrustRiskBehavior> get ref =>
      refAs<CloudflareZeroTrustRiskBehavior>();

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
