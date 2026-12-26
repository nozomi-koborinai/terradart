// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_machine_learning_registry`.
const Set<String> _azurermMachineLearningRegistrySensitive = <String>{};

/// Machine Learning Registry Public Network enum for `public_network_access`.
extension type const MachineLearningRegistryPublicNetworkAccess._(
  TfArg<String> _
)
    implements TfArg<String> {
  MachineLearningRegistryPublicNetworkAccess.variable(String name)
    : this._(TfArg.variable(name));
  MachineLearningRegistryPublicNetworkAccess.expression(String template)
    : this._(TfArg.expression(template));
  const MachineLearningRegistryPublicNetworkAccess.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = MachineLearningRegistryPublicNetworkAccess._(
    TfArgLiteral('Enabled'),
  );
  static const disabled = MachineLearningRegistryPublicNetworkAccess._(
    TfArgLiteral('Disabled'),
  );

  static const List<MachineLearningRegistryPublicNetworkAccess> values = [
    enabled,
    disabled,
  ];
}

/// Machine Learning Registry System Created Storage Account enum for `system_created_storage_account_type`.
extension type const MachineLearningRegistrySystemCreatedStorageAccountType._(
  TfArg<String> _
)
    implements TfArg<String> {
  MachineLearningRegistrySystemCreatedStorageAccountType.variable(String name)
    : this._(TfArg.variable(name));
  MachineLearningRegistrySystemCreatedStorageAccountType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MachineLearningRegistrySystemCreatedStorageAccountType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const standardLrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_LRS'),
      );
  static const standardGrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_GRS'),
      );
  static const standardRagrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_RAGRS'),
      );
  static const standardZrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_ZRS'),
      );
  static const standardGzrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_GZRS'),
      );
  static const standardRagzrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_RAGZRS'),
      );
  static const premiumLrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Premium_LRS'),
      );
  static const premiumZrs =
      MachineLearningRegistrySystemCreatedStorageAccountType._(
        TfArgLiteral('Premium_ZRS'),
      );

  static const List<MachineLearningRegistrySystemCreatedStorageAccountType>
  values = [
    standardLrs,
    standardGrs,
    standardRagrs,
    standardZrs,
    standardGzrs,
    standardRagzrs,
    premiumLrs,
    premiumZrs,
  ];
}

/// Typed helper for the `identity` block of
/// `azurerm_machine_learning_registry` (derived from provider schema).
@immutable
final class MachineLearningRegistryIdentity {
  const MachineLearningRegistryIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final MachineLearningRegistryType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const MachineLearningRegistryType._(TfArg<String> _)
    implements TfArg<String> {
  MachineLearningRegistryType.variable(String name)
    : this._(TfArg.variable(name));
  MachineLearningRegistryType.expression(String template)
    : this._(TfArg.expression(template));
  const MachineLearningRegistryType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = MachineLearningRegistryType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = MachineLearningRegistryType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = MachineLearningRegistryType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<MachineLearningRegistryType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `replication_region` block of
/// `azurerm_machine_learning_registry` (derived from provider schema).
@immutable
final class MachineLearningRegistryReplicationRegion {
  const MachineLearningRegistryReplicationRegion({
    required this.location,
    this.systemCreatedStorageAccountHierarchicalNamespaceEnabled,
    this.systemCreatedStorageAccountType,
  });

  final TfArg<String> location;

  final TfArg<bool>? systemCreatedStorageAccountHierarchicalNamespaceEnabled;

  final MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType?
  systemCreatedStorageAccountType;

  @internal
  Map<String, Object?> encode() => {
    'location': location.toTfJson(),
    'system_created_storage_account_hierarchical_namespace_enabled':
        ?systemCreatedStorageAccountHierarchicalNamespaceEnabled?.toTfJson(),
    'system_created_storage_account_type': ?systemCreatedStorageAccountType
        ?.toTfJson(),
  };
}

/// `system_created_storage_account_type` — derived from the provider schema description.
extension type const MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
  TfArg<String> _
)
    implements TfArg<String> {
  MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const standardLrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_LRS'),
      );
  static const standardGrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_GRS'),
      );
  static const standardRagrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_RAGRS'),
      );
  static const standardZrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_ZRS'),
      );
  static const standardGzrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_GZRS'),
      );
  static const standardRagzrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Standard_RAGZRS'),
      );
  static const premiumLrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Premium_LRS'),
      );
  static const premiumZrs =
      MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType._(
        TfArgLiteral('Premium_ZRS'),
      );

  static const List<
    MachineLearningRegistryReplicationRegionSystemCreatedStorageAccountType
  >
  values = [
    standardLrs,
    standardGrs,
    standardRagrs,
    standardZrs,
    standardGzrs,
    standardRagzrs,
    premiumLrs,
    premiumZrs,
  ];
}

