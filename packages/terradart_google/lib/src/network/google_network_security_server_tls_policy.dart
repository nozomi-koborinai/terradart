// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../certificate_manager/google_certificate_manager_trust_config.dart'
    show GoogleCertificateManagerTrustConfig;

/// Sensitive field paths for `google_network_security_server_tls_policy`.
const Set<String> _googleNetworkSecurityServerTlsPolicySensitive = <String>{};

/// Typed helper for the `mtls_policy` block of
/// `google_network_security_server_tls_policy` (derived from provider schema).
@immutable
final class NetworkSecurityServerTlsPolicyMtlsPolicy {
  const NetworkSecurityServerTlsPolicyMtlsPolicy({
    this.clientValidationMode,
    this.clientValidationRelaxations,
    this.clientValidationTrustConfig,
    this.clientValidationCa,
  });

  final NetworkSecurityServerTlsPolicyClientValidationMode?
  clientValidationMode;

  final List<NetworkSecurityServerTlsPolicyClientValidationRelaxations>?
  clientValidationRelaxations;

  final RefTo<GoogleCertificateManagerTrustConfig>? clientValidationTrustConfig;

  final List<NetworkSecurityServerTlsPolicyClientValidationCa>?
  clientValidationCa;

  @internal
  Map<String, Object?> encode() => {
    'client_validation_mode': ?clientValidationMode?.toTfJson(),
    'client_validation_relaxations': ?clientValidationRelaxations?.toTfJson(),
    'client_validation_trust_config': ?clientValidationTrustConfig
        ?.encodeAs('id')
        .toTfJson(),
    if (clientValidationCa != null)
      'client_validation_ca': [for (final e in clientValidationCa!) e.encode()],
  };
}

/// `client_validation_mode` — derived from the provider schema description.
extension type const NetworkSecurityServerTlsPolicyClientValidationMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkSecurityServerTlsPolicyClientValidationMode.variable(String name)
    : this._(TfArg.variable(name));
  NetworkSecurityServerTlsPolicyClientValidationMode.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkSecurityServerTlsPolicyClientValidationMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const clientValidationModeUnspecified =
      NetworkSecurityServerTlsPolicyClientValidationMode._(
        TfArgLiteral('CLIENT_VALIDATION_MODE_UNSPECIFIED'),
      );
  static const allowInvalidOrMissingClientCert =
      NetworkSecurityServerTlsPolicyClientValidationMode._(
        TfArgLiteral('ALLOW_INVALID_OR_MISSING_CLIENT_CERT'),
      );
  static const rejectInvalid =
      NetworkSecurityServerTlsPolicyClientValidationMode._(
        TfArgLiteral('REJECT_INVALID'),
      );
  static const allowValidationRelaxations =
      NetworkSecurityServerTlsPolicyClientValidationMode._(
        TfArgLiteral('ALLOW_VALIDATION_RELAXATIONS'),
      );

  static const List<NetworkSecurityServerTlsPolicyClientValidationMode> values =
      [
        clientValidationModeUnspecified,
        allowInvalidOrMissingClientCert,
        rejectInvalid,
        allowValidationRelaxations,
      ];
}

/// `client_validation_relaxations` — derived from the provider schema description.
extension type const NetworkSecurityServerTlsPolicyClientValidationRelaxations._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkSecurityServerTlsPolicyClientValidationRelaxations.variable(
    String name,
  ) : this._(TfArg.variable(name));
  NetworkSecurityServerTlsPolicyClientValidationRelaxations.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkSecurityServerTlsPolicyClientValidationRelaxations.arg(
    TfArg<String> arg,
  ) : this._(arg);
  NetworkSecurityServerTlsPolicyClientValidationRelaxations.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const allowMissingEku =
      NetworkSecurityServerTlsPolicyClientValidationRelaxations._(
        TfArgLiteral('ALLOW_MISSING_EKU'),
      );
  static const allowSha1Hashing =
      NetworkSecurityServerTlsPolicyClientValidationRelaxations._(
        TfArgLiteral('ALLOW_SHA1_HASHING'),
      );
  static const allowExpiredLeafCertificate =
      NetworkSecurityServerTlsPolicyClientValidationRelaxations._(
        TfArgLiteral('ALLOW_EXPIRED_LEAF_CERTIFICATE'),
      );

  static const List<NetworkSecurityServerTlsPolicyClientValidationRelaxations>
  values = [allowMissingEku, allowSha1Hashing, allowExpiredLeafCertificate];
}

