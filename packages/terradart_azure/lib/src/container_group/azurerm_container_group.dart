// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_share.dart' show AzurermStorageShare;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_container_group`.
const Set<String> _azurermContainerGroupSensitive = <String>{
  'container.secure_environment_variables',
  'container.volume.secret',
  'container.volume.storage_account_key',
  'diagnostics.log_analytics.workspace_key',
  'image_registry_credential.password',
  'init_container.secure_environment_variables',
  'init_container.volume.secret',
  'init_container.volume.storage_account_key',
};

/// Container Group Dns Name Label Reuse enum for `dns_name_label_reuse_policy`.
extension type const ContainerGroupDnsNameLabelReusePolicy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupDnsNameLabelReusePolicy.variable(String name)
    : this._(TfArg.variable(name));
  ContainerGroupDnsNameLabelReusePolicy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupDnsNameLabelReusePolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const noreuse = ContainerGroupDnsNameLabelReusePolicy._(
    TfArgLiteral('Noreuse'),
  );
  static const resourceGroupReuse = ContainerGroupDnsNameLabelReusePolicy._(
    TfArgLiteral('ResourceGroupReuse'),
  );
  static const subscriptionReuse = ContainerGroupDnsNameLabelReusePolicy._(
    TfArgLiteral('SubscriptionReuse'),
  );
  static const tenantReuse = ContainerGroupDnsNameLabelReusePolicy._(
    TfArgLiteral('TenantReuse'),
  );
  static const unsecure = ContainerGroupDnsNameLabelReusePolicy._(
    TfArgLiteral('Unsecure'),
  );

  static const List<ContainerGroupDnsNameLabelReusePolicy> values = [
    noreuse,
    resourceGroupReuse,
    subscriptionReuse,
    tenantReuse,
    unsecure,
  ];
}

/// Container Group Ip Address enum for `ip_address_type`.
extension type const ContainerGroupIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerGroupIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupIpAddressType.arg(TfArg<String> arg) : this._(arg);

  static const public = ContainerGroupIpAddressType._(TfArgLiteral('Public'));
  static const private = ContainerGroupIpAddressType._(TfArgLiteral('Private'));
  static const none = ContainerGroupIpAddressType._(TfArgLiteral('None'));

  static const List<ContainerGroupIpAddressType> values = [
    public,
    private,
    none,
  ];
}

/// Container Group Os enum for `os_type`.
extension type const ContainerGroupOsType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupOsType.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupOsType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupOsType.arg(TfArg<String> arg) : this._(arg);

  static const linux = ContainerGroupOsType._(TfArgLiteral('Linux'));
  static const windows = ContainerGroupOsType._(TfArgLiteral('Windows'));

  static const List<ContainerGroupOsType> values = [linux, windows];
}

/// Container Group enum for `priority`.
extension type const ContainerGroupPriority._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupPriority.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupPriority.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupPriority.arg(TfArg<String> arg) : this._(arg);

  static const regular = ContainerGroupPriority._(TfArgLiteral('Regular'));
  static const spot = ContainerGroupPriority._(TfArgLiteral('Spot'));

  static const List<ContainerGroupPriority> values = [regular, spot];
}

/// Container Group Restart enum for `restart_policy`.
extension type const ContainerGroupRestartPolicy._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupRestartPolicy.variable(String name)
    : this._(TfArg.variable(name));
  ContainerGroupRestartPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupRestartPolicy.arg(TfArg<String> arg) : this._(arg);

  static const always = ContainerGroupRestartPolicy._(TfArgLiteral('Always'));
  static const never = ContainerGroupRestartPolicy._(TfArgLiteral('Never'));
  static const onFailure = ContainerGroupRestartPolicy._(
    TfArgLiteral('OnFailure'),
  );

  static const List<ContainerGroupRestartPolicy> values = [
    always,
    never,
    onFailure,
  ];
}

