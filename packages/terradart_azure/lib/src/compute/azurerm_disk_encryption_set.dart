// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_disk_encryption_set`.
const Set<String> _azurermDiskEncryptionSetSensitive = <String>{};

/// Disk Encryption Set Encryption enum for `encryption_type`.
extension type const DiskEncryptionSetEncryptionType._(TfArg<String> _)
    implements TfArg<String> {
  DiskEncryptionSetEncryptionType.variable(String name)
    : this._(TfArg.variable(name));
  DiskEncryptionSetEncryptionType.expression(String template)
    : this._(TfArg.expression(template));
  const DiskEncryptionSetEncryptionType.arg(TfArg<String> arg) : this._(arg);

  static const confidentialVmEncryptedWithCustomerKey =
      DiskEncryptionSetEncryptionType._(
        TfArgLiteral('ConfidentialVmEncryptedWithCustomerKey'),
      );
  static const encryptionAtRestWithCustomerKey =
      DiskEncryptionSetEncryptionType._(
        TfArgLiteral('EncryptionAtRestWithCustomerKey'),
      );
  static const encryptionAtRestWithPlatformAndCustomerKeys =
      DiskEncryptionSetEncryptionType._(
        TfArgLiteral('EncryptionAtRestWithPlatformAndCustomerKeys'),
      );

  static const List<DiskEncryptionSetEncryptionType> values = [
    confidentialVmEncryptedWithCustomerKey,
    encryptionAtRestWithCustomerKey,
    encryptionAtRestWithPlatformAndCustomerKeys,
  ];
}

/// Typed helper for the `identity` block of
/// `azurerm_disk_encryption_set` (derived from provider schema).
@immutable
final class DiskEncryptionSetIdentity {
  const DiskEncryptionSetIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final DiskEncryptionSetType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DiskEncryptionSetType._(TfArg<String> _)
    implements TfArg<String> {
  DiskEncryptionSetType.variable(String name) : this._(TfArg.variable(name));
  DiskEncryptionSetType.expression(String template)
    : this._(TfArg.expression(template));
  const DiskEncryptionSetType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = DiskEncryptionSetType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = DiskEncryptionSetType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = DiskEncryptionSetType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<DiskEncryptionSetType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Factory wrapper for `azurerm_disk_encryption_set`.
///
/// Manages a Disk Encryption Set.
final class AzurermDiskEncryptionSet extends Resource {
  AzurermDiskEncryptionSet(
    super.localName, {
    TfArg<bool>? autoKeyRotationEnabled,
    DiskEncryptionSetEncryptionType? encryptionType,
    TfArg<String>? federatedClientId,
    required TfArg<String> keyVaultKeyId,
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    required DiskEncryptionSetIdentity identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_key_rotation_enabled': ?autoKeyRotationEnabled,
           'encryption_type': ?encryptionType,
           'federated_client_id': ?federatedClientId,
           'key_vault_key_id': keyVaultKeyId,
           'location': location,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_disk_encryption_set';

  @override
  Set<String> get sensitiveFields => _azurermDiskEncryptionSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDiskEncryptionSet>`.
  RefTo<AzurermDiskEncryptionSet> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `key_vault_key_url` attribute.
  TfRef<String> get keyVaultKeyUrl =>
      TfRef.attribute<String>(this, 'key_vault_key_url');

  /// Reference to `auto_key_rotation_enabled` attribute.
  TfRef<bool> get autoKeyRotationEnabled =>
      TfRef.attribute<bool>(this, 'auto_key_rotation_enabled');

  /// Reference to `encryption_type` attribute.
  TfRef<String> get encryptionType =>
      TfRef.attribute<String>(this, 'encryption_type');

  /// Reference to `federated_client_id` attribute.
  TfRef<String> get federatedClientId =>
      TfRef.attribute<String>(this, 'federated_client_id');

  /// Reference to `key_vault_key_id` attribute.
  TfRef<String> get keyVaultKeyId =>
      TfRef.attribute<String>(this, 'key_vault_key_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
