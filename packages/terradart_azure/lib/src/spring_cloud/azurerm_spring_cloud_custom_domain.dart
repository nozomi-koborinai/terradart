// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_app.dart'
    show AzurermSpringCloudApp;
import '../spring_cloud/azurerm_spring_cloud_certificate.dart'
    show AzurermSpringCloudCertificate;

/// Sensitive field paths for `azurerm_spring_cloud_custom_domain`.
const Set<String> _azurermSpringCloudCustomDomainSensitive = <String>{};

/// Factory wrapper for `azurerm_spring_cloud_custom_domain`.
///
/// Manages an Azure Spring Cloud Custom Domain.
final class AzurermSpringCloudCustomDomain extends Resource {
  AzurermSpringCloudCustomDomain(
    super.localName, {
    RefTo<AzurermSpringCloudCertificate>? certificateName,
    required TfArg<String> name,
    required RefTo<AzurermSpringCloudApp> springCloudAppId,
    TfArg<String>? thumbprint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_name': ?certificateName?.encodeAs('name'),
           'name': name,
           'spring_cloud_app_id': springCloudAppId.encodeAs('id'),
           'thumbprint': ?thumbprint,
         },
       );

  static const String tfType = 'azurerm_spring_cloud_custom_domain';

  @override
  Set<String> get sensitiveFields => _azurermSpringCloudCustomDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudCustomDomain>`.
  RefTo<AzurermSpringCloudCustomDomain> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_name` attribute.
  TfRef<String> get certificateName =>
      TfRef.attribute<String>(this, 'certificate_name');

  /// Reference to `spring_cloud_app_id` attribute.
  TfRef<String> get springCloudAppId =>
      TfRef.attribute<String>(this, 'spring_cloud_app_id');

  /// Reference to `thumbprint` attribute.
  TfRef<String> get thumbprint => TfRef.attribute<String>(this, 'thumbprint');
}
