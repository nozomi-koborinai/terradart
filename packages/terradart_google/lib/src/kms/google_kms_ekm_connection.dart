// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../service_directory/google_service_directory_service.dart'
    show GoogleServiceDirectoryService;

/// Sensitive field paths for `google_kms_ekm_connection`.
const Set<String> _googleKmsEkmConnectionSensitive = <String>{};

/// Kms Ekm Connection Key Management enum for `key_management_mode`.
extension type const KmsEkmConnectionKeyManagementMode._(TfArg<String> _)
    implements TfArg<String> {
  KmsEkmConnectionKeyManagementMode.variable(String name)
    : this._(TfArg.variable(name));
  KmsEkmConnectionKeyManagementMode.expression(String template)
    : this._(TfArg.expression(template));
  const KmsEkmConnectionKeyManagementMode.arg(TfArg<String> arg) : this._(arg);

  static const manual = KmsEkmConnectionKeyManagementMode._(
    TfArgLiteral('MANUAL'),
  );
  static const cloudKms = KmsEkmConnectionKeyManagementMode._(
    TfArgLiteral('CLOUD_KMS'),
  );

  static const List<KmsEkmConnectionKeyManagementMode> values = [
    manual,
    cloudKms,
  ];
}

/// Typed helper for the `service_resolvers` block of
/// `google_kms_ekm_connection` (derived from provider schema).
@immutable
final class KmsEkmConnectionServiceResolvers {
  const KmsEkmConnectionServiceResolvers({
    this.endpointFilter,
    required this.hostname,
    required this.serviceDirectoryService,
    required this.serverCertificates,
  });

  final TfArg<String>? endpointFilter;

  final TfArg<String> hostname;

  final RefTo<GoogleServiceDirectoryService> serviceDirectoryService;

  final List<KmsEkmConnectionServerCertificates> serverCertificates;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_filter': ?endpointFilter?.toTfJson(),
    'hostname': hostname.toTfJson(),
    'service_directory_service': serviceDirectoryService
        .encodeAs('id')
        .toTfJson(),
    'server_certificates': [for (final e in serverCertificates) e.encode()],
  };
}

/// Typed helper for the `service_resolvers.server_certificates` block of
/// `google_kms_ekm_connection` (derived from provider schema).
@immutable
final class KmsEkmConnectionServerCertificates {
  const KmsEkmConnectionServerCertificates({
    required this.rawDer,
    this.subjectAlternativeDnsNames,
  });

  final TfArg<String> rawDer;

  final TfArg<List<String>>? subjectAlternativeDnsNames;

  @internal
  Map<String, Object?> encode() => {
    'raw_der': rawDer.toTfJson(),
    'subject_alternative_dns_names': ?subjectAlternativeDnsNames?.toTfJson(),
  };
}

/// Factory wrapper for `google_kms_ekm_connection`.
///
/// `Ekm Connections` are used to control the connection settings for an
/// `EXTERNAL_VPC` CryptoKey. It is used to connect customer's external key
/// manager to Google Cloud EKM.
///
/// ~> **Note:** Ekm Connections cannot be deleted from Google Cloud Platform.
///
/// Cloud KMS **EKM connection** — links an external key manager (EKM /
/// EXTERNAL_VPC) into a project location for externally managed keys.
///
/// **Cost / apply:** gcp-cost: Cloud KMS `EE2F-D110-890C` Active external
/// symmetric key versions SKU `E0AA-8721-5338` **$3/mo** (asymmetric
/// `D57A-D245-5FDB` **$3/mo**; Active HSM symmetric `46B1-C76A-0B7D`
/// **$1/mo**). billing-behavior: connections enable externally managed /
/// HSM key versions that bill while active; MM `exclude_delete: true`
/// (Terraform cannot destroy the connection — GCP policy). Requires a
/// reachable external EKM absent on `terradart-validate`. **Never**
/// wire into apply-smoke.
final class GoogleKmsEkmConnection extends Resource {
  GoogleKmsEkmConnection(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required List<KmsEkmConnectionServiceResolvers> serviceResolvers,
    KmsEkmConnectionKeyManagementMode? keyManagementMode,
    TfArg<String>? cryptoSpacePath,
    TfArg<String>? etag,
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
           'service_resolvers': TfArg.literal([
             for (final e in serviceResolvers) e.encode(),
           ]),
           'key_management_mode': ?keyManagementMode,
           'crypto_space_path': ?cryptoSpacePath,
           'etag': ?etag,
           'project': ?project,
         },
       );

  static const String tfType = 'google_kms_ekm_connection';

  @override
  Set<String> get sensitiveFields => _googleKmsEkmConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleKmsEkmConnection>`.
  RefTo<GoogleKmsEkmConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `crypto_space_path` attribute.
  TfRef<String> get cryptoSpacePath =>
      TfRef.attribute<String>(this, 'crypto_space_path');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `key_management_mode` attribute.
  TfRef<String> get keyManagementMode =>
      TfRef.attribute<String>(this, 'key_management_mode');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
