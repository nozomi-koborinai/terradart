// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault_managed_hardware_security_module.dart'
    show AzurermKeyVaultManagedHardwareSecurityModule;

/// Sensitive field paths for `azurerm_key_vault_managed_hardware_security_module_role_definition`.
const Set<String>
_azurermKeyVaultManagedHardwareSecurityModuleRoleDefinitionSensitive =
    <String>{};

/// Typed helper for the `permission` block of
/// `azurerm_key_vault_managed_hardware_security_module_role_definition` (derived from provider schema).
@immutable
final class KeyVaultManagedHardwareSecurityModuleRoleDefinitionPermission {
  const KeyVaultManagedHardwareSecurityModuleRoleDefinitionPermission({
    this.actions,
    this.dataActions,
    this.notActions,
    this.notDataActions,
  });

  final TfArg<List<String>>? actions;

  final List<KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions>?
  dataActions;

  final TfArg<List<String>>? notActions;

  final List<KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions>?
  notDataActions;

  @internal
  Map<String, Object?> encode() => {
    'actions': ?actions?.toTfJson(),
    'data_actions': ?dataActions?.toTfJson(),
    'not_actions': ?notActions?.toTfJson(),
    'not_data_actions': ?notDataActions?.toTfJson(),
  };
}

/// `data_actions` — derived from the provider schema description.
extension type const KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
  TfArg<String> _
)
    implements TfArg<String> {
  KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions.variable(
    String name,
  ) : this._(TfArg.variable(name));
  KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions.arg(
    TfArg<String> arg,
  ) : this._(arg);
  KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const microsoftKeyVaultManagedHsmKeysBackupAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/backup/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysCreate =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/create'),
      );
  static const microsoftKeyVaultManagedHsmKeysDecryptAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/decrypt/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysDelete =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/delete'),
      );
  static const microsoftKeyVaultManagedHsmRoleAssignmentsDeleteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleAssignments/delete/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmRoleDefinitionsDeleteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleDefinitions/delete/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainDownloadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/download/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainDownloadRead =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/download/read',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysEncryptAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/encrypt/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysExportAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/export/action'),
      );
  static const microsoftKeyVaultManagedHsmRoleAssignmentsReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleAssignments/read/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysImportAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/import/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysDeletedKeysDelete =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/deletedKeys/delete'),
      );
  static const microsoftKeyVaultManagedHsmRngAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/rng/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysDeletedKeysReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/keys/deletedKeys/read/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmBackupStatusAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/backup/status/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/read/action'),
      );
  static const microsoftKeyVaultManagedHsmRestoreStatusAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/restore/status/action'),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainUploadRead =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/upload/read',
        ),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainTransferkeyRead =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/transferkey/read',
        ),
      );
  static const microsoftKeyVaultManagedHsmRoleDefinitionsReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleDefinitions/read/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysDeletedKeysRecoverAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/keys/deletedKeys/recover/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysReleaseAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/release/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysRestoreAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/restore/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysSignAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/sign/action'),
      );
  static const microsoftKeyVaultManagedHsmBackupStartAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/backup/start/action'),
      );
  static const microsoftKeyVaultManagedHsmRestoreStartAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/restore/start/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysUnwrapAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/unwrap/action'),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainUploadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/upload/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysVerifyAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/verify/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysWrapAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/wrap/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysWriteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/write/action'),
      );
  static const microsoftKeyVaultManagedHsmRoleAssignmentsWriteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleAssignments/write/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmRoleDefinitionsWriteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleDefinitions/write/action',
        ),
      );

  static const List<
    KeyVaultManagedHardwareSecurityModuleRoleDefinitionDataActions
  >
  values = [
    microsoftKeyVaultManagedHsmKeysBackupAction,
    microsoftKeyVaultManagedHsmKeysCreate,
    microsoftKeyVaultManagedHsmKeysDecryptAction,
    microsoftKeyVaultManagedHsmKeysDelete,
    microsoftKeyVaultManagedHsmRoleAssignmentsDeleteAction,
    microsoftKeyVaultManagedHsmRoleDefinitionsDeleteAction,
    microsoftKeyVaultManagedHsmSecuritydomainDownloadAction,
    microsoftKeyVaultManagedHsmSecuritydomainDownloadRead,
    microsoftKeyVaultManagedHsmKeysEncryptAction,
    microsoftKeyVaultManagedHsmKeysExportAction,
    microsoftKeyVaultManagedHsmRoleAssignmentsReadAction,
    microsoftKeyVaultManagedHsmKeysImportAction,
    microsoftKeyVaultManagedHsmKeysDeletedKeysDelete,
    microsoftKeyVaultManagedHsmRngAction,
    microsoftKeyVaultManagedHsmKeysDeletedKeysReadAction,
    microsoftKeyVaultManagedHsmBackupStatusAction,
    microsoftKeyVaultManagedHsmKeysReadAction,
    microsoftKeyVaultManagedHsmRestoreStatusAction,
    microsoftKeyVaultManagedHsmSecuritydomainUploadRead,
    microsoftKeyVaultManagedHsmSecuritydomainTransferkeyRead,
    microsoftKeyVaultManagedHsmRoleDefinitionsReadAction,
    microsoftKeyVaultManagedHsmKeysDeletedKeysRecoverAction,
    microsoftKeyVaultManagedHsmKeysReleaseAction,
    microsoftKeyVaultManagedHsmKeysRestoreAction,
    microsoftKeyVaultManagedHsmKeysSignAction,
    microsoftKeyVaultManagedHsmBackupStartAction,
    microsoftKeyVaultManagedHsmRestoreStartAction,
    microsoftKeyVaultManagedHsmKeysUnwrapAction,
    microsoftKeyVaultManagedHsmSecuritydomainUploadAction,
    microsoftKeyVaultManagedHsmKeysVerifyAction,
    microsoftKeyVaultManagedHsmKeysWrapAction,
    microsoftKeyVaultManagedHsmKeysWriteAction,
    microsoftKeyVaultManagedHsmRoleAssignmentsWriteAction,
    microsoftKeyVaultManagedHsmRoleDefinitionsWriteAction,
  ];
}

