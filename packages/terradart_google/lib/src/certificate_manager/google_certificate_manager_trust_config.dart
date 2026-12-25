// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_certificate_manager_trust_config`.
const Set<String> _googleCertificateManagerTrustConfigSensitive = <String>{
  'trust_stores.intermediate_cas.pem_certificate',
  'trust_stores.trust_anchors.pem_certificate',
};

/// PEM trust anchor entry inside [CertificateManagerTrustConfigTrustStore].
final class CertificateManagerTrustConfigTrustAnchor {
  const CertificateManagerTrustConfigTrustAnchor({this.pemCertificate});

  final Sensitive<String>? pemCertificate;

  @internal
  Map<String, Object?> encode() => {
    if (pemCertificate != null) 'pem_certificate': pemCertificate,
  };
}

/// Intermediate CA PEM entry inside [CertificateManagerTrustConfigTrustStore].
final class CertificateManagerTrustConfigIntermediateCa {
  const CertificateManagerTrustConfigIntermediateCa({this.pemCertificate});

  final Sensitive<String>? pemCertificate;

  @internal
  Map<String, Object?> encode() => {
    if (pemCertificate != null) 'pem_certificate': pemCertificate,
  };
}

/// Trust store block on [GoogleCertificateManagerTrustConfig].
final class CertificateManagerTrustConfigTrustStore {
  const CertificateManagerTrustConfigTrustStore({
    this.trustAnchors,
    this.intermediateCas,
  });

  final List<CertificateManagerTrustConfigTrustAnchor>? trustAnchors;
  final List<CertificateManagerTrustConfigIntermediateCa>? intermediateCas;

  @internal
  Map<String, Object?> encode() => {
    if (trustAnchors != null)
      'trust_anchors': trustAnchors!.map((a) => a.encode()).toList(),
    if (intermediateCas != null)
      'intermediate_cas': intermediateCas!.map((c) => c.encode()).toList(),
  };
}

/// Allowlisted PEM certificate entry on [GoogleCertificateManagerTrustConfig].
final class CertificateManagerTrustConfigAllowlistedCertificate {
  const CertificateManagerTrustConfigAllowlistedCertificate({
    required this.pemCertificate,
  });

  final TfArg<String> pemCertificate;

  @internal
  Map<String, Object?> encode() => {'pem_certificate': pemCertificate};
}

/// Factory wrapper for `google_certificate_manager_trust_config`.
///
/// TrustConfig represents a resource that represents your Public Key
/// Infrastructure (PKI) configuration in Certificate Manager for use in mutual
/// TLS authentication scenarios.
///
/// Trust configuration for Certificate Manager mTLS and custom trust stores.
///
/// Defines trust anchors / intermediate CAs and optional PEM allowlists used
/// when validating client or server certificates (e.g. regional HTTPS proxies
/// with `trust_config`).
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [name]: trust config ID (`[a-zA-Z][a-zA-Z0-9_-]*`).
/// - [location]: regional location (e.g. `global` or `us-central1`).
///
/// Example:
/// ```dart
/// GoogleCertificateManagerTrustConfig(
///   'app_trust',
///   name: TfArg.literal('app-trust'),
///   location: TfArg.literal('global'),
///   trustStores: [
///     CertificateManagerTrustConfigTrustStore(
///       trustAnchors: [
///         .new(
///           pemCertificate: .variable('cm_trust_anchor_pem'),
///         ),
///       ],
///     ),
///   ],
/// );
/// ```
final class GoogleCertificateManagerTrustConfig extends Resource {
  GoogleCertificateManagerTrustConfig(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    List<CertificateManagerTrustConfigTrustStore>? trustStores,
    List<CertificateManagerTrustConfigAllowlistedCertificate>?
    allowlistedCertificates,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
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
           'location': location,
           if (trustStores != null)
             'trust_stores': TfArg.literal(
               trustStores.map((s) => s.encode()).toList(),
             ),
           if (allowlistedCertificates != null)
             'allowlisted_certificates': TfArg.literal(
               allowlistedCertificates.map((c) => c.encode()).toList(),
             ),
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_certificate_manager_trust_config';

  @override
  Set<String> get sensitiveFields =>
      _googleCertificateManagerTrustConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCertificateManagerTrustConfig>`.
  RefTo<GoogleCertificateManagerTrustConfig> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
