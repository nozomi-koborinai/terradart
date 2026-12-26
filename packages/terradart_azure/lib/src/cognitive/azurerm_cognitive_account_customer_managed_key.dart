// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognitive/azurerm_cognitive_account.dart'
    show AzurermCognitiveAccount;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;

/// Sensitive field paths for `azurerm_cognitive_account_customer_managed_key`.
const Set<String> _azurermCognitiveAccountCustomerManagedKeySensitive =
    <String>{};

/// Factory wrapper for `azurerm_cognitive_account_customer_managed_key`.
///
/// Manages a Customer Managed Key for a Cognitive Services Account.
final class AzurermCognitiveAccountCustomerManagedKey extends Resource {
  AzurermCognitiveAccountCustomerManagedKey(
    super.localName, {
    required RefTo<AzurermCognitiveAccount> cognitiveAccountId,
    RefTo<AzurermUserAssignedIdentity>? identityClientId,
    required RefTo<AzurermKeyVaultKey> keyVaultKeyId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cognitive_account_id': cognitiveAccountId.encodeAs('id'),
           'identity_client_id': ?identityClientId?.encodeAs('client_id'),
           'key_vault_key_id': keyVaultKeyId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_cognitive_account_customer_managed_key';

  @override
  Set<String> get sensitiveFields =>
      _azurermCognitiveAccountCustomerManagedKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCognitiveAccountCustomerManagedKey>`.
  RefTo<AzurermCognitiveAccountCustomerManagedKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cognitive_account_id` attribute.
  TfRef<String> get cognitiveAccountId =>
      TfRef.attribute<String>(this, 'cognitive_account_id');

  /// Reference to `identity_client_id` attribute.
  TfRef<String> get identityClientId =>
      TfRef.attribute<String>(this, 'identity_client_id');

  /// Reference to `key_vault_key_id` attribute.
  TfRef<String> get keyVaultKeyId =>
      TfRef.attribute<String>(this, 'key_vault_key_id');
}
