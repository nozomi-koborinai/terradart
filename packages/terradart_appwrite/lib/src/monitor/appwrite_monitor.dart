// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../escalation/appwrite_escalation.dart' show AppwriteEscalation;
import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_monitor`.
const Set<String> _appwriteMonitorSensitive = <String>{'headers'};

/// Monitor enum for `method`.
extension type const MonitorMethod._(TfArg<String> _) implements TfArg<String> {
  MonitorMethod.variable(String name) : this._(TfArg.variable(name));
  MonitorMethod.expression(String template)
    : this._(TfArg.expression(template));
  const MonitorMethod.arg(TfArg<String> arg) : this._(arg);

  static const get = MonitorMethod._(TfArgLiteral('GET'));
  static const head = MonitorMethod._(TfArgLiteral('HEAD'));
  static const post = MonitorMethod._(TfArgLiteral('POST'));
  static const put = MonitorMethod._(TfArgLiteral('PUT'));
  static const patch = MonitorMethod._(TfArgLiteral('PATCH'));
  static const delete = MonitorMethod._(TfArgLiteral('DELETE'));
  static const options = MonitorMethod._(TfArgLiteral('OPTIONS'));

  static const List<MonitorMethod> values = [
    get,
    head,
    post,
    put,
    patch,
    delete,
    options,
  ];
}

/// Monitor enum for `record`.
extension type const MonitorRecord._(TfArg<String> _) implements TfArg<String> {
  MonitorRecord.variable(String name) : this._(TfArg.variable(name));
  MonitorRecord.expression(String template)
    : this._(TfArg.expression(template));
  const MonitorRecord.arg(TfArg<String> arg) : this._(arg);

  static const a = MonitorRecord._(TfArgLiteral('A'));
  static const aaaa = MonitorRecord._(TfArgLiteral('AAAA'));
  static const cname = MonitorRecord._(TfArgLiteral('CNAME'));
  static const mx = MonitorRecord._(TfArgLiteral('MX'));
  static const txt = MonitorRecord._(TfArgLiteral('TXT'));
  static const ns = MonitorRecord._(TfArgLiteral('NS'));

  static const List<MonitorRecord> values = [a, aaaa, cname, mx, txt, ns];
}

/// Monitor enum for `severity`.
extension type const MonitorSeverity._(TfArg<String> _)
    implements TfArg<String> {
  MonitorSeverity.variable(String name) : this._(TfArg.variable(name));
  MonitorSeverity.expression(String template)
    : this._(TfArg.expression(template));
  const MonitorSeverity.arg(TfArg<String> arg) : this._(arg);

  static const info = MonitorSeverity._(TfArgLiteral('info'));
  static const warning = MonitorSeverity._(TfArgLiteral('warning'));
  static const error = MonitorSeverity._(TfArgLiteral('error'));
  static const critical = MonitorSeverity._(TfArgLiteral('critical'));

  static const List<MonitorSeverity> values = [info, warning, error, critical];
}

/// Monitor Tls enum for `tls_mode`.
extension type const MonitorTlsMode._(TfArg<String> _)
    implements TfArg<String> {
  MonitorTlsMode.variable(String name) : this._(TfArg.variable(name));
  MonitorTlsMode.expression(String template)
    : this._(TfArg.expression(template));
  const MonitorTlsMode.arg(TfArg<String> arg) : this._(arg);

  static const auto = MonitorTlsMode._(TfArgLiteral('auto'));
  static const none = MonitorTlsMode._(TfArgLiteral('none'));
  static const starttls = MonitorTlsMode._(TfArgLiteral('starttls'));
  static const implicit = MonitorTlsMode._(TfArgLiteral('implicit'));

  static const List<MonitorTlsMode> values = [auto, none, starttls, implicit];
}

/// Monitor enum for `type`.
extension type const MonitorType._(TfArg<String> _) implements TfArg<String> {
  MonitorType.variable(String name) : this._(TfArg.variable(name));
  MonitorType.expression(String template) : this._(TfArg.expression(template));
  const MonitorType.arg(TfArg<String> arg) : this._(arg);

  static const http = MonitorType._(TfArgLiteral('http'));
  static const dns = MonitorType._(TfArgLiteral('dns'));
  static const tcp = MonitorType._(TfArgLiteral('tcp'));
  static const smtp = MonitorType._(TfArgLiteral('smtp'));
  static const usage = MonitorType._(TfArgLiteral('usage'));

  static const List<MonitorType> values = [http, dns, tcp, smtp, usage];
}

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
    MonitorMethod? method,
    required TfArg<String> name,
    TfArg<List<String>>? notify,
    TfArg<num>? port,
    RefTo<AppwriteProject>? projectId,
    MonitorRecord? record,
    TfArg<String>? resolver,
    TfArg<List<String>>? rules,
    MonitorSeverity? severity,
    TfArg<num>? timeout,
    MonitorTlsMode? tlsMode,
    required MonitorType type,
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