/// Typed helper for the `mtls_policy.client_validation_ca` block of
/// `google_network_security_server_tls_policy` (derived from provider schema).
@immutable
final class NetworkSecurityServerTlsPolicyClientValidationCa {
  const NetworkSecurityServerTlsPolicyClientValidationCa({
    this.certificateProviderInstance,
    this.grpcEndpoint,
  });

  final NetworkSecurityServerTlsPolicyCertificateProviderInstance?
  certificateProviderInstance;

  final NetworkSecurityServerTlsPolicyGrpcEndpoint? grpcEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'certificate_provider_instance': ?certificateProviderInstance?.encode(),
    'grpc_endpoint': ?grpcEndpoint?.encode(),
  };
}

/// Typed helper for the `server_certificate.certificate_provider_instance` block of
/// `google_network_security_server_tls_policy` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class NetworkSecurityServerTlsPolicyCertificateProviderInstance {
  const NetworkSecurityServerTlsPolicyCertificateProviderInstance({
    required this.pluginInstance,
  });

  final TfArg<String> pluginInstance;

  @internal
  Map<String, Object?> encode() => {
    'plugin_instance': pluginInstance.toTfJson(),
  };
}

/// Typed helper for the `server_certificate.grpc_endpoint` block of
/// `google_network_security_server_tls_policy` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class NetworkSecurityServerTlsPolicyGrpcEndpoint {
  const NetworkSecurityServerTlsPolicyGrpcEndpoint({required this.targetUri});

  final TfArg<String> targetUri;

  @internal
  Map<String, Object?> encode() => {'target_uri': targetUri.toTfJson()};
}

/// Typed helper for the `server_certificate` block of
/// `google_network_security_server_tls_policy` (derived from provider schema).
@immutable
final class NetworkSecurityServerTlsPolicyServerCertificate {
  const NetworkSecurityServerTlsPolicyServerCertificate({
    this.certificateProviderInstance,
    this.grpcEndpoint,
  });

  final NetworkSecurityServerTlsPolicyCertificateProviderInstance?
  certificateProviderInstance;

  final NetworkSecurityServerTlsPolicyGrpcEndpoint? grpcEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'certificate_provider_instance': ?certificateProviderInstance?.encode(),
    'grpc_endpoint': ?grpcEndpoint?.encode(),
  };
}

/// Factory wrapper for `google_network_security_server_tls_policy`.
///
/// ServerTlsPolicy is a resource that specifies how a server should
/// authenticate incoming requests. This resource itself does not affect
/// configuration unless it is attached to a target HTTPS proxy or endpoint
/// config selector resource.
///
/// Network Security **server TLS policy** — how a server presents TLS to
/// clients (Traffic Director / service mesh). Creating a policy alone does
/// not attach it to a proxy or bill mesh SKUs.
///
/// Optional nested `serverCertificate` / `mtlsPolicy` blocks stay as maps
/// (cert-provider exactly_one_of is nested, not sealed here).
///
/// Enable `networksecurity.googleapis.com` via [GoogleProjectService]
/// before apply.
///
/// Example:
/// ```dart
/// GoogleNetworkSecurityServerTlsPolicy(
///   'frontend',
///   name: TfArg.literal('terradart-server-tls'),
///   location: TfArg.literal('global'),
///   description: TfArg.literal('Terradart smoke server TLS policy'),
///   allowOpen: TfArg.literal(true),
/// );
/// ```
final class GoogleNetworkSecurityServerTlsPolicy extends Resource {
  GoogleNetworkSecurityServerTlsPolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? location,
    TfArg<String>? description,
    TfArg<bool>? allowOpen,
    NetworkSecurityServerTlsPolicyServerCertificate? serverCertificate,
    NetworkSecurityServerTlsPolicyMtlsPolicy? mtlsPolicy,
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
           'allow_open': ?allowOpen,
           if (serverCertificate != null)
             'server_certificate': TfArg.literal(serverCertificate.encode()),
           if (mtlsPolicy != null)
             'mtls_policy': TfArg.literal(mtlsPolicy.encode()),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_security_server_tls_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityServerTlsPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityServerTlsPolicy>`.
  RefTo<GoogleNetworkSecurityServerTlsPolicy> get ref => RefTo.of(this);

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

  /// Reference to `allow_open` attribute.
  TfRef<bool> get allowOpen => TfRef.attribute<bool>(this, 'allow_open');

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
