// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../certificate_manager/google_certificate_manager_certificate.dart'
    show GoogleCertificateManagerCertificate;
import '../certificate_manager/google_certificate_manager_trust_config.dart'
    show GoogleCertificateManagerTrustConfig;

/// Sensitive field paths for `google_network_security_backend_authentication_config`.
const Set<String> _googleNetworkSecurityBackendAuthenticationConfigSensitive =
    <String>{};

/// Network Security Backend Authentication Config Well Known enum for `well_known_roots`.
extension type const NetworkSecurityBackendAuthenticationConfigWellKnownRoots._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkSecurityBackendAuthenticationConfigWellKnownRoots.variable(String name)
    : this._(TfArg.variable(name));
  NetworkSecurityBackendAuthenticationConfigWellKnownRoots.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkSecurityBackendAuthenticationConfigWellKnownRoots.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const none =
      NetworkSecurityBackendAuthenticationConfigWellKnownRoots._(
        TfArgLiteral('NONE'),
      );
  static const publicRoots =
      NetworkSecurityBackendAuthenticationConfigWellKnownRoots._(
        TfArgLiteral('PUBLIC_ROOTS'),
      );

  static const List<NetworkSecurityBackendAuthenticationConfigWellKnownRoots>
  values = [none, publicRoots];
}

/// Factory wrapper for `google_network_security_backend_authentication_config`.
///
/// BackendAuthenticationConfig groups the TrustConfig together with other
/// settings that control how the load balancer authenticates, and expresses its
/// identity to the backend.
///
/// Network Security **backend authentication config** — how a load balancer
/// authenticates to backends (backend mTLS / trust roots).
///
/// Creating a config alone does not attach it to a BackendService or bill
/// Network Security data-plane SKUs. Prefer [wellKnownRoots]
/// `PUBLIC_ROOTS` when you do not need a Certificate Manager TrustConfig.
///
/// Enable `networksecurity.googleapis.com` via [GoogleProjectService]
/// before apply. Location defaults to `global`.
///
/// Example:
/// ```dart
/// GoogleNetworkSecurityBackendAuthenticationConfig(
///   'backend_auth',
///   name: TfArg.literal('terradart-backend-auth'),
///   location: TfArg.literal('global'),
///   description: TfArg.literal('Terradart smoke backend authentication'),
///   wellKnownRoots: NetworkSecurityBackendAuthenticationConfigWellKnownRoots.publicRoots,
/// );
/// ```
final class GoogleNetworkSecurityBackendAuthenticationConfig extends Resource {
  GoogleNetworkSecurityBackendAuthenticationConfig(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? location,
    TfArg<String>? description,
    NetworkSecurityBackendAuthenticationConfigWellKnownRoots? wellKnownRoots,
    RefTo<GoogleCertificateManagerTrustConfig>? trustConfig,
    RefTo<GoogleCertificateManagerCertificate>? clientCertificate,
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
           'location': ?location,
           'description': ?description,
           'well_known_roots': ?wellKnownRoots,
           'trust_config': ?trustConfig?.encodeAs('id'),
           'client_certificate': ?clientCertificate?.encodeAs('id'),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_network_security_backend_authentication_config';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityBackendAuthenticationConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityBackendAuthenticationConfig>`.
  RefTo<GoogleNetworkSecurityBackendAuthenticationConfig> get ref =>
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

  /// Reference to `client_certificate` attribute.
  TfRef<String> get clientCertificate =>
      TfRef.attribute<String>(this, 'client_certificate');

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

  /// Reference to `trust_config` attribute.
  TfRef<String> get trustConfig =>
      TfRef.attribute<String>(this, 'trust_config');

  /// Reference to `well_known_roots` attribute.
  TfRef<String> get wellKnownRoots =>
      TfRef.attribute<String>(this, 'well_known_roots');
}
