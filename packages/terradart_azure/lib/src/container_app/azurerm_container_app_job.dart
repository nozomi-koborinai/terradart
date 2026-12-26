// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../container_app/azurerm_container_app_environment.dart'
    show AzurermContainerAppEnvironment;
import '../container_app/azurerm_container_app_environment_storage.dart'
    show AzurermContainerAppEnvironmentStorage;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_container_app_job`.
const Set<String> _azurermContainerAppJobSensitive = <String>{'secret.value'};

/// Exactly one of `event_trigger_config`, `manual_trigger_config`, `schedule_trigger_config` on `azurerm_container_app_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.eventTriggerConfig(...)`.
sealed class ContainerAppJobTriggerConfig {
  const ContainerAppJobTriggerConfig();

  /// Sets `event_trigger_config`.
  const factory ContainerAppJobTriggerConfig.eventTriggerConfig(
    ContainerAppJobEventTriggerConfig eventTriggerConfig,
  ) = ContainerAppJobEventTriggerConfigChoice;

  /// Sets `manual_trigger_config`.
  const factory ContainerAppJobTriggerConfig.manualTriggerConfig(
    ContainerAppJobManualTriggerConfig manualTriggerConfig,
  ) = ContainerAppJobManualTriggerConfigChoice;

  /// Sets `schedule_trigger_config`.
  const factory ContainerAppJobTriggerConfig.scheduleTriggerConfig(
    ContainerAppJobScheduleTriggerConfig scheduleTriggerConfig,
  ) = ContainerAppJobScheduleTriggerConfigChoice;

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

/// The [ContainerAppJobTriggerConfig.eventTriggerConfig] choice: sets `event_trigger_config`.
final class ContainerAppJobEventTriggerConfigChoice
    extends ContainerAppJobTriggerConfig {
  const ContainerAppJobEventTriggerConfigChoice(this.eventTriggerConfig);

  final ContainerAppJobEventTriggerConfig eventTriggerConfig;

  @internal
  @override
  String get blockKey => 'event_trigger_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'event_trigger_config': eventTriggerConfig.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'event_trigger_config': TfArg.literal(eventTriggerConfig.encode()),
  };
}

/// The [ContainerAppJobTriggerConfig.manualTriggerConfig] choice: sets `manual_trigger_config`.
final class ContainerAppJobManualTriggerConfigChoice
    extends ContainerAppJobTriggerConfig {
  const ContainerAppJobManualTriggerConfigChoice(this.manualTriggerConfig);

  final ContainerAppJobManualTriggerConfig manualTriggerConfig;

  @internal
  @override
  String get blockKey => 'manual_trigger_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'manual_trigger_config': manualTriggerConfig.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'manual_trigger_config': TfArg.literal(manualTriggerConfig.encode()),
  };
}

/// The [ContainerAppJobTriggerConfig.scheduleTriggerConfig] choice: sets `schedule_trigger_config`.
final class ContainerAppJobScheduleTriggerConfigChoice
    extends ContainerAppJobTriggerConfig {
  const ContainerAppJobScheduleTriggerConfigChoice(this.scheduleTriggerConfig);

  final ContainerAppJobScheduleTriggerConfig scheduleTriggerConfig;

  @internal
  @override
  String get blockKey => 'schedule_trigger_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'schedule_trigger_config': scheduleTriggerConfig.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'schedule_trigger_config': TfArg.literal(scheduleTriggerConfig.encode()),
  };
}

/// Typed helper for the `event_trigger_config` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobEventTriggerConfig {
  const ContainerAppJobEventTriggerConfig({
    this.parallelism,
    this.replicaCompletionCount,
    this.scale,
  });

  final TfArg<num>? parallelism;

  final TfArg<num>? replicaCompletionCount;

  final List<ContainerAppJobScale>? scale;

  @internal
  Map<String, Object?> encode() => {
    'parallelism': ?parallelism?.toTfJson(),
    'replica_completion_count': ?replicaCompletionCount?.toTfJson(),
    if (scale != null) 'scale': [for (final e in scale!) e.encode()],
  };
}

/// Typed helper for the `event_trigger_config.scale` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobScale {
  const ContainerAppJobScale({
    this.maxExecutions,
    this.minExecutions,
    this.pollingIntervalInSeconds,
    this.rules,
  });

  final TfArg<num>? maxExecutions;

  final TfArg<num>? minExecutions;

  final TfArg<num>? pollingIntervalInSeconds;

  final List<ContainerAppJobRules>? rules;

  @internal
  Map<String, Object?> encode() => {
    'max_executions': ?maxExecutions?.toTfJson(),
    'min_executions': ?minExecutions?.toTfJson(),
    'polling_interval_in_seconds': ?pollingIntervalInSeconds?.toTfJson(),
    if (rules != null) 'rules': [for (final e in rules!) e.encode()],
  };
}

/// Typed helper for the `event_trigger_config.scale.rules` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobRules {
  const ContainerAppJobRules({
    required this.customRuleType,
    this.identityId,
    required this.metadata,
    required this.name,
    this.authentication,
  });

  final ContainerAppJobCustomRuleType customRuleType;

  final RefTo<AzurermUserAssignedIdentity>? identityId;

  final TfArg<Map<String, String>> metadata;

  final TfArg<String> name;

  final List<ContainerAppJobAuthentication>? authentication;

  @internal
  Map<String, Object?> encode() => {
    'custom_rule_type': customRuleType.toTfJson(),
    'identity_id': ?identityId?.encodeAs('id').toTfJson(),
    'metadata': metadata.toTfJson(),
    'name': name.toTfJson(),
    if (authentication != null)
      'authentication': [for (final e in authentication!) e.encode()],
  };
}

/// `custom_rule_type` — derived from the provider schema description.
extension type const ContainerAppJobCustomRuleType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppJobCustomRuleType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerAppJobCustomRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppJobCustomRuleType.arg(TfArg<String> arg) : this._(arg);

  static const activemq = ContainerAppJobCustomRuleType._(
    TfArgLiteral('activemq'),
  );
  static const artemisQueue = ContainerAppJobCustomRuleType._(
    TfArgLiteral('artemis-queue'),
  );
  static const kafka = ContainerAppJobCustomRuleType._(TfArgLiteral('kafka'));
  static const pulsar = ContainerAppJobCustomRuleType._(TfArgLiteral('pulsar'));
  static const awsCloudwatch = ContainerAppJobCustomRuleType._(
    TfArgLiteral('aws-cloudwatch'),
  );
  static const awsDynamodb = ContainerAppJobCustomRuleType._(
    TfArgLiteral('aws-dynamodb'),
  );
  static const awsDynamodbStreams = ContainerAppJobCustomRuleType._(
    TfArgLiteral('aws-dynamodb-streams'),
  );
  static const awsKinesisStream = ContainerAppJobCustomRuleType._(
    TfArgLiteral('aws-kinesis-stream'),
  );
  static const awsSqsQueue = ContainerAppJobCustomRuleType._(
    TfArgLiteral('aws-sqs-queue'),
  );
  static const azureAppInsights = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-app-insights'),
  );
  static const azureBlob = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-blob'),
  );
  static const azureDataExplorer = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-data-explorer'),
  );
  static const azureDurabletaskScheduler = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-durabletask-scheduler'),
  );
  static const azureEventhub = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-eventhub'),
  );
  static const azureLogAnalytics = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-log-analytics'),
  );
  static const azureMonitor = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-monitor'),
  );
  static const azurePipelines = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-pipelines'),
  );
  static const azureServicebus = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-servicebus'),
  );
  static const azureQueue = ContainerAppJobCustomRuleType._(
    TfArgLiteral('azure-queue'),
  );
  static const cassandra = ContainerAppJobCustomRuleType._(
    TfArgLiteral('cassandra'),
  );
  static const cpu = ContainerAppJobCustomRuleType._(TfArgLiteral('cpu'));
  static const cron = ContainerAppJobCustomRuleType._(TfArgLiteral('cron'));
  static const datadog = ContainerAppJobCustomRuleType._(
    TfArgLiteral('datadog'),
  );
  static const elasticsearch = ContainerAppJobCustomRuleType._(
    TfArgLiteral('elasticsearch'),
  );
  static const external = ContainerAppJobCustomRuleType._(
    TfArgLiteral('external'),
  );
  static const externalPush = ContainerAppJobCustomRuleType._(
    TfArgLiteral('external-push'),
  );
  static const gcpStackdriver = ContainerAppJobCustomRuleType._(
    TfArgLiteral('gcp-stackdriver'),
  );
  static const gcpStorage = ContainerAppJobCustomRuleType._(
    TfArgLiteral('gcp-storage'),
  );
  static const gcpPubsub = ContainerAppJobCustomRuleType._(
    TfArgLiteral('gcp-pubsub'),
  );
  static const graphite = ContainerAppJobCustomRuleType._(
    TfArgLiteral('graphite'),
  );
  static const http = ContainerAppJobCustomRuleType._(TfArgLiteral('http'));
  static const huaweiCloudeye = ContainerAppJobCustomRuleType._(
    TfArgLiteral('huawei-cloudeye'),
  );
  static const ibmmq = ContainerAppJobCustomRuleType._(TfArgLiteral('ibmmq'));
  static const influxdb = ContainerAppJobCustomRuleType._(
    TfArgLiteral('influxdb'),
  );
  static const kubernetesWorkload = ContainerAppJobCustomRuleType._(
    TfArgLiteral('kubernetes-workload'),
  );
  static const liiklus = ContainerAppJobCustomRuleType._(
    TfArgLiteral('liiklus'),
  );
  static const memory = ContainerAppJobCustomRuleType._(TfArgLiteral('memory'));
  static const metricsApi = ContainerAppJobCustomRuleType._(
    TfArgLiteral('metrics-api'),
  );
  static const mongodb = ContainerAppJobCustomRuleType._(
    TfArgLiteral('mongodb'),
  );
  static const mssql = ContainerAppJobCustomRuleType._(TfArgLiteral('mssql'));
  static const mysql = ContainerAppJobCustomRuleType._(TfArgLiteral('mysql'));
  static const natsJetstream = ContainerAppJobCustomRuleType._(
    TfArgLiteral('nats-jetstream'),
  );
  static const stan = ContainerAppJobCustomRuleType._(TfArgLiteral('stan'));
  static const tcp = ContainerAppJobCustomRuleType._(TfArgLiteral('tcp'));
  static const newRelic = ContainerAppJobCustomRuleType._(
    TfArgLiteral('new-relic'),
  );
  static const openstackMetric = ContainerAppJobCustomRuleType._(
    TfArgLiteral('openstack-metric'),
  );
  static const openstackSwift = ContainerAppJobCustomRuleType._(
    TfArgLiteral('openstack-swift'),
  );
  static const postgresql = ContainerAppJobCustomRuleType._(
    TfArgLiteral('postgresql'),
  );
  static const predictkube = ContainerAppJobCustomRuleType._(
    TfArgLiteral('predictkube'),
  );
  static const prometheus = ContainerAppJobCustomRuleType._(
    TfArgLiteral('prometheus'),
  );
  static const rabbitmq = ContainerAppJobCustomRuleType._(
    TfArgLiteral('rabbitmq'),
  );
  static const redis = ContainerAppJobCustomRuleType._(TfArgLiteral('redis'));
  static const redisCluster = ContainerAppJobCustomRuleType._(
    TfArgLiteral('redis-cluster'),
  );
  static const redisSentinel = ContainerAppJobCustomRuleType._(
    TfArgLiteral('redis-sentinel'),
  );
  static const redisStreams = ContainerAppJobCustomRuleType._(
    TfArgLiteral('redis-streams'),
  );
  static const redisClusterStreams = ContainerAppJobCustomRuleType._(
    TfArgLiteral('redis-cluster-streams'),
  );
  static const redisSentinelStreams = ContainerAppJobCustomRuleType._(
    TfArgLiteral('redis-sentinel-streams'),
  );
  static const seleniumGrid = ContainerAppJobCustomRuleType._(
    TfArgLiteral('selenium-grid'),
  );
  static const solaceEventQueue = ContainerAppJobCustomRuleType._(
    TfArgLiteral('solace-event-queue'),
  );
  static const githubRunner = ContainerAppJobCustomRuleType._(
    TfArgLiteral('github-runner'),
  );
  static const temporal = ContainerAppJobCustomRuleType._(
    TfArgLiteral('temporal'),
  );

  static const List<ContainerAppJobCustomRuleType> values = [
    activemq,
    artemisQueue,
    kafka,
    pulsar,
    awsCloudwatch,
    awsDynamodb,
    awsDynamodbStreams,
    awsKinesisStream,
    awsSqsQueue,
    azureAppInsights,
    azureBlob,
    azureDataExplorer,
    azureDurabletaskScheduler,
    azureEventhub,
    azureLogAnalytics,
    azureMonitor,
    azurePipelines,
    azureServicebus,
    azureQueue,
    cassandra,
    cpu,
    cron,
    datadog,
    elasticsearch,
    external,
    externalPush,
    gcpStackdriver,
    gcpStorage,
    gcpPubsub,
    graphite,
    http,
    huaweiCloudeye,
    ibmmq,
    influxdb,
    kubernetesWorkload,
    liiklus,
    memory,
    metricsApi,
    mongodb,
    mssql,
    mysql,
    natsJetstream,
    stan,
    tcp,
    newRelic,
    openstackMetric,
    openstackSwift,
    postgresql,
    predictkube,
    prometheus,
    rabbitmq,
    redis,
    redisCluster,
    redisSentinel,
    redisStreams,
    redisClusterStreams,
    redisSentinelStreams,
    seleniumGrid,
    solaceEventQueue,
    githubRunner,
    temporal,
  ];
}

/// Typed helper for the `event_trigger_config.scale.rules.authentication` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobAuthentication {
  const ContainerAppJobAuthentication({
    required this.secretName,
    required this.triggerParameter,
  });

  final TfArg<String> secretName;

  final TfArg<String> triggerParameter;

  @internal
  Map<String, Object?> encode() => {
    'secret_name': secretName.toTfJson(),
    'trigger_parameter': triggerParameter.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobIdentity {
  const ContainerAppJobIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final ContainerAppJobType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ContainerAppJobType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppJobType.variable(String name) : this._(TfArg.variable(name));
  ContainerAppJobType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppJobType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = ContainerAppJobType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = ContainerAppJobType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = ContainerAppJobType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<ContainerAppJobType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `manual_trigger_config` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobManualTriggerConfig {
  const ContainerAppJobManualTriggerConfig({
    this.parallelism,
    this.replicaCompletionCount,
  });

  final TfArg<num>? parallelism;

  final TfArg<num>? replicaCompletionCount;

  @internal
  Map<String, Object?> encode() => {
    'parallelism': ?parallelism?.toTfJson(),
    'replica_completion_count': ?replicaCompletionCount?.toTfJson(),
  };
}

/// Typed helper for the `registry` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobRegistry {
  const ContainerAppJobRegistry({
    this.identity,
    this.passwordSecretName,
    required this.server,
    this.username,
  });

  final TfArg<String>? identity;

  final TfArg<String>? passwordSecretName;

  final TfArg<String> server;

  final TfArg<String>? username;

  @internal
  Map<String, Object?> encode() => {
    'identity': ?identity?.toTfJson(),
    'password_secret_name': ?passwordSecretName?.toTfJson(),
    'server': server.toTfJson(),
    'username': ?username?.toTfJson(),
  };
}

/// Typed helper for the `schedule_trigger_config` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobScheduleTriggerConfig {
  const ContainerAppJobScheduleTriggerConfig({
    required this.cronExpression,
    this.parallelism,
    this.replicaCompletionCount,
  });

  final TfArg<String> cronExpression;

  final TfArg<num>? parallelism;

  final TfArg<num>? replicaCompletionCount;

  @internal
  Map<String, Object?> encode() => {
    'cron_expression': cronExpression.toTfJson(),
    'parallelism': ?parallelism?.toTfJson(),
    'replica_completion_count': ?replicaCompletionCount?.toTfJson(),
  };
}

/// Typed helper for the `secret` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobSecret {
  const ContainerAppJobSecret({
    this.identity,
    this.keyVaultSecretId,
    required this.name,
    this.value,
  });

  final RefTo<AzurermUserAssignedIdentity>? identity;

  final TfArg<String>? keyVaultSecretId;

  final TfArg<String> name;

  final Sensitive<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'identity': ?identity?.encodeAs('id').toTfJson(),
    'key_vault_secret_id': ?keyVaultSecretId?.toTfJson(),
    'name': name.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `template` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobTemplate {
  const ContainerAppJobTemplate({
    required this.container,
    this.initContainer,
    this.volume,
  });

  final List<ContainerAppJobContainer> container;

  final List<ContainerAppJobInitContainer>? initContainer;

  final List<ContainerAppJobVolume>? volume;

  @internal
  Map<String, Object?> encode() => {
    'container': [for (final e in container) e.encode()],
    if (initContainer != null)
      'init_container': [for (final e in initContainer!) e.encode()],
    if (volume != null) 'volume': [for (final e in volume!) e.encode()],
  };
}

/// Typed helper for the `template.container` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobContainer {
  const ContainerAppJobContainer({
    this.args,
    this.command,
    required this.cpu,
    required this.image,
    required this.memory,
    required this.name,
    this.env,
    this.livenessProbe,
    this.readinessProbe,
    this.startupProbe,
    this.volumeMounts,
  });

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? command;

  final TfArg<num> cpu;

  final TfArg<String> image;

  final TfArg<String> memory;

  final TfArg<String> name;

  final List<ContainerAppJobEnv>? env;

  final List<ContainerAppJobLivenessProbe>? livenessProbe;

  final List<ContainerAppJobReadinessProbe>? readinessProbe;

  final List<ContainerAppJobStartupProbe>? startupProbe;

  final List<ContainerAppJobVolumeMounts>? volumeMounts;

  @internal
  Map<String, Object?> encode() => {
    'args': ?args?.toTfJson(),
    'command': ?command?.toTfJson(),
    'cpu': cpu.toTfJson(),
    'image': image.toTfJson(),
    'memory': memory.toTfJson(),
    'name': name.toTfJson(),
    if (env != null) 'env': [for (final e in env!) e.encode()],
    if (livenessProbe != null)
      'liveness_probe': [for (final e in livenessProbe!) e.encode()],
    if (readinessProbe != null)
      'readiness_probe': [for (final e in readinessProbe!) e.encode()],
    if (startupProbe != null)
      'startup_probe': [for (final e in startupProbe!) e.encode()],
    if (volumeMounts != null)
      'volume_mounts': [for (final e in volumeMounts!) e.encode()],
  };
}

/// Typed helper for the `template.container.env` block of
/// `azurerm_container_app_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppJobEnv {
  const ContainerAppJobEnv({required this.name, this.secretName, this.value});

  final TfArg<String> name;

  final TfArg<String>? secretName;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'secret_name': ?secretName?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `template.container.liveness_probe` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobLivenessProbe {
  const ContainerAppJobLivenessProbe({
    this.failureCountThreshold,
    this.host,
    this.initialDelay,
    this.intervalSeconds,
    this.path,
    required this.port,
    this.timeout,
    required this.transport,
    this.header,
  });

  final TfArg<num>? failureCountThreshold;

  final TfArg<String>? host;

  final TfArg<num>? initialDelay;

  final TfArg<num>? intervalSeconds;

  final TfArg<String>? path;

  final TfArg<num> port;

  final TfArg<num>? timeout;

  final ContainerAppJobTransport transport;

  final List<ContainerAppJobHeader>? header;

  @internal
  Map<String, Object?> encode() => {
    'failure_count_threshold': ?failureCountThreshold?.toTfJson(),
    'host': ?host?.toTfJson(),
    'initial_delay': ?initialDelay?.toTfJson(),
    'interval_seconds': ?intervalSeconds?.toTfJson(),
    'path': ?path?.toTfJson(),
    'port': port.toTfJson(),
    'timeout': ?timeout?.toTfJson(),
    'transport': transport.toTfJson(),
    if (header != null) 'header': [for (final e in header!) e.encode()],
  };
}

/// `transport` — derived from the provider schema description.
extension type const ContainerAppJobTransport._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppJobTransport.variable(String name) : this._(TfArg.variable(name));
  ContainerAppJobTransport.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppJobTransport.arg(TfArg<String> arg) : this._(arg);

  static const tcp = ContainerAppJobTransport._(TfArgLiteral('TCP'));
  static const http = ContainerAppJobTransport._(TfArgLiteral('HTTP'));
  static const https = ContainerAppJobTransport._(TfArgLiteral('HTTPS'));

  static const List<ContainerAppJobTransport> values = [tcp, http, https];
}

