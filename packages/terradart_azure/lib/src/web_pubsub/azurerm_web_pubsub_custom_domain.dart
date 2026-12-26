// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../web_pubsub/azurerm_web_pubsub.dart' show AzurermWebPubsub;
import '../web_pubsub/azurerm_web_pubsub_custom_certificate.dart'
    show AzurermWebPubsubCustomCertificate;

/// Sensitive field paths for `azurerm_web_pubsub_custom_domain`.
const Set<String> _azurermWebPubsubCustomDomainSensitive = <String>{};

/// Factory wrapper for `azurerm_web_pubsub_custom_domain`.
final class AzurermWebPubsubCustomDomain extends Resource {
  AzurermWebPubsubCustomDomain(
    super.localName, {
    required TfArg<String> domainName,
    required TfArg<String> name,
    required RefTo<AzurermWebPubsubCustomCertificate>
    webPubsubCustomCertificateId,
    required RefTo<AzurermWebPubsub> webPubsubId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName,
           'name': name,
           'web_pubsub_custom_certificate_id': webPubsubCustomCertificateId
               .encodeAs('id'),
           'web_pubsub_id': webPubsubId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_web_pubsub_custom_domain';

  @override
  Set<String> get sensitiveFields => _azurermWebPubsubCustomDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermWebPubsubCustomDomain>`.
  RefTo<AzurermWebPubsubCustomDomain> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `web_pubsub_custom_certificate_id` attribute.
  TfRef<String> get webPubsubCustomCertificateId =>
      TfRef.attribute<String>(this, 'web_pubsub_custom_certificate_id');

  /// Reference to `web_pubsub_id` attribute.
  TfRef<String> get webPubsubId =>
      TfRef.attribute<String>(this, 'web_pubsub_id');
}
