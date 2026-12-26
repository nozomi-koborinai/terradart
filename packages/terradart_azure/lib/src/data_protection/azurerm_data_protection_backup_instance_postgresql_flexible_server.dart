// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_protection/azurerm_data_protection_backup_policy_postgresql_flexible_server.dart'
    show AzurermDataProtectionBackupPolicyPostgresqlFlexibleServer;
import '../data_protection/azurerm_data_protection_backup_vault.dart'
    show AzurermDataProtectionBackupVault;
import '../postgresql/azurerm_postgresql_flexible_server.dart'
    show AzurermPostgresqlFlexibleServer;

/// Sensitive field paths for `azurerm_data_protection_backup_instance_postgresql_flexible_server`.
const Set<String>
_azurermDataProtectionBackupInstancePostgresqlFlexibleServerSensitive =
    <String>{};

/// Factory wrapper for `azurerm_data_protection_backup_instance_postgresql_flexible_server`.
final class AzurermDataProtectionBackupInstancePostgresqlFlexibleServer
    extends Resource {
  AzurermDataProtectionBackupInstancePostgresqlFlexibleServer(
    super.localName, {
    required RefTo<AzurermDataProtectionBackupPolicyPostgresqlFlexibleServer>
    backupPolicyId,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermPostgresqlFlexibleServer> serverId,
    required RefTo<AzurermDataProtectionBackupVault> vaultId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_policy_id': backupPolicyId.encodeAs('id'),
           'location': location,
           'name': name,
           'server_id': serverId.encodeAs('id'),
           'vault_id': vaultId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_data_protection_backup_instance_postgresql_flexible_server';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataProtectionBackupInstancePostgresqlFlexibleServerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataProtectionBackupInstancePostgresqlFlexibleServer>`.
  RefTo<AzurermDataProtectionBackupInstancePostgresqlFlexibleServer> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `protection_state` attribute.
  TfRef<String> get protectionState =>
      TfRef.attribute<String>(this, 'protection_state');

  /// Reference to `backup_policy_id` attribute.
  TfRef<String> get backupPolicyId =>
      TfRef.attribute<String>(this, 'backup_policy_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `vault_id` attribute.
  TfRef<String> get vaultId => TfRef.attribute<String>(this, 'vault_id');
}