/// Typed helper for the `template.container.liveness_probe.header` block of
/// `azurerm_container_app_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppJobHeader {
  const ContainerAppJobHeader({required this.name, required this.value});

  final TfArg<String> name;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `template.container.readiness_probe` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobReadinessProbe {
  const ContainerAppJobReadinessProbe({
    this.failureCountThreshold,
    this.host,
    this.initialDelay,
    this.intervalSeconds,
    this.path,
    required this.port,
    this.successCountThreshold,
    this.timeout,
    required this.transport,
    this.header,
  });

  final TfArg<num>? failureCountThreshold;

  final TfArg<String>? host;

  final TfArg<num>? initialDelay;

  final TfArg<num>? intervalSeconds;

  final TfArg<String>? path;

  final TfArg<num> port;

  final TfArg<num>? successCountThreshold;

  final TfArg<num>? timeout;

  final ContainerAppJobTransport transport;

  final List<ContainerAppJobHeader>? header;

  @internal
  Map<String, Object?> encode() => {
    'failure_count_threshold': ?failureCountThreshold?.toTfJson(),
    'host': ?host?.toTfJson(),
    'initial_delay': ?initialDelay?.toTfJson(),
    'interval_seconds': ?intervalSeconds?.toTfJson(),
    'path': ?path?.toTfJson(),
    'port': port.toTfJson(),
    'success_count_threshold': ?successCountThreshold?.toTfJson(),
    'timeout': ?timeout?.toTfJson(),
    'transport': transport.toTfJson(),
    if (header != null) 'header': [for (final e in header!) e.encode()],
  };
}

