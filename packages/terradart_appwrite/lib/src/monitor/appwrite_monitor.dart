// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../escalation/appwrite_escalation.dart' show AppwriteEscalation;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_monitor`.
const Set<String> _appwriteMonitorSensitive = <String>{'headers'};

/// Factory wrapper for `appwrite_monitor`.
///
/// Manages a monitor on an Appwrite project: an HTTP, DNS, TCP or SMTP probe of
/// a target, or a check of the project's usage, that opens an alert when its
/// rules match.
final class AppwriteMonitor extends Resource {
  AppwriteMonitor(
    super.localName, {
    TfArg<String>? body,
    TfArg<num>? cooldown,
    TfArg<String>? domain,
    TfArg<bool>? enabled,
    RefTo<AppwriteEscalation>? escalationId,
    Sensitive<Map<String, String>>? headers,
    TfArg<String>? host,
    TfArg<num>? interval,
    TfArg<String>? method,
    required TfArg<String> name,
    TfArg<List<String>>? notify,
    TfArg<num>? port,
    RefTo<AppwriteProject>? projectId,
    TfArg<String>? record,
    TfArg<String>? resolver,
    TfArg<List<String>>? rules,
    TfArg<String>? severity,
    TfArg<num>? timeout,
    TfArg<String>? tlsMode,
    required TfArg<String> type,
    TfArg<String>? url,
    TfArg<num>? window,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'body': ?body,
           'cooldown': ?cooldown,
           'domain': ?domain,
           'enabled': ?enabled,
           'escalation_id': ?escalationId?.encodeAs('id'),
           'headers': ?headers,
           'host': ?host,
           'interval': ?interval,
           'method': ?method,
           'name': name,
           'notify': ?notify,
           'port': ?port,
           'project_id': ?projectId?.encodeAs('id'),
           'record': ?record,
           'resolver': ?resolver,
           'rules': ?rules,
           'severity': ?severity,
           'timeout': ?timeout,
           'tls_mode': ?tlsMode,
           'type': type,
           'url': ?url,
           'window': ?window,
         },
       );

  static const String tfType = 'appwrite_monitor';

  @override
  Set<String> get sensitiveFields => _appwriteMonitorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteMonitor>`.
  RefTo<AppwriteMonitor> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `cooldown` attribute.
  TfRef<num> get cooldown => TfRef.attribute<num>(this, 'cooldown');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `escalation_id` attribute.
  TfRef<String> get escalationId =>
      TfRef.attribute<String>(this, 'escalation_id');

  /// Reference to `headers` attribute.
  TfRef<Map<String, String>> get headers =>
      TfRef.attribute<Map<String, String>>(this, 'headers');

  /// Reference to `host` attribute.
  TfRef<String> get host => TfRef.attribute<String>(this, 'host');

  /// Reference to `interval` attribute.
  TfRef<num> get interval => TfRef.attribute<num>(this, 'interval');

  /// Reference to `method` attribute.
  TfRef<String> get method => TfRef.attribute<String>(this, 'method');

  /// Reference to `notify` attribute.
  TfRef<List<String>> get notify =>
      TfRef.attribute<List<String>>(this, 'notify');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `record` attribute.
  TfRef<String> get record => TfRef.attribute<String>(this, 'record');

  /// Reference to `resolver` attribute.
  TfRef<String> get resolver => TfRef.attribute<String>(this, 'resolver');

  /// Reference to `rules` attribute.
  TfRef<List<String>> get rules => TfRef.attribute<List<String>>(this, 'rules');

  /// Reference to `severity` attribute.
  TfRef<String> get severity => TfRef.attribute<String>(this, 'severity');

  /// Reference to `timeout` attribute.
  TfRef<num> get timeout => TfRef.attribute<num>(this, 'timeout');

  /// Reference to `tls_mode` attribute.
  TfRef<String> get tlsMode => TfRef.attribute<String>(this, 'tls_mode');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `window` attribute.
  TfRef<num> get window => TfRef.attribute<num>(this, 'window');
}
