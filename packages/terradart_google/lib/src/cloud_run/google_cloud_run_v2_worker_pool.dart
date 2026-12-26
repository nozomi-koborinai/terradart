// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../secret_manager/google_secret_manager_secret.dart'
    show GoogleSecretManagerSecret;
import '../service_networking/google_vpc_access_connector.dart'
    show GoogleVpcAccessConnector;
import '../sql/google_sql_database_instance.dart'
    show GoogleSqlDatabaseInstance;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;
import 'google_cloud_run_v2_service.dart' show EmptyDirMedium, ScalingMode;

/// Sensitive field paths for `google_cloud_run_v2_worker_pool`.
const Set<String> _googleCloudRunV2WorkerPoolSensitive = <String>{};

/// Launch stage for `google_cloud_run_v2_worker_pool.launch_stage`. Shares
/// Terraform values with [LaunchStage] / [CloudRunV2JobLaunchStage] but uses
/// a worker-pool-specific name so `cloud_run.dart` can export all three.
extension type const CloudRunV2WorkerPoolLaunchStage._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2WorkerPoolLaunchStage.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2WorkerPoolLaunchStage.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2WorkerPoolLaunchStage.arg(TfArg<String> arg) : this._(arg);

  static const unimplemented = CloudRunV2WorkerPoolLaunchStage._(
    TfArgLiteral('UNIMPLEMENTED'),
  );
  static const prelaunch = CloudRunV2WorkerPoolLaunchStage._(
    TfArgLiteral('PRELAUNCH'),
  );
  static const earlyAccess = CloudRunV2WorkerPoolLaunchStage._(
    TfArgLiteral('EARLY_ACCESS'),
  );
  static const alpha = CloudRunV2WorkerPoolLaunchStage._(TfArgLiteral('ALPHA'));
  static const beta = CloudRunV2WorkerPoolLaunchStage._(TfArgLiteral('BETA'));
  static const ga = CloudRunV2WorkerPoolLaunchStage._(TfArgLiteral('GA'));
  static const deprecatedStage = CloudRunV2WorkerPoolLaunchStage._(
    TfArgLiteral('DEPRECATED'),
  );

  static const List<CloudRunV2WorkerPoolLaunchStage> values = [
    unimplemented,
    prelaunch,
    earlyAccess,
    alpha,
    beta,
    ga,
    deprecatedStage,
  ];
}

extension type const CloudRunV2WorkerPoolInstanceSplitType._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2WorkerPoolInstanceSplitType.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2WorkerPoolInstanceSplitType.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2WorkerPoolInstanceSplitType.arg(TfArg<String> arg)
    : this._(arg);

  static const latest = CloudRunV2WorkerPoolInstanceSplitType._(
    TfArgLiteral('INSTANCE_SPLIT_ALLOCATION_TYPE_LATEST'),
  );
  static const revision = CloudRunV2WorkerPoolInstanceSplitType._(
    TfArgLiteral('INSTANCE_SPLIT_ALLOCATION_TYPE_REVISION'),
  );

  static const List<CloudRunV2WorkerPoolInstanceSplitType> values = [
    latest,
    revision,
  ];
}

extension type const CloudRunV2WorkerPoolEncryptionKeyRevocationAction._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudRunV2WorkerPoolEncryptionKeyRevocationAction.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2WorkerPoolEncryptionKeyRevocationAction.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2WorkerPoolEncryptionKeyRevocationAction.arg(TfArg<String> arg)
    : this._(arg);

  static const preventNew = CloudRunV2WorkerPoolEncryptionKeyRevocationAction._(
    TfArgLiteral('PREVENT_NEW'),
  );
  static const shutdown = CloudRunV2WorkerPoolEncryptionKeyRevocationAction._(
    TfArgLiteral('SHUTDOWN'),
  );

  static const List<CloudRunV2WorkerPoolEncryptionKeyRevocationAction> values =
      [preventNew, shutdown];
}