/// Typed helper for the `template.container.startup_probe` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobStartupProbe {
  const ContainerAppJobStartupProbe({
    this.failureCountThreshold,
    this.host,
    this.initialDelay,
    this.intervalSeconds,
    this.path,
    required this.port,
    this.timeout,
    required this.transport,
    this.header,
  });

  final TfArg<num>? failureCountThreshold;

  final TfArg<String>? host;

  final TfArg<num>? initialDelay;

  final TfArg<num>? intervalSeconds;

  final TfArg<String>? path;

  final TfArg<num> port;

  final TfArg<num>? timeout;

  final ContainerAppJobTransport transport;

  final List<ContainerAppJobHeader>? header;

  @internal
  Map<String, Object?> encode() => {
    'failure_count_threshold': ?failureCountThreshold?.toTfJson(),
    'host': ?host?.toTfJson(),
    'initial_delay': ?initialDelay?.toTfJson(),
    'interval_seconds': ?intervalSeconds?.toTfJson(),
    'path': ?path?.toTfJson(),
    'port': port.toTfJson(),
    'timeout': ?timeout?.toTfJson(),
    'transport': transport.toTfJson(),
    if (header != null) 'header': [for (final e in header!) e.encode()],
  };
}

/// Typed helper for the `template.container.volume_mounts` block of
/// `azurerm_container_app_job` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppJobVolumeMounts {
  const ContainerAppJobVolumeMounts({
    required this.name,
    required this.path,
    this.subPath,
  });

  final TfArg<String> name;

  final TfArg<String> path;

  final TfArg<String>? subPath;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'path': path.toTfJson(),
    'sub_path': ?subPath?.toTfJson(),
  };
}

