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

/// Sensitive field paths for `azurerm_container_app`.
const Set<String> _azurermContainerAppSensitive = <String>{
  'custom_domain_verification_id',
  'secret.value',
};

/// Container App Revision enum for `revision_mode`.
extension type const ContainerAppRevisionMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppRevisionMode.variable(String name) : this._(TfArg.variable(name));
  ContainerAppRevisionMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppRevisionMode.arg(TfArg<String> arg) : this._(arg);

  static const multiple = ContainerAppRevisionMode._(TfArgLiteral('Multiple'));
  static const single = ContainerAppRevisionMode._(TfArgLiteral('Single'));

  static const List<ContainerAppRevisionMode> values = [multiple, single];
}

/// Typed helper for the `dapr` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppDapr {
  const ContainerAppDapr({required this.appId, this.appPort, this.appProtocol});

  final TfArg<String> appId;

  final TfArg<num>? appPort;

  final ContainerAppProtocol? appProtocol;

  @internal
  Map<String, Object?> encode() => {
    'app_id': appId.toTfJson(),
    'app_port': ?appPort?.toTfJson(),
    'app_protocol': ?appProtocol?.toTfJson(),
  };
}

/// `app_protocol` — derived from the provider schema description.
extension type const ContainerAppProtocol._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppProtocol.variable(String name) : this._(TfArg.variable(name));
  ContainerAppProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppProtocol.arg(TfArg<String> arg) : this._(arg);

  static const grpc = ContainerAppProtocol._(TfArgLiteral('grpc'));
  static const http = ContainerAppProtocol._(TfArgLiteral('http'));

  static const List<ContainerAppProtocol> values = [grpc, http];
}

/// Typed helper for the `identity` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppIdentity {
  const ContainerAppIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final ContainerAppType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ContainerAppType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppType.variable(String name) : this._(TfArg.variable(name));
  ContainerAppType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = ContainerAppType._(TfArgLiteral('UserAssigned'));
  static const systemAssigned = ContainerAppType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = ContainerAppType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<ContainerAppType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `ingress` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppIngress {
  const ContainerAppIngress({
    this.allowInsecureConnections,
    this.clientCertificateMode,
    this.exposedPort,
    this.externalEnabled,
    this.sessionAffinityEnabled,
    required this.targetPort,
    this.transport,
    this.cors,
    this.ipSecurityRestriction,
    required this.trafficWeight,
  });

  final TfArg<bool>? allowInsecureConnections;

  final ContainerAppClientCertificateMode? clientCertificateMode;

  final TfArg<num>? exposedPort;

  final TfArg<bool>? externalEnabled;

  final TfArg<bool>? sessionAffinityEnabled;

  final TfArg<num> targetPort;

  final ContainerAppTransport? transport;

  final ContainerAppCors? cors;

  final List<ContainerAppIpSecurityRestriction>? ipSecurityRestriction;

  final List<ContainerAppTrafficWeight> trafficWeight;

  @internal
  Map<String, Object?> encode() => {
    'allow_insecure_connections': ?allowInsecureConnections?.toTfJson(),
    'client_certificate_mode': ?clientCertificateMode?.toTfJson(),
    'exposed_port': ?exposedPort?.toTfJson(),
    'external_enabled': ?externalEnabled?.toTfJson(),
    'session_affinity_enabled': ?sessionAffinityEnabled?.toTfJson(),
    'target_port': targetPort.toTfJson(),
    'transport': ?transport?.toTfJson(),
    'cors': ?cors?.encode(),
    if (ipSecurityRestriction != null)
      'ip_security_restriction': [
        for (final e in ipSecurityRestriction!) e.encode(),
      ],
    'traffic_weight': [for (final e in trafficWeight) e.encode()],
  };
}

/// `client_certificate_mode` — derived from the provider schema description.
extension type const ContainerAppClientCertificateMode._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppClientCertificateMode.variable(String name)
    : this._(TfArg.variable(name));
  ContainerAppClientCertificateMode.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppClientCertificateMode.arg(TfArg<String> arg) : this._(arg);

  static const accept = ContainerAppClientCertificateMode._(
    TfArgLiteral('accept'),
  );
  static const ignore = ContainerAppClientCertificateMode._(
    TfArgLiteral('ignore'),
  );
  static const require = ContainerAppClientCertificateMode._(
    TfArgLiteral('require'),
  );

  static const List<ContainerAppClientCertificateMode> values = [
    accept,
    ignore,
    require,
  ];
}

