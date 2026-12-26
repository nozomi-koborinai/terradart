// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../palo_alto/azurerm_palo_alto_local_rulestack_certificate.dart'
    show AzurermPaloAltoLocalRulestackCertificate;

/// Sensitive field paths for `azurerm_palo_alto_local_rulestack_outbound_untrust_certificate_association`.
const Set<String>
_azurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_palo_alto_local_rulestack_outbound_untrust_certificate_association`.
final class AzurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociation
    extends Resource {
  AzurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociation(
    super.localName, {
    required RefTo<AzurermPaloAltoLocalRulestackCertificate> certificateId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'certificate_id': certificateId.encodeAs('id')},
       );

  static const String tfType =
      'azurerm_palo_alto_local_rulestack_outbound_untrust_certificate_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociation>`.
  RefTo<AzurermPaloAltoLocalRulestackOutboundUntrustCertificateAssociation>
  get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_id` attribute.
  TfRef<String> get certificateId =>
      TfRef.attribute<String>(this, 'certificate_id');
}
