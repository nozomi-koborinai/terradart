// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../recovery/azurerm_recovery_services_vault.dart'
    show AzurermRecoveryServicesVault;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../site_recovery/azurerm_site_recovery_fabric.dart'
    show AzurermSiteRecoveryFabric;

/// Sensitive field paths for `azurerm_site_recovery_protection_container`.
const Set<String> _azurermSiteRecoveryProtectionContainerSensitive = <String>{};

/// Factory wrapper for `azurerm_site_recovery_protection_container`.
///
/// Manages an Azure Site Recovery protection container. Protection containers
/// serve as containers for replicated VMs and belong to a single region /
/// recovery fabric. Protection containers can contain more than one replicated
/// VM. To replicate a VM, a container must exist in both the source and target
/// Azure regions.
final class AzurermSiteRecoveryProtectionContainer extends Resource {
  AzurermSiteRecoveryProtectionContainer(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermSiteRecoveryFabric> recoveryFabricName,
    required RefTo<AzurermRecoveryServicesVault> recoveryVaultName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'recovery_fabric_name': recoveryFabricName.encodeAs('name'),
           'recovery_vault_name': recoveryVaultName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_site_recovery_protection_container';

  @override
  Set<String> get sensitiveFields =>
      _azurermSiteRecoveryProtectionContainerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSiteRecoveryProtectionContainer>`.
  RefTo<AzurermSiteRecoveryProtectionContainer> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `recovery_fabric_name` attribute.
  TfRef<String> get recoveryFabricName =>
      TfRef.attribute<String>(this, 'recovery_fabric_name');

  /// Reference to `recovery_vault_name` attribute.
  TfRef<String> get recoveryVaultName =>
      TfRef.attribute<String>(this, 'recovery_vault_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