/// Factory wrapper for `azurerm_machine_learning_registry`.
final class AzurermMachineLearningRegistry extends Resource {
  AzurermMachineLearningRegistry(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> name,
    MachineLearningRegistryPublicNetworkAccess? publicNetworkAccess,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<bool>? systemCreatedStorageAccountHierarchicalNamespaceEnabled,
    MachineLearningRegistrySystemCreatedStorageAccountType?
    systemCreatedStorageAccountType,
    TfArg<Map<String, String>>? tags,
    required MachineLearningRegistryIdentity identity,
    List<MachineLearningRegistryReplicationRegion>? replicationRegion,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'name': name,
           'public_network_access': ?publicNetworkAccess,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'system_created_storage_account_hierarchical_namespace_enabled':
               ?systemCreatedStorageAccountHierarchicalNamespaceEnabled,
           'system_created_storage_account_type':
               ?systemCreatedStorageAccountType,
           'tags': ?tags,
           'identity': TfArg.literal(identity.encode()),
           if (replicationRegion != null)
             'replication_region': TfArg.literal([
               for (final e in replicationRegion) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_machine_learning_registry';

  @override
  Set<String> get sensitiveFields => _azurermMachineLearningRegistrySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMachineLearningRegistry>`.
  RefTo<AzurermMachineLearningRegistry> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `discovery_url` attribute.
  TfRef<String> get discoveryUrl =>
      TfRef.attribute<String>(this, 'discovery_url');

  /// Reference to `intellectual_property_publisher` attribute.
  TfRef<String> get intellectualPropertyPublisher =>
      TfRef.attribute<String>(this, 'intellectual_property_publisher');

  /// Reference to `machine_learning_flow_registry_uri` attribute.
  TfRef<String> get machineLearningFlowRegistryUri =>
      TfRef.attribute<String>(this, 'machine_learning_flow_registry_uri');

  /// Reference to `managed_resource_group_id` attribute.
  TfRef<String> get managedResourceGroupId =>
      TfRef.attribute<String>(this, 'managed_resource_group_id');

  /// Reference to `system_created_container_registry_id` attribute.
  TfRef<String> get systemCreatedContainerRegistryId =>
      TfRef.attribute<String>(this, 'system_created_container_registry_id');

  /// Reference to `system_created_container_registry_name` attribute.
  TfRef<String> get systemCreatedContainerRegistryName =>
      TfRef.attribute<String>(this, 'system_created_container_registry_name');

  /// Reference to `system_created_storage_account_id` attribute.
  TfRef<String> get systemCreatedStorageAccountId =>
      TfRef.attribute<String>(this, 'system_created_storage_account_id');

  /// Reference to `system_created_storage_account_name` attribute.
  TfRef<String> get systemCreatedStorageAccountName =>
      TfRef.attribute<String>(this, 'system_created_storage_account_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `public_network_access` attribute.
  TfRef<String> get publicNetworkAccess =>
      TfRef.attribute<String>(this, 'public_network_access');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `system_created_storage_account_hierarchical_namespace_enabled` attribute.
  TfRef<bool> get systemCreatedStorageAccountHierarchicalNamespaceEnabled =>
      TfRef.attribute<bool>(
        this,
        'system_created_storage_account_hierarchical_namespace_enabled',
      );

  /// Reference to `system_created_storage_account_type` attribute.
  TfRef<String> get systemCreatedStorageAccountType =>
      TfRef.attribute<String>(this, 'system_created_storage_account_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
