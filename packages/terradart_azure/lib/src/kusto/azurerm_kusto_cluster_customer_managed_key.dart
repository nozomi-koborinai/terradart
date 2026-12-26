// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault.dart' show AzurermKeyVault;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../key_vault/azurerm_key_vault_managed_hardware_security_module_key.dart'
    show AzurermKeyVaultManagedHardwareSecurityModuleKey;
import '../kusto/azurerm_kusto_cluster.dart' show AzurermKustoCluster;

/// Sensitive field paths for `azurerm_kusto_cluster_customer_managed_key`.
const Set<String> _azurermKustoClusterCustomerManagedKeySensitive = <String>{};

/// Exactly one of `key_vault_id`, `managed_hsm_key_id` on `azurerm_kusto_cluster_customer_managed_key`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.keyVaultId(...)`.
sealed class KustoClusterCustomerManagedKeyIdentifier {
  const KustoClusterCustomerManagedKeyIdentifier();

  /// Sets `key_vault_id`.
  const factory KustoClusterCustomerManagedKeyIdentifier.keyVaultId(
    RefTo<AzurermKeyVault> keyVaultId,
  ) = KustoClusterCustomerManagedKeyIdentifierKeyVaultId;

  /// Sets `managed_hsm_key_id`.
  const factory KustoClusterCustomerManagedKeyIdentifier.managedHsmKeyId(
    RefTo<AzurermKeyVaultManagedHardwareSecurityModuleKey> managedHsmKeyId,
  ) = KustoClusterCustomerManagedKeyIdentifierManagedHsmKeyId;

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

/// The [KustoClusterCustomerManagedKeyIdentifier.keyVaultId] choice: sets `key_vault_id`.
final class KustoClusterCustomerManagedKeyIdentifierKeyVaultId
    extends KustoClusterCustomerManagedKeyIdentifier {
  const KustoClusterCustomerManagedKeyIdentifierKeyVaultId(this.keyVaultId);

  final RefTo<AzurermKeyVault> keyVaultId;

  @internal
  @override
  String get blockKey => 'key_vault_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'key_vault_id': keyVaultId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'key_vault_id': keyVaultId.encodeAs('id'),
  };
}

/// The [KustoClusterCustomerManagedKeyIdentifier.managedHsmKeyId] choice: sets `managed_hsm_key_id`.
final class KustoClusterCustomerManagedKeyIdentifierManagedHsmKeyId
    extends KustoClusterCustomerManagedKeyIdentifier {
  const KustoClusterCustomerManagedKeyIdentifierManagedHsmKeyId(
    this.managedHsmKeyId,
  );

  final RefTo<AzurermKeyVaultManagedHardwareSecurityModuleKey> managedHsmKeyId;

  @internal
  @override
  String get blockKey => 'managed_hsm_key_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'managed_hsm_key_id': managedHsmKeyId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'managed_hsm_key_id': managedHsmKeyId.encodeAs('id'),
  };
}

/// Factory wrapper for `azurerm_kusto_cluster_customer_managed_key`.
///
/// Manages a Customer Managed Key for a Kusto Cluster.
final class AzurermKustoClusterCustomerManagedKey extends Resource {
  AzurermKustoClusterCustomerManagedKey(
    super.localName, {
    required RefTo<AzurermKustoCluster> clusterId,
    RefTo<AzurermKeyVaultKey>? keyName,
    required KustoClusterCustomerManagedKeyIdentifier keyIdentifier,
    TfArg<String>? keyVersion,
    RefTo<AzurermUserAssignedIdentity>? userIdentity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_id': clusterId.encodeAs('id'),
           'key_name': ?keyName?.encodeAs('name'),
           ...keyIdentifier.argMap,
           'key_version': ?keyVersion,
           'user_identity': ?userIdentity?.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_kusto_cluster_customer_managed_key';

  @override
  Set<String> get sensitiveFields =>
      _azurermKustoClusterCustomerManagedKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermKustoClusterCustomerManagedKey>`.
  RefTo<AzurermKustoClusterCustomerManagedKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_id` attribute.
  TfRef<String> get clusterId => TfRef.attribute<String>(this, 'cluster_id');

  /// Reference to `key_name` attribute.
  TfRef<String> get keyName => TfRef.attribute<String>(this, 'key_name');

  /// Reference to `key_vault_id` attribute.
  TfRef<String> get keyVaultId => TfRef.attribute<String>(this, 'key_vault_id');

  /// Reference to `key_version` attribute.
  TfRef<String> get keyVersion => TfRef.attribute<String>(this, 'key_version');

  /// Reference to `managed_hsm_key_id` attribute.
  TfRef<String> get managedHsmKeyId =>
      TfRef.attribute<String>(this, 'managed_hsm_key_id');

  /// Reference to `user_identity` attribute.
  TfRef<String> get userIdentity =>
      TfRef.attribute<String>(this, 'user_identity');
}
