// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_certificate_manager_dns_authorization`.
const Set<String> _googleCertificateManagerDnsAuthorizationSensitive =
    <String>{};

/// Certificate Manager Dns Authorization enum for `type`.
extension type const CertificateManagerDnsAuthorizationType._(TfArg<String> _)
    implements TfArg<String> {
  CertificateManagerDnsAuthorizationType.variable(String name)
    : this._(TfArg.variable(name));
  CertificateManagerDnsAuthorizationType.expression(String template)
    : this._(TfArg.expression(template));
  const CertificateManagerDnsAuthorizationType.arg(TfArg<String> arg)
    : this._(arg);

  static const fixedRecord = CertificateManagerDnsAuthorizationType._(
    TfArgLiteral('FIXED_RECORD'),
  );
  static const perProjectRecord = CertificateManagerDnsAuthorizationType._(
    TfArgLiteral('PER_PROJECT_RECORD'),
  );

  static const List<CertificateManagerDnsAuthorizationType> values = [
    fixedRecord,
    perProjectRecord,
  ];
}

/// Factory wrapper for `google_certificate_manager_dns_authorization`.
///
/// DnsAuthorization represents a HTTP-reachable backend for a DnsAuthorization.
///
/// DNS authorization for a Google-managed Certificate Manager certificate.
///
/// Proves domain control via a DNS-01 challenge. After apply, read
/// [dnsResourceRecord] and publish the returned CNAME/TXT at your DNS
/// host before the linked [GoogleCertificateManagerCertificate] can
/// provision.
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [name]: authorization ID (`[a-zA-Z][a-zA-Z0-9_-]*`).
/// - [domain]: apex or wildcard domain (e.g. `app.example.com` or
///   `*.example.com`).
///
/// Example:
/// ```dart
/// final dnsAuth = GoogleCertificateManagerDnsAuthorization(
///   'app_dns',
///   name: TfArg.literal('app-dns'),
///   domain: TfArg.literal('app.example.com'),
/// );
/// ```
final class GoogleCertificateManagerDnsAuthorization extends Resource {
  GoogleCertificateManagerDnsAuthorization(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> domain,
    TfArg<String>? description,
    TfArg<String>? location,
    TfArg<Map<String, String>>? labels,
    CertificateManagerDnsAuthorizationType? type,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'domain': domain,
           'description': ?description,
           'location': ?location,
           'labels': ?labels,
           'type': ?type,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_certificate_manager_dns_authorization';

  @override
  Set<String> get sensitiveFields =>
      _googleCertificateManagerDnsAuthorizationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCertificateManagerDnsAuthorization>`.
  RefTo<GoogleCertificateManagerDnsAuthorization> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dns_resource_record` attribute.
  TfRef<List<Map<String, Object?>>> get dnsResourceRecord =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'dns_resource_record');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
