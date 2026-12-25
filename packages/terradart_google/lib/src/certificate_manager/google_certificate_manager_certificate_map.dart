// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_certificate_manager_certificate_map`.
const Set<String> _googleCertificateManagerCertificateMapSensitive = <String>{};

/// Factory wrapper for `google_certificate_manager_certificate_map`.
///
/// CertificateMap defines a collection of certificate configurations, which are
/// usable by any associated target proxies
///
/// Certificate map — a hostname → certificate routing table consumed by
/// global external HTTPS load balancers via
/// [GoogleComputeTargetHttpsProxy.certificateMap].
///
/// Pair with [GoogleCertificateManagerCertificateMapEntry] rows (one per
/// hostname or matcher) and a [GoogleCertificateManagerCertificate] per
/// entry.
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [name]: map ID (`[a-zA-Z][a-zA-Z0-9_-]*`).
///
/// Example:
/// ```dart
/// final certMap = GoogleCertificateManagerCertificateMap(
///   'app_map',
///   name: TfArg.literal('app-cert-map'),
/// );
/// ```
final class GoogleCertificateManagerCertificateMap extends Resource {
  GoogleCertificateManagerCertificateMap(
    super.localName, {
    required TfArg<String> name,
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
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_certificate_manager_certificate_map';

  @override
  Set<String> get sensitiveFields =>
      _googleCertificateManagerCertificateMapSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCertificateManagerCertificateMap>`.
  RefTo<GoogleCertificateManagerCertificateMap> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `gclb_targets` attribute.
  TfRef<List<Map<String, Object?>>> get gclbTargets =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'gclb_targets');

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

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
