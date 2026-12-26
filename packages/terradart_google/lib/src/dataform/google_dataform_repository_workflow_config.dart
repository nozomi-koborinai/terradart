// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dataform/google_dataform_repository.dart'
    show GoogleDataformRepository;
import '../dataform/google_dataform_repository_release_config.dart'
    show GoogleDataformRepositoryReleaseConfig;
import '../iam/google_service_account.dart' show GoogleServiceAccount;

/// Sensitive field paths for `google_dataform_repository_workflow_config`.
const Set<String> _googleDataformRepositoryWorkflowConfigSensitive = <String>{};

/// Typed helper for the `invocation_config` block of
/// `google_dataform_repository_workflow_config` (derived from provider schema).
@immutable
final class DataformRepositoryWorkflowConfigInvocationConfig {
  const DataformRepositoryWorkflowConfigInvocationConfig({
    this.fullyRefreshIncrementalTablesEnabled,
    this.includedTags,
    this.serviceAccount,
    this.transitiveDependenciesIncluded,
    this.transitiveDependentsIncluded,
    this.includedTargets,
  });

  final TfArg<bool>? fullyRefreshIncrementalTablesEnabled;

  final TfArg<List<String>>? includedTags;

  final RefTo<GoogleServiceAccount>? serviceAccount;

  final TfArg<bool>? transitiveDependenciesIncluded;

  final TfArg<bool>? transitiveDependentsIncluded;

  final List<DataformRepositoryWorkflowConfigIncludedTargets>? includedTargets;

  @internal
  Map<String, Object?> encode() => {
    'fully_refresh_incremental_tables_enabled':
        ?fullyRefreshIncrementalTablesEnabled?.toTfJson(),
    'included_tags': ?includedTags?.toTfJson(),
    'service_account': ?serviceAccount?.encodeAs('email').toTfJson(),
    'transitive_dependencies_included': ?transitiveDependenciesIncluded
        ?.toTfJson(),
    'transitive_dependents_included': ?transitiveDependentsIncluded?.toTfJson(),
    if (includedTargets != null)
      'included_targets': [for (final e in includedTargets!) e.encode()],
  };
}

/// Typed helper for the `invocation_config.included_targets` block of
/// `google_dataform_repository_workflow_config` (derived from provider schema).
@immutable
final class DataformRepositoryWorkflowConfigIncludedTargets {
  const DataformRepositoryWorkflowConfigIncludedTargets({
    this.database,
    this.name,
    this.schema,
  });

  final TfArg<String>? database;

  final TfArg<String>? name;

  final TfArg<String>? schema;

  @internal
  Map<String, Object?> encode() => {
    'database': ?database?.toTfJson(),
    'name': ?name?.toTfJson(),
    'schema': ?schema?.toTfJson(),
  };
}

/// Factory wrapper for `google_dataform_repository_workflow_config`.
///
/// A resource represents a Dataform workflow configuration
final class GoogleDataformRepositoryWorkflowConfig extends Resource {
  GoogleDataformRepositoryWorkflowConfig(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleDataformRepository> repository,
    TfArg<String>? region,
    required RefTo<GoogleDataformRepositoryReleaseConfig> releaseConfig,
    TfArg<String>? cronSchedule,
    TfArg<String>? timeZone,
    DataformRepositoryWorkflowConfigInvocationConfig? invocationConfig,
    TfArg<bool>? disabled,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'repository': repository.encodeAs('name'),
           'region': ?region,
           'release_config': releaseConfig.encodeAs('id'),
           'cron_schedule': ?cronSchedule,
           'time_zone': ?timeZone,
           if (invocationConfig != null)
             'invocation_config': TfArg.literal(invocationConfig.encode()),
           'disabled': ?disabled,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataform_repository_workflow_config';

  @override
  Set<String> get sensitiveFields =>
      _googleDataformRepositoryWorkflowConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataformRepositoryWorkflowConfig>`.
  RefTo<GoogleDataformRepositoryWorkflowConfig> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `recent_scheduled_execution_records` attribute.
  TfRef<List<Map<String, Object?>>> get recentScheduledExecutionRecords =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'recent_scheduled_execution_records',
      );

  /// Reference to `cron_schedule` attribute.
  TfRef<String> get cronSchedule =>
      TfRef.attribute<String>(this, 'cron_schedule');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `release_config` attribute.
  TfRef<String> get releaseConfig =>
      TfRef.attribute<String>(this, 'release_config');

  /// Reference to `repository` attribute.
  TfRef<String> get repository => TfRef.attribute<String>(this, 'repository');

  /// Reference to `time_zone` attribute.
  TfRef<String> get timeZone => TfRef.attribute<String>(this, 'time_zone');
}
