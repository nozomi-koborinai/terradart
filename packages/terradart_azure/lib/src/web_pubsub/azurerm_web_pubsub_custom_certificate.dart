// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault_certificate.dart'
    show AzurermKeyVaultCertificate;
import '../web_pubsub/azurerm_web_pubsub.dart' show AzurermWebPubsub;

/// Sensitive field paths for `azurerm_web_pubsub_custom_certificate`.
const Set<String> _azurermWebPubsubCustomCertificateSensitive = <String>{};

/// Factory wrapper for `azurerm_web_pubsub_custom_certificate`.
final class AzurermWebPubsubCustomCertificate extends Resource {
  AzurermWebPubsubCustomCertificate(
    super.localName, {
    required RefTo<AzurermKeyVaultCertificate> customCertificateId,
    required TfArg<String> name,
    required RefTo<AzurermWebPubsub> webPubsubId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'custom_certificate_id': customCertificateId.encodeAs('id'),
           'name': name,
           'web_pubsub_id': webPubsubId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_web_pubsub_custom_certificate';

  @override
  Set<String> get sensitiveFields =>
      _azurermWebPubsubCustomCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermWebPubsubCustomCertificate>`.
  RefTo<AzurermWebPubsubCustomCertificate> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_version` attribute.
  TfRef<String> get certificateVersion =>
      TfRef.attribute<String>(this, 'certificate_version');

  /// Reference to `custom_certificate_id` attribute.
  TfRef<String> get customCertificateId =>
      TfRef.attribute<String>(this, 'custom_certificate_id');

  /// Reference to `web_pubsub_id` attribute.
  TfRef<String> get webPubsubId =>
      TfRef.attribute<String>(this, 'web_pubsub_id');
}
