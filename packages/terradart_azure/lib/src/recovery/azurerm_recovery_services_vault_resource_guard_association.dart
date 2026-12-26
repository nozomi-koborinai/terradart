// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_protection/azurerm_data_protection_resource_guard.dart'
    show AzurermDataProtectionResourceGuard;
import '../recovery/azurerm_recovery_services_vault.dart'
    show AzurermRecoveryServicesVault;

/// Sensitive field paths for `azurerm_recovery_services_vault_resource_guard_association`.
const Set<String>
_azurermRecoveryServicesVaultResourceGuardAssociationSensitive = <String>{};

/// Factory wrapper for `azurerm_recovery_services_vault_resource_guard_association`.
final class AzurermRecoveryServicesVaultResourceGuardAssociation
    extends Resource {
  AzurermRecoveryServicesVaultResourceGuardAssociation(
    super.localName, {
    required RefTo<AzurermDataProtectionResourceGuard> resourceGuardId,
    required RefTo<AzurermRecoveryServicesVault> vaultId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'resource_guard_id': resourceGuardId.encodeAs('id'),
           'vault_id': vaultId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_recovery_services_vault_resource_guard_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermRecoveryServicesVaultResourceGuardAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermRecoveryServicesVaultResourceGuardAssociation>`.
  RefTo<AzurermRecoveryServicesVaultResourceGuardAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resource_guard_id` attribute.
  TfRef<String> get resourceGuardId =>
      TfRef.attribute<String>(this, 'resource_guard_id');

  /// Reference to `vault_id` attribute.
  TfRef<String> get vaultId => TfRef.attribute<String>(this, 'vault_id');
}
