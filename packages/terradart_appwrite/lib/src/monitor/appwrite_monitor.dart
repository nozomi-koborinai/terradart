// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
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

/// At most one of `domain`, `host`, `url` on `appwrite_monitor`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.domain(...)`.
sealed class MonitorTarget {
  const MonitorTarget();

  /// Sets `domain`.
  const factory MonitorTarget.domain(TfArg<String> domain) =
      MonitorTargetDomain;

  /// Sets `host`.
  const factory MonitorTarget.host(TfArg<String> host) = MonitorTargetHost;

  /// Sets `url`.
  const factory MonitorTarget.url(TfArg<String> url) = MonitorTargetUrl;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [MonitorTarget.domain] choice: sets `domain`.
final class MonitorTargetDomain extends MonitorTarget {
  const MonitorTargetDomain(this.domain);

  final TfArg<String> domain;

  @internal
  @override
  String get blockKey => 'domain';

  @internal
  @override
  Map<String, Object?> encode() => {'domain': domain.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'domain': domain};
}

/// The [MonitorTarget.host] choice: sets `host`.
final class MonitorTargetHost extends MonitorTarget {
  const MonitorTargetHost(this.host);

  final TfArg<String> host;

  @internal
  @override
  String get blockKey => 'host';

  @internal
  @override
  Map<String, Object?> encode() => {'host': host.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'host': host};
}

/// The [MonitorTarget.url] choice: sets `url`.
final class MonitorTargetUrl extends MonitorTarget {
  const MonitorTargetUrl(this.url);

  final TfArg<String> url;

  @internal
  @override
  String get blockKey => 'url';

  @internal
  @override
  Map<String, Object?> encode() => {'url': url.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'url': url};
}

/// Factory wrapper for `appwrite_monitor`.
///
/// Manages a monitor on an Appwrite project: an HTTP, DNS, TCP or SMTP probe of
/// a target, or a check of the project's usage, that opens an alert when its
/// rules match.
///
/// [type] decides which inputs apply, and the provider rejects the others:
///
/// - `http` takes the `.url` target, [method], [headers] and [body].
/// - `dns` takes the `.domain` target, [record] and [resolver].
/// - `tcp` and `smtp` take the `.host` target and need [port]; `smtp` also
///   takes [tlsMode].
/// - `usage` takes no target. It needs [rules] and also takes [window].
final class AppwriteMonitor extends Resource {
  AppwriteMonitor(
    super.localName, {
    required TfArg<String> name,
    required MonitorType type,
    MonitorTarget? target,
    TfArg<num>? port,
    MonitorMethod? method,
    Sensitive<Map<String, String>>? headers,
    TfArg<String>? body,
    MonitorRecord? record,
    TfArg<String>? resolver,
    MonitorTlsMode? tlsMode,
    TfArg<num>? window,
    TfArg<List<String>>? rules,
    MonitorSeverity? severity,
    TfArg<num>? interval,
    TfArg<num>? timeout,
    TfArg<num>? cooldown,
    TfArg<bool>? enabled,
    RefTo<AppwriteEscalation>? escalationId,
    TfArg<List<String>>? notify,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'type': type,
           ...?target?.argMap,
           'port': ?port,
           'method': ?method,
           'headers': ?headers,
           'body': ?body,
           'record': ?record,
           'resolver': ?resolver,
           'tls_mode': ?tlsMode,
           'window': ?window,
           'rules': ?rules,
           'severity': ?severity,
           'interval': ?interval,
           'timeout': ?timeout,
           'cooldown': ?cooldown,
           'enabled': ?enabled,
           'escalation_id': ?escalationId?.encodeAs('id'),
           'notify': ?notify,
           'project_id': ?projectId?.encodeAs('id'),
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
