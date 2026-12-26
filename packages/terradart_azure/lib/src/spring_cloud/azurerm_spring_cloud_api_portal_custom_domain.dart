// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_api_portal.dart'
    show AzurermSpringCloudApiPortal;

/// Sensitive field paths for `azurerm_spring_cloud_api_portal_custom_domain`.
const Set<String> _azurermSpringCloudApiPortalCustomDomainSensitive =
    <String>{};

/// Factory wrapper for `azurerm_spring_cloud_api_portal_custom_domain`.
///
/// Manages a Spring Cloud API Portal Domain.
final class AzurermSpringCloudApiPortalCustomDomain extends Resource {
  AzurermSpringCloudApiPortalCustomDomain(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermSpringCloudApiPortal> springCloudApiPortalId,
    TfArg<String>? thumbprint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'spring_cloud_api_portal_id': springCloudApiPortalId.encodeAs('id'),
           'thumbprint': ?thumbprint,
         },
       );

  static const String tfType = 'azurerm_spring_cloud_api_portal_custom_domain';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudApiPortalCustomDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudApiPortalCustomDomain>`.
  RefTo<AzurermSpringCloudApiPortalCustomDomain> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `spring_cloud_api_portal_id` attribute.
  TfRef<String> get springCloudApiPortalId =>
      TfRef.attribute<String>(this, 'spring_cloud_api_portal_id');

  /// Reference to `thumbprint` attribute.
  TfRef<String> get thumbprint => TfRef.attribute<String>(this, 'thumbprint');
}
