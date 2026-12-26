// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../mssql/azurerm_mssql_server.dart' show AzurermMssqlServer;

/// Sensitive field paths for `azurerm_mssql_server_transparent_data_encryption`.
const Set<String> _azurermMssqlServerTransparentDataEncryptionSensitive =
    <String>{};

/// Factory wrapper for `azurerm_mssql_server_transparent_data_encryption`.
///
/// Manages the transparent data encryption configuration for an MSSQL Server.
final class AzurermMssqlServerTransparentDataEncryption extends Resource {
  AzurermMssqlServerTransparentDataEncryption(
    super.localName, {
    TfArg<bool>? autoRotationEnabled,
    RefTo<AzurermKeyVaultKey>? keyVaultKeyId,
    required RefTo<AzurermMssqlServer> serverId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_rotation_enabled': ?autoRotationEnabled,
           'key_vault_key_id': ?keyVaultKeyId?.encodeAs('id'),
           'server_id': serverId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_mssql_server_transparent_data_encryption';

  @override
  Set<String> get sensitiveFields =>
      _azurermMssqlServerTransparentDataEncryptionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMssqlServerTransparentDataEncryption>`.
  RefTo<AzurermMssqlServerTransparentDataEncryption> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `auto_rotation_enabled` attribute.
  TfRef<bool> get autoRotationEnabled =>
      TfRef.attribute<bool>(this, 'auto_rotation_enabled');

  /// Reference to `key_vault_key_id` attribute.
  TfRef<String> get keyVaultKeyId =>
      TfRef.attribute<String>(this, 'key_vault_key_id');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');
}