/// `transport` — derived from the provider schema description.
extension type const ContainerAppTransport._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppTransport.variable(String name) : this._(TfArg.variable(name));
  ContainerAppTransport.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppTransport.arg(TfArg<String> arg) : this._(arg);

  static const auto = ContainerAppTransport._(TfArgLiteral('auto'));
  static const http = ContainerAppTransport._(TfArgLiteral('http'));
  static const http2 = ContainerAppTransport._(TfArgLiteral('http2'));
  static const tcp = ContainerAppTransport._(TfArgLiteral('tcp'));

  static const List<ContainerAppTransport> values = [auto, http, http2, tcp];
}

/// Typed helper for the `ingress.cors` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppCors {
  const ContainerAppCors({
    this.allowCredentialsEnabled,
    this.allowedHeaders,
    this.allowedMethods,
    required this.allowedOrigins,
    this.exposedHeaders,
    this.maxAgeInSeconds,
  });

  final TfArg<bool>? allowCredentialsEnabled;

  final TfArg<List<String>>? allowedHeaders;

  final TfArg<List<String>>? allowedMethods;

  final TfArg<List<String>> allowedOrigins;

  final TfArg<List<String>>? exposedHeaders;

  final TfArg<num>? maxAgeInSeconds;

  @internal
  Map<String, Object?> encode() => {
    'allow_credentials_enabled': ?allowCredentialsEnabled?.toTfJson(),
    'allowed_headers': ?allowedHeaders?.toTfJson(),
    'allowed_methods': ?allowedMethods?.toTfJson(),
    'allowed_origins': allowedOrigins.toTfJson(),
    'exposed_headers': ?exposedHeaders?.toTfJson(),
    'max_age_in_seconds': ?maxAgeInSeconds?.toTfJson(),
  };
}

/// Typed helper for the `ingress.ip_security_restriction` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppIpSecurityRestriction {
  const ContainerAppIpSecurityRestriction({
    required this.action,
    this.description,
    required this.ipAddressRange,
    required this.name,
  });

  final ContainerAppAction action;

  final TfArg<String>? description;

  final TfArg<String> ipAddressRange;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'action': action.toTfJson(),
    'description': ?description?.toTfJson(),
    'ip_address_range': ipAddressRange.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// `action` — derived from the provider schema description.
extension type const ContainerAppAction._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppAction.variable(String name) : this._(TfArg.variable(name));
  ContainerAppAction.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppAction.arg(TfArg<String> arg) : this._(arg);

  static const allow = ContainerAppAction._(TfArgLiteral('Allow'));
  static const deny = ContainerAppAction._(TfArgLiteral('Deny'));

  static const List<ContainerAppAction> values = [allow, deny];
}

/// Typed helper for the `ingress.traffic_weight` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppTrafficWeight {
  const ContainerAppTrafficWeight({
    this.label,
    this.latestRevision,
    required this.percentage,
    this.revisionSuffix,
  });

  final TfArg<String>? label;

  final TfArg<bool>? latestRevision;

  final TfArg<num> percentage;

  final TfArg<String>? revisionSuffix;

  @internal
  Map<String, Object?> encode() => {
    'label': ?label?.toTfJson(),
    'latest_revision': ?latestRevision?.toTfJson(),
    'percentage': percentage.toTfJson(),
    'revision_suffix': ?revisionSuffix?.toTfJson(),
  };
}

