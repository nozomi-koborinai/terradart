// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dlp_settings.dart';

/// Sensitive field paths for `cloudflare_zero_trust_dlp_settings`.
const Set<String> _cloudflareZeroTrustDlpSettingsSensitive = <String>{};

/// Factory wrapper for `cloudflare_zero_trust_dlp_settings`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustDlpSettings extends Data {
  DataCloudflareZeroTrustDlpSettings(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_zero_trust_dlp_settings';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustDlpSettingsSensitive;

  /// A reference to the `cloudflare_zero_trust_dlp_settings` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDlpSettings>`.
  RefTo<CloudflareZeroTrustDlpSettings> get ref =>
      refAs<CloudflareZeroTrustDlpSettings>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ai_context_analysis` attribute.
  TfRef<bool> get aiContextAnalysis =>
      TfRef.attribute<bool>(this, 'ai_context_analysis');

  /// Reference to `ocr` attribute.
  TfRef<bool> get ocr => TfRef.attribute<bool>(this, 'ocr');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