/// `not_data_actions` — derived from the provider schema description.
extension type const KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
  TfArg<String> _
)
    implements TfArg<String> {
  KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions.variable(
    String name,
  ) : this._(TfArg.variable(name));
  KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions.arg(
    TfArg<String> arg,
  ) : this._(arg);
  KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const microsoftKeyVaultManagedHsmKeysBackupAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/backup/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysCreate =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/create'),
      );
  static const microsoftKeyVaultManagedHsmKeysDecryptAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/decrypt/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysDelete =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/delete'),
      );
  static const microsoftKeyVaultManagedHsmRoleAssignmentsDeleteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleAssignments/delete/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmRoleDefinitionsDeleteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleDefinitions/delete/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainDownloadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/download/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainDownloadRead =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/download/read',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysEncryptAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/encrypt/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysExportAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/export/action'),
      );
  static const microsoftKeyVaultManagedHsmRoleAssignmentsReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleAssignments/read/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysImportAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/import/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysDeletedKeysDelete =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/deletedKeys/delete'),
      );
  static const microsoftKeyVaultManagedHsmRngAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/rng/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysDeletedKeysReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/keys/deletedKeys/read/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmBackupStatusAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/backup/status/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/read/action'),
      );
  static const microsoftKeyVaultManagedHsmRestoreStatusAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/restore/status/action'),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainUploadRead =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/upload/read',
        ),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainTransferkeyRead =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/transferkey/read',
        ),
      );
  static const microsoftKeyVaultManagedHsmRoleDefinitionsReadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleDefinitions/read/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysDeletedKeysRecoverAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/keys/deletedKeys/recover/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysReleaseAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/release/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysRestoreAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/restore/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysSignAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/sign/action'),
      );
  static const microsoftKeyVaultManagedHsmBackupStartAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/backup/start/action'),
      );
  static const microsoftKeyVaultManagedHsmRestoreStartAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/restore/start/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysUnwrapAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/unwrap/action'),
      );
  static const microsoftKeyVaultManagedHsmSecuritydomainUploadAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/securitydomain/upload/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmKeysVerifyAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/verify/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysWrapAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/wrap/action'),
      );
  static const microsoftKeyVaultManagedHsmKeysWriteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral('Microsoft.KeyVault/managedHsm/keys/write/action'),
      );
  static const microsoftKeyVaultManagedHsmRoleAssignmentsWriteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleAssignments/write/action',
        ),
      );
  static const microsoftKeyVaultManagedHsmRoleDefinitionsWriteAction =
      KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions._(
        TfArgLiteral(
          'Microsoft.KeyVault/managedHsm/roleDefinitions/write/action',
        ),
      );

  static const List<
    KeyVaultManagedHardwareSecurityModuleRoleDefinitionNotDataActions
  >
  values = [
    microsoftKeyVaultManagedHsmKeysBackupAction,
    microsoftKeyVaultManagedHsmKeysCreate,
    microsoftKeyVaultManagedHsmKeysDecryptAction,
    microsoftKeyVaultManagedHsmKeysDelete,
    microsoftKeyVaultManagedHsmRoleAssignmentsDeleteAction,
    microsoftKeyVaultManagedHsmRoleDefinitionsDeleteAction,
    microsoftKeyVaultManagedHsmSecuritydomainDownloadAction,
    microsoftKeyVaultManagedHsmSecuritydomainDownloadRead,
    microsoftKeyVaultManagedHsmKeysEncryptAction,
    microsoftKeyVaultManagedHsmKeysExportAction,
    microsoftKeyVaultManagedHsmRoleAssignmentsReadAction,
    microsoftKeyVaultManagedHsmKeysImportAction,
    microsoftKeyVaultManagedHsmKeysDeletedKeysDelete,
    microsoftKeyVaultManagedHsmRngAction,
    microsoftKeyVaultManagedHsmKeysDeletedKeysReadAction,
    microsoftKeyVaultManagedHsmBackupStatusAction,
    microsoftKeyVaultManagedHsmKeysReadAction,
    microsoftKeyVaultManagedHsmRestoreStatusAction,
    microsoftKeyVaultManagedHsmSecuritydomainUploadRead,
    microsoftKeyVaultManagedHsmSecuritydomainTransferkeyRead,
    microsoftKeyVaultManagedHsmRoleDefinitionsReadAction,
    microsoftKeyVaultManagedHsmKeysDeletedKeysRecoverAction,
    microsoftKeyVaultManagedHsmKeysReleaseAction,
    microsoftKeyVaultManagedHsmKeysRestoreAction,
    microsoftKeyVaultManagedHsmKeysSignAction,
    microsoftKeyVaultManagedHsmBackupStartAction,
    microsoftKeyVaultManagedHsmRestoreStartAction,
    microsoftKeyVaultManagedHsmKeysUnwrapAction,
    microsoftKeyVaultManagedHsmSecuritydomainUploadAction,
    microsoftKeyVaultManagedHsmKeysVerifyAction,
    microsoftKeyVaultManagedHsmKeysWrapAction,
    microsoftKeyVaultManagedHsmKeysWriteAction,
    microsoftKeyVaultManagedHsmRoleAssignmentsWriteAction,
    microsoftKeyVaultManagedHsmRoleDefinitionsWriteAction,
  ];
}

