// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;

/// Sensitive field paths for `google_dataproc_workflow_template`.
const Set<String> _googleDataprocWorkflowTemplateSensitive = <String>{};

/// Typed helper for the `encryption_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateEncryptionConfig {
  const DataprocWorkflowTemplateEncryptionConfig({this.kmsKey});

  final RefTo<GoogleKmsCryptoKey>? kmsKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key': ?kmsKey?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `jobs` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateJobs {
  const DataprocWorkflowTemplateJobs({
    this.labels,
    this.prerequisiteStepIds,
    required this.stepId,
    this.hadoopJob,
    this.hiveJob,
    this.pigJob,
    this.prestoJob,
    this.pysparkJob,
    this.scheduling,
    this.sparkJob,
    this.sparkRJob,
    this.sparkSqlJob,
  });

  final TfArg<Map<String, String>>? labels;

  final TfArg<List<String>>? prerequisiteStepIds;

  final TfArg<String> stepId;

  final DataprocWorkflowTemplateHadoopJob? hadoopJob;

  final DataprocWorkflowTemplateHiveJob? hiveJob;

  final DataprocWorkflowTemplatePigJob? pigJob;

  final DataprocWorkflowTemplatePrestoJob? prestoJob;

  final DataprocWorkflowTemplatePysparkJob? pysparkJob;

  final DataprocWorkflowTemplateScheduling? scheduling;

  final DataprocWorkflowTemplateSparkJob? sparkJob;

  final DataprocWorkflowTemplateSparkRJob? sparkRJob;

  final DataprocWorkflowTemplateSparkSqlJob? sparkSqlJob;

  @internal
  Map<String, Object?> encode() => {
    'labels': ?labels?.toTfJson(),
    'prerequisite_step_ids': ?prerequisiteStepIds?.toTfJson(),
    'step_id': stepId.toTfJson(),
    'hadoop_job': ?hadoopJob?.encode(),
    'hive_job': ?hiveJob?.encode(),
    'pig_job': ?pigJob?.encode(),
    'presto_job': ?prestoJob?.encode(),
    'pyspark_job': ?pysparkJob?.encode(),
    'scheduling': ?scheduling?.encode(),
    'spark_job': ?sparkJob?.encode(),
    'spark_r_job': ?sparkRJob?.encode(),
    'spark_sql_job': ?sparkSqlJob?.encode(),
  };
}

/// Typed helper for the `jobs.hadoop_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateHadoopJob {
  const DataprocWorkflowTemplateHadoopJob({
    this.archiveUris,
    this.args,
    this.fileUris,
    this.jarFileUris,
    this.mainClass,
    this.mainJarFileUri,
    this.properties,
    this.loggingConfig,
  });

  final TfArg<List<String>>? archiveUris;

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? fileUris;

  final TfArg<List<String>>? jarFileUris;

  final TfArg<String>? mainClass;

  final TfArg<String>? mainJarFileUri;

  final TfArg<Map<String, String>>? properties;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  @internal
  Map<String, Object?> encode() => {
    'archive_uris': ?archiveUris?.toTfJson(),
    'args': ?args?.toTfJson(),
    'file_uris': ?fileUris?.toTfJson(),
    'jar_file_uris': ?jarFileUris?.toTfJson(),
    'main_class': ?mainClass?.toTfJson(),
    'main_jar_file_uri': ?mainJarFileUri?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
  };
}

/// Typed helper for the `jobs.hadoop_job.logging_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateLoggingConfig {
  const DataprocWorkflowTemplateLoggingConfig({this.driverLogLevels});

  final TfArg<Map<String, String>>? driverLogLevels;

  @internal
  Map<String, Object?> encode() => {
    'driver_log_levels': ?driverLogLevels?.toTfJson(),
  };
}

/// Typed helper for the `jobs.hive_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateHiveJob {
  const DataprocWorkflowTemplateHiveJob({
    this.continueOnFailure,
    this.jarFileUris,
    this.properties,
    this.queryFileUri,
    this.scriptVariables,
    this.queryList,
  });

  final TfArg<bool>? continueOnFailure;

  final TfArg<List<String>>? jarFileUris;

  final TfArg<Map<String, String>>? properties;

  final TfArg<String>? queryFileUri;

  final TfArg<Map<String, String>>? scriptVariables;

  final DataprocWorkflowTemplateQueryList? queryList;

  @internal
  Map<String, Object?> encode() => {
    'continue_on_failure': ?continueOnFailure?.toTfJson(),
    'jar_file_uris': ?jarFileUris?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'query_file_uri': ?queryFileUri?.toTfJson(),
    'script_variables': ?scriptVariables?.toTfJson(),
    'query_list': ?queryList?.encode(),
  };
}

/// Typed helper for the `jobs.hive_job.query_list` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateQueryList {
  const DataprocWorkflowTemplateQueryList({required this.queries});

  final TfArg<List<String>> queries;

  @internal
  Map<String, Object?> encode() => {'queries': queries.toTfJson()};
}

/// Typed helper for the `jobs.pig_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplatePigJob {
  const DataprocWorkflowTemplatePigJob({
    this.continueOnFailure,
    this.jarFileUris,
    this.properties,
    this.queryFileUri,
    this.scriptVariables,
    this.loggingConfig,
    this.queryList,
  });

  final TfArg<bool>? continueOnFailure;

  final TfArg<List<String>>? jarFileUris;

  final TfArg<Map<String, String>>? properties;

  final TfArg<String>? queryFileUri;

  final TfArg<Map<String, String>>? scriptVariables;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  final DataprocWorkflowTemplateQueryList? queryList;

  @internal
  Map<String, Object?> encode() => {
    'continue_on_failure': ?continueOnFailure?.toTfJson(),
    'jar_file_uris': ?jarFileUris?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'query_file_uri': ?queryFileUri?.toTfJson(),
    'script_variables': ?scriptVariables?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
    'query_list': ?queryList?.encode(),
  };
}