/// Typed helper for the `binary_authorization` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolBinaryAuthorization {
  const CloudRunV2WorkerPoolBinaryAuthorization({
    this.breakglassJustification,
    this.policy,
    this.useDefault,
  });

  final TfArg<String>? breakglassJustification;

  final TfArg<String>? policy;

  final TfArg<bool>? useDefault;

  @internal
  Map<String, Object?> encode() => {
    'breakglass_justification': ?breakglassJustification?.toTfJson(),
    'policy': ?policy?.toTfJson(),
    'use_default': ?useDefault?.toTfJson(),
  };
}

/// Typed helper for the `instance_splits` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolInstanceSplits {
  const CloudRunV2WorkerPoolInstanceSplits({
    this.percent,
    this.revision,
    this.type,
  });

  final TfArg<num>? percent;

  final TfArg<String>? revision;

  final CloudRunV2WorkerPoolInstanceSplitType? type;

  @internal
  Map<String, Object?> encode() => {
    'percent': ?percent?.toTfJson(),
    'revision': ?revision?.toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// Typed helper for the `scaling` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolScaling {
  const CloudRunV2WorkerPoolScaling({
    this.manualInstanceCount,
    this.maxInstanceCount,
    this.minInstanceCount,
    this.scalingMode,
  });

  final TfArg<num>? manualInstanceCount;

  final TfArg<num>? maxInstanceCount;

  final TfArg<num>? minInstanceCount;

  final ScalingMode? scalingMode;

  @internal
  Map<String, Object?> encode() => {
    'manual_instance_count': ?manualInstanceCount?.toTfJson(),
    'max_instance_count': ?maxInstanceCount?.toTfJson(),
    'min_instance_count': ?minInstanceCount?.toTfJson(),
    'scaling_mode': ?scalingMode?.toTfJson(),
  };
}

/// Typed helper for the `template` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolTemplate {
  const CloudRunV2WorkerPoolTemplate({
    this.annotations,
    this.client,
    this.clientVersion,
    this.encryptionKey,
    this.encryptionKeyRevocationAction,
    this.encryptionKeyShutdownDuration,
    this.gpuZonalRedundancyDisabled,
    this.labels,
    this.revision,
    this.serviceAccount,
    this.containers,
    this.nodeSelector,
    this.sandboxes,
    this.volumes,
    this.vpcAccess,
  });

  final TfArg<Map<String, String>>? annotations;

  final TfArg<String>? client;

  final TfArg<String>? clientVersion;

  final TfArg<String>? encryptionKey;

  final CloudRunV2WorkerPoolEncryptionKeyRevocationAction?
  encryptionKeyRevocationAction;

  final TfArg<String>? encryptionKeyShutdownDuration;

  final TfArg<bool>? gpuZonalRedundancyDisabled;

  final TfArg<Map<String, String>>? labels;

  final TfArg<String>? revision;

  final RefTo<GoogleServiceAccount>? serviceAccount;

  final List<CloudRunV2WorkerPoolContainers>? containers;

  final CloudRunV2WorkerPoolNodeSelector? nodeSelector;

  final CloudRunV2WorkerPoolSandboxes? sandboxes;

  final List<CloudRunV2WorkerPoolVolumes>? volumes;

  final CloudRunV2WorkerPoolVpcAccess? vpcAccess;

  @internal
  Map<String, Object?> encode() => {
    'annotations': ?annotations?.toTfJson(),
    'client': ?client?.toTfJson(),
    'client_version': ?clientVersion?.toTfJson(),
    'encryption_key': ?encryptionKey?.toTfJson(),
    'encryption_key_revocation_action': ?encryptionKeyRevocationAction
        ?.toTfJson(),
    'encryption_key_shutdown_duration': ?encryptionKeyShutdownDuration
        ?.toTfJson(),
    'gpu_zonal_redundancy_disabled': ?gpuZonalRedundancyDisabled?.toTfJson(),
    'labels': ?labels?.toTfJson(),
    'revision': ?revision?.toTfJson(),
    'service_account': ?serviceAccount?.encodeAs('email').toTfJson(),
    if (containers != null)
      'containers': [for (final e in containers!) e.encode()],
    'node_selector': ?nodeSelector?.encode(),
    'sandboxes': ?sandboxes?.encode(),
    if (volumes != null) 'volumes': [for (final e in volumes!) e.encode()],
    'vpc_access': ?vpcAccess?.encode(),
  };
}

