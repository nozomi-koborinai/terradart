// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../communication/azurerm_communication_service.dart'
    show AzurermCommunicationService;
import '../email/azurerm_email_communication_service_domain.dart'
    show AzurermEmailCommunicationServiceDomain;

/// Sensitive field paths for `azurerm_communication_service_email_domain_association`.
const Set<String> _azurermCommunicationServiceEmailDomainAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_communication_service_email_domain_association`.
final class AzurermCommunicationServiceEmailDomainAssociation extends Resource {
  AzurermCommunicationServiceEmailDomainAssociation(
    super.localName, {
    required RefTo<AzurermCommunicationService> communicationServiceId,
    required RefTo<AzurermEmailCommunicationServiceDomain> emailServiceDomainId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'communication_service_id': communicationServiceId.encodeAs('id'),
           'email_service_domain_id': emailServiceDomainId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_communication_service_email_domain_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermCommunicationServiceEmailDomainAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCommunicationServiceEmailDomainAssociation>`.
  RefTo<AzurermCommunicationServiceEmailDomainAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `communication_service_id` attribute.
  TfRef<String> get communicationServiceId =>
      TfRef.attribute<String>(this, 'communication_service_id');

  /// Reference to `email_service_domain_id` attribute.
  TfRef<String> get emailServiceDomainId =>
      TfRef.attribute<String>(this, 'email_service_domain_id');
}
