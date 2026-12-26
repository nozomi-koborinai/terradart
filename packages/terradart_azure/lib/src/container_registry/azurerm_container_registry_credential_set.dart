// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../container_registry/azurerm_container_registry.dart'
    show AzurermContainerRegistry;
import '../key_vault/azurerm_key_vault_secret.dart' show AzurermKeyVaultSecret;

/// Sensitive field paths for `azurerm_container_registry_credential_set`.
const Set<String> _azurermContainerRegistryCredentialSetSensitive = <String>{};

/// Typed helper for the `authentication_credentials` block of
/// `azurerm_container_registry_credential_set` (derived from provider schema).
@immutable
final class ContainerRegistryCredentialSetAuthenticationCredentials {
  const ContainerRegistryCredentialSetAuthenticationCredentials({
    required this.passwordSecretId,
    required this.usernameSecretId,
  });

  final RefTo<AzurermKeyVaultSecret> passwordSecretId;

  final RefTo<AzurermKeyVaultSecret> usernameSecretId;

  @internal
  Map<String, Object?> encode() => {
    'password_secret_id': passwordSecretId
        .encodeAs('versionless_id')
        .toTfJson(),
    'username_secret_id': usernameSecretId
        .encodeAs('versionless_id')
        .toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_container_registry_credential_set` (derived from provider schema).
@immutable
final class ContainerRegistryCredentialSetIdentity {
  const ContainerRegistryCredentialSetIdentity({required this.type});

  final ContainerRegistryCredentialSetType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const ContainerRegistryCredentialSetType._(TfArg<String> _)
    implements TfArg<String> {
  ContainerRegistryCredentialSetType.variable(String name)
    : this._(TfArg.variable(name));
  ContainerRegistryCredentialSetType.expression(String template)
    : this._(TfArg.expression(template));
  const ContainerRegistryCredentialSetType.arg(TfArg<String> arg) : this._(arg);

  static const systemAssigned = ContainerRegistryCredentialSetType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<ContainerRegistryCredentialSetType> values = [
    systemAssigned,
  ];
}

/// Factory wrapper for `azurerm_container_registry_credential_set`.
final class AzurermContainerRegistryCredentialSet extends Resource {
  AzurermContainerRegistryCredentialSet(
    super.localName, {
    required RefTo<AzurermContainerRegistry> containerRegistryId,
    required TfArg<String> loginServer,
    required TfArg<String> name,
    required ContainerRegistryCredentialSetAuthenticationCredentials
    authenticationCredentials,
    required ContainerRegistryCredentialSetIdentity identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'container_registry_id': containerRegistryId.encodeAs('id'),
           'login_server': loginServer,
           'name': name,
           'authentication_credentials': TfArg.literal(
             authenticationCredentials.encode(),
           ),
           'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_container_registry_credential_set';

  @override
  Set<String> get sensitiveFields =>
      _azurermContainerRegistryCredentialSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermContainerRegistryCredentialSet>`.
  RefTo<AzurermContainerRegistryCredentialSet> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `container_registry_id` attribute.
  TfRef<String> get containerRegistryId =>
      TfRef.attribute<String>(this, 'container_registry_id');

  /// Reference to `login_server` attribute.
  TfRef<String> get loginServer =>
      TfRef.attribute<String>(this, 'login_server');
}
