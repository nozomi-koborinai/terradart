// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../stream/cloudflare_stream_audio_track.dart';

/// Sensitive field paths for `cloudflare_stream_audio_track`.
const Set<String> _cloudflareStreamAudioTrackSensitive = <String>{};

/// Factory wrapper for `cloudflare_stream_audio_track`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Stream Metadata Read` - `Stream Read` -
/// `Stream Write`
final class DataCloudflareStreamAudioTrack extends Data {
  DataCloudflareStreamAudioTrack(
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

  static const String tfType = 'cloudflare_stream_audio_track';

  @override
  Set<String> get sensitiveFields => _cloudflareStreamAudioTrackSensitive;

  /// A reference to the `cloudflare_stream_audio_track` this data source reads, for
  /// arguments typed `RefTo<CloudflareStreamAudioTrack>`.
  RefTo<CloudflareStreamAudioTrack> get ref =>
      refAs<CloudflareStreamAudioTrack>();

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `identifier` attribute.
  TfRef<String> get identifier => TfRef.attribute<String>(this, 'identifier');
}
