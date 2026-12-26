// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_encryption_scope.dart'
    show AzurermStorageEncryptionScope;

/// Sensitive field paths for `azurerm_storage_container`.
const Set<String> _azurermStorageContainerSensitive = <String>{};

/// Storage Container Access enum for `container_access_type`.
extension type const StorageContainerAccessType._(TfArg<String> _)
    implements TfArg<String> {
  StorageContainerAccessType.variable(String name)
    : this._(TfArg.variable(name));
  StorageContainerAccessType.expression(String template)
    : this._(TfArg.expression(template));
  const StorageContainerAccessType.arg(TfArg<String> arg) : this._(arg);

  static const blob = StorageContainerAccessType._(TfArgLiteral('blob'));
  static const container = StorageContainerAccessType._(
    TfArgLiteral('container'),
  );
  static const private = StorageContainerAccessType._(TfArgLiteral('private'));

  static const List<StorageContainerAccessType> values = [
    blob,
    container,
    private,
  ];
}

/// Factory wrapper for `azurerm_storage_container`.
///
/// Manages a Container within an Azure Storage Account.
final class AzurermStorageContainer extends Resource {
  AzurermStorageContainer(
    super.localName, {
    StorageContainerAccessType? containerAccessType,
    RefTo<AzurermStorageEncryptionScope>? defaultEncryptionScope,
    TfArg<bool>? encryptionScopeOverrideEnabled,
    TfArg<Map<String, String>>? metadata,
    required TfArg<String> name,
    required RefTo<AzurermStorageAccount> storageAccountId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'container_access_type': ?containerAccessType,
           'default_encryption_scope': ?defaultEncryptionScope?.encodeAs(
             'name',
           ),
           'encryption_scope_override_enabled': ?encryptionScopeOverrideEnabled,
           'metadata': ?metadata,
           'name': name,
           'storage_account_id': storageAccountId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_storage_container';

  @override
  Set<String> get sensitiveFields => _azurermStorageContainerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStorageContainer>`.
  RefTo<AzurermStorageContainer> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `has_immutability_policy` attribute.
  TfRef<bool> get hasImmutabilityPolicy =>
      TfRef.attribute<bool>(this, 'has_immutability_policy');

  /// Reference to `has_legal_hold` attribute.
  TfRef<bool> get hasLegalHold => TfRef.attribute<bool>(this, 'has_legal_hold');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `container_access_type` attribute.
  TfRef<String> get containerAccessType =>
      TfRef.attribute<String>(this, 'container_access_type');

  /// Reference to `default_encryption_scope` attribute.
  TfRef<String> get defaultEncryptionScope =>
      TfRef.attribute<String>(this, 'default_encryption_scope');

  /// Reference to `encryption_scope_override_enabled` attribute.
  TfRef<bool> get encryptionScopeOverrideEnabled =>
      TfRef.attribute<bool>(this, 'encryption_scope_override_enabled');

  /// Reference to `metadata` attribute.
  TfRef<Map<String, String>> get metadata =>
      TfRef.attribute<Map<String, String>>(this, 'metadata');

  /// Reference to `storage_account_id` attribute.
  TfRef<String> get storageAccountId =>
      TfRef.attribute<String>(this, 'storage_account_id');
}