/// Typed helper for the `template.containers` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolContainers {
  const CloudRunV2WorkerPoolContainers({
    this.args,
    this.command,
    this.dependsOn,
    required this.image,
    this.name,
    this.sandboxLauncher,
    this.workingDir,
    this.env,
    this.livenessProbe,
    this.resources,
    this.startupProbe,
    this.volumeMounts,
  });

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? command;

  final TfArg<List<String>>? dependsOn;

  final TfArg<String> image;

  final TfArg<String>? name;

  final TfArg<bool>? sandboxLauncher;

  final TfArg<String>? workingDir;

  final List<CloudRunV2WorkerPoolEnv>? env;

  final CloudRunV2WorkerPoolLivenessProbe? livenessProbe;

  final CloudRunV2WorkerPoolResources? resources;

  final CloudRunV2WorkerPoolStartupProbe? startupProbe;

  final List<CloudRunV2WorkerPoolVolumeMounts>? volumeMounts;

  @internal
  Map<String, Object?> encode() => {
    'args': ?args?.toTfJson(),
    'command': ?command?.toTfJson(),
    'depends_on': ?dependsOn?.toTfJson(),
    'image': image.toTfJson(),
    'name': ?name?.toTfJson(),
    'sandbox_launcher': ?sandboxLauncher?.toTfJson(),
    'working_dir': ?workingDir?.toTfJson(),
    if (env != null) 'env': [for (final e in env!) e.encode()],
    'liveness_probe': ?livenessProbe?.encode(),
    'resources': ?resources?.encode(),
    'startup_probe': ?startupProbe?.encode(),
    if (volumeMounts != null)
      'volume_mounts': [for (final e in volumeMounts!) e.encode()],
  };
}

/// Typed helper for the `template.containers.env` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolEnv {
  const CloudRunV2WorkerPoolEnv({required this.name, required this.source});

  final TfArg<String> name;

  final CloudRunV2WorkerPoolEnvSource source;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    ...source.encode(),
  };
}

/// Exactly one of `value`, `value_source` on the `template.containers.env` block of `google_cloud_run_v2_worker_pool`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.value(...)`.
sealed class CloudRunV2WorkerPoolEnvSource {
  const CloudRunV2WorkerPoolEnvSource();

  /// Sets `value`.
  const factory CloudRunV2WorkerPoolEnvSource.value(TfArg<String> value) =
      CloudRunV2WorkerPoolEnvSourceValue;

  /// Sets `value_source`.
  const factory CloudRunV2WorkerPoolEnvSource.valueSource(
    CloudRunV2WorkerPoolValueSource valueSource,
  ) = CloudRunV2WorkerPoolEnvValueSource;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudRunV2WorkerPoolEnvSource.value] choice: sets `value`.
final class CloudRunV2WorkerPoolEnvSourceValue
    extends CloudRunV2WorkerPoolEnvSource {
  const CloudRunV2WorkerPoolEnvSourceValue(this.value);

  final TfArg<String> value;

  @internal
  @override
  String get blockKey => 'value';

  @internal
  @override
  Map<String, Object?> encode() => {'value': value.toTfJson()};
}

/// The [CloudRunV2WorkerPoolEnvSource.valueSource] choice: sets `value_source`.
final class CloudRunV2WorkerPoolEnvValueSource
    extends CloudRunV2WorkerPoolEnvSource {
  const CloudRunV2WorkerPoolEnvValueSource(this.valueSource);

  final CloudRunV2WorkerPoolValueSource valueSource;

  @internal
  @override
  String get blockKey => 'value_source';

  @internal
  @override
  Map<String, Object?> encode() => {'value_source': valueSource.encode()};
}

/// Typed helper for the `template.containers.env.value_source` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolValueSource {
  const CloudRunV2WorkerPoolValueSource({this.secretKeyRef});

  final CloudRunV2WorkerPoolSecretKeyRef? secretKeyRef;

  @internal
  Map<String, Object?> encode() => {'secret_key_ref': ?secretKeyRef?.encode()};
}

