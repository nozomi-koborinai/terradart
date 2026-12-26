// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault_certificate.dart'
    show AzurermKeyVaultCertificate;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../spring_cloud/azurerm_spring_cloud_service.dart'
    show AzurermSpringCloudService;

/// Sensitive field paths for `azurerm_spring_cloud_certificate`.
const Set<String> _azurermSpringCloudCertificateSensitive = <String>{};

/// Factory wrapper for `azurerm_spring_cloud_certificate`.
///
/// Manages an Azure Spring Cloud Certificate.
final class AzurermSpringCloudCertificate extends Resource {
  AzurermSpringCloudCertificate(
    super.localName, {
    TfArg<String>? certificateContent,
    TfArg<bool>? excludePrivateKey,
    RefTo<AzurermKeyVaultCertificate>? keyVaultCertificateId,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermSpringCloudService> serviceName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_content': ?certificateContent,
           'exclude_private_key': ?excludePrivateKey,
           'key_vault_certificate_id': ?keyVaultCertificateId?.encodeAs('id'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'service_name': serviceName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_certificate';

  @override
  Set<String> get sensitiveFields => _azurermSpringCloudCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudCertificate>`.
  RefTo<AzurermSpringCloudCertificate> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `thumbprint` attribute.
  TfRef<String> get thumbprint => TfRef.attribute<String>(this, 'thumbprint');

  /// Reference to `certificate_content` attribute.
  TfRef<String> get certificateContent =>
      TfRef.attribute<String>(this, 'certificate_content');

  /// Reference to `exclude_private_key` attribute.
  TfRef<bool> get excludePrivateKey =>
      TfRef.attribute<bool>(this, 'exclude_private_key');

  /// Reference to `key_vault_certificate_id` attribute.
  TfRef<String> get keyVaultCertificateId =>
      TfRef.attribute<String>(this, 'key_vault_certificate_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