/// Typed helper for the `jobs.presto_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplatePrestoJob {
  const DataprocWorkflowTemplatePrestoJob({
    this.clientTags,
    this.continueOnFailure,
    this.outputFormat,
    this.properties,
    this.queryFileUri,
    this.loggingConfig,
    this.queryList,
  });

  final TfArg<List<String>>? clientTags;

  final TfArg<bool>? continueOnFailure;

  final TfArg<String>? outputFormat;

  final TfArg<Map<String, String>>? properties;

  final TfArg<String>? queryFileUri;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  final DataprocWorkflowTemplateQueryList? queryList;

  @internal
  Map<String, Object?> encode() => {
    'client_tags': ?clientTags?.toTfJson(),
    'continue_on_failure': ?continueOnFailure?.toTfJson(),
    'output_format': ?outputFormat?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'query_file_uri': ?queryFileUri?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
    'query_list': ?queryList?.encode(),
  };
}

/// Typed helper for the `jobs.pyspark_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplatePysparkJob {
  const DataprocWorkflowTemplatePysparkJob({
    this.archiveUris,
    this.args,
    this.fileUris,
    this.jarFileUris,
    required this.mainPythonFileUri,
    this.properties,
    this.pythonFileUris,
    this.loggingConfig,
  });

  final TfArg<List<String>>? archiveUris;

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? fileUris;

  final TfArg<List<String>>? jarFileUris;

  final TfArg<String> mainPythonFileUri;

  final TfArg<Map<String, String>>? properties;

  final TfArg<List<String>>? pythonFileUris;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  @internal
  Map<String, Object?> encode() => {
    'archive_uris': ?archiveUris?.toTfJson(),
    'args': ?args?.toTfJson(),
    'file_uris': ?fileUris?.toTfJson(),
    'jar_file_uris': ?jarFileUris?.toTfJson(),
    'main_python_file_uri': mainPythonFileUri.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'python_file_uris': ?pythonFileUris?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
  };
}

/// Typed helper for the `jobs.scheduling` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateScheduling {
  const DataprocWorkflowTemplateScheduling({
    this.maxFailuresPerHour,
    this.maxFailuresTotal,
  });

  final TfArg<num>? maxFailuresPerHour;

  final TfArg<num>? maxFailuresTotal;

  @internal
  Map<String, Object?> encode() => {
    'max_failures_per_hour': ?maxFailuresPerHour?.toTfJson(),
    'max_failures_total': ?maxFailuresTotal?.toTfJson(),
  };
}

/// Typed helper for the `jobs.spark_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSparkJob {
  const DataprocWorkflowTemplateSparkJob({
    this.archiveUris,
    this.args,
    this.fileUris,
    this.jarFileUris,
    this.mainClass,
    this.mainJarFileUri,
    this.properties,
    this.loggingConfig,
  });

  final TfArg<List<String>>? archiveUris;

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? fileUris;

  final TfArg<List<String>>? jarFileUris;

  final TfArg<String>? mainClass;

  final TfArg<String>? mainJarFileUri;

  final TfArg<Map<String, String>>? properties;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  @internal
  Map<String, Object?> encode() => {
    'archive_uris': ?archiveUris?.toTfJson(),
    'args': ?args?.toTfJson(),
    'file_uris': ?fileUris?.toTfJson(),
    'jar_file_uris': ?jarFileUris?.toTfJson(),
    'main_class': ?mainClass?.toTfJson(),
    'main_jar_file_uri': ?mainJarFileUri?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
  };
}

/// Typed helper for the `jobs.spark_r_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSparkRJob {
  const DataprocWorkflowTemplateSparkRJob({
    this.archiveUris,
    this.args,
    this.fileUris,
    required this.mainRFileUri,
    this.properties,
    this.loggingConfig,
  });

  final TfArg<List<String>>? archiveUris;

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? fileUris;

  final TfArg<String> mainRFileUri;

  final TfArg<Map<String, String>>? properties;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  @internal
  Map<String, Object?> encode() => {
    'archive_uris': ?archiveUris?.toTfJson(),
    'args': ?args?.toTfJson(),
    'file_uris': ?fileUris?.toTfJson(),
    'main_r_file_uri': mainRFileUri.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
  };
}

/// Typed helper for the `jobs.spark_sql_job` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSparkSqlJob {
  const DataprocWorkflowTemplateSparkSqlJob({
    this.jarFileUris,
    this.properties,
    this.queryFileUri,
    this.scriptVariables,
    this.loggingConfig,
    this.queryList,
  });

  final TfArg<List<String>>? jarFileUris;

  final TfArg<Map<String, String>>? properties;

  final TfArg<String>? queryFileUri;

  final TfArg<Map<String, String>>? scriptVariables;

  final DataprocWorkflowTemplateLoggingConfig? loggingConfig;

  final DataprocWorkflowTemplateQueryList? queryList;

  @internal
  Map<String, Object?> encode() => {
    'jar_file_uris': ?jarFileUris?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'query_file_uri': ?queryFileUri?.toTfJson(),
    'script_variables': ?scriptVariables?.toTfJson(),
    'logging_config': ?loggingConfig?.encode(),
    'query_list': ?queryList?.encode(),
  };
}

/// Typed helper for the `parameters` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateParameters {
  const DataprocWorkflowTemplateParameters({
    this.description,
    required this.fields,
    required this.name,
    this.validation,
  });

  final TfArg<String>? description;

  final TfArg<List<String>> fields;

  final TfArg<String> name;

  final DataprocWorkflowTemplateValidation? validation;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'fields': fields.toTfJson(),
    'name': name.toTfJson(),
    'validation': ?validation?.encode(),
  };
}

/// Typed helper for the `parameters.validation` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateValidation {
  const DataprocWorkflowTemplateValidation({this.regex, this.values});

  final DataprocWorkflowTemplateRegex? regex;

  final DataprocWorkflowTemplateValues? values;

  @internal
  Map<String, Object?> encode() => {
    'regex': ?regex?.encode(),
    'values': ?values?.encode(),
  };
}

/// Typed helper for the `parameters.validation.regex` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateRegex {
  const DataprocWorkflowTemplateRegex({required this.regexes});

  final TfArg<List<String>> regexes;

  @internal
  Map<String, Object?> encode() => {'regexes': regexes.toTfJson()};
}

/// Typed helper for the `parameters.validation.values` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateValues {
  const DataprocWorkflowTemplateValues({required this.values});

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {'values': values.toTfJson()};
}

