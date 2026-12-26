// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_factory/azurerm_data_factory.dart' show AzurermDataFactory;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;

/// Sensitive field paths for `azurerm_data_factory_credential_user_managed_identity`.
const Set<String> _azurermDataFactoryCredentialUserManagedIdentitySensitive =
    <String>{};

/// Factory wrapper for `azurerm_data_factory_credential_user_managed_identity`.
final class AzurermDataFactoryCredentialUserManagedIdentity extends Resource {
  AzurermDataFactoryCredentialUserManagedIdentity(
    super.localName, {
    TfArg<List<String>>? annotations,
    required RefTo<AzurermDataFactory> dataFactoryId,
    TfArg<String>? description,
    required RefTo<AzurermUserAssignedIdentity> identityId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'annotations': ?annotations,
           'data_factory_id': dataFactoryId.encodeAs('id'),
           'description': ?description,
           'identity_id': identityId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType =
      'azurerm_data_factory_credential_user_managed_identity';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataFactoryCredentialUserManagedIdentitySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataFactoryCredentialUserManagedIdentity>`.
  RefTo<AzurermDataFactoryCredentialUserManagedIdentity> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `annotations` attribute.
  TfRef<List<String>> get annotations =>
      TfRef.attribute<List<String>>(this, 'annotations');

  /// Reference to `data_factory_id` attribute.
  TfRef<String> get dataFactoryId =>
      TfRef.attribute<String>(this, 'data_factory_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `identity_id` attribute.
  TfRef<String> get identityId => TfRef.attribute<String>(this, 'identity_id');
}