/// Typed helper for the `registry` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppRegistry {
  const ContainerAppRegistry({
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

/// Typed helper for the `secret` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppSecret {
  const ContainerAppSecret({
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
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppTemplate {
  const ContainerAppTemplate({
    this.cooldownPeriodInSeconds,
    this.maxReplicas,
    this.minReplicas,
    this.pollingIntervalInSeconds,
    this.revisionSuffix,
    this.terminationGracePeriodSeconds,
    this.azureQueueScaleRule,
    required this.container,
    this.customScaleRule,
    this.httpScaleRule,
    this.initContainer,
    this.tcpScaleRule,
    this.volume,
  });

  final TfArg<num>? cooldownPeriodInSeconds;

  final TfArg<num>? maxReplicas;

  final TfArg<num>? minReplicas;

  final TfArg<num>? pollingIntervalInSeconds;

  final TfArg<String>? revisionSuffix;

  final TfArg<num>? terminationGracePeriodSeconds;

  final List<ContainerAppAzureQueueScaleRule>? azureQueueScaleRule;

  final List<ContainerAppContainer> container;

  final List<ContainerAppCustomScaleRule>? customScaleRule;

  final List<ContainerAppHttpScaleRule>? httpScaleRule;

  final List<ContainerAppInitContainer>? initContainer;

  final List<ContainerAppTcpScaleRule>? tcpScaleRule;

  final List<ContainerAppVolume>? volume;

  @internal
  Map<String, Object?> encode() => {
    'cooldown_period_in_seconds': ?cooldownPeriodInSeconds?.toTfJson(),
    'max_replicas': ?maxReplicas?.toTfJson(),
    'min_replicas': ?minReplicas?.toTfJson(),
    'polling_interval_in_seconds': ?pollingIntervalInSeconds?.toTfJson(),
    'revision_suffix': ?revisionSuffix?.toTfJson(),
    'termination_grace_period_seconds': ?terminationGracePeriodSeconds
        ?.toTfJson(),
    if (azureQueueScaleRule != null)
      'azure_queue_scale_rule': [
        for (final e in azureQueueScaleRule!) e.encode(),
      ],
    'container': [for (final e in container) e.encode()],
    if (customScaleRule != null)
      'custom_scale_rule': [for (final e in customScaleRule!) e.encode()],
    if (httpScaleRule != null)
      'http_scale_rule': [for (final e in httpScaleRule!) e.encode()],
    if (initContainer != null)
      'init_container': [for (final e in initContainer!) e.encode()],
    if (tcpScaleRule != null)
      'tcp_scale_rule': [for (final e in tcpScaleRule!) e.encode()],
    if (volume != null) 'volume': [for (final e in volume!) e.encode()],
  };
}

/// Typed helper for the `template.azure_queue_scale_rule` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppAzureQueueScaleRule {
  const ContainerAppAzureQueueScaleRule({
    required this.name,
    required this.queueLength,
    required this.queueName,
    required this.authentication,
  });

  final TfArg<String> name;

  final TfArg<num> queueLength;

  final TfArg<String> queueName;

  final List<ContainerAppAzureQueueScaleRuleAuthentication> authentication;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'queue_length': queueLength.toTfJson(),
    'queue_name': queueName.toTfJson(),
    'authentication': [for (final e in authentication) e.encode()],
  };
}

/// Typed helper for the `template.azure_queue_scale_rule.authentication` block of
/// `azurerm_container_app` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppAzureQueueScaleRuleAuthentication {
  const ContainerAppAzureQueueScaleRuleAuthentication({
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

/// Typed helper for the `template.container` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppContainer {
  const ContainerAppContainer({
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

  final List<ContainerAppEnv>? env;

  final List<ContainerAppLivenessProbe>? livenessProbe;

  final List<ContainerAppReadinessProbe>? readinessProbe;

  final List<ContainerAppStartupProbe>? startupProbe;

  final List<ContainerAppVolumeMounts>? volumeMounts;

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
/// `azurerm_container_app` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppEnv {
  const ContainerAppEnv({required this.name, this.secretName, this.value});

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
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppLivenessProbe {
  const ContainerAppLivenessProbe({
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

  final ContainerAppLivenessProbeTransport transport;

  final List<ContainerAppHeader>? header;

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
extension type const ContainerAppLivenessProbeTransport._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppLivenessProbeTransport.variable(String name)
    : this._(TfArg.variable(name));
  ContainerAppLivenessProbeTransport.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppLivenessProbeTransport.arg(TfArg<String> arg) : this._(arg);

  static const tcp = ContainerAppLivenessProbeTransport._(TfArgLiteral('TCP'));
  static const http = ContainerAppLivenessProbeTransport._(
    TfArgLiteral('HTTP'),
  );
  static const https = ContainerAppLivenessProbeTransport._(
    TfArgLiteral('HTTPS'),
  );

  static const List<ContainerAppLivenessProbeTransport> values = [
    tcp,
    http,
    https,
  ];
}

/// Typed helper for the `template.container.liveness_probe.header` block of
/// `azurerm_container_app` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppHeader {
  const ContainerAppHeader({required this.name, required this.value});

  final TfArg<String> name;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `template.container.readiness_probe` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppReadinessProbe {
  const ContainerAppReadinessProbe({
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

  final ContainerAppLivenessProbeTransport transport;

  final List<ContainerAppHeader>? header;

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
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppStartupProbe {
  const ContainerAppStartupProbe({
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

  final ContainerAppLivenessProbeTransport transport;

  final List<ContainerAppHeader>? header;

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
/// `azurerm_container_app` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppVolumeMounts {
  const ContainerAppVolumeMounts({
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

/// Typed helper for the `template.custom_scale_rule` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppCustomScaleRule {
  const ContainerAppCustomScaleRule({
    required this.customRuleType,
    this.identityId,
    required this.metadata,
    required this.name,
    this.authentication,
  });

  final ContainerAppCustomRuleType customRuleType;

  final RefTo<AzurermUserAssignedIdentity>? identityId;

  final TfArg<Map<String, String>> metadata;

  final TfArg<String> name;

  final List<ContainerAppAzureQueueScaleRuleAuthentication>? authentication;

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
extension type const ContainerAppCustomRuleType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppCustomRuleType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerAppCustomRuleType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppCustomRuleType.arg(TfArg<String> arg) : this._(arg);

  static const activemq = ContainerAppCustomRuleType._(
    TfArgLiteral('activemq'),
  );
  static const artemisQueue = ContainerAppCustomRuleType._(
    TfArgLiteral('artemis-queue'),
  );
  static const kafka = ContainerAppCustomRuleType._(TfArgLiteral('kafka'));
  static const pulsar = ContainerAppCustomRuleType._(TfArgLiteral('pulsar'));
  static const awsCloudwatch = ContainerAppCustomRuleType._(
    TfArgLiteral('aws-cloudwatch'),
  );
  static const awsDynamodb = ContainerAppCustomRuleType._(
    TfArgLiteral('aws-dynamodb'),
  );
  static const awsDynamodbStreams = ContainerAppCustomRuleType._(
    TfArgLiteral('aws-dynamodb-streams'),
  );
  static const awsKinesisStream = ContainerAppCustomRuleType._(
    TfArgLiteral('aws-kinesis-stream'),
  );
  static const awsSqsQueue = ContainerAppCustomRuleType._(
    TfArgLiteral('aws-sqs-queue'),
  );
  static const azureAppInsights = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-app-insights'),
  );
  static const azureBlob = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-blob'),
  );
  static const azureDataExplorer = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-data-explorer'),
  );
  static const azureDurabletaskScheduler = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-durabletask-scheduler'),
  );
  static const azureEventhub = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-eventhub'),
  );
  static const azureLogAnalytics = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-log-analytics'),
  );
  static const azureMonitor = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-monitor'),
  );
  static const azurePipelines = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-pipelines'),
  );
  static const azureServicebus = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-servicebus'),
  );
  static const azureQueue = ContainerAppCustomRuleType._(
    TfArgLiteral('azure-queue'),
  );
  static const cassandra = ContainerAppCustomRuleType._(
    TfArgLiteral('cassandra'),
  );
  static const cpu = ContainerAppCustomRuleType._(TfArgLiteral('cpu'));
  static const cron = ContainerAppCustomRuleType._(TfArgLiteral('cron'));
  static const datadog = ContainerAppCustomRuleType._(TfArgLiteral('datadog'));
  static const elasticsearch = ContainerAppCustomRuleType._(
    TfArgLiteral('elasticsearch'),
  );
  static const external = ContainerAppCustomRuleType._(
    TfArgLiteral('external'),
  );
  static const externalPush = ContainerAppCustomRuleType._(
    TfArgLiteral('external-push'),
  );
  static const gcpStackdriver = ContainerAppCustomRuleType._(
    TfArgLiteral('gcp-stackdriver'),
  );
  static const gcpStorage = ContainerAppCustomRuleType._(
    TfArgLiteral('gcp-storage'),
  );
  static const gcpPubsub = ContainerAppCustomRuleType._(
    TfArgLiteral('gcp-pubsub'),
  );
  static const graphite = ContainerAppCustomRuleType._(
    TfArgLiteral('graphite'),
  );
  static const http = ContainerAppCustomRuleType._(TfArgLiteral('http'));
  static const huaweiCloudeye = ContainerAppCustomRuleType._(
    TfArgLiteral('huawei-cloudeye'),
  );
  static const ibmmq = ContainerAppCustomRuleType._(TfArgLiteral('ibmmq'));
  static const influxdb = ContainerAppCustomRuleType._(
    TfArgLiteral('influxdb'),
  );
  static const kubernetesWorkload = ContainerAppCustomRuleType._(
    TfArgLiteral('kubernetes-workload'),
  );
  static const liiklus = ContainerAppCustomRuleType._(TfArgLiteral('liiklus'));
  static const memory = ContainerAppCustomRuleType._(TfArgLiteral('memory'));
  static const metricsApi = ContainerAppCustomRuleType._(
    TfArgLiteral('metrics-api'),
  );
  static const mongodb = ContainerAppCustomRuleType._(TfArgLiteral('mongodb'));
  static const mssql = ContainerAppCustomRuleType._(TfArgLiteral('mssql'));
  static const mysql = ContainerAppCustomRuleType._(TfArgLiteral('mysql'));
  static const natsJetstream = ContainerAppCustomRuleType._(
    TfArgLiteral('nats-jetstream'),
  );
  static const stan = ContainerAppCustomRuleType._(TfArgLiteral('stan'));
  static const tcp = ContainerAppCustomRuleType._(TfArgLiteral('tcp'));
  static const newRelic = ContainerAppCustomRuleType._(
    TfArgLiteral('new-relic'),
  );
  static const openstackMetric = ContainerAppCustomRuleType._(
    TfArgLiteral('openstack-metric'),
  );
  static const openstackSwift = ContainerAppCustomRuleType._(
    TfArgLiteral('openstack-swift'),
  );
  static const postgresql = ContainerAppCustomRuleType._(
    TfArgLiteral('postgresql'),
  );
  static const predictkube = ContainerAppCustomRuleType._(
    TfArgLiteral('predictkube'),
  );
  static const prometheus = ContainerAppCustomRuleType._(
    TfArgLiteral('prometheus'),
  );
  static const rabbitmq = ContainerAppCustomRuleType._(
    TfArgLiteral('rabbitmq'),
  );
  static const redis = ContainerAppCustomRuleType._(TfArgLiteral('redis'));
  static const redisCluster = ContainerAppCustomRuleType._(
    TfArgLiteral('redis-cluster'),
  );
  static const redisSentinel = ContainerAppCustomRuleType._(
    TfArgLiteral('redis-sentinel'),
  );
  static const redisStreams = ContainerAppCustomRuleType._(
    TfArgLiteral('redis-streams'),
  );
  static const redisClusterStreams = ContainerAppCustomRuleType._(
    TfArgLiteral('redis-cluster-streams'),
  );
  static const redisSentinelStreams = ContainerAppCustomRuleType._(
    TfArgLiteral('redis-sentinel-streams'),
  );
  static const seleniumGrid = ContainerAppCustomRuleType._(
    TfArgLiteral('selenium-grid'),
  );
  static const solaceEventQueue = ContainerAppCustomRuleType._(
    TfArgLiteral('solace-event-queue'),
  );
  static const githubRunner = ContainerAppCustomRuleType._(
    TfArgLiteral('github-runner'),
  );
  static const temporal = ContainerAppCustomRuleType._(
    TfArgLiteral('temporal'),
  );

  static const List<ContainerAppCustomRuleType> values = [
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

/// Typed helper for the `template.http_scale_rule` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppHttpScaleRule {
  const ContainerAppHttpScaleRule({
    required this.concurrentRequests,
    required this.name,
    this.authentication,
  });

  final TfArg<String> concurrentRequests;

  final TfArg<String> name;

  final List<ContainerAppHttpScaleRuleAuthentication>? authentication;

  @internal
  Map<String, Object?> encode() => {
    'concurrent_requests': concurrentRequests.toTfJson(),
    'name': name.toTfJson(),
    if (authentication != null)
      'authentication': [for (final e in authentication!) e.encode()],
  };
}

/// Typed helper for the `template.http_scale_rule.authentication` block of
/// `azurerm_container_app` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerAppHttpScaleRuleAuthentication {
  const ContainerAppHttpScaleRuleAuthentication({
    required this.secretName,
    this.triggerParameter,
  });

  final TfArg<String> secretName;

  final TfArg<String>? triggerParameter;

  @internal
  Map<String, Object?> encode() => {
    'secret_name': secretName.toTfJson(),
    'trigger_parameter': ?triggerParameter?.toTfJson(),
  };
}

/// Typed helper for the `template.init_container` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppInitContainer {
  const ContainerAppInitContainer({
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

  final List<ContainerAppEnv>? env;

  final List<ContainerAppVolumeMounts>? volumeMounts;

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

/// Typed helper for the `template.tcp_scale_rule` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppTcpScaleRule {
  const ContainerAppTcpScaleRule({
    required this.concurrentRequests,
    required this.name,
    this.authentication,
  });

  final TfArg<String> concurrentRequests;

  final TfArg<String> name;

  final List<ContainerAppHttpScaleRuleAuthentication>? authentication;

  @internal
  Map<String, Object?> encode() => {
    'concurrent_requests': concurrentRequests.toTfJson(),
    'name': name.toTfJson(),
    if (authentication != null)
      'authentication': [for (final e in authentication!) e.encode()],
  };
}

/// Typed helper for the `template.volume` block of
/// `azurerm_container_app` (derived from provider schema).
@immutable
final class ContainerAppVolume {
  const ContainerAppVolume({
    this.mountOptions,
    required this.name,
    this.storageName,
    this.storageType,
  });

  final TfArg<String>? mountOptions;

  final TfArg<String> name;

  final RefTo<AzurermContainerAppEnvironmentStorage>? storageName;

  final ContainerAppStorageType? storageType;

  @internal
  Map<String, Object?> encode() => {
    'mount_options': ?mountOptions?.toTfJson(),
    'name': name.toTfJson(),
    'storage_name': ?storageName?.encodeAs('name').toTfJson(),
    'storage_type': ?storageType?.toTfJson(),
  };
}

/// `storage_type` — derived from the provider schema description.
extension type const ContainerAppStorageType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerAppStorageType.variable(String name) : this._(TfArg.variable(name));
  ContainerAppStorageType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerAppStorageType.arg(TfArg<String> arg) : this._(arg);

  static const azureFile = ContainerAppStorageType._(TfArgLiteral('AzureFile'));
  static const emptyDir = ContainerAppStorageType._(TfArgLiteral('EmptyDir'));
  static const nfsAzureFile = ContainerAppStorageType._(
    TfArgLiteral('NfsAzureFile'),
  );
  static const secret = ContainerAppStorageType._(TfArgLiteral('Secret'));

  static const List<ContainerAppStorageType> values = [
    azureFile,
    emptyDir,
    nfsAzureFile,
    secret,
  ];
}

/// Factory wrapper for `azurerm_container_app`.
final class AzurermContainerApp extends Resource {
  AzurermContainerApp(
    super.localName, {
    required RefTo<AzurermContainerAppEnvironment> containerAppEnvironmentId,
    TfArg<num>? maxInactiveRevisions,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required ContainerAppRevisionMode revisionMode,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? workloadProfileName,
    ContainerAppDapr? dapr,
    ContainerAppIdentity? identity,
    ContainerAppIngress? ingress,
    List<ContainerAppRegistry>? registry,
    List<ContainerAppSecret>? secret,
    required ContainerAppTemplate template,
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
           'max_inactive_revisions': ?maxInactiveRevisions,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'revision_mode': revisionMode,
           'tags': ?tags,
           'workload_profile_name': ?workloadProfileName,
           if (dapr != null) 'dapr': TfArg.literal(dapr.encode()),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (ingress != null) 'ingress': TfArg.literal(ingress.encode()),
           if (registry != null)
             'registry': TfArg.literal([for (final e in registry) e.encode()]),
           if (secret != null)
             'secret': TfArg.literal([for (final e in secret) e.encode()]),
           'template': TfArg.literal(template.encode()),
         },
       );

  static const String tfType = 'azurerm_container_app';

  @override
  Set<String> get sensitiveFields => _azurermContainerAppSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermContainerApp>`.
  RefTo<AzurermContainerApp> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `custom_domain_verification_id` attribute.
  TfRef<String> get customDomainVerificationId =>
      TfRef.attribute<String>(this, 'custom_domain_verification_id');

  /// Reference to `latest_revision_fqdn` attribute.
  TfRef<String> get latestRevisionFqdn =>
      TfRef.attribute<String>(this, 'latest_revision_fqdn');

  /// Reference to `latest_revision_name` attribute.
  TfRef<String> get latestRevisionName =>
      TfRef.attribute<String>(this, 'latest_revision_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `outbound_ip_addresses` attribute.
  TfRef<List<String>> get outboundIpAddresses =>
      TfRef.attribute<List<String>>(this, 'outbound_ip_addresses');

  /// Reference to `container_app_environment_id` attribute.
  TfRef<String> get containerAppEnvironmentId =>
      TfRef.attribute<String>(this, 'container_app_environment_id');

  /// Reference to `max_inactive_revisions` attribute.
  TfRef<num> get maxInactiveRevisions =>
      TfRef.attribute<num>(this, 'max_inactive_revisions');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `revision_mode` attribute.
  TfRef<String> get revisionMode =>
      TfRef.attribute<String>(this, 'revision_mode');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workload_profile_name` attribute.
  TfRef<String> get workloadProfileName =>
      TfRef.attribute<String>(this, 'workload_profile_name');
}
