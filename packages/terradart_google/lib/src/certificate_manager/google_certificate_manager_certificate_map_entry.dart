// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../certificate_manager/google_certificate_manager_certificate.dart'
    show GoogleCertificateManagerCertificate;
import '../certificate_manager/google_certificate_manager_certificate_map.dart'
    show GoogleCertificateManagerCertificateMap;

/// Sensitive field paths for `google_certificate_manager_certificate_map_entry`.
const Set<String> _googleCertificateManagerCertificateMapEntrySensitive =
    <String>{};

/// Certificate Manager Certificate Map Entry enum for `matcher`.
extension type const CertificateManagerCertificateMapEntryMatcher._(
  TfArg<String> _
)
    implements TfArg<String> {
  CertificateManagerCertificateMapEntryMatcher.variable(String name)
    : this._(TfArg.variable(name));
  CertificateManagerCertificateMapEntryMatcher.expression(String template)
    : this._(TfArg.expression(template));
  const CertificateManagerCertificateMapEntryMatcher.arg(TfArg<String> arg)
    : this._(arg);

  static const primary = CertificateManagerCertificateMapEntryMatcher._(
    TfArgLiteral('PRIMARY'),
  );

  static const List<CertificateManagerCertificateMapEntryMatcher> values = [
    primary,
  ];
}

/// Exactly one of `hostname`, `matcher` on `google_certificate_manager_certificate_map_entry`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.hostname(...)`.
sealed class CertificateManagerCertificateMapEntryMatch {
  const CertificateManagerCertificateMapEntryMatch();

  /// Sets `hostname`.
  const factory CertificateManagerCertificateMapEntryMatch.hostname(
    TfArg<String> hostname,
  ) = CertificateManagerCertificateMapEntryMatchHostname;

  /// Sets `matcher`.
  const factory CertificateManagerCertificateMapEntryMatch.matcher(
    CertificateManagerCertificateMapEntryMatcher matcher,
  ) = CertificateManagerCertificateMapEntryMatchMatcher;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [CertificateManagerCertificateMapEntryMatch.hostname] choice: sets `hostname`.
final class CertificateManagerCertificateMapEntryMatchHostname
    extends CertificateManagerCertificateMapEntryMatch {
  const CertificateManagerCertificateMapEntryMatchHostname(this.hostname);

  final TfArg<String> hostname;

  @internal
  @override
  String get blockKey => 'hostname';

  @internal
  @override
  Map<String, Object?> encode() => {'hostname': hostname.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'hostname': hostname};
}

/// The [CertificateManagerCertificateMapEntryMatch.matcher] choice: sets `matcher`.
final class CertificateManagerCertificateMapEntryMatchMatcher
    extends CertificateManagerCertificateMapEntryMatch {
  const CertificateManagerCertificateMapEntryMatchMatcher(this.matcher);

  final CertificateManagerCertificateMapEntryMatcher matcher;

  @internal
  @override
  String get blockKey => 'matcher';

  @internal
  @override
  Map<String, Object?> encode() => {'matcher': matcher.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'matcher': matcher};
}

/// Factory wrapper for `google_certificate_manager_certificate_map_entry`.
///
/// CertificateMapEntry is a list of certificate configurations, that have been
/// issued for a particular hostname
///
/// One hostname (or matcher) row inside a [GoogleCertificateManagerCertificateMap].
///
/// Binds up to fifteen [GoogleCertificateManagerCertificate] resources to
/// a Server Name Indication (SNI) hostname or a predefined matcher. The
/// provider requires **exactly one** of hostname / matcher, modeled here as
/// the sealed [CertificateManagerCertificateMapEntryMatch].
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [name]: entry ID unique within the parent map.
/// - [map]: the parent map — pass the map's `ref`.
/// - [match]: the SNI hostname or predefined matcher this entry selects.
/// - [certificates]: one or more certificate resource names — pass a
///   literal list of each certificate's `id.interpolation`.
///
/// Example:
/// ```dart
/// final cmCert = add(GoogleCertificateManagerCertificate(
///   'app_cert',
///   name: .literal('app-cert'),
///   provisioning: .managed(
///     .new(domains: .literal(['app.example.com'])),
///   ),
/// ));
/// final cmMap = add(GoogleCertificateManagerCertificateMap(
///   'cert_map',
///   name: .literal('cert-map'),
/// ));
/// GoogleCertificateManagerCertificateMapEntry(
///   'app_entry',
///   name: .literal('app-entry'),
///   map: cmMap.ref,
///   match: CertificateManagerCertificateMapEntryMatch.hostname(
///     .literal('app.example.com'),
///   ),
///   certificates: .literal([cmCert.ref]),
/// );
/// ```
final class GoogleCertificateManagerCertificateMapEntry extends Resource {
  GoogleCertificateManagerCertificateMapEntry(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleCertificateManagerCertificateMap> map,
    required TfArg<List<RefTo<GoogleCertificateManagerCertificate>>>
    certificates,
    required CertificateManagerCertificateMapEntryMatch match,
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
           'map': map.encodeAs('name'),
           'certificates': certificates.encodeAs('id'),
           'description': ?description,
           'labels': ?labels,
           ...match.argMap,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_certificate_manager_certificate_map_entry';

  @override
  Set<String> get sensitiveFields =>
      _googleCertificateManagerCertificateMapEntrySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCertificateManagerCertificateMapEntry>`.
  RefTo<GoogleCertificateManagerCertificateMapEntry> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `certificates` attribute.
  TfRef<List<String>> get certificates =>
      TfRef.attribute<List<String>>(this, 'certificates');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `map` attribute.
  TfRef<String> get map => TfRef.attribute<String>(this, 'map');

  /// Reference to `matcher` attribute.
  TfRef<String> get matcher => TfRef.attribute<String>(this, 'matcher');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
