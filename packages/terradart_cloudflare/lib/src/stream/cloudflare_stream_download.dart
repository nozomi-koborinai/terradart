// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_stream_download`.
const Set<String> _cloudflareStreamDownloadSensitive = <String>{};

/// Factory wrapper for `cloudflare_stream_download`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Stream Metadata Read` - `Stream Read` -
/// `Stream Write`
final class CloudflareStreamDownload extends Resource {
  static const String tfType = 'cloudflare_stream_download';

  CloudflareStreamDownload(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> identifier,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'identifier': identifier,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareStreamDownloadSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareStreamDownload>`.
  RefTo<CloudflareStreamDownload> get ref => RefTo.of(this);

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');
}