/// Container Group enum for `sku`.
extension type const ContainerGroupSku._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupSku.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupSku.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupSku.arg(TfArg<String> arg) : this._(arg);

  static const confidential = ContainerGroupSku._(TfArgLiteral('Confidential'));
  static const dedicated = ContainerGroupSku._(TfArgLiteral('Dedicated'));
  static const notSpecified = ContainerGroupSku._(TfArgLiteral('NotSpecified'));
  static const standard = ContainerGroupSku._(TfArgLiteral('Standard'));

  static const List<ContainerGroupSku> values = [
    confidential,
    dedicated,
    notSpecified,
    standard,
  ];
}

/// At most one of `dns_name_label`, `subnet_ids` on `azurerm_container_group`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.dnsNameLabel(...)`.
sealed class ContainerGroupAddress {
  const ContainerGroupAddress();

  /// Sets `dns_name_label`.
  const factory ContainerGroupAddress.dnsNameLabel(TfArg<String> dnsNameLabel) =
      ContainerGroupAddressDnsNameLabel;

  /// Sets `subnet_ids`.
  const factory ContainerGroupAddress.subnetIds(
    TfArg<List<RefTo<AzurermSubnet>>> subnetIds,
  ) = ContainerGroupAddressSubnetIds;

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

/// The [ContainerGroupAddress.dnsNameLabel] choice: sets `dns_name_label`.
final class ContainerGroupAddressDnsNameLabel extends ContainerGroupAddress {
  const ContainerGroupAddressDnsNameLabel(this.dnsNameLabel);

  final TfArg<String> dnsNameLabel;

  @internal
  @override
  String get blockKey => 'dns_name_label';

  @internal
  @override
  Map<String, Object?> encode() => {'dns_name_label': dnsNameLabel.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'dns_name_label': dnsNameLabel};
}

/// The [ContainerGroupAddress.subnetIds] choice: sets `subnet_ids`.
final class ContainerGroupAddressSubnetIds extends ContainerGroupAddress {
  const ContainerGroupAddressSubnetIds(this.subnetIds);

  final TfArg<List<RefTo<AzurermSubnet>>> subnetIds;

  @internal
  @override
  String get blockKey => 'subnet_ids';

  @internal
  @override
  Map<String, Object?> encode() => {
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'subnet_ids': subnetIds.encodeAs('id'),
  };
}

/// Typed helper for the `container` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupContainer {
  const ContainerGroupContainer({
    this.commands,
    required this.cpu,
    this.cpuLimit,
    this.environmentVariables,
    required this.image,
    required this.memory,
    this.memoryLimit,
    required this.name,
    this.secureEnvironmentVariables,
    this.livenessProbe,
    this.ports,
    this.readinessProbe,
    this.security,
    this.volume,
  });

  final TfArg<List<String>>? commands;

  final TfArg<num> cpu;

  final TfArg<num>? cpuLimit;

  final TfArg<Map<String, String>>? environmentVariables;

  final TfArg<String> image;

  final TfArg<num> memory;

  final TfArg<num>? memoryLimit;

  final TfArg<String> name;

  final Sensitive<Map<String, String>>? secureEnvironmentVariables;

  final ContainerGroupLivenessProbe? livenessProbe;

  final List<ContainerGroupPorts>? ports;

  final ContainerGroupReadinessProbe? readinessProbe;

  final List<ContainerGroupSecurity>? security;

  final List<ContainerGroupVolume>? volume;

  @internal
  Map<String, Object?> encode() => {
    'commands': ?commands?.toTfJson(),
    'cpu': cpu.toTfJson(),
    'cpu_limit': ?cpuLimit?.toTfJson(),
    'environment_variables': ?environmentVariables?.toTfJson(),
    'image': image.toTfJson(),
    'memory': memory.toTfJson(),
    'memory_limit': ?memoryLimit?.toTfJson(),
    'name': name.toTfJson(),
    'secure_environment_variables': ?secureEnvironmentVariables?.toTfJson(),
    'liveness_probe': ?livenessProbe?.encode(),
    if (ports != null) 'ports': [for (final e in ports!) e.encode()],
    'readiness_probe': ?readinessProbe?.encode(),
    if (security != null) 'security': [for (final e in security!) e.encode()],
    if (volume != null) 'volume': [for (final e in volume!) e.encode()],
  };
}

