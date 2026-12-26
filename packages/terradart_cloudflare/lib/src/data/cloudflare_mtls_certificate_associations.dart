// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ssl/cloudflare_mtls_certificate.dart' show CloudflareMtlsCertificate;

/// Sensitive field paths for `cloudflare_mtls_certificate_associations`.
const Set<String> _cloudflareMtlsCertificateAssociationsSensitive = <String>{};

/// Factory wrapper for `cloudflare_mtls_certificate_associations`.
///
/// Accepted Permissions
///
/// - `Account: SSL and Certificates Read` - `Account: SSL and Certificates
/// Write`
final class DataCloudflareMtlsCertificateAssociations extends Data {
  DataCloudflareMtlsCertificateAssociations(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareMtlsCertificate> mtlsCertificateId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'mtls_certificate_id': mtlsCertificateId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_mtls_certificate_associations';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareMtlsCertificateAssociationsSensitive;

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `mtls_certificate_id` attribute.
  TfRef<String> get mtlsCertificateId =>
      TfRef.attribute<String>(this, 'mtls_certificate_id');
}
