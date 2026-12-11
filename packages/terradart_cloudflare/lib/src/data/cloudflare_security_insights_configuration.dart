// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../security/cloudflare_security_insights_configuration.dart';

/// Sensitive field paths for `cloudflare_security_insights_configuration`.
const Set<String> _cloudflareSecurityInsightsConfigurationSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_security_insights_configuration`.
///
/// Account-level Security Insights configuration for enabling or disabling
/// scheduled security scans.
final class DataCloudflareSecurityInsightsConfiguration extends Data {
  DataCloudflareSecurityInsightsConfiguration(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_security_insights_configuration';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareSecurityInsightsConfigurationSensitive;

  /// A reference to the `cloudflare_security_insights_configuration` this data source reads, for
  /// arguments typed `RefTo<CloudflareSecurityInsightsConfiguration>`.
  RefTo<CloudflareSecurityInsightsConfiguration> get ref =>
      refAs<CloudflareSecurityInsightsConfiguration>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `scans_enabled` attribute.
  TfRef<bool> get scansEnabled => TfRef.attribute<bool>(this, 'scans_enabled');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
