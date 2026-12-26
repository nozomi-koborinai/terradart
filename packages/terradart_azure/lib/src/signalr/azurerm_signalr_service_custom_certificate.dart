// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault_certificate.dart'
    show AzurermKeyVaultCertificate;
import '../signalr/azurerm_signalr_service.dart' show AzurermSignalrService;

/// Sensitive field paths for `azurerm_signalr_service_custom_certificate`.
const Set<String> _azurermSignalrServiceCustomCertificateSensitive = <String>{};

/// Factory wrapper for `azurerm_signalr_service_custom_certificate`.
final class AzurermSignalrServiceCustomCertificate extends Resource {
  AzurermSignalrServiceCustomCertificate(
    super.localName, {
    required RefTo<AzurermKeyVaultCertificate> customCertificateId,
    required TfArg<String> name,
    required RefTo<AzurermSignalrService> signalrServiceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'custom_certificate_id': customCertificateId.encodeAs('id'),
           'name': name,
           'signalr_service_id': signalrServiceId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_signalr_service_custom_certificate';

  @override
  Set<String> get sensitiveFields =>
      _azurermSignalrServiceCustomCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSignalrServiceCustomCertificate>`.
  RefTo<AzurermSignalrServiceCustomCertificate> get ref => RefTo.of(this);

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

  /// Reference to `signalr_service_id` attribute.
  TfRef<String> get signalrServiceId =>
      TfRef.attribute<String>(this, 'signalr_service_id');
}
