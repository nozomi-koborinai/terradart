// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ssl/cloudflare_mtls_certificate.dart' show CloudflareMtlsCertificate;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_certificate_authorities_hostname_associations`.
const Set<String>
_cloudflareCertificateAuthoritiesHostnameAssociationsSensitive = <String>{};

/// Factory wrapper for `cloudflare_certificate_authorities_hostname_associations`.
///
/// Accepted Permissions
///
/// - `SSL and Certificates Read` - `SSL and Certificates Write`
final class CloudflareCertificateAuthoritiesHostnameAssociations
    extends Resource {
  CloudflareCertificateAuthoritiesHostnameAssociations(
    super.localName, {
    TfArg<List<String>>? hostnames,
    RefTo<CloudflareMtlsCertificate>? mtlsCertificateId,
    required RefTo<CloudflareZone> zoneId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hostnames': ?hostnames,
           'mtls_certificate_id': ?mtlsCertificateId?.encodeAs('id'),
           'zone_id': zoneId.encodeAs('id'),
         },
       );

  static const String tfType =
      'cloudflare_certificate_authorities_hostname_associations';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareCertificateAuthoritiesHostnameAssociationsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareCertificateAuthoritiesHostnameAssociations>`.
  RefTo<CloudflareCertificateAuthoritiesHostnameAssociations> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `hostnames` attribute.
  TfRef<List<String>> get hostnames =>
      TfRef.attribute<List<String>>(this, 'hostnames');

  /// Reference to `mtls_certificate_id` attribute.
  TfRef<String> get mtlsCertificateId =>
      TfRef.attribute<String>(this, 'mtls_certificate_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
