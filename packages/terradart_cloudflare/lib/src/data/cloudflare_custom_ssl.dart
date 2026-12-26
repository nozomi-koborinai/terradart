// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssl/cloudflare_custom_ssl.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_custom_ssl`.
const Set<String> _cloudflareCustomSslSensitive = <String>{};

/// Exactly one of `custom_certificate_id`, `filter` on `data.cloudflare_custom_ssl`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.customCertificateId(...)`.
sealed class DataCustomSslLookup {
  const DataCustomSslLookup();

  /// Sets `custom_certificate_id`.
  const factory DataCustomSslLookup.customCertificateId(
    TfArg<String> customCertificateId,
  ) = DataCustomSslLookupCustomCertificateId;

  /// Sets `filter`.
  const factory DataCustomSslLookup.filter(DataCustomSslFilter filter) =
      DataCustomSslLookupFilter;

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

/// The [DataCustomSslLookup.customCertificateId] choice: sets `custom_certificate_id`.
final class DataCustomSslLookupCustomCertificateId extends DataCustomSslLookup {
  const DataCustomSslLookupCustomCertificateId(this.customCertificateId);

  final TfArg<String> customCertificateId;

  @internal
  @override
  String get blockKey => 'custom_certificate_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'custom_certificate_id': customCertificateId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'custom_certificate_id': customCertificateId,
  };
}

/// The [DataCustomSslLookup.filter] choice: sets `filter`.
final class DataCustomSslLookupFilter extends DataCustomSslLookup {
  const DataCustomSslLookupFilter(this.filter);

  final DataCustomSslFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_custom_ssl` (derived from provider schema).
@immutable
final class DataCustomSslFilter {
  const DataCustomSslFilter({this.match, this.status});

  final DataCustomSslMatch? match;

  final DataCustomSslFilterStatus? status;

  @internal
  Map<String, Object?> encode() => {
    'match': ?match?.toTfJson(),
    'status': ?status?.toTfJson(),
  };
}

/// `match` — derived from the provider schema description.
extension type const DataCustomSslMatch._(TfArg<String> _)
    implements TfArg<String> {
  DataCustomSslMatch.variable(String name) : this._(TfArg.variable(name));
  DataCustomSslMatch.expression(String template)
    : this._(TfArg.expression(template));
  const DataCustomSslMatch.arg(TfArg<String> arg) : this._(arg);

  static const any = DataCustomSslMatch._(TfArgLiteral('any'));
  static const all = DataCustomSslMatch._(TfArgLiteral('all'));

  static const List<DataCustomSslMatch> values = [any, all];
}

/// `status` — derived from the provider schema description.
extension type const DataCustomSslFilterStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataCustomSslFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataCustomSslFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataCustomSslFilterStatus.arg(TfArg<String> arg) : this._(arg);

  static const active = DataCustomSslFilterStatus._(TfArgLiteral('active'));
  static const expired = DataCustomSslFilterStatus._(TfArgLiteral('expired'));
  static const deleted = DataCustomSslFilterStatus._(TfArgLiteral('deleted'));
  static const pending = DataCustomSslFilterStatus._(TfArgLiteral('pending'));
  static const initializing = DataCustomSslFilterStatus._(
    TfArgLiteral('initializing'),
  );

  static const List<DataCustomSslFilterStatus> values = [
    active,
    expired,
    deleted,
    pending,
    initializing,
  ];
}

/// Factory wrapper for `cloudflare_custom_ssl`.
///
/// Accepted Permissions
///
/// - `Access: Mutual TLS Certificates Read` - `Access: Mutual TLS Certificates
/// Write` - `SSL and Certificates Read` - `SSL and Certificates Write`
final class DataCloudflareCustomSsl extends Data {
  DataCloudflareCustomSsl(
    super.localName, {
    required DataCustomSslLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_custom_ssl';

  @override
  Set<String> get sensitiveFields => _cloudflareCustomSslSensitive;

  /// A reference to the `cloudflare_custom_ssl` this data source reads, for
  /// arguments typed `RefTo<CloudflareCustomSsl>`.
  RefTo<CloudflareCustomSsl> get ref => refAs<CloudflareCustomSsl>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bundle_method` attribute.
  TfRef<String> get bundleMethod =>
      TfRef.attribute<String>(this, 'bundle_method');

  /// Reference to `custom_csr_id` attribute.
  TfRef<String> get customCsrId =>
      TfRef.attribute<String>(this, 'custom_csr_id');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `hosts` attribute.
  TfRef<List<String>> get hosts => TfRef.attribute<List<String>>(this, 'hosts');

  /// Reference to `issuer` attribute.
  TfRef<String> get issuer => TfRef.attribute<String>(this, 'issuer');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `policy_restrictions` attribute.
  TfRef<String> get policyRestrictions =>
      TfRef.attribute<String>(this, 'policy_restrictions');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `signature` attribute.
  TfRef<String> get signature => TfRef.attribute<String>(this, 'signature');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `uploaded_on` attribute.
  TfRef<String> get uploadedOn => TfRef.attribute<String>(this, 'uploaded_on');

  /// Reference to `custom_certificate_id` attribute.
  TfRef<String> get customCertificateId =>
      TfRef.attribute<String>(this, 'custom_certificate_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