/// Typed helper for the `template.containers.env.value_source.secret_key_ref` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolSecretKeyRef {
  const CloudRunV2WorkerPoolSecretKeyRef({required this.secret, this.version});

  final RefTo<GoogleSecretManagerSecret> secret;

  final TfArg<String>? version;

  @internal
  Map<String, Object?> encode() => {
    'secret': secret.encodeAs('id').toTfJson(),
    'version': ?version?.toTfJson(),
  };
}

/// Typed helper for the `template.containers.liveness_probe` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolLivenessProbe {
  const CloudRunV2WorkerPoolLivenessProbe({
    this.failureThreshold,
    this.initialDelaySeconds,
    this.periodSeconds,
    this.timeoutSeconds,
    this.grpc,
    this.httpGet,
    this.tcpSocket,
  });

  final TfArg<num>? failureThreshold;

  final TfArg<num>? initialDelaySeconds;

  final TfArg<num>? periodSeconds;

  final TfArg<num>? timeoutSeconds;

  final CloudRunV2WorkerPoolGrpc? grpc;

  final CloudRunV2WorkerPoolHttpGet? httpGet;

  final CloudRunV2WorkerPoolTcpSocket? tcpSocket;

  @internal
  Map<String, Object?> encode() => {
    'failure_threshold': ?failureThreshold?.toTfJson(),
    'initial_delay_seconds': ?initialDelaySeconds?.toTfJson(),
    'period_seconds': ?periodSeconds?.toTfJson(),
    'timeout_seconds': ?timeoutSeconds?.toTfJson(),
    'grpc': ?grpc?.encode(),
    'http_get': ?httpGet?.encode(),
    'tcp_socket': ?tcpSocket?.encode(),
  };
}

/// Typed helper for the `template.containers.liveness_probe.grpc` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2WorkerPoolGrpc {
  const CloudRunV2WorkerPoolGrpc({this.port, this.service});

  final TfArg<num>? port;

  final TfArg<String>? service;

  @internal
  Map<String, Object?> encode() => {
    'port': ?port?.toTfJson(),
    'service': ?service?.toTfJson(),
  };
}

/// Typed helper for the `template.containers.liveness_probe.http_get` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2WorkerPoolHttpGet {
  const CloudRunV2WorkerPoolHttpGet({this.path, this.port, this.httpHeaders});

  final TfArg<String>? path;

  final TfArg<num>? port;

  final List<CloudRunV2WorkerPoolHttpHeaders>? httpHeaders;

  @internal
  Map<String, Object?> encode() => {
    'path': ?path?.toTfJson(),
    'port': ?port?.toTfJson(),
    if (httpHeaders != null)
      'http_headers': [for (final e in httpHeaders!) e.encode()],
  };
}

/// Typed helper for the `template.containers.liveness_probe.http_get.http_headers` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2WorkerPoolHttpHeaders {
  const CloudRunV2WorkerPoolHttpHeaders({required this.name, this.value});

  final TfArg<String> name;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `template.containers.liveness_probe.tcp_socket` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2WorkerPoolTcpSocket {
  const CloudRunV2WorkerPoolTcpSocket({this.port});

  final TfArg<num>? port;

  @internal
  Map<String, Object?> encode() => {'port': ?port?.toTfJson()};
}

/// Typed helper for the `template.containers.resources` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolResources {
  const CloudRunV2WorkerPoolResources({this.limits});

  final TfArg<Map<String, String>>? limits;

  @internal
  Map<String, Object?> encode() => {'limits': ?limits?.toTfJson()};
}

