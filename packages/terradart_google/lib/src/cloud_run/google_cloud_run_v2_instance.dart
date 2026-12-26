// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../secret_manager/google_secret_manager_secret.dart'
    show GoogleSecretManagerSecret;
import '../sql/google_sql_database_instance.dart'
    show GoogleSqlDatabaseInstance;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_cloud_run_v2_instance`.
const Set<String> _googleCloudRunV2InstanceSensitive = <String>{};

/// Cloud Run V2 Instance Encryption Key Revocation enum for `encryption_key_revocation_action`.
extension type const CloudRunV2InstanceEncryptionKeyRevocationAction._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudRunV2InstanceEncryptionKeyRevocationAction.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2InstanceEncryptionKeyRevocationAction.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2InstanceEncryptionKeyRevocationAction.arg(TfArg<String> arg)
    : this._(arg);

  static const preventNew = CloudRunV2InstanceEncryptionKeyRevocationAction._(
    TfArgLiteral('PREVENT_NEW'),
  );
  static const shutdown = CloudRunV2InstanceEncryptionKeyRevocationAction._(
    TfArgLiteral('SHUTDOWN'),
  );

  static const List<CloudRunV2InstanceEncryptionKeyRevocationAction> values = [
    preventNew,
    shutdown,
  ];
}

/// Cloud Run V2 Instance enum for `ingress`.
extension type const CloudRunV2InstanceIngress._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2InstanceIngress.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2InstanceIngress.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2InstanceIngress.arg(TfArg<String> arg) : this._(arg);

  static const ingressTrafficAll = CloudRunV2InstanceIngress._(
    TfArgLiteral('INGRESS_TRAFFIC_ALL'),
  );
  static const ingressTrafficInternalOnly = CloudRunV2InstanceIngress._(
    TfArgLiteral('INGRESS_TRAFFIC_INTERNAL_ONLY'),
  );
  static const ingressTrafficInternalLoadBalancer = CloudRunV2InstanceIngress._(
    TfArgLiteral('INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER'),
  );

  static const List<CloudRunV2InstanceIngress> values = [
    ingressTrafficAll,
    ingressTrafficInternalOnly,
    ingressTrafficInternalLoadBalancer,
  ];
}

/// Cloud Run V2 Instance Launch enum for `launch_stage`.
extension type const CloudRunV2InstanceLaunchStage._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2InstanceLaunchStage.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2InstanceLaunchStage.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2InstanceLaunchStage.arg(TfArg<String> arg) : this._(arg);

  static const unimplemented = CloudRunV2InstanceLaunchStage._(
    TfArgLiteral('UNIMPLEMENTED'),
  );
  static const prelaunch = CloudRunV2InstanceLaunchStage._(
    TfArgLiteral('PRELAUNCH'),
  );
  static const earlyAccess = CloudRunV2InstanceLaunchStage._(
    TfArgLiteral('EARLY_ACCESS'),
  );
  static const alpha = CloudRunV2InstanceLaunchStage._(TfArgLiteral('ALPHA'));
  static const beta = CloudRunV2InstanceLaunchStage._(TfArgLiteral('BETA'));
  static const ga = CloudRunV2InstanceLaunchStage._(TfArgLiteral('GA'));
  static const deprecated = CloudRunV2InstanceLaunchStage._(
    TfArgLiteral('DEPRECATED'),
  );

  static const List<CloudRunV2InstanceLaunchStage> values = [
    unimplemented,
    prelaunch,
    earlyAccess,
    alpha,
    beta,
    ga,
    deprecated,
  ];
}

/// Cloud Run V2 Instance Restart enum for `restart_policy`.
extension type const CloudRunV2InstanceRestartPolicy._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2InstanceRestartPolicy.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2InstanceRestartPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2InstanceRestartPolicy.arg(TfArg<String> arg) : this._(arg);

  static const always = CloudRunV2InstanceRestartPolicy._(
    TfArgLiteral('ALWAYS'),
  );
  static const onFailure = CloudRunV2InstanceRestartPolicy._(
    TfArgLiteral('ON_FAILURE'),
  );
  static const never = CloudRunV2InstanceRestartPolicy._(TfArgLiteral('NEVER'));

  static const List<CloudRunV2InstanceRestartPolicy> values = [
    always,
    onFailure,
    never,
  ];
}

/// Typed helper for the `containers` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceContainers {
  const CloudRunV2InstanceContainers({
    this.args,
    this.command,
    required this.image,
    this.name,
    this.sandboxLauncher,
    this.workingDir,
    this.env,
    this.livenessProbe,
    this.ports,
    this.resources,
    this.startupProbe,
    this.volumeMounts,
  });

  final TfArg<List<String>>? args;

  final TfArg<List<String>>? command;

  final TfArg<String> image;

  final TfArg<String>? name;

  final TfArg<bool>? sandboxLauncher;

  final TfArg<String>? workingDir;

  final List<CloudRunV2InstanceEnv>? env;

  final CloudRunV2InstanceLivenessProbe? livenessProbe;

  final List<CloudRunV2InstancePorts>? ports;

  final CloudRunV2InstanceResources? resources;

  final CloudRunV2InstanceStartupProbe? startupProbe;

  final List<CloudRunV2InstanceVolumeMounts>? volumeMounts;

  @internal
  Map<String, Object?> encode() => {
    'args': ?args?.toTfJson(),
    'command': ?command?.toTfJson(),
    'image': image.toTfJson(),
    'name': ?name?.toTfJson(),
    'sandbox_launcher': ?sandboxLauncher?.toTfJson(),
    'working_dir': ?workingDir?.toTfJson(),
    if (env != null) 'env': [for (final e in env!) e.encode()],
    'liveness_probe': ?livenessProbe?.encode(),
    if (ports != null) 'ports': [for (final e in ports!) e.encode()],
    'resources': ?resources?.encode(),
    'startup_probe': ?startupProbe?.encode(),
    if (volumeMounts != null)
      'volume_mounts': [for (final e in volumeMounts!) e.encode()],
  };
}

/// Typed helper for the `containers.env` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceEnv {
  const CloudRunV2InstanceEnv({required this.name, required this.source});

  final TfArg<String> name;

  final CloudRunV2InstanceEnvSource source;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    ...source.encode(),
  };
}

/// Exactly one of `value`, `value_source` on the `containers.env` block of `google_cloud_run_v2_instance`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.value(...)`.
sealed class CloudRunV2InstanceEnvSource {
  const CloudRunV2InstanceEnvSource();

