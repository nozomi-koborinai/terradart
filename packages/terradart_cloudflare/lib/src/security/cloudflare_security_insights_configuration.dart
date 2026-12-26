// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_security_insights_configuration`.
const Set<String> _cloudflareSecurityInsightsConfigurationSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_security_insights_configuration`.
///
/// Account-level Security Insights configuration for enabling or disabling
/// scheduled security scans.
///
/// Destroying this resource only drops it from Terraform state: the account
/// keeps its last [scansEnabled] value.
final class CloudflareSecurityInsightsConfiguration extends Resource {
  CloudflareSecurityInsightsConfiguration(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<bool> scansEnabled,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'scans_enabled': scansEnabled,
         },
       );

  static const String tfType = 'cloudflare_security_insights_configuration';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareSecurityInsightsConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareSecurityInsightsConfiguration>`.
  RefTo<CloudflareSecurityInsightsConfiguration> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `scans_enabled` attribute.
  TfRef<bool> get scansEnabled => TfRef.attribute<bool>(this, 'scans_enabled');
}