/// Typed helper for the `template.containers.startup_probe` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolStartupProbe {
  const CloudRunV2WorkerPoolStartupProbe({
    this.failureThreshold,
    this.initialDelaySeconds,
    this.periodSeconds,
    this.timeoutSeconds,
    this.grpc,
    this.httpGet,
    this.tcpSocket,
  });

  final TfArg<num>? failureThreshold;

  final TfArg<num>? initialDelaySeconds;

  final TfArg<num>? periodSeconds;

  final TfArg<num>? timeoutSeconds;

  final CloudRunV2WorkerPoolGrpc? grpc;

  final CloudRunV2WorkerPoolHttpGet? httpGet;

  final CloudRunV2WorkerPoolTcpSocket? tcpSocket;

  @internal
  Map<String, Object?> encode() => {
    'failure_threshold': ?failureThreshold?.toTfJson(),
    'initial_delay_seconds': ?initialDelaySeconds?.toTfJson(),
    'period_seconds': ?periodSeconds?.toTfJson(),
    'timeout_seconds': ?timeoutSeconds?.toTfJson(),
    'grpc': ?grpc?.encode(),
    'http_get': ?httpGet?.encode(),
    'tcp_socket': ?tcpSocket?.encode(),
  };
}

/// Typed helper for the `template.containers.volume_mounts` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2WorkerPoolVolumeMounts {
  const CloudRunV2WorkerPoolVolumeMounts({
    required this.mountPath,
    required this.name,
    this.subPath,
  });

  final TfArg<String> mountPath;

  final TfArg<String> name;

  final TfArg<String>? subPath;

  @internal
  Map<String, Object?> encode() => {
    'mount_path': mountPath.toTfJson(),
    'name': name.toTfJson(),
    'sub_path': ?subPath?.toTfJson(),
  };
}

/// Typed helper for the `template.node_selector` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolNodeSelector {
  const CloudRunV2WorkerPoolNodeSelector({required this.accelerator});

  final TfArg<String> accelerator;

  @internal
  Map<String, Object?> encode() => {'accelerator': accelerator.toTfJson()};
}

/// Typed helper for the `template.sandboxes` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolSandboxes {
  const CloudRunV2WorkerPoolSandboxes({this.templates});

  final List<CloudRunV2WorkerPoolTemplates>? templates;

  @internal
  Map<String, Object?> encode() => {
    if (templates != null)
      'templates': [for (final e in templates!) e.encode()],
  };
}

/// Typed helper for the `template.sandboxes.templates` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolTemplates {
  const CloudRunV2WorkerPoolTemplates({
    this.args,
    this.command,
    required this.image,
    required this.name,
    this.workingDir,
    this.env,
    this.volumeMounts,
  });

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? command;

  final TfArg<String> image;

  final TfArg<String> name;

  final TfArg<String>? workingDir;

  final List<CloudRunV2WorkerPoolTemplatesEnv>? env;

  final List<CloudRunV2WorkerPoolVolumeMounts>? volumeMounts;

  @internal
  Map<String, Object?> encode() => {
    'args': ?args?.toTfJson(),
    'command': ?command?.toTfJson(),
    'image': image.toTfJson(),
    'name': name.toTfJson(),
    'working_dir': ?workingDir?.toTfJson(),
    if (env != null) 'env': [for (final e in env!) e.encode()],
    if (volumeMounts != null)
      'volume_mounts': [for (final e in volumeMounts!) e.encode()],
  };
}

/// Typed helper for the `template.sandboxes.templates.env` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolTemplatesEnv {
  const CloudRunV2WorkerPoolTemplatesEnv({required this.name, this.value});

  final TfArg<String> name;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `template.volumes` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolVolumes {
  const CloudRunV2WorkerPoolVolumes({required this.name, required this.source});

  final TfArg<String> name;

  final CloudRunV2WorkerPoolSource source;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    ...source.encode(),
  };
}

/// Exactly one of `cloud_sql_instance`, `empty_dir`, `gcs`, `nfs`, `secret` on the `template.volumes` block of `google_cloud_run_v2_worker_pool`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.cloudSqlInstance(...)`.
sealed class CloudRunV2WorkerPoolSource {
  const CloudRunV2WorkerPoolSource();

  /// Sets `cloud_sql_instance`.
  const factory CloudRunV2WorkerPoolSource.cloudSqlInstance(
    CloudRunV2WorkerPoolCloudSqlInstance cloudSqlInstance,
  ) = CloudRunV2WorkerPoolSourceCloudSqlInstance;