  /// Sets `value`.
  const factory CloudRunV2InstanceEnvSource.value(TfArg<String> value) =
      CloudRunV2InstanceEnvSourceValue;

  /// Sets `value_source`.
  const factory CloudRunV2InstanceEnvSource.valueSource(
    CloudRunV2InstanceValueSource valueSource,
  ) = CloudRunV2InstanceEnvValueSource;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudRunV2InstanceEnvSource.value] choice: sets `value`.
final class CloudRunV2InstanceEnvSourceValue
    extends CloudRunV2InstanceEnvSource {
  const CloudRunV2InstanceEnvSourceValue(this.value);

  final TfArg<String> value;

  @internal
  @override
  String get blockKey => 'value';

  @internal
  @override
  Map<String, Object?> encode() => {'value': value.toTfJson()};
}

/// The [CloudRunV2InstanceEnvSource.valueSource] choice: sets `value_source`.
final class CloudRunV2InstanceEnvValueSource
    extends CloudRunV2InstanceEnvSource {
  const CloudRunV2InstanceEnvValueSource(this.valueSource);

  final CloudRunV2InstanceValueSource valueSource;

  @internal
  @override
  String get blockKey => 'value_source';

  @internal
  @override
  Map<String, Object?> encode() => {'value_source': valueSource.encode()};
}

/// Typed helper for the `containers.env.value_source` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceValueSource {
  const CloudRunV2InstanceValueSource({this.secretKeyRef});

  final CloudRunV2InstanceSecretKeyRef? secretKeyRef;

  @internal
  Map<String, Object?> encode() => {'secret_key_ref': ?secretKeyRef?.encode()};
}

