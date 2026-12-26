// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../netapp/azurerm_netapp_account.dart' show AzurermNetappAccount;

/// Sensitive field paths for `azurerm_netapp_account_encryption`.
const Set<String> _azurermNetappAccountEncryptionSensitive = <String>{};

/// At most one of `system_assigned_identity_principal_id`, `user_assigned_identity_id` on `azurerm_netapp_account_encryption`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.systemAssignedIdentityPrincipalId(...)`.
sealed class NetappAccountEncryptionIdentity {
  const NetappAccountEncryptionIdentity();

  /// Sets `system_assigned_identity_principal_id`.
  const factory NetappAccountEncryptionIdentity.systemAssignedIdentityPrincipalId(
    TfArg<String> systemAssignedIdentityPrincipalId,
  ) = NetappAccountEncryptionIdentitySystemAssignedIdentityPrincipalId;

  /// Sets `user_assigned_identity_id`.
  const factory NetappAccountEncryptionIdentity.userAssignedIdentityId(
    RefTo<AzurermUserAssignedIdentity> userAssignedIdentityId,
  ) = NetappAccountEncryptionIdentityUserAssignedIdentityId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [NetappAccountEncryptionIdentity.systemAssignedIdentityPrincipalId] choice: sets `system_assigned_identity_principal_id`.
final class NetappAccountEncryptionIdentitySystemAssignedIdentityPrincipalId
    extends NetappAccountEncryptionIdentity {
  const NetappAccountEncryptionIdentitySystemAssignedIdentityPrincipalId(
    this.systemAssignedIdentityPrincipalId,
  );

  final TfArg<String> systemAssignedIdentityPrincipalId;

  @internal
  @override
  String get blockKey => 'system_assigned_identity_principal_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'system_assigned_identity_principal_id': systemAssignedIdentityPrincipalId
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'system_assigned_identity_principal_id': systemAssignedIdentityPrincipalId,
  };
}

/// The [NetappAccountEncryptionIdentity.userAssignedIdentityId] choice: sets `user_assigned_identity_id`.
final class NetappAccountEncryptionIdentityUserAssignedIdentityId
    extends NetappAccountEncryptionIdentity {
  const NetappAccountEncryptionIdentityUserAssignedIdentityId(
    this.userAssignedIdentityId,
  );

  final RefTo<AzurermUserAssignedIdentity> userAssignedIdentityId;

  @internal
  @override
  String get blockKey => 'user_assigned_identity_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'user_assigned_identity_id': userAssignedIdentityId
        .encodeAs('id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'user_assigned_identity_id': userAssignedIdentityId.encodeAs('id'),
  };
}

/// Factory wrapper for `azurerm_netapp_account_encryption`.
final class AzurermNetappAccountEncryption extends Resource {
  AzurermNetappAccountEncryption(
    super.localName, {
    TfArg<String>? crossTenantKeyVaultResourceId,
    required RefTo<AzurermKeyVaultKey> encryptionKey,
    TfArg<String>? federatedClientId,
    required RefTo<AzurermNetappAccount> netappAccountId,
    NetappAccountEncryptionIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cross_tenant_key_vault_resource_id': ?crossTenantKeyVaultResourceId,
           'encryption_key': encryptionKey.encodeAs('versionless_id'),
           'federated_client_id': ?federatedClientId,
           'netapp_account_id': netappAccountId.encodeAs('id'),
           ...?identity?.argMap,
         },
       );

  static const String tfType = 'azurerm_netapp_account_encryption';

  @override
  Set<String> get sensitiveFields => _azurermNetappAccountEncryptionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetappAccountEncryption>`.
  RefTo<AzurermNetappAccountEncryption> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cross_tenant_key_vault_resource_id` attribute.
  TfRef<String> get crossTenantKeyVaultResourceId =>
      TfRef.attribute<String>(this, 'cross_tenant_key_vault_resource_id');

  /// Reference to `encryption_key` attribute.
  TfRef<String> get encryptionKey =>
      TfRef.attribute<String>(this, 'encryption_key');

  /// Reference to `federated_client_id` attribute.
  TfRef<String> get federatedClientId =>
      TfRef.attribute<String>(this, 'federated_client_id');

  /// Reference to `netapp_account_id` attribute.
  TfRef<String> get netappAccountId =>
      TfRef.attribute<String>(this, 'netapp_account_id');

  /// Reference to `system_assigned_identity_principal_id` attribute.
  TfRef<String> get systemAssignedIdentityPrincipalId =>
      TfRef.attribute<String>(this, 'system_assigned_identity_principal_id');

  /// Reference to `user_assigned_identity_id` attribute.
  TfRef<String> get userAssignedIdentityId =>
      TfRef.attribute<String>(this, 'user_assigned_identity_id');
}
