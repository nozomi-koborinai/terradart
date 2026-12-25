// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_compute_ssl_policy`.
const Set<String> _googleComputeSslPolicySensitive = <String>{};

/// Compute Ssl Policy Post Quantum Key enum for `post_quantum_key_exchange`.
extension type const ComputeSslPolicyPostQuantumKeyExchange._(TfArg<String> _)
    implements TfArg<String> {
  ComputeSslPolicyPostQuantumKeyExchange.variable(String name)
    : this._(TfArg.variable(name));
  ComputeSslPolicyPostQuantumKeyExchange.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeSslPolicyPostQuantumKeyExchange.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultCase = ComputeSslPolicyPostQuantumKeyExchange._(
    TfArgLiteral('DEFAULT'),
  );
  static const enabled = ComputeSslPolicyPostQuantumKeyExchange._(
    TfArgLiteral('ENABLED'),
  );
  static const deferred = ComputeSslPolicyPostQuantumKeyExchange._(
    TfArgLiteral('DEFERRED'),
  );

  static const List<ComputeSslPolicyPostQuantumKeyExchange> values = [
    defaultCase,
    enabled,
    deferred,
  ];
}

// Phase 4.5.1: dartTypeOverrides re-enabled. Callers pass enum values
// directly; TfArg detects `.toTfJson()` getter.

/// `profile` — the curated cipher-suite preset. See the class-level
/// security guidance for picking between [restricted] (compliance
/// default), [modern] (modern browsers only), [compatible] (permissive
/// legacy default), [fips202205] (FIPS 202205-pinned), and [custom]
/// (caller-supplied via [GoogleComputeSslPolicy.customFeatures]).
extension type const SslPolicyProfile._(TfArg<String> _)
    implements TfArg<String> {
  SslPolicyProfile.variable(String name) : this._(TfArg.variable(name));
  SslPolicyProfile.expression(String template)
    : this._(TfArg.expression(template));
  const SslPolicyProfile.arg(TfArg<String> arg) : this._(arg);

  static const compatible = SslPolicyProfile._(TfArgLiteral('COMPATIBLE'));
  static const modern = SslPolicyProfile._(TfArgLiteral('MODERN'));
  static const restricted = SslPolicyProfile._(TfArgLiteral('RESTRICTED'));
  static const custom = SslPolicyProfile._(TfArgLiteral('CUSTOM'));
  static const fips202205 = SslPolicyProfile._(TfArgLiteral('FIPS_202205'));

  static const List<SslPolicyProfile> values = [
    compatible,
    modern,
    restricted,
    custom,
    fips202205,
  ];
}

/// `min_tls_version` — the protocol-version floor. TLS 1.3 is always
/// offered by the load balancer and is **not selectable** as a minimum
/// here; the API only exposes the 1.0 / 1.1 / 1.2 floors. To force
/// TLS 1.3 only, pair [tls12] with [SslPolicyProfile.restricted], which
/// drops the legacy 1.x suites from the negotiated set.
extension type const SslPolicyMinTlsVersion._(TfArg<String> _)
    implements TfArg<String> {
  SslPolicyMinTlsVersion.variable(String name) : this._(TfArg.variable(name));
  SslPolicyMinTlsVersion.expression(String template)
    : this._(TfArg.expression(template));
  const SslPolicyMinTlsVersion.arg(TfArg<String> arg) : this._(arg);

  static const tls10 = SslPolicyMinTlsVersion._(TfArgLiteral('TLS_1_0'));
  static const tls11 = SslPolicyMinTlsVersion._(TfArgLiteral('TLS_1_1'));
  static const tls12 = SslPolicyMinTlsVersion._(TfArgLiteral('TLS_1_2'));
  static const tls13 = SslPolicyMinTlsVersion._(TfArgLiteral('TLS_1_3'));

  static const List<SslPolicyMinTlsVersion> values = [
    tls10,
    tls11,
    tls12,
    tls13,
  ];
}