/// Typed helper for the `containers.env.value_source.secret_key_ref` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceSecretKeyRef {
  const CloudRunV2InstanceSecretKeyRef({
    required this.secret,
    required this.version,
  });

  final RefTo<GoogleSecretManagerSecret> secret;

  final TfArg<String> version;

  @internal
  Map<String, Object?> encode() => {
    'secret': secret.encodeAs('id').toTfJson(),
    'version': version.toTfJson(),
  };
}

/// Typed helper for the `containers.liveness_probe` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceLivenessProbe {
  const CloudRunV2InstanceLivenessProbe({
    this.failureThreshold,
    this.initialDelaySeconds,
    this.periodSeconds,
    this.timeoutSeconds,
    this.grpc,
    this.httpGet,
  });

  final TfArg<num>? failureThreshold;

  final TfArg<num>? initialDelaySeconds;

  final TfArg<num>? periodSeconds;

  final TfArg<num>? timeoutSeconds;

  final CloudRunV2InstanceGrpc? grpc;

  final CloudRunV2InstanceHttpGet? httpGet;

  @internal
  Map<String, Object?> encode() => {
    'failure_threshold': ?failureThreshold?.toTfJson(),
    'initial_delay_seconds': ?initialDelaySeconds?.toTfJson(),
    'period_seconds': ?periodSeconds?.toTfJson(),
    'timeout_seconds': ?timeoutSeconds?.toTfJson(),
    'grpc': ?grpc?.encode(),
    'http_get': ?httpGet?.encode(),
  };
}

/// Typed helper for the `containers.liveness_probe.grpc` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2InstanceGrpc {
  const CloudRunV2InstanceGrpc({this.port, this.service});

  final TfArg<num>? port;

  final TfArg<String>? service;

  @internal
  Map<String, Object?> encode() => {
    'port': ?port?.toTfJson(),
    'service': ?service?.toTfJson(),
  };
}

/// Typed helper for the `containers.liveness_probe.http_get` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2InstanceHttpGet {
  const CloudRunV2InstanceHttpGet({this.path, this.port, this.httpHeaders});

  final TfArg<String>? path;

  final TfArg<num>? port;

  final List<CloudRunV2InstanceHttpHeaders>? httpHeaders;

  @internal
  Map<String, Object?> encode() => {
    'path': ?path?.toTfJson(),
    'port': ?port?.toTfJson(),
    if (httpHeaders != null)
      'http_headers': [for (final e in httpHeaders!) e.encode()],
  };
}

/// Typed helper for the `containers.liveness_probe.http_get.http_headers` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2InstanceHttpHeaders {
  const CloudRunV2InstanceHttpHeaders({this.name, this.value});

  final TfArg<String>? name;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `containers.ports` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstancePorts {
  const CloudRunV2InstancePorts({this.containerPort, this.name});

  final TfArg<num>? containerPort;

  final CloudRunV2InstancePortsName? name;

  @internal
  Map<String, Object?> encode() => {
    'container_port': ?containerPort?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const CloudRunV2InstancePortsName._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2InstancePortsName.variable(String name)
    : this._(TfArg.variable(name));
  CloudRunV2InstancePortsName.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2InstancePortsName.arg(TfArg<String> arg) : this._(arg);

  static const http1 = CloudRunV2InstancePortsName._(TfArgLiteral('http1'));
  static const h2c = CloudRunV2InstancePortsName._(TfArgLiteral('h2c'));

  static const List<CloudRunV2InstancePortsName> values = [http1, h2c];
}

/// Typed helper for the `containers.resources` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceResources {
  const CloudRunV2InstanceResources({this.limits});

  final TfArg<Map<String, String>>? limits;

  @internal
  Map<String, Object?> encode() => {'limits': ?limits?.toTfJson()};
}