  /// Sets `empty_dir`.
  const factory CloudRunV2WorkerPoolSource.emptyDir(
    CloudRunV2WorkerPoolEmptyDir emptyDir,
  ) = CloudRunV2WorkerPoolSourceEmptyDir;

  /// Sets `gcs`.
  const factory CloudRunV2WorkerPoolSource.gcs(CloudRunV2WorkerPoolGcs gcs) =
      CloudRunV2WorkerPoolSourceGcs;

  /// Sets `nfs`.
  const factory CloudRunV2WorkerPoolSource.nfs(CloudRunV2WorkerPoolNfs nfs) =
      CloudRunV2WorkerPoolSourceNfs;

  /// Sets `secret`.
  const factory CloudRunV2WorkerPoolSource.secret(
    CloudRunV2WorkerPoolSecret secret,
  ) = CloudRunV2WorkerPoolSourceSecret;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudRunV2WorkerPoolSource.cloudSqlInstance] choice: sets `cloud_sql_instance`.
final class CloudRunV2WorkerPoolSourceCloudSqlInstance
    extends CloudRunV2WorkerPoolSource {
  const CloudRunV2WorkerPoolSourceCloudSqlInstance(this.cloudSqlInstance);

  final CloudRunV2WorkerPoolCloudSqlInstance cloudSqlInstance;

  @internal
  @override
  String get blockKey => 'cloud_sql_instance';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cloud_sql_instance': cloudSqlInstance.encode(),
  };
}

/// The [CloudRunV2WorkerPoolSource.emptyDir] choice: sets `empty_dir`.
final class CloudRunV2WorkerPoolSourceEmptyDir
    extends CloudRunV2WorkerPoolSource {
  const CloudRunV2WorkerPoolSourceEmptyDir(this.emptyDir);

  final CloudRunV2WorkerPoolEmptyDir emptyDir;

  @internal
  @override
  String get blockKey => 'empty_dir';

  @internal
  @override
  Map<String, Object?> encode() => {'empty_dir': emptyDir.encode()};
}

/// The [CloudRunV2WorkerPoolSource.gcs] choice: sets `gcs`.
final class CloudRunV2WorkerPoolSourceGcs extends CloudRunV2WorkerPoolSource {
  const CloudRunV2WorkerPoolSourceGcs(this.gcs);

  final CloudRunV2WorkerPoolGcs gcs;

  @internal
  @override
  String get blockKey => 'gcs';

  @internal
  @override
  Map<String, Object?> encode() => {'gcs': gcs.encode()};
}

/// The [CloudRunV2WorkerPoolSource.nfs] choice: sets `nfs`.
final class CloudRunV2WorkerPoolSourceNfs extends CloudRunV2WorkerPoolSource {
  const CloudRunV2WorkerPoolSourceNfs(this.nfs);

  final CloudRunV2WorkerPoolNfs nfs;

  @internal
  @override
  String get blockKey => 'nfs';

  @internal
  @override
  Map<String, Object?> encode() => {'nfs': nfs.encode()};
}

/// The [CloudRunV2WorkerPoolSource.secret] choice: sets `secret`.
final class CloudRunV2WorkerPoolSourceSecret
    extends CloudRunV2WorkerPoolSource {
  const CloudRunV2WorkerPoolSourceSecret(this.secret);

  final CloudRunV2WorkerPoolSecret secret;

  @internal
  @override
  String get blockKey => 'secret';

  @internal
  @override
  Map<String, Object?> encode() => {'secret': secret.encode()};
}

/// Typed helper for the `template.volumes.cloud_sql_instance` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolCloudSqlInstance {
  const CloudRunV2WorkerPoolCloudSqlInstance({this.instances});

  final TfArg<List<RefTo<GoogleSqlDatabaseInstance>>>? instances;

  @internal
  Map<String, Object?> encode() => {
    'instances': ?instances?.encodeAs('connection_name').toTfJson(),
  };
}

/// Typed helper for the `template.volumes.empty_dir` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolEmptyDir {
  const CloudRunV2WorkerPoolEmptyDir({this.medium, this.sizeLimit});

  final EmptyDirMedium? medium;

  final TfArg<String>? sizeLimit;

  @internal
  Map<String, Object?> encode() => {
    'medium': ?medium?.toTfJson(),
    'size_limit': ?sizeLimit?.toTfJson(),
  };
}

