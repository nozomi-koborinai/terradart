// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_monitoring_monitored_project`.
const Set<String> _googleMonitoringMonitoredProjectSensitive = <String>{};

/// Factory wrapper for `google_monitoring_monitored_project`.
///
/// A [project being
/// monitored](https://cloud.google.com/monitoring/settings/multiple-projects#create-multi)
/// by a Metrics Scope.
///
/// Adds a project to a metrics scope (multi-project observability).
/// For the default scope created with a project, `metrics_scope` is
/// `locations/global/metricsScopes/{scopeId}`.
///
/// Example:
/// ```dart
/// GoogleMonitoringMonitoredProject(
///   'child_project',
///   metricsScope: TfArg.literal(
///     'locations/global/metricsScopes/my-metrics-scope',
///   ),
///   name: TfArg.literal('my-child-project-id'),
/// );
/// ```
final class GoogleMonitoringMonitoredProject extends Resource {
  GoogleMonitoringMonitoredProject(
    super.localName, {
    required TfArg<String> metricsScope,
    required TfArg<String> name,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'metrics_scope': metricsScope,
           'name': name,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_monitoring_monitored_project';

  @override
  Set<String> get sensitiveFields => _googleMonitoringMonitoredProjectSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleMonitoringMonitoredProject>`.
  RefTo<GoogleMonitoringMonitoredProject> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `metrics_scope` attribute.
  TfRef<String> get metricsScope =>
      TfRef.attribute<String>(this, 'metrics_scope');
}
