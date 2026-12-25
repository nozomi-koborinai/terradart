// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../privateca/google_privateca_ca_pool.dart' show GooglePrivatecaCaPool;

/// Sensitive field paths for `google_certificate_manager_certificate_issuance_config`.
const Set<String> _googleCertificateManagerCertificateIssuanceConfigSensitive =
    <String>{};

/// `key_algorithm` — private key algorithm for issued certificates.
extension type const CertificateManagerCertificateIssuanceConfigKeyAlgorithm._(
  TfArg<String> _
)
    implements TfArg<String> {
  CertificateManagerCertificateIssuanceConfigKeyAlgorithm.variable(String name)
    : this._(TfArg.variable(name));
  CertificateManagerCertificateIssuanceConfigKeyAlgorithm.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const CertificateManagerCertificateIssuanceConfigKeyAlgorithm.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const rsa2048 =
      CertificateManagerCertificateIssuanceConfigKeyAlgorithm._(
        TfArgLiteral('RSA_2048'),
      );
  static const ecdsaP256 =
      CertificateManagerCertificateIssuanceConfigKeyAlgorithm._(
        TfArgLiteral('ECDSA_P256'),
      );

  static const List<CertificateManagerCertificateIssuanceConfigKeyAlgorithm>
  values = [rsa2048, ecdsaP256];
}

/// CAS pool reference inside [CertificateManagerCertificateIssuanceConfigCertificateAuthorityConfig].
final class CertificateManagerCertificateIssuanceConfigCertificateAuthorityServiceConfig {
  const CertificateManagerCertificateIssuanceConfigCertificateAuthorityServiceConfig({
    required this.caPool,
  });

  final RefTo<GooglePrivatecaCaPool> caPool;

  @internal
  Map<String, Object?> encode() => {
    'ca_pool': caPool.encodeAs('id').toTfJson(),
  };
}

/// Certificate authority backend for [GoogleCertificateManagerCertificateIssuanceConfig].
final class CertificateManagerCertificateIssuanceConfigCertificateAuthorityConfig {
  const CertificateManagerCertificateIssuanceConfigCertificateAuthorityConfig({
    required this.certificateAuthorityServiceConfig,
  });

  final CertificateManagerCertificateIssuanceConfigCertificateAuthorityServiceConfig
  certificateAuthorityServiceConfig;

  @internal
  Map<String, Object?> encode() => {
    'certificate_authority_service_config': certificateAuthorityServiceConfig
        .encode(),
  };
}

/// Factory wrapper for `google_certificate_manager_certificate_issuance_config`.
///
/// Certificate represents a HTTP-reachable backend for a Certificate.
///
/// Certificate issuance policy for Google-managed Certificate Manager certs.
///
/// Binds a [GoogleCertificateManagerCertificate] managed provisioning path to
/// a Certificate Authority Service pool and defines key algorithm, lifetime,
/// and rotation window.
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [name]: issuance config ID.
/// - [certificateAuthorityConfig]: CA pool reference (CAS `ca_pool` resource).
/// - [keyAlgorithm]: `RSA_2048` or `ECDSA_P256`.
/// - [lifetime]: certificate lifetime (e.g. `86400s`).
/// - [rotationWindowPercentage]: percent of lifetime before rotation (0–100).
///
/// Example:
/// ```dart
/// final pool = add(GooglePrivatecaCaPool(
///   'pool',
///   name: .literal('pool'),
///   location: .literal('us-central1'),
///   tier: .devops,
/// ));
/// GoogleCertificateManagerCertificateIssuanceConfig(
///   'app_issuance',
///   name: TfArg.literal('app-issuance'),
///   certificateAuthorityConfig:
///       CertificateManagerCertificateIssuanceConfigCertificateAuthorityConfig(
///     certificateAuthorityServiceConfig: .new(
///       caPool: pool.ref,
///     ),
///   ),
///   keyAlgorithm: CertificateManagerCertificateIssuanceConfigKeyAlgorithm.rsa2048,
///   lifetime: TfArg.literal('2592000s'),
///   rotationWindowPercentage: TfArg.literal(50),
/// );
/// ```
final class GoogleCertificateManagerCertificateIssuanceConfig extends Resource {
  GoogleCertificateManagerCertificateIssuanceConfig(
    super.localName, {
    required TfArg<String> name,
    required CertificateManagerCertificateIssuanceConfigCertificateAuthorityConfig
    certificateAuthorityConfig,
    required CertificateManagerCertificateIssuanceConfigKeyAlgorithm
    keyAlgorithm,
    required TfArg<String> lifetime,
    required TfArg<num> rotationWindowPercentage,
    TfArg<String>? description,
    TfArg<String>? location,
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
           'certificate_authority_config': TfArg.literal([
             certificateAuthorityConfig.encode(),
           ]),
           'key_algorithm': keyAlgorithm,
           'lifetime': lifetime,
           'rotation_window_percentage': rotationWindowPercentage,
           'description': ?description,
           'location': ?location,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_certificate_manager_certificate_issuance_config';

  @override
  Set<String> get sensitiveFields =>
      _googleCertificateManagerCertificateIssuanceConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCertificateManagerCertificateIssuanceConfig>`.
  RefTo<GoogleCertificateManagerCertificateIssuanceConfig> get ref =>
      RefTo.of(this);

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

  /// Reference to `key_algorithm` attribute.
  TfRef<String> get keyAlgorithm =>
      TfRef.attribute<String>(this, 'key_algorithm');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `lifetime` attribute.
  TfRef<String> get lifetime => TfRef.attribute<String>(this, 'lifetime');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `rotation_window_percentage` attribute.
  TfRef<num> get rotationWindowPercentage =>
      TfRef.attribute<num>(this, 'rotation_window_percentage');
}