/// Typed helper for the `template.volumes.gcs` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolGcs {
  const CloudRunV2WorkerPoolGcs({
    required this.bucket,
    this.mountOptions,
    this.readOnly,
  });

  final RefTo<GoogleStorageBucket> bucket;

  final TfArg<List<String>>? mountOptions;

  final TfArg<bool>? readOnly;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('name').toTfJson(),
    'mount_options': ?mountOptions?.toTfJson(),
    'read_only': ?readOnly?.toTfJson(),
  };
}

/// Typed helper for the `template.volumes.nfs` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolNfs {
  const CloudRunV2WorkerPoolNfs({
    required this.path,
    this.readOnly,
    required this.server,
  });

  final TfArg<String> path;

  final TfArg<bool>? readOnly;

  final TfArg<String> server;

  @internal
  Map<String, Object?> encode() => {
    'path': path.toTfJson(),
    'read_only': ?readOnly?.toTfJson(),
    'server': server.toTfJson(),
  };
}

/// Typed helper for the `template.volumes.secret` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolSecret {
  const CloudRunV2WorkerPoolSecret({
    this.defaultMode,
    required this.secret,
    this.items,
  });

  final TfArg<num>? defaultMode;

  final RefTo<GoogleSecretManagerSecret> secret;

  final List<CloudRunV2WorkerPoolItems>? items;

  @internal
  Map<String, Object?> encode() => {
    'default_mode': ?defaultMode?.toTfJson(),
    'secret': secret.encodeAs('id').toTfJson(),
    if (items != null) 'items': [for (final e in items!) e.encode()],
  };
}

/// Typed helper for the `template.volumes.secret.items` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolItems {
  const CloudRunV2WorkerPoolItems({
    this.mode,
    required this.path,
    this.version,
  });

  final TfArg<num>? mode;

  final TfArg<String> path;

  final TfArg<String>? version;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'path': path.toTfJson(),
    'version': ?version?.toTfJson(),
  };
}

/// Typed helper for the `template.vpc_access` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolVpcAccess {
  const CloudRunV2WorkerPoolVpcAccess({
    this.connector,
    this.egress,
    this.networkInterfaces,
  });

  final RefTo<GoogleVpcAccessConnector>? connector;

  final CloudRunV2WorkerPoolEgress? egress;

  final List<CloudRunV2WorkerPoolNetworkInterfaces>? networkInterfaces;

  @internal
  Map<String, Object?> encode() => {
    'connector': ?connector?.encodeAs('id').toTfJson(),
    'egress': ?egress?.toTfJson(),
    if (networkInterfaces != null)
      'network_interfaces': [for (final e in networkInterfaces!) e.encode()],
  };
}

/// `egress` — derived from the provider schema description.
extension type const CloudRunV2WorkerPoolEgress._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2WorkerPoolEgress.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2WorkerPoolEgress.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2WorkerPoolEgress.arg(TfArg<String> arg) : this._(arg);

  static const allTraffic = CloudRunV2WorkerPoolEgress._(
    TfArgLiteral('ALL_TRAFFIC'),
  );
  static const privateRangesOnly = CloudRunV2WorkerPoolEgress._(
    TfArgLiteral('PRIVATE_RANGES_ONLY'),
  );

  static const List<CloudRunV2WorkerPoolEgress> values = [
    allTraffic,
    privateRangesOnly,
  ];
}

/// Typed helper for the `template.vpc_access.network_interfaces` block of
/// `google_cloud_run_v2_worker_pool` (derived from provider schema).
@immutable
final class CloudRunV2WorkerPoolNetworkInterfaces {
  const CloudRunV2WorkerPoolNetworkInterfaces({
    this.network,
    this.subnetwork,
    this.tags,
  });

  final RefTo<GoogleComputeNetwork>? network;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  final TfArg<List<String>>? tags;

  @internal
  Map<String, Object?> encode() => {
    'network': ?network?.encodeAs('id').toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('id').toTfJson(),
    'tags': ?tags?.toTfJson(),
  };
}

