// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_stream_caption_language`.
const Set<String> _cloudflareStreamCaptionLanguageSensitive = <String>{};

/// Factory wrapper for `cloudflare_stream_caption_language`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Stream Metadata Read` - `Stream Read` -
/// `Stream Write`
final class CloudflareStreamCaptionLanguage extends Resource {
  static const String tfType = 'cloudflare_stream_caption_language';

  CloudflareStreamCaptionLanguage(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? file,
    required TfArg<String> identifier,
    required TfArg<String> language,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'file': ?file,
           'identifier': identifier,
           'language': language,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareStreamCaptionLanguageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareStreamCaptionLanguage>`.
  RefTo<CloudflareStreamCaptionLanguage> get ref => RefTo.of(this);

  /// Reference to `generated` attribute.
  TfRef<bool> get generated => TfRef.attribute<bool>(this, 'generated');

  /// Reference to `label` attribute.
  TfRef<String> get label => TfRef.attribute<String>(this, 'label');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `file` attribute.
  TfRef<String> get file => TfRef.attribute<String>(this, 'file');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');

  /// Reference to `language` attribute.
  TfRef<String> get language => TfRef.attribute<String>(this, 'language');
}
