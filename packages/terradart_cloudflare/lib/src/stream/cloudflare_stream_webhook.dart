// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_stream_webhook`.
const Set<String> _cloudflareStreamWebhookSensitive = <String>{'secret'};

/// Factory wrapper for `cloudflare_stream_webhook`.
///
/// Accepted Permissions
///
/// - `Stream Metadata Read` - `Stream Read` - `Stream Write`
final class CloudflareStreamWebhook extends Resource {
  static const String tfType = 'cloudflare_stream_webhook';

  CloudflareStreamWebhook(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? notificationUrl,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'notification_url': ?notificationUrl,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareStreamWebhookSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareStreamWebhook>`.
  RefTo<CloudflareStreamWebhook> get ref => RefTo.of(this);

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `notification_url` attribute.
  TfRef<String> get notificationUrl =>
      TfRef.attribute<String>(this, 'notification_url');
}
