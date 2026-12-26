// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;

/// Sensitive field paths for `azurerm_eventhub_namespace_customer_managed_key`.
const Set<String> _azurermEventhubNamespaceCustomerManagedKeySensitive =
    <String>{};

/// Factory wrapper for `azurerm_eventhub_namespace_customer_managed_key`.
///
/// Manages a Customer Managed Key for an EventHub Namespace.
final class AzurermEventhubNamespaceCustomerManagedKey extends Resource {
  AzurermEventhubNamespaceCustomerManagedKey(
    super.localName, {
    required RefTo<AzurermEventhubNamespace> eventhubNamespaceId,
    TfArg<bool>? infrastructureEncryptionEnabled,
    required TfArg<List<RefTo<AzurermKeyVaultKey>>> keyVaultKeyIds,
    RefTo<AzurermUserAssignedIdentity>? userAssignedIdentityId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'eventhub_namespace_id': eventhubNamespaceId.encodeAs('id'),
           'infrastructure_encryption_enabled':
               ?infrastructureEncryptionEnabled,
           'key_vault_key_ids': keyVaultKeyIds.encodeAs('id'),
           'user_assigned_identity_id': ?userAssignedIdentityId?.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_eventhub_namespace_customer_managed_key';

  @override
  Set<String> get sensitiveFields =>
      _azurermEventhubNamespaceCustomerManagedKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermEventhubNamespaceCustomerManagedKey>`.
  RefTo<AzurermEventhubNamespaceCustomerManagedKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `eventhub_namespace_id` attribute.
  TfRef<String> get eventhubNamespaceId =>
      TfRef.attribute<String>(this, 'eventhub_namespace_id');

  /// Reference to `infrastructure_encryption_enabled` attribute.
  TfRef<bool> get infrastructureEncryptionEnabled =>
      TfRef.attribute<bool>(this, 'infrastructure_encryption_enabled');

  /// Reference to `key_vault_key_ids` attribute.
  TfRef<List<String>> get keyVaultKeyIds =>
      TfRef.attribute<List<String>>(this, 'key_vault_key_ids');

  /// Reference to `user_assigned_identity_id` attribute.
  TfRef<String> get userAssignedIdentityId =>
      TfRef.attribute<String>(this, 'user_assigned_identity_id');
}
