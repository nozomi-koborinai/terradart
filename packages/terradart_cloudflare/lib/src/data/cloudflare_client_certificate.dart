// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssl/cloudflare_client_certificate.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_client_certificate`.
const Set<String> _cloudflareClientCertificateSensitive = <String>{};

/// Exactly one of `client_certificate_id`, `filter` on `data.cloudflare_client_certificate`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.clientCertificateId(...)`.
sealed class DataClientCertificateLookup {
  const DataClientCertificateLookup();

  /// Sets `client_certificate_id`.
  const factory DataClientCertificateLookup.clientCertificateId(
    TfArg<String> clientCertificateId,
  ) = DataClientCertificateLookupClientCertificateId;

  /// Sets `filter`.
  const factory DataClientCertificateLookup.filter(
    DataClientCertificateFilter filter,
  ) = DataClientCertificateLookupFilter;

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

/// The [DataClientCertificateLookup.clientCertificateId] choice: sets `client_certificate_id`.
final class DataClientCertificateLookupClientCertificateId
    extends DataClientCertificateLookup {
  const DataClientCertificateLookupClientCertificateId(
    this.clientCertificateId,
  );

  final TfArg<String> clientCertificateId;

  @internal
  @override
  String get blockKey => 'client_certificate_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'client_certificate_id': clientCertificateId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'client_certificate_id': clientCertificateId,
  };
}

/// The [DataClientCertificateLookup.filter] choice: sets `filter`.
final class DataClientCertificateLookupFilter
    extends DataClientCertificateLookup {
  const DataClientCertificateLookupFilter(this.filter);

  final DataClientCertificateFilter filter;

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
/// `cloudflare_client_certificate` (derived from provider schema).
@immutable
final class DataClientCertificateFilter {
  const DataClientCertificateFilter({this.limit, this.offset, this.status});

  final TfArg<num>? limit;

  final TfArg<num>? offset;

  final DataClientCertificateFilterStatus? status;

  @internal
  Map<String, Object?> encode() => {
    'limit': ?limit?.toTfJson(),
    'offset': ?offset?.toTfJson(),
    'status': ?status?.toTfJson(),
  };
}

/// `status` — derived from the provider schema description.
extension type const DataClientCertificateFilterStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataClientCertificateFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataClientCertificateFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataClientCertificateFilterStatus.arg(TfArg<String> arg) : this._(arg);

  static const all = DataClientCertificateFilterStatus._(TfArgLiteral('all'));
  static const active = DataClientCertificateFilterStatus._(
    TfArgLiteral('active'),
  );
  static const pendingReactivation = DataClientCertificateFilterStatus._(
    TfArgLiteral('pending_reactivation'),
  );
  static const pendingRevocation = DataClientCertificateFilterStatus._(
    TfArgLiteral('pending_revocation'),
  );
  static const revoked = DataClientCertificateFilterStatus._(
    TfArgLiteral('revoked'),
  );

  static const List<DataClientCertificateFilterStatus> values = [
    all,
    active,
    pendingReactivation,
    pendingRevocation,
    revoked,
  ];
}

/// Factory wrapper for `cloudflare_client_certificate`.
///
/// Accepted Permissions
///
/// - `SSL and Certificates Read` - `SSL and Certificates Write`
final class DataCloudflareClientCertificate extends Data {
  DataCloudflareClientCertificate(
    super.localName, {
    required DataClientCertificateLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_client_certificate';

  @override
  Set<String> get sensitiveFields => _cloudflareClientCertificateSensitive;

  /// A reference to the `cloudflare_client_certificate` this data source reads, for
  /// arguments typed `RefTo<CloudflareClientCertificate>`.
  RefTo<CloudflareClientCertificate> get ref =>
      refAs<CloudflareClientCertificate>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `common_name` attribute.
  TfRef<String> get commonName => TfRef.attribute<String>(this, 'common_name');

  /// Reference to `country` attribute.
  TfRef<String> get country => TfRef.attribute<String>(this, 'country');

  /// Reference to `csr` attribute.
  TfRef<String> get csr => TfRef.attribute<String>(this, 'csr');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `fingerprint_sha256` attribute.
  TfRef<String> get fingerprintSha256 =>
      TfRef.attribute<String>(this, 'fingerprint_sha256');

  /// Reference to `issued_on` attribute.
  TfRef<String> get issuedOn => TfRef.attribute<String>(this, 'issued_on');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `organizational_unit` attribute.
  TfRef<String> get organizationalUnit =>
      TfRef.attribute<String>(this, 'organizational_unit');

  /// Reference to `serial_number` attribute.
  TfRef<String> get serialNumber =>
      TfRef.attribute<String>(this, 'serial_number');

  /// Reference to `signature` attribute.
  TfRef<String> get signature => TfRef.attribute<String>(this, 'signature');

  /// Reference to `ski` attribute.
  TfRef<String> get ski => TfRef.attribute<String>(this, 'ski');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `validity_days` attribute.
  TfRef<num> get validityDays => TfRef.attribute<num>(this, 'validity_days');

  /// Reference to `client_certificate_id` attribute.
  TfRef<String> get clientCertificateId =>
      TfRef.attribute<String>(this, 'client_certificate_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