/// Typed helper for the `template.init_container` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobInitContainer {
  const ContainerAppJobInitContainer({
    this.args,
    this.command,
    this.cpu,
    required this.image,
    this.memory,
    required this.name,
    this.env,
    this.volumeMounts,
  });

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? command;

  final TfArg<num>? cpu;

  final TfArg<String> image;

  final TfArg<String>? memory;

  final TfArg<String> name;

  final List<ContainerAppJobEnv>? env;

  final List<ContainerAppJobVolumeMounts>? volumeMounts;

  @internal
  Map<String, Object?> encode() => {
    'args': ?args?.toTfJson(),
    'command': ?command?.toTfJson(),
    'cpu': ?cpu?.toTfJson(),
    'image': image.toTfJson(),
    'memory': ?memory?.toTfJson(),
    'name': name.toTfJson(),
    if (env != null) 'env': [for (final e in env!) e.encode()],
    if (volumeMounts != null)
      'volume_mounts': [for (final e in volumeMounts!) e.encode()],
  };
}

/// Typed helper for the `template.volume` block of
/// `azurerm_container_app_job` (derived from provider schema).
@immutable
final class ContainerAppJobVolume {
  const ContainerAppJobVolume({
    this.mountOptions,
    required this.name,
    this.storageName,
    this.storageType,
  });

