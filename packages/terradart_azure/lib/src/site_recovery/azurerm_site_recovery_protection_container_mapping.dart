// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../automation/azurerm_automation_account.dart'
    show AzurermAutomationAccount;
import '../recovery/azurerm_recovery_services_vault.dart'
    show AzurermRecoveryServicesVault;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../site_recovery/azurerm_site_recovery_fabric.dart'
    show AzurermSiteRecoveryFabric;
import '../site_recovery/azurerm_site_recovery_protection_container.dart'
    show AzurermSiteRecoveryProtectionContainer;
import '../site_recovery/azurerm_site_recovery_replication_policy.dart'
    show AzurermSiteRecoveryReplicationPolicy;

/// Sensitive field paths for `azurerm_site_recovery_protection_container_mapping`.
const Set<String> _azurermSiteRecoveryProtectionContainerMappingSensitive =
    <String>{};

/// Typed helper for the `automatic_update` block of
/// `azurerm_site_recovery_protection_container_mapping` (derived from provider schema).
@immutable
final class SiteRecoveryProtectionContainerMappingAutomaticUpdate {
  const SiteRecoveryProtectionContainerMappingAutomaticUpdate({
    this.authenticationType,
    required this.automationAccountId,
  });

  final SiteRecoveryProtectionContainerMappingAuthenticationType?
  authenticationType;

  final RefTo<AzurermAutomationAccount> automationAccountId;

  @internal
  Map<String, Object?> encode() => {
    'authentication_type': ?authenticationType?.toTfJson(),
    'automation_account_id': automationAccountId.encodeAs('id').toTfJson(),
  };
}

/// `authentication_type` — derived from the provider schema description.
extension type const SiteRecoveryProtectionContainerMappingAuthenticationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  SiteRecoveryProtectionContainerMappingAuthenticationType.variable(String name)
    : this._(TfArg.variable(name));
  SiteRecoveryProtectionContainerMappingAuthenticationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const SiteRecoveryProtectionContainerMappingAuthenticationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const runAsAccount =
      SiteRecoveryProtectionContainerMappingAuthenticationType._(
        TfArgLiteral('RunAsAccount'),
      );
  static const systemAssignedIdentity =
      SiteRecoveryProtectionContainerMappingAuthenticationType._(
        TfArgLiteral('SystemAssignedIdentity'),
      );

  static const List<SiteRecoveryProtectionContainerMappingAuthenticationType>
  values = [runAsAccount, systemAssignedIdentity];
}

/// Factory wrapper for `azurerm_site_recovery_protection_container_mapping`.
///
/// Manages an Azure recovery vault protection container mapping. A protection
/// container mapping decides how to translate the protection container when a
/// VM is migrated from one region to another.
final class AzurermSiteRecoveryProtectionContainerMapping extends Resource {
  AzurermSiteRecoveryProtectionContainerMapping(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermSiteRecoveryFabric> recoveryFabricName,
    required RefTo<AzurermSiteRecoveryReplicationPolicy>
    recoveryReplicationPolicyId,
    required RefTo<AzurermSiteRecoveryProtectionContainer>
    recoverySourceProtectionContainerName,
    required RefTo<AzurermSiteRecoveryProtectionContainer>
    recoveryTargetProtectionContainerId,
    required RefTo<AzurermRecoveryServicesVault> recoveryVaultName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    SiteRecoveryProtectionContainerMappingAutomaticUpdate? automaticUpdate,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'recovery_fabric_name': recoveryFabricName.encodeAs('name'),
           'recovery_replication_policy_id': recoveryReplicationPolicyId
               .encodeAs('id'),
           'recovery_source_protection_container_name':
               recoverySourceProtectionContainerName.encodeAs('name'),
           'recovery_target_protection_container_id':
               recoveryTargetProtectionContainerId.encodeAs('id'),
           'recovery_vault_name': recoveryVaultName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           if (automaticUpdate != null)
             'automatic_update': TfArg.literal(automaticUpdate.encode()),
         },
       );

  static const String tfType =
      'azurerm_site_recovery_protection_container_mapping';

  @override
  Set<String> get sensitiveFields =>
      _azurermSiteRecoveryProtectionContainerMappingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSiteRecoveryProtectionContainerMapping>`.
  RefTo<AzurermSiteRecoveryProtectionContainerMapping> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `recovery_fabric_name` attribute.
  TfRef<String> get recoveryFabricName =>
      TfRef.attribute<String>(this, 'recovery_fabric_name');

  /// Reference to `recovery_replication_policy_id` attribute.
  TfRef<String> get recoveryReplicationPolicyId =>
      TfRef.attribute<String>(this, 'recovery_replication_policy_id');

  /// Reference to `recovery_source_protection_container_name` attribute.
  TfRef<String> get recoverySourceProtectionContainerName =>
      TfRef.attribute<String>(
        this,
        'recovery_source_protection_container_name',
      );

  /// Reference to `recovery_target_protection_container_id` attribute.
  TfRef<String> get recoveryTargetProtectionContainerId =>
      TfRef.attribute<String>(this, 'recovery_target_protection_container_id');

  /// Reference to `recovery_vault_name` attribute.
  TfRef<String> get recoveryVaultName =>
      TfRef.attribute<String>(this, 'recovery_vault_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