/// Typed helper for the `placement` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplatePlacement {
  const DataprocWorkflowTemplatePlacement({
    this.clusterSelector,
    this.managedCluster,
  });

  final DataprocWorkflowTemplateClusterSelector? clusterSelector;

  final DataprocWorkflowTemplateManagedCluster? managedCluster;

  @internal
  Map<String, Object?> encode() => {
    'cluster_selector': ?clusterSelector?.encode(),
    'managed_cluster': ?managedCluster?.encode(),
  };
}

/// Typed helper for the `placement.cluster_selector` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateClusterSelector {
  const DataprocWorkflowTemplateClusterSelector({
    required this.clusterLabels,
    this.zone,
  });

  final TfArg<Map<String, String>> clusterLabels;

  final TfArg<String>? zone;

  @internal
  Map<String, Object?> encode() => {
    'cluster_labels': clusterLabels.toTfJson(),
    'zone': ?zone?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateManagedCluster {
  const DataprocWorkflowTemplateManagedCluster({
    required this.clusterName,
    this.labels,
    required this.config,
  });

  final TfArg<String> clusterName;

  final TfArg<Map<String, String>>? labels;

  final DataprocWorkflowTemplateConfig config;

  @internal
  Map<String, Object?> encode() => {
    'cluster_name': clusterName.toTfJson(),
    'labels': ?labels?.toTfJson(),
    'config': config.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateConfig {
  const DataprocWorkflowTemplateConfig({
    this.stagingBucket,
    this.tempBucket,
    this.autoscalingConfig,
    this.encryptionConfig,
    this.endpointConfig,
    this.gceClusterConfig,
    this.initializationActions,
    this.lifecycleConfig,
    this.masterConfig,
    this.masterFlexibleConfig,
    this.secondaryWorkerConfig,
    this.secondaryWorkerFlexibleConfig,
    this.securityConfig,
    this.softwareConfig,
    this.workerConfig,
    this.workerFlexibleConfig,
  });

  final TfArg<String>? stagingBucket;

  final TfArg<String>? tempBucket;

  final DataprocWorkflowTemplateAutoscalingConfig? autoscalingConfig;

  final DataprocWorkflowTemplateConfigEncryptionConfig? encryptionConfig;

  final DataprocWorkflowTemplateEndpointConfig? endpointConfig;

  final DataprocWorkflowTemplateGceClusterConfig? gceClusterConfig;

  final List<DataprocWorkflowTemplateInitializationActions>?
  initializationActions;

  final DataprocWorkflowTemplateLifecycleConfig? lifecycleConfig;

  final DataprocWorkflowTemplateMasterConfig? masterConfig;

  final DataprocWorkflowTemplateMasterFlexibleConfig? masterFlexibleConfig;

  final DataprocWorkflowTemplateSecondaryWorkerConfig? secondaryWorkerConfig;

  final DataprocWorkflowTemplateSecondaryWorkerFlexibleConfig?
  secondaryWorkerFlexibleConfig;

  final DataprocWorkflowTemplateSecurityConfig? securityConfig;

  final DataprocWorkflowTemplateSoftwareConfig? softwareConfig;

  final DataprocWorkflowTemplateWorkerConfig? workerConfig;

  final DataprocWorkflowTemplateWorkerFlexibleConfig? workerFlexibleConfig;

  @internal
  Map<String, Object?> encode() => {
    'staging_bucket': ?stagingBucket?.toTfJson(),
    'temp_bucket': ?tempBucket?.toTfJson(),
    'autoscaling_config': ?autoscalingConfig?.encode(),
    'encryption_config': ?encryptionConfig?.encode(),
    'endpoint_config': ?endpointConfig?.encode(),
    'gce_cluster_config': ?gceClusterConfig?.encode(),
    if (initializationActions != null)
      'initialization_actions': [
        for (final e in initializationActions!) e.encode(),
      ],
    'lifecycle_config': ?lifecycleConfig?.encode(),
    'master_config': ?masterConfig?.encode(),
    'master_flexible_config': ?masterFlexibleConfig?.encode(),
    'secondary_worker_config': ?secondaryWorkerConfig?.encode(),
    'secondary_worker_flexible_config': ?secondaryWorkerFlexibleConfig
        ?.encode(),
    'security_config': ?securityConfig?.encode(),
    'software_config': ?softwareConfig?.encode(),
    'worker_config': ?workerConfig?.encode(),
    'worker_flexible_config': ?workerFlexibleConfig?.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.autoscaling_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateAutoscalingConfig {
  const DataprocWorkflowTemplateAutoscalingConfig({this.policy});

  final TfArg<String>? policy;

  @internal
  Map<String, Object?> encode() => {'policy': ?policy?.toTfJson()};
}

/// Typed helper for the `placement.managed_cluster.config.encryption_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateConfigEncryptionConfig {
  const DataprocWorkflowTemplateConfigEncryptionConfig({this.gcePdKmsKeyName});

  final TfArg<String>? gcePdKmsKeyName;

  @internal
  Map<String, Object?> encode() => {
    'gce_pd_kms_key_name': ?gcePdKmsKeyName?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.endpoint_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateEndpointConfig {
  const DataprocWorkflowTemplateEndpointConfig({this.enableHttpPortAccess});

  final TfArg<bool>? enableHttpPortAccess;

  @internal
  Map<String, Object?> encode() => {
    'enable_http_port_access': ?enableHttpPortAccess?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.gce_cluster_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateGceClusterConfig {
  const DataprocWorkflowTemplateGceClusterConfig({
    this.internalIpOnly,
    this.metadata,
    this.network,
    this.privateIpv6GoogleAccess,
    this.serviceAccount,
    this.serviceAccountScopes,
    this.subnetwork,
    this.tags,
    this.zone,
    this.multiZoneConfig,
    this.nodeGroupAffinity,
    this.reservationAffinity,
    this.shieldedInstanceConfig,
  });

  final TfArg<bool>? internalIpOnly;

  final TfArg<Map<String, String>>? metadata;

  final RefTo<GoogleComputeNetwork>? network;

  final DataprocWorkflowTemplatePrivateIpv6GoogleAccess?
  privateIpv6GoogleAccess;

  final RefTo<GoogleServiceAccount>? serviceAccount;

  final TfArg<List<String>>? serviceAccountScopes;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  final TfArg<List<String>>? tags;

  final TfArg<String>? zone;

  final DataprocWorkflowTemplateMultiZoneConfig? multiZoneConfig;

  final DataprocWorkflowTemplateNodeGroupAffinity? nodeGroupAffinity;

  final DataprocWorkflowTemplateReservationAffinity? reservationAffinity;

  final DataprocWorkflowTemplateShieldedInstanceConfig? shieldedInstanceConfig;

  @internal
  Map<String, Object?> encode() => {
    'internal_ip_only': ?internalIpOnly?.toTfJson(),
    'metadata': ?metadata?.toTfJson(),
    'network': ?network?.encodeAs('id').toTfJson(),
    'private_ipv6_google_access': ?privateIpv6GoogleAccess?.toTfJson(),
    'service_account': ?serviceAccount?.encodeAs('email').toTfJson(),
    'service_account_scopes': ?serviceAccountScopes?.toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('id').toTfJson(),
    'tags': ?tags?.toTfJson(),
    'zone': ?zone?.toTfJson(),
    'multi_zone_config': ?multiZoneConfig?.encode(),
    'node_group_affinity': ?nodeGroupAffinity?.encode(),
    'reservation_affinity': ?reservationAffinity?.encode(),
    'shielded_instance_config': ?shieldedInstanceConfig?.encode(),
  };
}

/// `private_ipv6_google_access` — derived from the provider schema description.
extension type const DataprocWorkflowTemplatePrivateIpv6GoogleAccess._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataprocWorkflowTemplatePrivateIpv6GoogleAccess.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplatePrivateIpv6GoogleAccess.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplatePrivateIpv6GoogleAccess.arg(TfArg<String> arg)
    : this._(arg);

  static const inheritFromSubnetwork =
      DataprocWorkflowTemplatePrivateIpv6GoogleAccess._(
        TfArgLiteral('INHERIT_FROM_SUBNETWORK'),
      );
  static const outbound = DataprocWorkflowTemplatePrivateIpv6GoogleAccess._(
    TfArgLiteral('OUTBOUND'),
  );
  static const bidirectional =
      DataprocWorkflowTemplatePrivateIpv6GoogleAccess._(
        TfArgLiteral('BIDIRECTIONAL'),
      );

  static const List<DataprocWorkflowTemplatePrivateIpv6GoogleAccess> values = [
    inheritFromSubnetwork,
    outbound,
    bidirectional,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.gce_cluster_config.multi_zone_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateMultiZoneConfig {
  const DataprocWorkflowTemplateMultiZoneConfig({this.targetShape});

  final DataprocWorkflowTemplateTargetShape? targetShape;

  @internal
  Map<String, Object?> encode() => {'target_shape': ?targetShape?.toTfJson()};
}

/// `target_shape` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateTargetShape._(TfArg<String> _)
    implements TfArg<String> {
  DataprocWorkflowTemplateTargetShape.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateTargetShape.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateTargetShape.arg(TfArg<String> arg)
    : this._(arg);

  static const any = DataprocWorkflowTemplateTargetShape._(TfArgLiteral('ANY'));

  static const List<DataprocWorkflowTemplateTargetShape> values = [any];
}

/// Typed helper for the `placement.managed_cluster.config.gce_cluster_config.node_group_affinity` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateNodeGroupAffinity {
  const DataprocWorkflowTemplateNodeGroupAffinity({required this.nodeGroup});

  final TfArg<String> nodeGroup;

  @internal
  Map<String, Object?> encode() => {'node_group': nodeGroup.toTfJson()};
}

/// Typed helper for the `placement.managed_cluster.config.gce_cluster_config.reservation_affinity` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateReservationAffinity {
  const DataprocWorkflowTemplateReservationAffinity({
    this.consumeReservationType,
    this.key,
    this.values,
  });

  final DataprocWorkflowTemplateConsumeReservationType? consumeReservationType;

  final TfArg<String>? key;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'consume_reservation_type': ?consumeReservationType?.toTfJson(),
    'key': ?key?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// `consume_reservation_type` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateConsumeReservationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataprocWorkflowTemplateConsumeReservationType.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateConsumeReservationType.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateConsumeReservationType.arg(TfArg<String> arg)
    : this._(arg);

  static const noReservation = DataprocWorkflowTemplateConsumeReservationType._(
    TfArgLiteral('NO_RESERVATION'),
  );
  static const anyReservation =
      DataprocWorkflowTemplateConsumeReservationType._(
        TfArgLiteral('ANY_RESERVATION'),
      );
  static const specificReservation =
      DataprocWorkflowTemplateConsumeReservationType._(
        TfArgLiteral('SPECIFIC_RESERVATION'),
      );

  static const List<DataprocWorkflowTemplateConsumeReservationType> values = [
    noReservation,
    anyReservation,
    specificReservation,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.gce_cluster_config.shielded_instance_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateShieldedInstanceConfig {
  const DataprocWorkflowTemplateShieldedInstanceConfig({
    this.enableIntegrityMonitoring,
    this.enableSecureBoot,
    this.enableVtpm,
  });

  final TfArg<bool>? enableIntegrityMonitoring;

  final TfArg<bool>? enableSecureBoot;

  final TfArg<bool>? enableVtpm;

  @internal
  Map<String, Object?> encode() => {
    'enable_integrity_monitoring': ?enableIntegrityMonitoring?.toTfJson(),
    'enable_secure_boot': ?enableSecureBoot?.toTfJson(),
    'enable_vtpm': ?enableVtpm?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.initialization_actions` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateInitializationActions {
  const DataprocWorkflowTemplateInitializationActions({
    this.executableFile,
    this.executionTimeout,
  });

  final TfArg<String>? executableFile;

  final TfArg<String>? executionTimeout;

  @internal
  Map<String, Object?> encode() => {
    'executable_file': ?executableFile?.toTfJson(),
    'execution_timeout': ?executionTimeout?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.lifecycle_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateLifecycleConfig {
  const DataprocWorkflowTemplateLifecycleConfig({
    this.autoDeleteTime,
    this.autoDeleteTtl,
    this.idleDeleteTtl,
  });

  final TfArg<String>? autoDeleteTime;

  final TfArg<String>? autoDeleteTtl;

  final TfArg<String>? idleDeleteTtl;

  @internal
  Map<String, Object?> encode() => {
    'auto_delete_time': ?autoDeleteTime?.toTfJson(),
    'auto_delete_ttl': ?autoDeleteTtl?.toTfJson(),
    'idle_delete_ttl': ?idleDeleteTtl?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.master_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateMasterConfig {
  const DataprocWorkflowTemplateMasterConfig({
    this.image,
    this.machineType,
    this.minCpuPlatform,
    this.numInstances,
    this.preemptibility,
    this.accelerators,
    this.diskConfig,
    this.instanceFlexibilityPolicy,
  });

  final TfArg<String>? image;

  final TfArg<String>? machineType;

  final TfArg<String>? minCpuPlatform;

  final TfArg<num>? numInstances;

  final DataprocWorkflowTemplatePreemptibility? preemptibility;

  final List<DataprocWorkflowTemplateAccelerators>? accelerators;

  final DataprocWorkflowTemplateDiskConfig? diskConfig;

  final DataprocWorkflowTemplateMasterConfigInstanceFlexibilityPolicy?
  instanceFlexibilityPolicy;

  @internal
  Map<String, Object?> encode() => {
    'image': ?image?.toTfJson(),
    'machine_type': ?machineType?.toTfJson(),
    'min_cpu_platform': ?minCpuPlatform?.toTfJson(),
    'num_instances': ?numInstances?.toTfJson(),
    'preemptibility': ?preemptibility?.toTfJson(),
    if (accelerators != null)
      'accelerators': [for (final e in accelerators!) e.encode()],
    'disk_config': ?diskConfig?.encode(),
    'instance_flexibility_policy': ?instanceFlexibilityPolicy?.encode(),
  };
}

/// `preemptibility` — derived from the provider schema description.
extension type const DataprocWorkflowTemplatePreemptibility._(TfArg<String> _)
    implements TfArg<String> {
  DataprocWorkflowTemplatePreemptibility.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplatePreemptibility.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplatePreemptibility.arg(TfArg<String> arg)
    : this._(arg);

  static const nonPreemptible = DataprocWorkflowTemplatePreemptibility._(
    TfArgLiteral('NON_PREEMPTIBLE'),
  );
  static const preemptible = DataprocWorkflowTemplatePreemptibility._(
    TfArgLiteral('PREEMPTIBLE'),
  );
  static const spot = DataprocWorkflowTemplatePreemptibility._(
    TfArgLiteral('SPOT'),
  );

  static const List<DataprocWorkflowTemplatePreemptibility> values = [
    nonPreemptible,
    preemptible,
    spot,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.master_config.accelerators` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateAccelerators {
  const DataprocWorkflowTemplateAccelerators({
    this.acceleratorCount,
    this.acceleratorType,
  });

  final TfArg<num>? acceleratorCount;

  final TfArg<String>? acceleratorType;

  @internal
  Map<String, Object?> encode() => {
    'accelerator_count': ?acceleratorCount?.toTfJson(),
    'accelerator_type': ?acceleratorType?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.master_config.disk_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateDiskConfig {
  const DataprocWorkflowTemplateDiskConfig({
    this.bootDiskProvisionedIops,
    this.bootDiskProvisionedThroughput,
    this.bootDiskSizeGb,
    this.bootDiskType,
    this.localSsdInterface,
    this.numLocalSsds,
    this.attachedDiskConfig,
  });

  final TfArg<num>? bootDiskProvisionedIops;

  final TfArg<num>? bootDiskProvisionedThroughput;

  final TfArg<num>? bootDiskSizeGb;

  final DataprocWorkflowTemplateBootDiskType? bootDiskType;

  final DataprocWorkflowTemplateLocalSsdInterface? localSsdInterface;

  final TfArg<num>? numLocalSsds;

  final List<DataprocWorkflowTemplateAttachedDiskConfig>? attachedDiskConfig;

  @internal
  Map<String, Object?> encode() => {
    'boot_disk_provisioned_iops': ?bootDiskProvisionedIops?.toTfJson(),
    'boot_disk_provisioned_throughput': ?bootDiskProvisionedThroughput
        ?.toTfJson(),
    'boot_disk_size_gb': ?bootDiskSizeGb?.toTfJson(),
    'boot_disk_type': ?bootDiskType?.toTfJson(),
    'local_ssd_interface': ?localSsdInterface?.toTfJson(),
    'num_local_ssds': ?numLocalSsds?.toTfJson(),
    if (attachedDiskConfig != null)
      'attached_disk_config': [for (final e in attachedDiskConfig!) e.encode()],
  };
}

/// `boot_disk_type` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateBootDiskType._(TfArg<String> _)
    implements TfArg<String> {
  DataprocWorkflowTemplateBootDiskType.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateBootDiskType.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateBootDiskType.arg(TfArg<String> arg)
    : this._(arg);

  static const pdBalanced = DataprocWorkflowTemplateBootDiskType._(
    TfArgLiteral('pd-balanced'),
  );
  static const pdSsd = DataprocWorkflowTemplateBootDiskType._(
    TfArgLiteral('pd-ssd'),
  );
  static const pdStandard = DataprocWorkflowTemplateBootDiskType._(
    TfArgLiteral('pd-standard'),
  );

  static const List<DataprocWorkflowTemplateBootDiskType> values = [
    pdBalanced,
    pdSsd,
    pdStandard,
  ];
}

/// `local_ssd_interface` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateLocalSsdInterface._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataprocWorkflowTemplateLocalSsdInterface.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateLocalSsdInterface.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateLocalSsdInterface.arg(TfArg<String> arg)
    : this._(arg);

  static const scsi = DataprocWorkflowTemplateLocalSsdInterface._(
    TfArgLiteral('scsi'),
  );
  static const nvme = DataprocWorkflowTemplateLocalSsdInterface._(
    TfArgLiteral('nvme'),
  );

  static const List<DataprocWorkflowTemplateLocalSsdInterface> values = [
    scsi,
    nvme,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.master_config.disk_config.attached_disk_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateAttachedDiskConfig {
  const DataprocWorkflowTemplateAttachedDiskConfig({
    this.diskSizeGb,
    this.diskType,
    this.provisionedIops,
    this.provisionedThroughput,
    this.type,
  });

  final TfArg<num>? diskSizeGb;

  final DataprocWorkflowTemplateDiskType? diskType;

  final TfArg<num>? provisionedIops;

  final TfArg<num>? provisionedThroughput;

  final TfArg<String>? type;

  @internal
  Map<String, Object?> encode() => {
    'disk_size_gb': ?diskSizeGb?.toTfJson(),
    'disk_type': ?diskType?.toTfJson(),
    'provisioned_iops': ?provisionedIops?.toTfJson(),
    'provisioned_throughput': ?provisionedThroughput?.toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// `disk_type` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateDiskType._(TfArg<String> _)
    implements TfArg<String> {
  DataprocWorkflowTemplateDiskType.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateDiskType.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateDiskType.arg(TfArg<String> arg) : this._(arg);

  static const hyperdiskBalanced = DataprocWorkflowTemplateDiskType._(
    TfArgLiteral('HYPERDISK_BALANCED'),
  );
  static const hyperdiskExtreme = DataprocWorkflowTemplateDiskType._(
    TfArgLiteral('HYPERDISK_EXTREME'),
  );
  static const hyperdiskMl = DataprocWorkflowTemplateDiskType._(
    TfArgLiteral('HYPERDISK_ML'),
  );
  static const hyperdiskThroughput = DataprocWorkflowTemplateDiskType._(
    TfArgLiteral('HYPERDISK_THROUGHPUT'),
  );

  static const List<DataprocWorkflowTemplateDiskType> values = [
    hyperdiskBalanced,
    hyperdiskExtreme,
    hyperdiskMl,
    hyperdiskThroughput,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.master_config.instance_flexibility_policy` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateMasterConfigInstanceFlexibilityPolicy {
  const DataprocWorkflowTemplateMasterConfigInstanceFlexibilityPolicy({
    this.instanceSelectionList,
  });

  final List<DataprocWorkflowTemplateInstanceSelectionList>?
  instanceSelectionList;

  @internal
  Map<String, Object?> encode() => {
    if (instanceSelectionList != null)
      'instance_selection_list': [
        for (final e in instanceSelectionList!) e.encode(),
      ],
  };
}

/// Typed helper for the `placement.managed_cluster.config.master_config.instance_flexibility_policy.instance_selection_list` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataprocWorkflowTemplateInstanceSelectionList {
  const DataprocWorkflowTemplateInstanceSelectionList({
    this.machineTypes,
    this.rank,
    this.diskConfig,
  });

  final TfArg<List<String>>? machineTypes;

  final TfArg<num>? rank;

  final DataprocWorkflowTemplateDiskConfig? diskConfig;

  @internal
  Map<String, Object?> encode() => {
    'machine_types': ?machineTypes?.toTfJson(),
    'rank': ?rank?.toTfJson(),
    'disk_config': ?diskConfig?.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.master_flexible_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateMasterFlexibleConfig {
  const DataprocWorkflowTemplateMasterFlexibleConfig({
    this.bootDiskSizeGb,
    this.coreCount,
    this.hardwareClass,
    this.numInstances,
  });

  final TfArg<num>? bootDiskSizeGb;

  final TfArg<num>? coreCount;

  final DataprocWorkflowTemplateHardwareClass? hardwareClass;

  final TfArg<num>? numInstances;

  @internal
  Map<String, Object?> encode() => {
    'boot_disk_size_gb': ?bootDiskSizeGb?.toTfJson(),
    'core_count': ?coreCount?.toTfJson(),
    'hardware_class': ?hardwareClass?.toTfJson(),
    'num_instances': ?numInstances?.toTfJson(),
  };
}

/// `hardware_class` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateHardwareClass._(TfArg<String> _)
    implements TfArg<String> {
  DataprocWorkflowTemplateHardwareClass.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateHardwareClass.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateHardwareClass.arg(TfArg<String> arg)
    : this._(arg);

  static const standard = DataprocWorkflowTemplateHardwareClass._(
    TfArgLiteral('STANDARD'),
  );
  static const performance = DataprocWorkflowTemplateHardwareClass._(
    TfArgLiteral('PERFORMANCE'),
  );

  static const List<DataprocWorkflowTemplateHardwareClass> values = [
    standard,
    performance,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.secondary_worker_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSecondaryWorkerConfig {
  const DataprocWorkflowTemplateSecondaryWorkerConfig({
    this.image,
    this.machineType,
    this.minCpuPlatform,
    this.numInstances,
    this.preemptibility,
    this.accelerators,
    this.diskConfig,
    this.instanceFlexibilityPolicy,
  });

  final TfArg<String>? image;

  final TfArg<String>? machineType;

  final TfArg<String>? minCpuPlatform;

  final TfArg<num>? numInstances;

  final DataprocWorkflowTemplatePreemptibility? preemptibility;

  final List<DataprocWorkflowTemplateAccelerators>? accelerators;

  final DataprocWorkflowTemplateDiskConfig? diskConfig;

  final DataprocWorkflowTemplateSecondaryWorkerConfigInstanceFlexibilityPolicy?
  instanceFlexibilityPolicy;

  @internal
  Map<String, Object?> encode() => {
    'image': ?image?.toTfJson(),
    'machine_type': ?machineType?.toTfJson(),
    'min_cpu_platform': ?minCpuPlatform?.toTfJson(),
    'num_instances': ?numInstances?.toTfJson(),
    'preemptibility': ?preemptibility?.toTfJson(),
    if (accelerators != null)
      'accelerators': [for (final e in accelerators!) e.encode()],
    'disk_config': ?diskConfig?.encode(),
    'instance_flexibility_policy': ?instanceFlexibilityPolicy?.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.secondary_worker_config.instance_flexibility_policy` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSecondaryWorkerConfigInstanceFlexibilityPolicy {
  const DataprocWorkflowTemplateSecondaryWorkerConfigInstanceFlexibilityPolicy({
    this.instanceSelectionList,
    this.provisioningModelMix,
  });

  final List<DataprocWorkflowTemplateInstanceSelectionList>?
  instanceSelectionList;

  final DataprocWorkflowTemplateProvisioningModelMix? provisioningModelMix;

  @internal
  Map<String, Object?> encode() => {
    if (instanceSelectionList != null)
      'instance_selection_list': [
        for (final e in instanceSelectionList!) e.encode(),
      ],
    'provisioning_model_mix': ?provisioningModelMix?.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.secondary_worker_config.instance_flexibility_policy.provisioning_model_mix` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateProvisioningModelMix {
  const DataprocWorkflowTemplateProvisioningModelMix({
    this.standardCapacityBase,
    this.standardCapacityPercentAboveBase,
  });

  final TfArg<num>? standardCapacityBase;

  final TfArg<num>? standardCapacityPercentAboveBase;

  @internal
  Map<String, Object?> encode() => {
    'standard_capacity_base': ?standardCapacityBase?.toTfJson(),
    'standard_capacity_percent_above_base': ?standardCapacityPercentAboveBase
        ?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.secondary_worker_flexible_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSecondaryWorkerFlexibleConfig {
  const DataprocWorkflowTemplateSecondaryWorkerFlexibleConfig({
    this.bootDiskSizeGb,
    this.coreCount,
    this.hardwareClass,
    this.numInstances,
  });

  final TfArg<num>? bootDiskSizeGb;

  final TfArg<num>? coreCount;

  final DataprocWorkflowTemplateHardwareClass? hardwareClass;

  final TfArg<num>? numInstances;

  @internal
  Map<String, Object?> encode() => {
    'boot_disk_size_gb': ?bootDiskSizeGb?.toTfJson(),
    'core_count': ?coreCount?.toTfJson(),
    'hardware_class': ?hardwareClass?.toTfJson(),
    'num_instances': ?numInstances?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.security_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSecurityConfig {
  const DataprocWorkflowTemplateSecurityConfig({this.kerberosConfig});

  final DataprocWorkflowTemplateKerberosConfig? kerberosConfig;

  @internal
  Map<String, Object?> encode() => {
    'kerberos_config': ?kerberosConfig?.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.security_config.kerberos_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateKerberosConfig {
  const DataprocWorkflowTemplateKerberosConfig({
    this.crossRealmTrustAdminServer,
    this.crossRealmTrustKdc,
    this.crossRealmTrustRealm,
    this.crossRealmTrustSharedPassword,
    this.enableKerberos,
    this.kdcDbKey,
    this.keyPassword,
    this.keystore,
    this.keystorePassword,
    this.kmsKey,
    this.realm,
    this.rootPrincipalPassword,
    this.tgtLifetimeHours,
    this.truststore,
    this.truststorePassword,
  });

  final TfArg<String>? crossRealmTrustAdminServer;

  final TfArg<String>? crossRealmTrustKdc;

  final TfArg<String>? crossRealmTrustRealm;

  final TfArg<String>? crossRealmTrustSharedPassword;

  final TfArg<bool>? enableKerberos;

  final TfArg<String>? kdcDbKey;

  final TfArg<String>? keyPassword;

  final TfArg<String>? keystore;

  final TfArg<String>? keystorePassword;

  final RefTo<GoogleKmsCryptoKey>? kmsKey;

  final TfArg<String>? realm;

  final TfArg<String>? rootPrincipalPassword;

  final TfArg<num>? tgtLifetimeHours;

  final TfArg<String>? truststore;

  final TfArg<String>? truststorePassword;

  @internal
  Map<String, Object?> encode() => {
    'cross_realm_trust_admin_server': ?crossRealmTrustAdminServer?.toTfJson(),
    'cross_realm_trust_kdc': ?crossRealmTrustKdc?.toTfJson(),
    'cross_realm_trust_realm': ?crossRealmTrustRealm?.toTfJson(),
    'cross_realm_trust_shared_password': ?crossRealmTrustSharedPassword
        ?.toTfJson(),
    'enable_kerberos': ?enableKerberos?.toTfJson(),
    'kdc_db_key': ?kdcDbKey?.toTfJson(),
    'key_password': ?keyPassword?.toTfJson(),
    'keystore': ?keystore?.toTfJson(),
    'keystore_password': ?keystorePassword?.toTfJson(),
    'kms_key': ?kmsKey?.encodeAs('id').toTfJson(),
    'realm': ?realm?.toTfJson(),
    'root_principal_password': ?rootPrincipalPassword?.toTfJson(),
    'tgt_lifetime_hours': ?tgtLifetimeHours?.toTfJson(),
    'truststore': ?truststore?.toTfJson(),
    'truststore_password': ?truststorePassword?.toTfJson(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.software_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateSoftwareConfig {
  const DataprocWorkflowTemplateSoftwareConfig({
    this.imageVersion,
    this.optionalComponents,
    this.properties,
  });

  final TfArg<String>? imageVersion;

  final List<DataprocWorkflowTemplateOptionalComponents>? optionalComponents;

  final TfArg<Map<String, String>>? properties;

  @internal
  Map<String, Object?> encode() => {
    'image_version': ?imageVersion?.toTfJson(),
    'optional_components': ?optionalComponents?.toTfJson(),
    'properties': ?properties?.toTfJson(),
  };
}

/// `optional_components` — derived from the provider schema description.
extension type const DataprocWorkflowTemplateOptionalComponents._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataprocWorkflowTemplateOptionalComponents.variable(String name)
    : this._(TfArg.variable(name));
  DataprocWorkflowTemplateOptionalComponents.expression(String template)
    : this._(TfArg.expression(template));
  const DataprocWorkflowTemplateOptionalComponents.arg(TfArg<String> arg)
    : this._(arg);
  DataprocWorkflowTemplateOptionalComponents.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const alloydbConnector = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('ALLOYDB_CONNECTOR'),
  );
  static const anaconda = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('ANACONDA'),
  );
  static const delta = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('DELTA'),
  );
  static const docker = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('DOCKER'),
  );
  static const druid = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('DRUID'),
  );
  static const flink = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('FLINK'),
  );
  static const hbase = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('HBASE'),
  );
  static const hiveWebhcat = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('HIVE_WEBHCAT'),
  );
  static const hudi = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('HUDI'),
  );
  static const iceberg = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('ICEBERG'),
  );
  static const jupyter = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('JUPYTER'),
  );
  static const pig = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('PIG'),
  );
  static const presto = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('PRESTO'),
  );
  static const trino = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('TRINO'),
  );
  static const ranger = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('RANGER'),
  );
  static const solr = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('SOLR'),
  );
  static const zeppelin = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('ZEPPELIN'),
  );
  static const zookeeper = DataprocWorkflowTemplateOptionalComponents._(
    TfArgLiteral('ZOOKEEPER'),
  );
  static const jupyterKernelGateway =
      DataprocWorkflowTemplateOptionalComponents._(
        TfArgLiteral('JUPYTER_KERNEL_GATEWAY'),
      );

  static const List<DataprocWorkflowTemplateOptionalComponents> values = [
    alloydbConnector,
    anaconda,
    delta,
    docker,
    druid,
    flink,
    hbase,
    hiveWebhcat,
    hudi,
    iceberg,
    jupyter,
    pig,
    presto,
    trino,
    ranger,
    solr,
    zeppelin,
    zookeeper,
    jupyterKernelGateway,
  ];
}

/// Typed helper for the `placement.managed_cluster.config.worker_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateWorkerConfig {
  const DataprocWorkflowTemplateWorkerConfig({
    this.image,
    this.machineType,
    this.minCpuPlatform,
    this.numInstances,
    this.preemptibility,
    this.accelerators,
    this.diskConfig,
    this.instanceFlexibilityPolicy,
  });

  final TfArg<String>? image;

  final TfArg<String>? machineType;

  final TfArg<String>? minCpuPlatform;

  final TfArg<num>? numInstances;

  final DataprocWorkflowTemplatePreemptibility? preemptibility;

  final List<DataprocWorkflowTemplateAccelerators>? accelerators;

  final DataprocWorkflowTemplateDiskConfig? diskConfig;

  final DataprocWorkflowTemplateMasterConfigInstanceFlexibilityPolicy?
  instanceFlexibilityPolicy;

  @internal
  Map<String, Object?> encode() => {
    'image': ?image?.toTfJson(),
    'machine_type': ?machineType?.toTfJson(),
    'min_cpu_platform': ?minCpuPlatform?.toTfJson(),
    'num_instances': ?numInstances?.toTfJson(),
    'preemptibility': ?preemptibility?.toTfJson(),
    if (accelerators != null)
      'accelerators': [for (final e in accelerators!) e.encode()],
    'disk_config': ?diskConfig?.encode(),
    'instance_flexibility_policy': ?instanceFlexibilityPolicy?.encode(),
  };
}

/// Typed helper for the `placement.managed_cluster.config.worker_flexible_config` block of
/// `google_dataproc_workflow_template` (derived from provider schema).
@immutable
final class DataprocWorkflowTemplateWorkerFlexibleConfig {
  const DataprocWorkflowTemplateWorkerFlexibleConfig({
    this.bootDiskSizeGb,
    this.coreCount,
    this.hardwareClass,
    this.numInstances,
  });

  final TfArg<num>? bootDiskSizeGb;

  final TfArg<num>? coreCount;

  final DataprocWorkflowTemplateHardwareClass? hardwareClass;

  final TfArg<num>? numInstances;

  @internal
  Map<String, Object?> encode() => {
    'boot_disk_size_gb': ?bootDiskSizeGb?.toTfJson(),
    'core_count': ?coreCount?.toTfJson(),
    'hardware_class': ?hardwareClass?.toTfJson(),
    'num_instances': ?numInstances?.toTfJson(),
  };
}

/// Factory wrapper for `google_dataproc_workflow_template`.
///
/// Dataproc **workflow template** — reusable DAG metadata (placement +
/// job steps). Creating a template does **not** instantiate a cluster
/// or start jobs; instantiate later via `gcloud dataproc
/// workflow-templates instantiate` (or the API).
///
/// Prefer a thin smoke stack: [location] `us-central1`,
/// [placement].`managedCluster` with `clusterName` + GCE `zone` only
/// (no live cluster), one [jobs] Spark step, and [deletionPolicy]
/// `DELETE`. Do not pair this factory with [GoogleDataprocCluster],
/// [GoogleDataprocJob], or [GoogleDataprocBatch].
///
/// Enable `dataproc.googleapis.com` via [GoogleProjectService] before
/// apply.
///
/// Example:
/// ```dart
/// GoogleDataprocWorkflowTemplate(
///   'sparkpi',
///   name: TfArg.literal('terradart-wf'),
///   location: TfArg.literal('us-central1'),
///   placement: DataprocWorkflowTemplatePlacement(
///     managedCluster: .new(
///       clusterName: TfArg.literal('terradart-wf-cluster'),
///       config: .new(
///         gceClusterConfig: .new(
///           zone: TfArg.literal('us-central1-a'),
///         ),
///       ),
///     ),
///   ),
///   jobs: [
///     DataprocWorkflowTemplateJobs(
///       stepId: TfArg.literal('sparkpi'),
///       sparkJob: .new(
///         mainClass: TfArg.literal('org.apache.spark.examples.SparkPi'),
///       ),
///     ),
///   ],
///   deletionPolicy: TfArg.literal('DELETE'),
/// );
/// ```
final class GoogleDataprocWorkflowTemplate extends Resource {
  GoogleDataprocWorkflowTemplate(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required DataprocWorkflowTemplatePlacement placement,
    required List<DataprocWorkflowTemplateJobs> jobs,
    List<DataprocWorkflowTemplateParameters>? parameters,
    TfArg<String>? dagTimeout,
    DataprocWorkflowTemplateEncryptionConfig? encryptionConfig,
    TfArg<Map<String, String>>? labels,
    TfArg<num>? version,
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
           'location': location,
           'placement': TfArg.literal(placement.encode()),
           'jobs': TfArg.literal([for (final e in jobs) e.encode()]),
           if (parameters != null)
             'parameters': TfArg.literal([
               for (final e in parameters) e.encode(),
             ]),
           'dag_timeout': ?dagTimeout,
           if (encryptionConfig != null)
             'encryption_config': TfArg.literal(encryptionConfig.encode()),
           'labels': ?labels,
           'version': ?version,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataproc_workflow_template';

  @override
  Set<String> get sensitiveFields => _googleDataprocWorkflowTemplateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataprocWorkflowTemplate>`.
  RefTo<GoogleDataprocWorkflowTemplate> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `dag_timeout` attribute.
  TfRef<String> get dagTimeout => TfRef.attribute<String>(this, 'dag_timeout');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');
}