/// Typed helper for the `container.liveness_probe` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupLivenessProbe {
  const ContainerGroupLivenessProbe({
    this.exec,
    this.failureThreshold,
    this.initialDelaySeconds,
    this.periodSeconds,
    this.successThreshold,
    this.timeoutSeconds,
    this.httpGet,
  });

  final TfArg<List<String>>? exec;

  final TfArg<num>? failureThreshold;

  final TfArg<num>? initialDelaySeconds;

  final TfArg<num>? periodSeconds;

  final TfArg<num>? successThreshold;

  final TfArg<num>? timeoutSeconds;

  final List<ContainerGroupHttpGet>? httpGet;

  @internal
  Map<String, Object?> encode() => {
    'exec': ?exec?.toTfJson(),
    'failure_threshold': ?failureThreshold?.toTfJson(),
    'initial_delay_seconds': ?initialDelaySeconds?.toTfJson(),
    'period_seconds': ?periodSeconds?.toTfJson(),
    'success_threshold': ?successThreshold?.toTfJson(),
    'timeout_seconds': ?timeoutSeconds?.toTfJson(),
    if (httpGet != null) 'http_get': [for (final e in httpGet!) e.encode()],
  };
}

/// Typed helper for the `container.liveness_probe.http_get` block of
/// `azurerm_container_group` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerGroupHttpGet {
  const ContainerGroupHttpGet({
    this.httpHeaders,
    this.path,
    this.port,
    this.scheme,
  });

  final TfArg<Map<String, String>>? httpHeaders;

  final TfArg<String>? path;

  final TfArg<num>? port;

  final ContainerGroupScheme? scheme;

  @internal
  Map<String, Object?> encode() => {
    'http_headers': ?httpHeaders?.toTfJson(),
    'path': ?path?.toTfJson(),
    'port': ?port?.toTfJson(),
    'scheme': ?scheme?.toTfJson(),
  };
}

/// `scheme` — derived from the provider schema description.
extension type const ContainerGroupScheme._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupScheme.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupScheme.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupScheme.arg(TfArg<String> arg) : this._(arg);

  static const http = ContainerGroupScheme._(TfArgLiteral('http'));
  static const https = ContainerGroupScheme._(TfArgLiteral('https'));

  static const List<ContainerGroupScheme> values = [http, https];
}

/// Typed helper for the `container.ports` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupPorts {
  const ContainerGroupPorts({this.port, this.protocol});

  final TfArg<num>? port;

  final ContainerGroupProtocol? protocol;

  @internal
  Map<String, Object?> encode() => {
    'port': ?port?.toTfJson(),
    'protocol': ?protocol?.toTfJson(),
  };
}

/// `protocol` — derived from the provider schema description.
extension type const ContainerGroupProtocol._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupProtocol.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupProtocol.arg(TfArg<String> arg) : this._(arg);

  static const tcp = ContainerGroupProtocol._(TfArgLiteral('TCP'));
  static const udp = ContainerGroupProtocol._(TfArgLiteral('UDP'));

  static const List<ContainerGroupProtocol> values = [tcp, udp];
}

/// Typed helper for the `container.readiness_probe` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupReadinessProbe {
  const ContainerGroupReadinessProbe({
    this.exec,
    this.failureThreshold,
    this.initialDelaySeconds,
    this.periodSeconds,
    this.successThreshold,
    this.timeoutSeconds,
    this.httpGet,
  });

  final TfArg<List<String>>? exec;

  final TfArg<num>? failureThreshold;

  final TfArg<num>? initialDelaySeconds;

  final TfArg<num>? periodSeconds;

  final TfArg<num>? successThreshold;

  final TfArg<num>? timeoutSeconds;

  final List<ContainerGroupHttpGet>? httpGet;

  @internal
  Map<String, Object?> encode() => {
    'exec': ?exec?.toTfJson(),
    'failure_threshold': ?failureThreshold?.toTfJson(),
    'initial_delay_seconds': ?initialDelaySeconds?.toTfJson(),
    'period_seconds': ?periodSeconds?.toTfJson(),
    'success_threshold': ?successThreshold?.toTfJson(),
    'timeout_seconds': ?timeoutSeconds?.toTfJson(),
    if (httpGet != null) 'http_get': [for (final e in httpGet!) e.encode()],
  };
}

