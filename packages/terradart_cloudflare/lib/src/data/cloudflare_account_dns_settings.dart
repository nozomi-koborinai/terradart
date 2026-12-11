// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../account/cloudflare_account_dns_settings.dart';

/// Sensitive field paths for `cloudflare_account_dns_settings`.
const Set<String> _cloudflareAccountDnsSettingsSensitive = <String>{};

/// Factory wrapper for `cloudflare_account_dns_settings`.
///
/// Accepted Permissions
///
/// - `Account DNS Settings Read` - `Account DNS Settings Write`
final class DataCloudflareAccountDnsSettings extends Data {
  DataCloudflareAccountDnsSettings(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_account_dns_settings';

  @override
  Set<String> get sensitiveFields => _cloudflareAccountDnsSettingsSensitive;

  /// A reference to the `cloudflare_account_dns_settings` this data source reads, for
  /// arguments typed `RefTo<CloudflareAccountDnsSettings>`.
  RefTo<CloudflareAccountDnsSettings> get ref =>
      refAs<CloudflareAccountDnsSettings>();

  /// Reference to `enforce_dns_only` attribute.
  TfRef<bool> get enforceDnsOnly =>
      TfRef.attribute<bool>(this, 'enforce_dns_only');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