/// Typed helper for the `containers.startup_probe` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceStartupProbe {
  const CloudRunV2InstanceStartupProbe({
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

  final CloudRunV2InstanceGrpc? grpc;

  final CloudRunV2InstanceHttpGet? httpGet;

  final CloudRunV2InstanceTcpSocket? tcpSocket;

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

/// Typed helper for the `containers.startup_probe.tcp_socket` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceTcpSocket {
  const CloudRunV2InstanceTcpSocket({this.port});

  final TfArg<num>? port;

  @internal
  Map<String, Object?> encode() => {'port': ?port?.toTfJson()};
}

/// Typed helper for the `containers.volume_mounts` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudRunV2InstanceVolumeMounts {
  const CloudRunV2InstanceVolumeMounts({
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

/// Typed helper for the `sandboxes` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceSandboxes {
  const CloudRunV2InstanceSandboxes({this.templates});

  final List<CloudRunV2InstanceTemplates>? templates;

  @internal
  Map<String, Object?> encode() => {
    if (templates != null)
      'templates': [for (final e in templates!) e.encode()],
  };
}

/// Typed helper for the `sandboxes.templates` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceTemplates {
  const CloudRunV2InstanceTemplates({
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

  final List<CloudRunV2InstanceTemplatesEnv>? env;

  final List<CloudRunV2InstanceVolumeMounts>? volumeMounts;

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

/// Typed helper for the `sandboxes.templates.env` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceTemplatesEnv {
  const CloudRunV2InstanceTemplatesEnv({required this.name, this.value});

  final TfArg<String> name;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `volumes` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceVolumes {
  const CloudRunV2InstanceVolumes({required this.name, required this.source});

  final TfArg<String> name;

  final CloudRunV2InstanceSource source;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    ...source.encode(),
  };
}

/// Exactly one of `cloud_sql_instance`, `empty_dir`, `gcs`, `nfs`, `secret` on the `volumes` block of `google_cloud_run_v2_instance`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.cloudSqlInstance(...)`.
sealed class CloudRunV2InstanceSource {
  const CloudRunV2InstanceSource();

  /// Sets `cloud_sql_instance`.
  const factory CloudRunV2InstanceSource.cloudSqlInstance(
    CloudRunV2InstanceCloudSqlInstance cloudSqlInstance,
  ) = CloudRunV2InstanceSourceCloudSqlInstance;

  /// Sets `empty_dir`.
  const factory CloudRunV2InstanceSource.emptyDir(
    CloudRunV2InstanceEmptyDir emptyDir,
  ) = CloudRunV2InstanceSourceEmptyDir;

  /// Sets `gcs`.
  const factory CloudRunV2InstanceSource.gcs(CloudRunV2InstanceGcs gcs) =
      CloudRunV2InstanceSourceGcs;

  /// Sets `nfs`.
  const factory CloudRunV2InstanceSource.nfs(CloudRunV2InstanceNfs nfs) =
      CloudRunV2InstanceSourceNfs;

  /// Sets `secret`.
  const factory CloudRunV2InstanceSource.secret(
    CloudRunV2InstanceSecret secret,
  ) = CloudRunV2InstanceSourceSecret;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudRunV2InstanceSource.cloudSqlInstance] choice: sets `cloud_sql_instance`.
final class CloudRunV2InstanceSourceCloudSqlInstance
    extends CloudRunV2InstanceSource {
  const CloudRunV2InstanceSourceCloudSqlInstance(this.cloudSqlInstance);

  final CloudRunV2InstanceCloudSqlInstance cloudSqlInstance;

  @internal
  @override
  String get blockKey => 'cloud_sql_instance';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cloud_sql_instance': cloudSqlInstance.encode(),
  };
}

/// The [CloudRunV2InstanceSource.emptyDir] choice: sets `empty_dir`.
final class CloudRunV2InstanceSourceEmptyDir extends CloudRunV2InstanceSource {
  const CloudRunV2InstanceSourceEmptyDir(this.emptyDir);

  final CloudRunV2InstanceEmptyDir emptyDir;

  @internal
  @override
  String get blockKey => 'empty_dir';

  @internal
  @override
  Map<String, Object?> encode() => {'empty_dir': emptyDir.encode()};
}

/// The [CloudRunV2InstanceSource.gcs] choice: sets `gcs`.
final class CloudRunV2InstanceSourceGcs extends CloudRunV2InstanceSource {
  const CloudRunV2InstanceSourceGcs(this.gcs);

  final CloudRunV2InstanceGcs gcs;

  @internal
  @override
  String get blockKey => 'gcs';

  @internal
  @override
  Map<String, Object?> encode() => {'gcs': gcs.encode()};
}

/// The [CloudRunV2InstanceSource.nfs] choice: sets `nfs`.
final class CloudRunV2InstanceSourceNfs extends CloudRunV2InstanceSource {
  const CloudRunV2InstanceSourceNfs(this.nfs);

  final CloudRunV2InstanceNfs nfs;

  @internal
  @override
  String get blockKey => 'nfs';

  @internal
  @override
  Map<String, Object?> encode() => {'nfs': nfs.encode()};
}

/// The [CloudRunV2InstanceSource.secret] choice: sets `secret`.
final class CloudRunV2InstanceSourceSecret extends CloudRunV2InstanceSource {
  const CloudRunV2InstanceSourceSecret(this.secret);

  final CloudRunV2InstanceSecret secret;

  @internal
  @override
  String get blockKey => 'secret';

  @internal
  @override
  Map<String, Object?> encode() => {'secret': secret.encode()};
}

/// Typed helper for the `volumes.cloud_sql_instance` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceCloudSqlInstance {
  const CloudRunV2InstanceCloudSqlInstance({this.instances});

  final TfArg<List<RefTo<GoogleSqlDatabaseInstance>>>? instances;

  @internal
  Map<String, Object?> encode() => {
    'instances': ?instances?.encodeAs('connection_name').toTfJson(),
  };
}

/// Typed helper for the `volumes.empty_dir` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceEmptyDir {
  const CloudRunV2InstanceEmptyDir({this.medium, this.sizeLimit});

  final CloudRunV2InstanceMedium? medium;

  final TfArg<String>? sizeLimit;

  @internal
  Map<String, Object?> encode() => {
    'medium': ?medium?.toTfJson(),
    'size_limit': ?sizeLimit?.toTfJson(),
  };
}