/// Typed helper for the `container.security` block of
/// `azurerm_container_group` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerGroupSecurity {
  const ContainerGroupSecurity({required this.privilegeEnabled});

  final TfArg<bool> privilegeEnabled;

  @internal
  Map<String, Object?> encode() => {
    'privilege_enabled': privilegeEnabled.toTfJson(),
  };
}

/// Typed helper for the `container.volume` block of
/// `azurerm_container_group` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerGroupVolume {
  const ContainerGroupVolume({
    this.emptyDir,
    required this.mountPath,
    required this.name,
    this.readOnly,
    this.secret,
    this.shareName,
    this.storageAccountKey,
    this.storageAccountName,
    this.gitRepo,
  });

  final TfArg<bool>? emptyDir;

  final TfArg<String> mountPath;

  final TfArg<String> name;

  final TfArg<bool>? readOnly;

  final Sensitive<Map<String, String>>? secret;

  final RefTo<AzurermStorageShare>? shareName;

  final Sensitive<String>? storageAccountKey;

  final RefTo<AzurermStorageAccount>? storageAccountName;

  final ContainerGroupGitRepo? gitRepo;

  @internal
  Map<String, Object?> encode() => {
    'empty_dir': ?emptyDir?.toTfJson(),
    'mount_path': mountPath.toTfJson(),
    'name': name.toTfJson(),
    'read_only': ?readOnly?.toTfJson(),
    'secret': ?secret?.toTfJson(),
    'share_name': ?shareName?.encodeAs('name').toTfJson(),
    'storage_account_key': ?storageAccountKey?.toTfJson(),
    'storage_account_name': ?storageAccountName?.encodeAs('name').toTfJson(),
    'git_repo': ?gitRepo?.encode(),
  };
}

/// Typed helper for the `container.volume.git_repo` block of
/// `azurerm_container_group` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class ContainerGroupGitRepo {
  const ContainerGroupGitRepo({
    this.directory,
    this.revision,
    required this.url,
  });

  final TfArg<String>? directory;

  final TfArg<String>? revision;

  final TfArg<String> url;

  @internal
  Map<String, Object?> encode() => {
    'directory': ?directory?.toTfJson(),
    'revision': ?revision?.toTfJson(),
    'url': url.toTfJson(),
  };
}

/// Typed helper for the `diagnostics` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupDiagnostics {
  const ContainerGroupDiagnostics({required this.logAnalytics});

  final ContainerGroupLogAnalytics logAnalytics;

  @internal
  Map<String, Object?> encode() => {'log_analytics': logAnalytics.encode()};
}

/// Typed helper for the `diagnostics.log_analytics` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupLogAnalytics {
  const ContainerGroupLogAnalytics({
    this.logType,
    this.metadata,
    required this.workspaceId,
    required this.workspaceKey,
  });

  final ContainerGroupLogType? logType;

  final TfArg<Map<String, String>>? metadata;

  final RefTo<AzurermLogAnalyticsWorkspace> workspaceId;

  final Sensitive<String> workspaceKey;

  @internal
  Map<String, Object?> encode() => {
    'log_type': ?logType?.toTfJson(),
    'metadata': ?metadata?.toTfJson(),
    'workspace_id': workspaceId.encodeAs('workspace_id').toTfJson(),
    'workspace_key': workspaceKey.toTfJson(),
  };
}

