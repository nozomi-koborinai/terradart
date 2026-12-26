// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../waiting_room/cloudflare_waiting_room.dart'
    show CloudflareWaitingRoom;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_waiting_room_event`.
const Set<String> _cloudflareWaitingRoomEventSensitive = <String>{};

/// Waiting Room Event Turnstile enum for `turnstile_action`.
extension type const WaitingRoomEventTurnstileAction._(TfArg<String> _)
    implements TfArg<String> {
  WaitingRoomEventTurnstileAction.variable(String name)
    : this._(TfArg.variable(name));
  WaitingRoomEventTurnstileAction.expression(String template)
    : this._(TfArg.expression(template));
  const WaitingRoomEventTurnstileAction.arg(TfArg<String> arg) : this._(arg);

  static const log = WaitingRoomEventTurnstileAction._(TfArgLiteral('log'));
  static const infiniteQueue = WaitingRoomEventTurnstileAction._(
    TfArgLiteral('infinite_queue'),
  );

  static const List<WaitingRoomEventTurnstileAction> values = [
    log,
    infiniteQueue,
  ];
}

/// Waiting Room Event Turnstile enum for `turnstile_mode`.
extension type const WaitingRoomEventTurnstileMode._(TfArg<String> _)
    implements TfArg<String> {
  WaitingRoomEventTurnstileMode.variable(String name)
    : this._(TfArg.variable(name));
  WaitingRoomEventTurnstileMode.expression(String template)
    : this._(TfArg.expression(template));
  const WaitingRoomEventTurnstileMode.arg(TfArg<String> arg) : this._(arg);

  static const off = WaitingRoomEventTurnstileMode._(TfArgLiteral('off'));
  static const invisible = WaitingRoomEventTurnstileMode._(
    TfArgLiteral('invisible'),
  );
  static const visibleNonInteractive = WaitingRoomEventTurnstileMode._(
    TfArgLiteral('visible_non_interactive'),
  );
  static const visibleManaged = WaitingRoomEventTurnstileMode._(
    TfArgLiteral('visible_managed'),
  );

  static const List<WaitingRoomEventTurnstileMode> values = [
    off,
    invisible,
    visibleNonInteractive,
    visibleManaged,
  ];
}

/// Factory wrapper for `cloudflare_waiting_room_event`.
///
/// Accepted Permissions
///
/// - `Waiting Rooms Read` - `Waiting Rooms Write`
final class CloudflareWaitingRoomEvent extends Resource {
  CloudflareWaitingRoomEvent(
    super.localName, {
    TfArg<String>? customPageHtml,
    TfArg<String>? description,
    TfArg<bool>? disableSessionRenewal,
    required TfArg<String> eventEndTime,
    required TfArg<String> eventStartTime,
    required TfArg<String> name,
    TfArg<num>? newUsersPerMinute,
    TfArg<String>? prequeueStartTime,
    TfArg<String>? queueingMethod,
    TfArg<num>? sessionDuration,
    TfArg<bool>? shuffleAtEventStart,
    TfArg<bool>? suspended,
    TfArg<num>? totalActiveUsers,
    WaitingRoomEventTurnstileAction? turnstileAction,
    WaitingRoomEventTurnstileMode? turnstileMode,
    required RefTo<CloudflareWaitingRoom> waitingRoomId,
    required RefTo<CloudflareZone> zoneId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'custom_page_html': ?customPageHtml,
           'description': ?description,
           'disable_session_renewal': ?disableSessionRenewal,
           'event_end_time': eventEndTime,
           'event_start_time': eventStartTime,
           'name': name,
           'new_users_per_minute': ?newUsersPerMinute,
           'prequeue_start_time': ?prequeueStartTime,
           'queueing_method': ?queueingMethod,
           'session_duration': ?sessionDuration,
           'shuffle_at_event_start': ?shuffleAtEventStart,
           'suspended': ?suspended,
           'total_active_users': ?totalActiveUsers,
           'turnstile_action': ?turnstileAction,
           'turnstile_mode': ?turnstileMode,
           'waiting_room_id': waitingRoomId.encodeAs('id'),
           'zone_id': zoneId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_waiting_room_event';

  @override
  Set<String> get sensitiveFields => _cloudflareWaitingRoomEventSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareWaitingRoomEvent>`.
  RefTo<CloudflareWaitingRoomEvent> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `custom_page_html` attribute.
  TfRef<String> get customPageHtml =>
      TfRef.attribute<String>(this, 'custom_page_html');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `disable_session_renewal` attribute.
  TfRef<bool> get disableSessionRenewal =>
      TfRef.attribute<bool>(this, 'disable_session_renewal');

  /// Reference to `event_end_time` attribute.
  TfRef<String> get eventEndTime =>
      TfRef.attribute<String>(this, 'event_end_time');

  /// Reference to `event_start_time` attribute.
  TfRef<String> get eventStartTime =>
      TfRef.attribute<String>(this, 'event_start_time');

  /// Reference to `new_users_per_minute` attribute.
  TfRef<num> get newUsersPerMinute =>
      TfRef.attribute<num>(this, 'new_users_per_minute');

  /// Reference to `prequeue_start_time` attribute.
  TfRef<String> get prequeueStartTime =>
      TfRef.attribute<String>(this, 'prequeue_start_time');

  /// Reference to `queueing_method` attribute.
  TfRef<String> get queueingMethod =>
      TfRef.attribute<String>(this, 'queueing_method');

  /// Reference to `session_duration` attribute.
  TfRef<num> get sessionDuration =>
      TfRef.attribute<num>(this, 'session_duration');

  /// Reference to `shuffle_at_event_start` attribute.
  TfRef<bool> get shuffleAtEventStart =>
      TfRef.attribute<bool>(this, 'shuffle_at_event_start');

  /// Reference to `suspended` attribute.
  TfRef<bool> get suspended => TfRef.attribute<bool>(this, 'suspended');

  /// Reference to `total_active_users` attribute.
  TfRef<num> get totalActiveUsers =>
      TfRef.attribute<num>(this, 'total_active_users');

  /// Reference to `turnstile_action` attribute.
  TfRef<String> get turnstileAction =>
      TfRef.attribute<String>(this, 'turnstile_action');

  /// Reference to `turnstile_mode` attribute.
  TfRef<String> get turnstileMode =>
      TfRef.attribute<String>(this, 'turnstile_mode');

  /// Reference to `waiting_room_id` attribute.
  TfRef<String> get waitingRoomId =>
      TfRef.attribute<String>(this, 'waiting_room_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