/// `medium` — derived from the provider schema description.
extension type const CloudRunV2InstanceMedium._(TfArg<String> _)
    implements TfArg<String> {
  CloudRunV2InstanceMedium.variable(String name) : this._(TfArg.variable(name));
  CloudRunV2InstanceMedium.expression(String template)
    : this._(TfArg.expression(template));
  const CloudRunV2InstanceMedium.arg(TfArg<String> arg) : this._(arg);

  static const memory = CloudRunV2InstanceMedium._(TfArgLiteral('MEMORY'));
  static const disk = CloudRunV2InstanceMedium._(TfArgLiteral('DISK'));

  static const List<CloudRunV2InstanceMedium> values = [memory, disk];
}

/// Typed helper for the `volumes.gcs` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceGcs {
  const CloudRunV2InstanceGcs({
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

/// Typed helper for the `volumes.nfs` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceNfs {
  const CloudRunV2InstanceNfs({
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

/// Typed helper for the `volumes.secret` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceSecret {
  const CloudRunV2InstanceSecret({
    this.defaultMode,
    required this.secret,
    this.items,
  });

  final TfArg<num>? defaultMode;

  final RefTo<GoogleSecretManagerSecret> secret;

  final List<CloudRunV2InstanceItems>? items;

  @internal
  Map<String, Object?> encode() => {
    'default_mode': ?defaultMode?.toTfJson(),
    'secret': secret.encodeAs('secret_id').toTfJson(),
    if (items != null) 'items': [for (final e in items!) e.encode()],
  };
}

/// Typed helper for the `volumes.secret.items` block of
/// `google_cloud_run_v2_instance` (derived from provider schema).
@immutable
final class CloudRunV2InstanceItems {
  const CloudRunV2InstanceItems({this.mode, required this.path, this.version});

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

/// Factory wrapper for `google_cloud_run_v2_instance`.
///
/// An Instance represents a single group of containers running in a region.
final class GoogleCloudRunV2Instance extends Resource {
  GoogleCloudRunV2Instance(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required List<CloudRunV2InstanceContainers> containers,
    List<CloudRunV2InstanceVolumes>? volumes,
    CloudRunV2InstanceSandboxes? sandboxes,
    RefTo<GoogleServiceAccount>? serviceAccount,
    CloudRunV2InstanceIngress? ingress,
    CloudRunV2InstanceLaunchStage? launchStage,
    CloudRunV2InstanceRestartPolicy? restartPolicy,
    TfArg<bool>? invokerIamDisabled,
    TfArg<bool>? defaultUriDisabled,
    TfArg<String>? encryptionKey,
    CloudRunV2InstanceEncryptionKeyRevocationAction?
    encryptionKeyRevocationAction,
    TfArg<String>? encryptionKeyShutdownDuration,
    TfArg<Map<String, String>>? labels,
    TfArg<Map<String, String>>? annotations,
    TfArg<String>? client,
    TfArg<String>? clientVersion,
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
           'containers': TfArg.literal([
             for (final e in containers) e.encode(),
           ]),
           if (volumes != null)
             'volumes': TfArg.literal([for (final e in volumes) e.encode()]),
           if (sandboxes != null)
             'sandboxes': TfArg.literal(sandboxes.encode()),
           'service_account': ?serviceAccount?.encodeAs('email'),
           'ingress': ?ingress,
           'launch_stage': ?launchStage,
           'restart_policy': ?restartPolicy,
           'invoker_iam_disabled': ?invokerIamDisabled,
           'default_uri_disabled': ?defaultUriDisabled,
           'encryption_key': ?encryptionKey,
           'encryption_key_revocation_action': ?encryptionKeyRevocationAction,
           'encryption_key_shutdown_duration': ?encryptionKeyShutdownDuration,
           'labels': ?labels,
           'annotations': ?annotations,
           'client': ?client,
           'client_version': ?clientVersion,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_cloud_run_v2_instance';

  @override
  Set<String> get sensitiveFields => _googleCloudRunV2InstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudRunV2Instance>`.
  RefTo<GoogleCloudRunV2Instance> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `conditions` attribute.
  TfRef<List<Map<String, Object?>>> get conditions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'conditions');

  /// Reference to `container_statuses` attribute.
  TfRef<List<Map<String, Object?>>> get containerStatuses =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'container_statuses');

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

  /// Reference to `last_modifier` attribute.
  TfRef<String> get lastModifier =>
      TfRef.attribute<String>(this, 'last_modifier');

  /// Reference to `log_uri` attribute.
  TfRef<String> get logUri => TfRef.attribute<String>(this, 'log_uri');

  /// Reference to `observed_generation` attribute.
  TfRef<String> get observedGeneration =>
      TfRef.attribute<String>(this, 'observed_generation');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `satisfies_pzs` attribute.
  TfRef<bool> get satisfiesPzs => TfRef.attribute<bool>(this, 'satisfies_pzs');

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

  /// Reference to `urls` attribute.
  TfRef<List<String>> get urls => TfRef.attribute<List<String>>(this, 'urls');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `client` attribute.
  TfRef<String> get client => TfRef.attribute<String>(this, 'client');

  /// Reference to `client_version` attribute.
  TfRef<String> get clientVersion =>
      TfRef.attribute<String>(this, 'client_version');

  /// Reference to `default_uri_disabled` attribute.
  TfRef<bool> get defaultUriDisabled =>
      TfRef.attribute<bool>(this, 'default_uri_disabled');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `encryption_key` attribute.
  TfRef<String> get encryptionKey =>
      TfRef.attribute<String>(this, 'encryption_key');

  /// Reference to `encryption_key_revocation_action` attribute.
  TfRef<String> get encryptionKeyRevocationAction =>
      TfRef.attribute<String>(this, 'encryption_key_revocation_action');

  /// Reference to `encryption_key_shutdown_duration` attribute.
  TfRef<String> get encryptionKeyShutdownDuration =>
      TfRef.attribute<String>(this, 'encryption_key_shutdown_duration');

  /// Reference to `ingress` attribute.
  TfRef<String> get ingress => TfRef.attribute<String>(this, 'ingress');

  /// Reference to `invoker_iam_disabled` attribute.
  TfRef<bool> get invokerIamDisabled =>
      TfRef.attribute<bool>(this, 'invoker_iam_disabled');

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

  /// Reference to `restart_policy` attribute.
  TfRef<String> get restartPolicy =>
      TfRef.attribute<String>(this, 'restart_policy');

  /// Reference to `service_account` attribute.
  TfRef<String> get serviceAccount =>
      TfRef.attribute<String>(this, 'service_account');
}
