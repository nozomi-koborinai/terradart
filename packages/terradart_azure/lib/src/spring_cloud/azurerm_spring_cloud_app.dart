// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../spring_cloud/azurerm_spring_cloud_service.dart'
    show AzurermSpringCloudService;
import '../spring_cloud/azurerm_spring_cloud_storage.dart'
    show AzurermSpringCloudStorage;

/// Sensitive field paths for `azurerm_spring_cloud_app`.
const Set<String> _azurermSpringCloudAppSensitive = <String>{};

/// Typed helper for the `custom_persistent_disk` block of
/// `azurerm_spring_cloud_app` (derived from provider schema).
@immutable
final class SpringCloudAppCustomPersistentDisk {
  const SpringCloudAppCustomPersistentDisk({
    this.mountOptions,
    required this.mountPath,
    this.readOnlyEnabled,
    required this.shareName,
    required this.storageName,
  });

  final TfArg<List<String>>? mountOptions;

  final TfArg<String> mountPath;

  final TfArg<bool>? readOnlyEnabled;

  final TfArg<String> shareName;

  final RefTo<AzurermSpringCloudStorage> storageName;

  @internal
  Map<String, Object?> encode() => {
    'mount_options': ?mountOptions?.toTfJson(),
    'mount_path': mountPath.toTfJson(),
    'read_only_enabled': ?readOnlyEnabled?.toTfJson(),
    'share_name': shareName.toTfJson(),
    'storage_name': storageName.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_spring_cloud_app` (derived from provider schema).
@immutable
final class SpringCloudAppIdentity {
  const SpringCloudAppIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final SpringCloudAppType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const SpringCloudAppType._(TfArg<String> _)
    implements TfArg<String> {
  SpringCloudAppType.variable(String name) : this._(TfArg.variable(name));
  SpringCloudAppType.expression(String template)
    : this._(TfArg.expression(template));
  const SpringCloudAppType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = SpringCloudAppType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = SpringCloudAppType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = SpringCloudAppType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<SpringCloudAppType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `ingress_settings` block of
/// `azurerm_spring_cloud_app` (derived from provider schema).
@immutable
final class SpringCloudAppIngressSettings {
  const SpringCloudAppIngressSettings({
    this.backendProtocol,
    this.readTimeoutInSeconds,
    this.sendTimeoutInSeconds,
    this.sessionAffinity,
    this.sessionCookieMaxAge,
  });

  final TfArg<String>? backendProtocol;

  final TfArg<num>? readTimeoutInSeconds;

  final TfArg<num>? sendTimeoutInSeconds;

  final TfArg<String>? sessionAffinity;

  final TfArg<num>? sessionCookieMaxAge;

  @internal
  Map<String, Object?> encode() => {
    'backend_protocol': ?backendProtocol?.toTfJson(),
    'read_timeout_in_seconds': ?readTimeoutInSeconds?.toTfJson(),
    'send_timeout_in_seconds': ?sendTimeoutInSeconds?.toTfJson(),
    'session_affinity': ?sessionAffinity?.toTfJson(),
    'session_cookie_max_age': ?sessionCookieMaxAge?.toTfJson(),
  };
}

/// Typed helper for the `persistent_disk` block of
/// `azurerm_spring_cloud_app` (derived from provider schema).
@immutable
final class SpringCloudAppPersistentDisk {
  const SpringCloudAppPersistentDisk({this.mountPath, required this.sizeInGb});

  final TfArg<String>? mountPath;

  final TfArg<num> sizeInGb;

  @internal
  Map<String, Object?> encode() => {
    'mount_path': ?mountPath?.toTfJson(),
    'size_in_gb': sizeInGb.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_spring_cloud_app`.
///
/// Manage an Azure Spring Cloud Application.
final class AzurermSpringCloudApp extends Resource {
  AzurermSpringCloudApp(
    super.localName, {
    TfArg<String>? addonJson,
    TfArg<bool>? httpsOnly,
    TfArg<bool>? isPublic,
    required TfArg<String> name,
    TfArg<bool>? publicEndpointEnabled,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermSpringCloudService> serviceName,
    TfArg<bool>? tlsEnabled,
    List<SpringCloudAppCustomPersistentDisk>? customPersistentDisk,
    SpringCloudAppIdentity? identity,
    SpringCloudAppIngressSettings? ingressSettings,
    SpringCloudAppPersistentDisk? persistentDisk,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'addon_json': ?addonJson,
           'https_only': ?httpsOnly,
           'is_public': ?isPublic,
           'name': name,
           'public_endpoint_enabled': ?publicEndpointEnabled,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'service_name': serviceName.encodeAs('name'),
           'tls_enabled': ?tlsEnabled,
           if (customPersistentDisk != null)
             'custom_persistent_disk': TfArg.literal([
               for (final e in customPersistentDisk) e.encode(),
             ]),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (ingressSettings != null)
             'ingress_settings': TfArg.literal(ingressSettings.encode()),
           if (persistentDisk != null)
             'persistent_disk': TfArg.literal(persistentDisk.encode()),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_app';

  @override
  Set<String> get sensitiveFields => _azurermSpringCloudAppSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudApp>`.
  RefTo<AzurermSpringCloudApp> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `addon_json` attribute.
  TfRef<String> get addonJson => TfRef.attribute<String>(this, 'addon_json');

  /// Reference to `https_only` attribute.
  TfRef<bool> get httpsOnly => TfRef.attribute<bool>(this, 'https_only');

  /// Reference to `is_public` attribute.
  TfRef<bool> get isPublic => TfRef.attribute<bool>(this, 'is_public');

  /// Reference to `public_endpoint_enabled` attribute.
  TfRef<bool> get publicEndpointEnabled =>
      TfRef.attribute<bool>(this, 'public_endpoint_enabled');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');

  /// Reference to `tls_enabled` attribute.
  TfRef<bool> get tlsEnabled => TfRef.attribute<bool>(this, 'tls_enabled');
}
