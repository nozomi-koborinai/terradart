// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';
import '../monitor/appwrite_monitor.dart';
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_monitor`.
const Set<String> _appwriteMonitorSensitive = <String>{};

/// Factory wrapper for `appwrite_monitor`.
///
/// Fetches a monitor on an Appwrite project by ID.
final class DataAppwriteMonitor extends Data {
  static const String tfType = 'appwrite_monitor';

  DataAppwriteMonitor(
    super.localName, {
    required TfArg<String> id,
    RefTo<AppwriteProject>? projectId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': id, 'project_id': ?projectId?.encodeAs('id')},
       );

  @override
  Set<String> get sensitiveFields => _appwriteMonitorSensitive;

  /// A reference to the `appwrite_monitor` this data source reads, for
  /// arguments typed `RefTo<AppwriteMonitor>`.
  RefTo<AppwriteMonitor> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `cooldown` attribute.
  TfRef<num> get cooldown => TfRef.attribute<num>(this, 'cooldown');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `escalation_id` attribute.
  TfRef<String> get escalationId =>
      TfRef.attribute<String>(this, 'escalation_id');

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

  /// Reference to `record` attribute.
  TfRef<String> get record => TfRef.attribute<String>(this, 'record');

  /// Reference to `resolver` attribute.
  TfRef<String> get resolver => TfRef.attribute<String>(this, 'resolver');

  /// Reference to `rules` attribute.
  TfRef<List<String>> get rules => TfRef.attribute<List<String>>(this, 'rules');

  /// Reference to `severity` attribute.
  TfRef<String> get severity => TfRef.attribute<String>(this, 'severity');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `timeout` attribute.
  TfRef<num> get timeout => TfRef.attribute<num>(this, 'timeout');

  /// Reference to `tls_mode` attribute.
  TfRef<String> get tlsMode => TfRef.attribute<String>(this, 'tls_mode');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `window` attribute.
  TfRef<num> get window => TfRef.attribute<num>(this, 'window');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