/// Factory wrapper for `google_compute_ssl_policy`.
///
/// Represents a SSL policy. SSL policies give you the ability to control the
/// features of SSL that your SSL proxy or HTTPS load balancer negotiates.
///
/// Controls which TLS protocol versions and cipher suites an HTTPS /
/// SSL-proxy load balancer negotiates. Attach to a
/// [GoogleComputeTargetHttpsProxy] via its `sslPolicy` self-link. A
/// free-floating *global* resource — both global and regional HTTPS
/// proxies reference a global SSL policy.
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_compute_ssl_policy.`).
/// - `name`: GCP resource name (1-63 chars, lowercase RFC1035).
///
/// Profile vs. minimum TLS version:
/// - [profile] selects a curated cipher suite. Profiles in ascending
///   strictness: [SslPolicyProfile.compatible], [SslPolicyProfile.modern],
///   [SslPolicyProfile.restricted], [SslPolicyProfile.fips202205].
///   Use [SslPolicyProfile.custom] with [customFeatures] — required for
///   that profile, forbidden for every other.
/// - [minTlsVersion] sets the protocol-version floor (TLS 1.0/1.1/1.2
///   only — TLS 1.3 is always offered and not configurable as minimum).
///   To force TLS 1.3 only: [SslPolicyMinTlsVersion.tls12] +
///   [SslPolicyProfile.restricted].
///
/// Security guidance:
/// - [SslPolicyProfile.restricted] is the right default for PCI-DSS /
///   SOC 2 / HIPAA: disables weak suites, updated by Google.
/// - [SslPolicyProfile.compatible] is intentionally permissive (the
///   provider default). Avoid for new endpoints.
/// - [SslPolicyProfile.fips202205] freezes the suite list to FIPS 202205.
///   Pair with [SslPolicyMinTlsVersion.tls12].
///
/// [customFeatures] is a list of cipher-suite identifiers (see the
/// [official cipher catalog](https://cloud.google.com/compute/docs/load-balancing/ssl-policies#profilefeaturesupport)).
/// Only honored when [profile] is [SslPolicyProfile.custom]; the provider
/// rejects the apply if it appears under any other profile.
///
/// Example (TLS 1.2-only, compliance-grade):
/// ```dart
/// final policy = GoogleComputeSslPolicy(
///   'prod_ssl',
///   name: TfArg.literal('prod-ssl-policy'),
///   profile: SslPolicyProfile.restricted,
///   minTlsVersion: SslPolicyMinTlsVersion.tls12,
/// );
/// ```
///
/// Example (custom cipher set):
/// ```dart
/// final policy = GoogleComputeSslPolicy(
///   'custom_ssl',
///   name: TfArg.literal('custom-ssl-policy'),
///   profile: SslPolicyProfile.custom,
///   minTlsVersion: SslPolicyMinTlsVersion.tls12,
///   customFeatures: TfArg.literal([
///     'TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256',
///     'TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384',
///   ]),
/// );
/// ```
///
/// Lifecycle: mutable in place (`PATCH`). Profile / TLS-version flips
/// take effect after the next handshake; long-lived sessions are not torn
/// down.
final class GoogleComputeSslPolicy extends Resource {
  GoogleComputeSslPolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? description,
    SslPolicyProfile? profile,
    SslPolicyMinTlsVersion? minTlsVersion,
    TfArg<List<String>>? customFeatures,
    ComputeSslPolicyPostQuantumKeyExchange? postQuantumKeyExchange,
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
           'description': ?description,
           'profile': ?profile,
           'min_tls_version': ?minTlsVersion,
           'custom_features': ?customFeatures,
           'post_quantum_key_exchange': ?postQuantumKeyExchange,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_ssl_policy';

  @override
  Set<String> get sensitiveFields => _googleComputeSslPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeSslPolicy>`.
  RefTo<GoogleComputeSslPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `enabled_features` attribute.
  TfRef<List<String>> get enabledFeatures =>
      TfRef.attribute<List<String>>(this, 'enabled_features');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `custom_features` attribute.
  TfRef<List<String>> get customFeatures =>
      TfRef.attribute<List<String>>(this, 'custom_features');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `min_tls_version` attribute.
  TfRef<String> get minTlsVersion =>
      TfRef.attribute<String>(this, 'min_tls_version');

  /// Reference to `post_quantum_key_exchange` attribute.
  TfRef<String> get postQuantumKeyExchange =>
      TfRef.attribute<String>(this, 'post_quantum_key_exchange');

  /// Reference to `profile` attribute.
  TfRef<String> get profile => TfRef.attribute<String>(this, 'profile');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
