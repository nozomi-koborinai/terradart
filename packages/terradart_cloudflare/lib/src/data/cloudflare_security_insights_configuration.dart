// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../security/cloudflare_security_insights_configuration.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_security_insights_configuration`.
const Set<String> _cloudflareSecurityInsightsConfigurationSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_security_insights_configuration`.
///
/// Account-level Security Insights configuration for enabling or disabling
/// scheduled security scans.
final class DataCloudflareSecurityInsightsConfiguration extends Data {
  static const String tfType = 'cloudflare_security_insights_configuration';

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

  @override
  Set<String> get sensitiveFields =>
      _cloudflareSecurityInsightsConfigurationSensitive;

  /// A reference to the `cloudflare_security_insights_configuration` this data source reads, for
  /// arguments typed `RefTo<CloudflareSecurityInsightsConfiguration>`.
  RefTo<CloudflareSecurityInsightsConfiguration> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `scans_enabled` attribute.
  TfRef<bool> get scansEnabled => TfRef.attribute<bool>(this, 'scans_enabled');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
