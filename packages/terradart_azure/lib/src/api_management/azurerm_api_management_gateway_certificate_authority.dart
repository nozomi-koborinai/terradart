// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_certificate.dart'
    show AzurermApiManagementCertificate;
import '../api_management/azurerm_api_management_gateway.dart'
    show AzurermApiManagementGateway;

/// Sensitive field paths for `azurerm_api_management_gateway_certificate_authority`.
const Set<String> _azurermApiManagementGatewayCertificateAuthoritySensitive =
    <String>{};

/// Factory wrapper for `azurerm_api_management_gateway_certificate_authority`.
///
/// Manages an API Management Gateway Certificate Authority.
final class AzurermApiManagementGatewayCertificateAuthority extends Resource {
  AzurermApiManagementGatewayCertificateAuthority(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementId,
    required RefTo<AzurermApiManagementCertificate> certificateName,
    required RefTo<AzurermApiManagementGateway> gatewayName,
    TfArg<bool>? isTrusted,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_id': apiManagementId.encodeAs('id'),
           'certificate_name': certificateName.encodeAs('name'),
           'gateway_name': gatewayName.encodeAs('name'),
           'is_trusted': ?isTrusted,
         },
       );

  static const String tfType =
      'azurerm_api_management_gateway_certificate_authority';

  @override
  Set<String> get sensitiveFields =>
      _azurermApiManagementGatewayCertificateAuthoritySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementGatewayCertificateAuthority>`.
  RefTo<AzurermApiManagementGatewayCertificateAuthority> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_id` attribute.
  TfRef<String> get apiManagementId =>
      TfRef.attribute<String>(this, 'api_management_id');

  /// Reference to `certificate_name` attribute.
  TfRef<String> get certificateName =>
      TfRef.attribute<String>(this, 'certificate_name');

  /// Reference to `gateway_name` attribute.
  TfRef<String> get gatewayName =>
      TfRef.attribute<String>(this, 'gateway_name');

  /// Reference to `is_trusted` attribute.
  TfRef<bool> get isTrusted => TfRef.attribute<bool>(this, 'is_trusted');
}
