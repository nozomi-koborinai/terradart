// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../waiting_room/cloudflare_waiting_room.dart'
    show CloudflareWaitingRoom;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_waiting_room_events`.
const Set<String> _cloudflareWaitingRoomEventsSensitive = <String>{};

/// Factory wrapper for `cloudflare_waiting_room_events`.
///
/// Accepted Permissions
///
/// - `Waiting Rooms Read` - `Waiting Rooms Write`
final class DataCloudflareWaitingRoomEvents extends Data {
  DataCloudflareWaitingRoomEvents(
    super.localName, {
    TfArg<num>? maxItems,
    required RefTo<CloudflareWaitingRoom> waitingRoomId,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'max_items': ?maxItems,
           'waiting_room_id': waitingRoomId.encodeAs('id'),
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_waiting_room_events';

  @override
  Set<String> get sensitiveFields => _cloudflareWaitingRoomEventsSensitive;

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `waiting_room_id` attribute.
  TfRef<String> get waitingRoomId =>
      TfRef.attribute<String>(this, 'waiting_room_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
