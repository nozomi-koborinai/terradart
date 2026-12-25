// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_eventarc_message_bus`.
const Set<String> _googleEventarcMessageBusSensitive = <String>{};

/// `logging_config.log_severity` — minimum log severity forwarded to
/// Cloud Logging / Platform Telemetry.
extension type const EventarcMessageBusLogSeverity._(TfArg<String> _)
    implements TfArg<String> {
  EventarcMessageBusLogSeverity.variable(String name)
    : this._(TfArg.variable(name));
  EventarcMessageBusLogSeverity.expression(String template)
    : this._(TfArg.expression(template));
  const EventarcMessageBusLogSeverity.arg(TfArg<String> arg) : this._(arg);

  static const none = EventarcMessageBusLogSeverity._(TfArgLiteral('NONE'));
  static const debug = EventarcMessageBusLogSeverity._(TfArgLiteral('DEBUG'));
  static const info = EventarcMessageBusLogSeverity._(TfArgLiteral('INFO'));
  static const notice = EventarcMessageBusLogSeverity._(TfArgLiteral('NOTICE'));
  static const warning = EventarcMessageBusLogSeverity._(
    TfArgLiteral('WARNING'),
  );
  static const error = EventarcMessageBusLogSeverity._(TfArgLiteral('ERROR'));
  static const critical = EventarcMessageBusLogSeverity._(
    TfArgLiteral('CRITICAL'),
  );
  static const alert = EventarcMessageBusLogSeverity._(TfArgLiteral('ALERT'));
  static const emergency = EventarcMessageBusLogSeverity._(
    TfArgLiteral('EMERGENCY'),
  );

  static const List<EventarcMessageBusLogSeverity> values = [
    none,
    debug,
    info,
    notice,
    warning,
    error,
    critical,
    alert,
    emergency,
  ];
}

/// `logging_config` block — shared across Eventarc message buses, API
/// sources, and pipelines.
@immutable
class EventarcMessageBusLoggingConfig {
  const EventarcMessageBusLoggingConfig({this.logSeverity});

  final EventarcMessageBusLogSeverity? logSeverity;

  @internal
  Map<String, Object?> encode() => {
    if (logSeverity != null) 'log_severity': logSeverity!.toTfJson(),
  };
}

/// Factory wrapper for `google_eventarc_message_bus`.
///
/// The Eventarc MessageBus resource
final class GoogleEventarcMessageBus extends Resource {
  GoogleEventarcMessageBus(
    super.localName, {
    TfArg<Map<String, String>>? annotations,
    RefTo<GoogleKmsCryptoKey>? cryptoKeyName,
    TfArg<String>? displayName,
    TfArg<Map<String, String>>? labels,
    required TfArg<String> location,
    required TfArg<String> messageBusId,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    EventarcMessageBusLoggingConfig? loggingConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'annotations': ?annotations,
           'crypto_key_name': ?cryptoKeyName?.encodeAs('id'),
           'display_name': ?displayName,
           'labels': ?labels,
           'location': location,
           'message_bus_id': messageBusId,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           if (loggingConfig != null)
             'logging_config': TfArg.literal([loggingConfig.encode()]),
         },
       );

  static const String tfType = 'google_eventarc_message_bus';

  @override
  Set<String> get sensitiveFields => _googleEventarcMessageBusSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleEventarcMessageBus>`.
  RefTo<GoogleEventarcMessageBus> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `crypto_key_name` attribute.
  TfRef<String> get cryptoKeyName =>
      TfRef.attribute<String>(this, 'crypto_key_name');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `message_bus_id` attribute.
  TfRef<String> get messageBusId =>
      TfRef.attribute<String>(this, 'message_bus_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
