// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_streams`.
const Set<String> _cloudflareStreamsSensitive = <String>{};

/// Data Streams enum for `status`.
extension type const DataStreamsStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataStreamsStatus.variable(String name) : this._(TfArg.variable(name));
  DataStreamsStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataStreamsStatus.arg(TfArg<String> arg) : this._(arg);

  static const pendingupload = DataStreamsStatus._(
    TfArgLiteral('pendingupload'),
  );
  static const downloading = DataStreamsStatus._(TfArgLiteral('downloading'));
  static const queued = DataStreamsStatus._(TfArgLiteral('queued'));
  static const inprogress = DataStreamsStatus._(TfArgLiteral('inprogress'));
  static const ready = DataStreamsStatus._(TfArgLiteral('ready'));
  static const error = DataStreamsStatus._(TfArgLiteral('error'));
  static const liveInprogress = DataStreamsStatus._(
    TfArgLiteral('live-inprogress'),
  );

  static const List<DataStreamsStatus> values = [
    pendingupload,
    downloading,
    queued,
    inprogress,
    ready,
    error,
    liveInprogress,
  ];
}

/// Factory wrapper for `cloudflare_streams`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Stream Metadata Read` - `Stream Read` -
/// `Stream Write`
final class DataCloudflareStreams extends Data {
  DataCloudflareStreams(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? after,
    TfArg<bool>? asc,
    TfArg<String>? before,
    TfArg<String>? creator,
    TfArg<String>? end,
    TfArg<String>? id,
    TfArg<bool>? includeCounts,
    TfArg<num>? limit,
    TfArg<String>? liveInputId,
    TfArg<num>? maxItems,
    TfArg<String>? name,
    TfArg<String>? search,
    TfArg<String>? start,
    DataStreamsStatus? status,
    TfArg<String>? type,
    TfArg<String>? videoName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'after': ?after,
           'asc': ?asc,
           'before': ?before,
           'creator': ?creator,
           'end': ?end,
           'id': ?id,
           'include_counts': ?includeCounts,
           'limit': ?limit,
           'live_input_id': ?liveInputId,
           'max_items': ?maxItems,
           'name': ?name,
           'search': ?search,
           'start': ?start,
           'status': ?status,
           'type': ?type,
           'video_name': ?videoName,
         },
       );

  static const String tfType = 'cloudflare_streams';

  @override
  Set<String> get sensitiveFields => _cloudflareStreamsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `after` attribute.
  TfRef<String> get after => TfRef.attribute<String>(this, 'after');

  /// Reference to `asc` attribute.
  TfRef<bool> get asc => TfRef.attribute<bool>(this, 'asc');

  /// Reference to `before` attribute.
  TfRef<String> get before => TfRef.attribute<String>(this, 'before');

  /// Reference to `creator` attribute.
  TfRef<String> get creator => TfRef.attribute<String>(this, 'creator');

  /// Reference to `end` attribute.
  TfRef<String> get end => TfRef.attribute<String>(this, 'end');

  /// Reference to `include_counts` attribute.
  TfRef<bool> get includeCounts =>
      TfRef.attribute<bool>(this, 'include_counts');

  /// Reference to `limit` attribute.
  TfRef<num> get limit => TfRef.attribute<num>(this, 'limit');

  /// Reference to `live_input_id` attribute.
  TfRef<String> get liveInputId =>
      TfRef.attribute<String>(this, 'live_input_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `search` attribute.
  TfRef<String> get search => TfRef.attribute<String>(this, 'search');

  /// Reference to `start` attribute.
  TfRef<String> get start => TfRef.attribute<String>(this, 'start');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `video_name` attribute.
  TfRef<String> get videoName => TfRef.attribute<String>(this, 'video_name');
}