  final TfArg<String>? mountOptions;

  final TfArg<String> name;

  final RefTo<AzurermContainerAppEnvironmentStorage>? storageName;

  final ContainerAppJobStorageType? storageType;

  @internal
  Map<String, Object?> encode() => {
    'mount_options': ?mountOptions?.toTfJson(),
    'name': name.toTfJson(),
    'storage_name': ?storageName?.encodeAs('name').toTfJson(),
    'storage_type': ?storageType?.toTfJson(),
  };
}

/// `storage_type` — derived from the provider schema description.
extension type const ContainerAppJobStorageType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppJobStorageType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerAppJobStorageType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppJobStorageType.arg(TfArg<String> arg) : this._(arg);

  static const azureFile = ContainerAppJobStorageType._(
    TfArgLiteral('AzureFile'),
  );
  static const emptyDir = ContainerAppJobStorageType._(
    TfArgLiteral('EmptyDir'),
  );
  static const nfsAzureFile = ContainerAppJobStorageType._(
    TfArgLiteral('NfsAzureFile'),
  );
  static const secret = ContainerAppJobStorageType._(TfArgLiteral('Secret'));

  static const List<ContainerAppJobStorageType> values = [
    azureFile,
    emptyDir,
    nfsAzureFile,
    secret,
  ];
}