/// Factory wrapper for `google_cloud_run_v2_worker_pool`.
///
/// WorkerPool acts as a top-level container that manages a set of
/// configurations and revision templates which implement a pull-based workload.
/// WorkerPool exists to provide a singular abstraction which can be access
/// controlled, reasoned about, and which encapsulates software lifecycle
/// decisions such as rollout policy and team resource ownership.
final class GoogleCloudRunV2WorkerPool extends Resource {
  GoogleCloudRunV2WorkerPool(
    super.localName, {
    TfArg<Map<String, String>>? annotations,
    TfArg<String>? client,
    TfArg<String>? clientVersion,
    TfArg<bool>? deletionProtection,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    CloudRunV2WorkerPoolLaunchStage? launchStage,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    CloudRunV2WorkerPoolBinaryAuthorization? binaryAuthorization,
    List<CloudRunV2WorkerPoolInstanceSplits>? instanceSplits,
    CloudRunV2WorkerPoolScaling? scaling,
    required CloudRunV2WorkerPoolTemplate template,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'annotations': ?annotations,
           'client': ?client,
           'client_version': ?clientVersion,
           'deletion_protection': ?deletionProtection,
           'description': ?description,
           'labels': ?labels,
           'launch_stage': ?launchStage,
           'location': location,
           'name': name,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           if (binaryAuthorization != null)
             'binary_authorization': TfArg.literal(
               binaryAuthorization.encode(),
             ),
           if (instanceSplits != null)
             'instance_splits': TfArg.literal([
               for (final e in instanceSplits) e.encode(),
             ]),
           if (scaling != null) 'scaling': TfArg.literal(scaling.encode()),
           'template': TfArg.literal(template.encode()),
         },
       );

  static const String tfType = 'google_cloud_run_v2_worker_pool';

  @override
  Set<String> get sensitiveFields => _googleCloudRunV2WorkerPoolSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudRunV2WorkerPool>`.
  RefTo<GoogleCloudRunV2WorkerPool> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `conditions` attribute.
  TfRef<List<Map<String, Object?>>> get conditions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'conditions');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `creator` attribute.
  TfRef<String> get creator => TfRef.attribute<String>(this, 'creator');

  /// Reference to `delete_time` attribute.
  TfRef<String> get deleteTime => TfRef.attribute<String>(this, 'delete_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `expire_time` attribute.
  TfRef<String> get expireTime => TfRef.attribute<String>(this, 'expire_time');

  /// Reference to `generation` attribute.
  TfRef<String> get generation => TfRef.attribute<String>(this, 'generation');

  /// Reference to `instance_split_statuses` attribute.
  TfRef<List<Map<String, Object?>>> get instanceSplitStatuses =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'instance_split_statuses',
      );

  /// Reference to `last_modifier` attribute.
  TfRef<String> get lastModifier =>
      TfRef.attribute<String>(this, 'last_modifier');

  /// Reference to `latest_created_revision` attribute.
  TfRef<String> get latestCreatedRevision =>
      TfRef.attribute<String>(this, 'latest_created_revision');

  /// Reference to `latest_ready_revision` attribute.
  TfRef<String> get latestReadyRevision =>
      TfRef.attribute<String>(this, 'latest_ready_revision');

  /// Reference to `observed_generation` attribute.
  TfRef<String> get observedGeneration =>
      TfRef.attribute<String>(this, 'observed_generation');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `terminal_condition` attribute.
  TfRef<List<Map<String, Object?>>> get terminalCondition =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'terminal_condition');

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

  /// Reference to `client` attribute.
  TfRef<String> get client => TfRef.attribute<String>(this, 'client');

  /// Reference to `client_version` attribute.
  TfRef<String> get clientVersion =>
      TfRef.attribute<String>(this, 'client_version');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `deletion_protection` attribute.
  TfRef<bool> get deletionProtection =>
      TfRef.attribute<bool>(this, 'deletion_protection');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `launch_stage` attribute.
  TfRef<String> get launchStage =>
      TfRef.attribute<String>(this, 'launch_stage');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
