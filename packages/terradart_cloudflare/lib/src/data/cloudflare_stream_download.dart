// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../stream/cloudflare_stream_download.dart';

/// Sensitive field paths for `cloudflare_stream_download`.
const Set<String> _cloudflareStreamDownloadSensitive = <String>{};

/// Factory wrapper for `cloudflare_stream_download`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Stream Metadata Read` - `Stream Read` -
/// `Stream Write`
final class DataCloudflareStreamDownload extends Data {
  DataCloudflareStreamDownload(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> identifier,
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

  static const String tfType = 'cloudflare_stream_download';

  @override
  Set<String> get sensitiveFields => _cloudflareStreamDownloadSensitive;

  /// A reference to the `cloudflare_stream_download` this data source reads, for
  /// arguments typed `RefTo<CloudflareStreamDownload>`.
  RefTo<CloudflareStreamDownload> get ref => refAs<CloudflareStreamDownload>();

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');
}