/// `log_type` — derived from the provider schema description.
extension type const ContainerGroupLogType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupLogType.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupLogType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupLogType.arg(TfArg<String> arg) : this._(arg);

  static const containerInsights = ContainerGroupLogType._(
    TfArgLiteral('ContainerInsights'),
  );
  static const containerInstanceLogs = ContainerGroupLogType._(
    TfArgLiteral('ContainerInstanceLogs'),
  );

  static const List<ContainerGroupLogType> values = [
    containerInsights,
    containerInstanceLogs,
  ];
}

/// Typed helper for the `dns_config` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupDnsConfig {
  const ContainerGroupDnsConfig({
    required this.nameservers,
    this.options,
    this.searchDomains,
  });

  final TfArg<List<String>> nameservers;

  final TfArg<List<String>>? options;

  final TfArg<List<String>>? searchDomains;

  @internal
  Map<String, Object?> encode() => {
    'nameservers': nameservers.toTfJson(),
    'options': ?options?.toTfJson(),
    'search_domains': ?searchDomains?.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupIdentity {
  const ContainerGroupIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final ContainerGroupType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ContainerGroupType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerGroupType.variable(String name) : this._(TfArg.variable(name));
  ContainerGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerGroupType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = ContainerGroupType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = ContainerGroupType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = ContainerGroupType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<ContainerGroupType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `image_registry_credential` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupImageRegistryCredential {
  const ContainerGroupImageRegistryCredential({
    this.password,
    required this.server,
    this.userAssignedIdentityId,
    this.username,
  });

  final Sensitive<String>? password;

  final TfArg<String> server;

  final RefTo<AzurermUserAssignedIdentity>? userAssignedIdentityId;

  final TfArg<String>? username;

  @internal
  Map<String, Object?> encode() => {
    'password': ?password?.toTfJson(),
    'server': server.toTfJson(),
    'user_assigned_identity_id': ?userAssignedIdentityId
        ?.encodeAs('id')
        .toTfJson(),
    'username': ?username?.toTfJson(),
  };
}

/// Typed helper for the `init_container` block of
/// `azurerm_container_group` (derived from provider schema).
@immutable
final class ContainerGroupInitContainer {
  const ContainerGroupInitContainer({
    this.commands,
    this.environmentVariables,
    required this.image,
    required this.name,
    this.secureEnvironmentVariables,
    this.security,
    this.volume,
  });

  final TfArg<List<String>>? commands;

  final TfArg<Map<String, String>>? environmentVariables;

  final TfArg<String> image;

  final TfArg<String> name;

  final Sensitive<Map<String, String>>? secureEnvironmentVariables;

  final List<ContainerGroupSecurity>? security;

  final List<ContainerGroupVolume>? volume;

  @internal
  Map<String, Object?> encode() => {
    'commands': ?commands?.toTfJson(),
    'environment_variables': ?environmentVariables?.toTfJson(),
    'image': image.toTfJson(),
    'name': name.toTfJson(),
    'secure_environment_variables': ?secureEnvironmentVariables?.toTfJson(),
    if (security != null) 'security': [for (final e in security!) e.encode()],
    if (volume != null) 'volume': [for (final e in volume!) e.encode()],
  };
}

/// Factory wrapper for `azurerm_container_group`.
///
/// Manages an Azure Container Group instance.
final class AzurermContainerGroup extends Resource {
  AzurermContainerGroup(
    super.localName, {
    ContainerGroupAddress? address,
    ContainerGroupDnsNameLabelReusePolicy? dnsNameLabelReusePolicy,
    TfArg<List<Map<String, Object?>>>? exposedPort,
    ContainerGroupIpAddressType? ipAddressType,
    RefTo<AzurermKeyVaultKey>? keyVaultKeyId,
    RefTo<AzurermUserAssignedIdentity>? keyVaultUserAssignedIdentityId,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<String>? networkProfileId,
    required ContainerGroupOsType osType,
    ContainerGroupPriority? priority,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    ContainerGroupRestartPolicy? restartPolicy,
    ContainerGroupSku? sku,
    TfArg<Map<String, String>>? tags,
    TfArg<List<String>>? zones,
    required List<ContainerGroupContainer> container,
    ContainerGroupDiagnostics? diagnostics,
    ContainerGroupDnsConfig? dnsConfig,
    ContainerGroupIdentity? identity,
    List<ContainerGroupImageRegistryCredential>? imageRegistryCredential,
    List<ContainerGroupInitContainer>? initContainer,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?address?.argMap,
           'dns_name_label_reuse_policy': ?dnsNameLabelReusePolicy,
           'exposed_port': ?exposedPort,
           'ip_address_type': ?ipAddressType,
           'key_vault_key_id': ?keyVaultKeyId?.encodeAs('id'),
           'key_vault_user_assigned_identity_id':
               ?keyVaultUserAssignedIdentityId?.encodeAs('id'),
           'location': location,
           'name': name,
           'network_profile_id': ?networkProfileId,
           'os_type': osType,
           'priority': ?priority,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'restart_policy': ?restartPolicy,
           'sku': ?sku,
           'tags': ?tags,
           'zones': ?zones,
           'container': TfArg.literal([for (final e in container) e.encode()]),
           if (diagnostics != null)
             'diagnostics': TfArg.literal(diagnostics.encode()),
           if (dnsConfig != null)
             'dns_config': TfArg.literal(dnsConfig.encode()),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (imageRegistryCredential != null)
             'image_registry_credential': TfArg.literal([
               for (final e in imageRegistryCredential) e.encode(),
             ]),
           if (initContainer != null)
             'init_container': TfArg.literal([
               for (final e in initContainer) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_container_group';

  @override
  Set<String> get sensitiveFields => _azurermContainerGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermContainerGroup>`.
  RefTo<AzurermContainerGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `ip_address` attribute.
  TfRef<String> get ipAddress => TfRef.attribute<String>(this, 'ip_address');

  /// Reference to `dns_name_label` attribute.
  TfRef<String> get dnsNameLabel =>
      TfRef.attribute<String>(this, 'dns_name_label');

  /// Reference to `dns_name_label_reuse_policy` attribute.
  TfRef<String> get dnsNameLabelReusePolicy =>
      TfRef.attribute<String>(this, 'dns_name_label_reuse_policy');

  /// Reference to `exposed_port` attribute.
  TfRef<List<Map<String, Object?>>> get exposedPort =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'exposed_port');

  /// Reference to `ip_address_type` attribute.
  TfRef<String> get ipAddressType =>
      TfRef.attribute<String>(this, 'ip_address_type');

  /// Reference to `key_vault_key_id` attribute.
  TfRef<String> get keyVaultKeyId =>
      TfRef.attribute<String>(this, 'key_vault_key_id');

  /// Reference to `key_vault_user_assigned_identity_id` attribute.
  TfRef<String> get keyVaultUserAssignedIdentityId =>
      TfRef.attribute<String>(this, 'key_vault_user_assigned_identity_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `network_profile_id` attribute.
  TfRef<String> get networkProfileId =>
      TfRef.attribute<String>(this, 'network_profile_id');

  /// Reference to `os_type` attribute.
  TfRef<String> get osType => TfRef.attribute<String>(this, 'os_type');

  /// Reference to `priority` attribute.
  TfRef<String> get priority => TfRef.attribute<String>(this, 'priority');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `restart_policy` attribute.
  TfRef<String> get restartPolicy =>
      TfRef.attribute<String>(this, 'restart_policy');

  /// Reference to `sku` attribute.
  TfRef<String> get sku => TfRef.attribute<String>(this, 'sku');

  /// Reference to `subnet_ids` attribute.
  TfRef<List<String>> get subnetIds =>
      TfRef.attribute<List<String>>(this, 'subnet_ids');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `zones` attribute.
  TfRef<List<String>> get zones => TfRef.attribute<List<String>>(this, 'zones');
}