/// Factory wrapper for `azurerm_container_app_job`.
final class AzurermContainerAppJob extends Resource {
  AzurermContainerAppJob(
    super.localName, {
    required RefTo<AzurermContainerAppEnvironment> containerAppEnvironmentId,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<num>? replicaRetryLimit,
    required TfArg<num> replicaTimeoutInSeconds,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? workloadProfileName,
    required ContainerAppJobTriggerConfig triggerConfig,
    ContainerAppJobIdentity? identity,
    List<ContainerAppJobRegistry>? registry,
    List<ContainerAppJobSecret>? secret,
    required ContainerAppJobTemplate template,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'container_app_environment_id': containerAppEnvironmentId.encodeAs(
             'id',
           ),
           'location': location,
           'name': name,
           'replica_retry_limit': ?replicaRetryLimit,
           'replica_timeout_in_seconds': replicaTimeoutInSeconds,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'workload_profile_name': ?workloadProfileName,
           ...triggerConfig.argMap,
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (registry != null)
             'registry': TfArg.literal([for (final e in registry) e.encode()]),
           if (secret != null)
             'secret': TfArg.literal([for (final e in secret) e.encode()]),
           'template': TfArg.literal(template.encode()),
         },
       );

  static const String tfType = 'azurerm_container_app_job';

  @override
  Set<String> get sensitiveFields => _azurermContainerAppJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermContainerAppJob>`.
  RefTo<AzurermContainerAppJob> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `event_stream_endpoint` attribute.
  TfRef<String> get eventStreamEndpoint =>
      TfRef.attribute<String>(this, 'event_stream_endpoint');

  /// Reference to `outbound_ip_addresses` attribute.
  TfRef<List<String>> get outboundIpAddresses =>
      TfRef.attribute<List<String>>(this, 'outbound_ip_addresses');

  /// Reference to `container_app_environment_id` attribute.
  TfRef<String> get containerAppEnvironmentId =>
      TfRef.attribute<String>(this, 'container_app_environment_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `replica_retry_limit` attribute.
  TfRef<num> get replicaRetryLimit =>
      TfRef.attribute<num>(this, 'replica_retry_limit');

  /// Reference to `replica_timeout_in_seconds` attribute.
  TfRef<num> get replicaTimeoutInSeconds =>
      TfRef.attribute<num>(this, 'replica_timeout_in_seconds');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workload_profile_name` attribute.
  TfRef<String> get workloadProfileName =>
      TfRef.attribute<String>(this, 'workload_profile_name');
}