/// Factory wrapper for `azurerm_key_vault_managed_hardware_security_module_role_definition`.
final class AzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition
    extends Resource {
  AzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AzurermKeyVaultManagedHardwareSecurityModule> managedHsmId,
    required TfArg<String> name,
    TfArg<String>? roleName,
    List<KeyVaultManagedHardwareSecurityModuleRoleDefinitionPermission>?
    permission,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'managed_hsm_id': managedHsmId.encodeAs('id'),
           'name': name,
           'role_name': ?roleName,
           if (permission != null)
             'permission': TfArg.literal([
               for (final e in permission) e.encode(),
             ]),
         },
       );

  static const String tfType =
      'azurerm_key_vault_managed_hardware_security_module_role_definition';

  @override
  Set<String> get sensitiveFields =>
      _azurermKeyVaultManagedHardwareSecurityModuleRoleDefinitionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition>`.
  RefTo<AzurermKeyVaultManagedHardwareSecurityModuleRoleDefinition> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `resource_manager_id` attribute.
  TfRef<String> get resourceManagerId =>
      TfRef.attribute<String>(this, 'resource_manager_id');

  /// Reference to `role_type` attribute.
  TfRef<String> get roleType => TfRef.attribute<String>(this, 'role_type');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `managed_hsm_id` attribute.
  TfRef<String> get managedHsmId =>
      TfRef.attribute<String>(this, 'managed_hsm_id');

  /// Reference to `role_name` attribute.
  TfRef<String> get roleName => TfRef.attribute<String>(this, 'role_name');
}
