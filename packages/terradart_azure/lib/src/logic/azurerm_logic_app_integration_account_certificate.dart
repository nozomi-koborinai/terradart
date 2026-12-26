// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault.dart' show AzurermKeyVault;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../logic/azurerm_logic_app_integration_account.dart'
    show AzurermLogicAppIntegrationAccount;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_logic_app_integration_account_certificate`.
const Set<String> _azurermLogicAppIntegrationAccountCertificateSensitive =
    <String>{};

/// Typed helper for the `key_vault_key` block of
/// `azurerm_logic_app_integration_account_certificate` (derived from provider schema).
@immutable
final class LogicAppIntegrationAccountCertificateKeyVaultKey {
  const LogicAppIntegrationAccountCertificateKeyVaultKey({
    required this.keyName,
    required this.keyVaultId,
    this.keyVersion,
  });

  final RefTo<AzurermKeyVaultKey> keyName;

  final RefTo<AzurermKeyVault> keyVaultId;

  final TfArg<String>? keyVersion;

  @internal
  Map<String, Object?> encode() => {
    'key_name': keyName.encodeAs('name').toTfJson(),
    'key_vault_id': keyVaultId.encodeAs('id').toTfJson(),
    'key_version': ?keyVersion?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_logic_app_integration_account_certificate`.
///
/// Manages a Logic App Integration Account Certificate.
final class AzurermLogicAppIntegrationAccountCertificate extends Resource {
  AzurermLogicAppIntegrationAccountCertificate(
    super.localName, {
    required RefTo<AzurermLogicAppIntegrationAccount> integrationAccountName,
    TfArg<String>? metadata,
    required TfArg<String> name,
    TfArg<String>? publicCertificate,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    LogicAppIntegrationAccountCertificateKeyVaultKey? keyVaultKey,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'integration_account_name': integrationAccountName.encodeAs('name'),
           'metadata': ?metadata,
           'name': name,
           'public_certificate': ?publicCertificate,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           if (keyVaultKey != null)
             'key_vault_key': TfArg.literal(keyVaultKey.encode()),
         },
       );

  static const String tfType =
      'azurerm_logic_app_integration_account_certificate';

  @override
  Set<String> get sensitiveFields =>
      _azurermLogicAppIntegrationAccountCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermLogicAppIntegrationAccountCertificate>`.
  RefTo<AzurermLogicAppIntegrationAccountCertificate> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `integration_account_name` attribute.
  TfRef<String> get integrationAccountName =>
      TfRef.attribute<String>(this, 'integration_account_name');

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `public_certificate` attribute.
  TfRef<String> get publicCertificate =>
      TfRef.attribute<String>(this, 'public_certificate');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
