// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_workflow`.
const Set<String> _cloudflareWorkflowSensitive = <String>{};

/// Workflow enum for `jurisdiction`.
extension type const WorkflowJurisdiction._(TfArg<String> _)
    implements TfArg<String> {
  WorkflowJurisdiction.variable(String name) : this._(TfArg.variable(name));
  WorkflowJurisdiction.expression(String template)
    : this._(TfArg.expression(template));
  const WorkflowJurisdiction.arg(TfArg<String> arg) : this._(arg);

  static const eu = WorkflowJurisdiction._(TfArgLiteral('eu'));
  static const fedramp = WorkflowJurisdiction._(TfArgLiteral('fedramp'));
  static const us = WorkflowJurisdiction._(TfArgLiteral('us'));

  static const List<WorkflowJurisdiction> values = [eu, fedramp, us];
}

/// Typed helper for the `concurrency` block of
/// `cloudflare_workflow` (derived from provider schema).
@immutable
final class WorkflowConcurrency {
  const WorkflowConcurrency({this.limit});

  final TfArg<num>? limit;

  @internal
  Map<String, Object?> encode() => {'limit': ?limit?.toTfJson()};
}

/// Typed helper for the `default_retention` block of
/// `cloudflare_workflow` (derived from provider schema).
@immutable
final class WorkflowDefaultRetention {
  const WorkflowDefaultRetention({this.errorRetention, this.successRetention});

  final TfArg<Object?>? errorRetention;

  final TfArg<Object?>? successRetention;

  @internal
  Map<String, Object?> encode() => {
    'error_retention': ?errorRetention?.toTfJson(),
    'success_retention': ?successRetention?.toTfJson(),
  };
}

/// Typed helper for the `limits` block of
/// `cloudflare_workflow` (derived from provider schema).
@immutable
final class WorkflowLimits {
  const WorkflowLimits({this.steps});

  final TfArg<num>? steps;

  @internal
  Map<String, Object?> encode() => {'steps': ?steps?.toTfJson()};
}

/// Typed helper for the `schedules` block of
/// `cloudflare_workflow` (derived from provider schema).
@immutable
final class WorkflowSchedules {
  const WorkflowSchedules({required this.cron});

  final TfArg<String> cron;

  @internal
  Map<String, Object?> encode() => {'cron': cron.toTfJson()};
}

/// Factory wrapper for `cloudflare_workflow`.
///
/// Accepted Permissions
///
/// - `Granular Workers Scripts Read` - `Individual Workers Admin` - `Individual
/// Workers Content Read-Only` - `Individual Workers Editor` - `Individual
/// Workers Metadata Read-Only` - `Workers Admin` - `Workers Content Read-Only`
/// - `Workers Editor` - `Workers Metadata Read-Only` - `Workers Scripts Read` -
/// `Workers Scripts Write` - `Workers Tail Read`
final class CloudflareWorkflow extends Resource {
  static const String tfType = 'cloudflare_workflow';

  CloudflareWorkflow(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> className,
    WorkflowJurisdiction? jurisdiction,
    required TfArg<String> scriptName,
    required TfArg<String> workflowName,
    WorkflowConcurrency? concurrency,
    WorkflowDefaultRetention? defaultRetention,
    WorkflowLimits? limits,
    List<WorkflowSchedules>? schedules,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'class_name': className,
           'jurisdiction': ?jurisdiction,
           'script_name': scriptName,
           'workflow_name': workflowName,
           if (concurrency != null)
             'concurrency': TfArg.literal(concurrency.encode()),
           if (defaultRetention != null)
             'default_retention': TfArg.literal(defaultRetention.encode()),
           if (limits != null) 'limits': TfArg.literal(limits.encode()),
           if (schedules != null)
             'schedules': TfArg.literal([
               for (final e in schedules) e.encode(),
             ]),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareWorkflowSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareWorkflow>`.
  RefTo<CloudflareWorkflow> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `instances` attribute.
  TfRef<Map<String, num>> get instances =>
      TfRef.attribute<Map<String, num>>(this, 'instances');

  /// Reference to `is_deleted` attribute.
  TfRef<num> get isDeleted => TfRef.attribute<num>(this, 'is_deleted');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `script_deleted` attribute.
  TfRef<bool> get scriptDeleted =>
      TfRef.attribute<bool>(this, 'script_deleted');

  /// Reference to `terminator_running` attribute.
  TfRef<num> get terminatorRunning =>
      TfRef.attribute<num>(this, 'terminator_running');

  /// Reference to `triggered_on` attribute.
  TfRef<String> get triggeredOn =>
      TfRef.attribute<String>(this, 'triggered_on');

  /// Reference to `version_id` attribute.
  TfRef<String> get versionId => TfRef.attribute<String>(this, 'version_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `class_name` attribute.
  TfRef<String> get className => TfRef.attribute<String>(this, 'class_name');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');

  /// Reference to `workflow_name` attribute.
  TfRef<String> get workflowName =>
      TfRef.attribute<String>(this, 'workflow_name');
}
