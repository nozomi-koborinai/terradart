// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssl/cloudflare_origin_ca_certificate.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_origin_ca_certificate`.
const Set<String> _cloudflareOriginCaCertificateSensitive = <String>{};

/// Exactly one of `certificate_id`, `filter` on `data.cloudflare_origin_ca_certificate`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.certificateId(...)`.
sealed class DataOriginCaCertificateLookup {
  const DataOriginCaCertificateLookup();

  /// Sets `certificate_id`.
  const factory DataOriginCaCertificateLookup.certificateId(
    TfArg<String> certificateId,
  ) = DataOriginCaCertificateLookupCertificateId;

  /// Sets `filter`.
  const factory DataOriginCaCertificateLookup.filter(
    DataOriginCaCertificateFilter filter,
  ) = DataOriginCaCertificateLookupFilter;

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

/// The [DataOriginCaCertificateLookup.certificateId] choice: sets `certificate_id`.
final class DataOriginCaCertificateLookupCertificateId
    extends DataOriginCaCertificateLookup {
  const DataOriginCaCertificateLookupCertificateId(this.certificateId);

  final TfArg<String> certificateId;

  @internal
  @override
  String get blockKey => 'certificate_id';

  @internal
  @override
  Map<String, Object?> encode() => {'certificate_id': certificateId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'certificate_id': certificateId};
}

/// The [DataOriginCaCertificateLookup.filter] choice: sets `filter`.
final class DataOriginCaCertificateLookupFilter
    extends DataOriginCaCertificateLookup {
  const DataOriginCaCertificateLookupFilter(this.filter);

  final DataOriginCaCertificateFilter filter;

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
/// `cloudflare_origin_ca_certificate` (derived from provider schema).
@immutable
final class DataOriginCaCertificateFilter {
  const DataOriginCaCertificateFilter({required this.zoneId});

  final RefTo<CloudflareZone> zoneId;

  @internal
  Map<String, Object?> encode() => {
    'zone_id': zoneId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_origin_ca_certificate`.
final class DataCloudflareOriginCaCertificate extends Data {
  DataCloudflareOriginCaCertificate(
    super.localName, {
    required DataOriginCaCertificateLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'cloudflare_origin_ca_certificate';

  @override
  Set<String> get sensitiveFields => _cloudflareOriginCaCertificateSensitive;

  /// A reference to the `cloudflare_origin_ca_certificate` this data source reads, for
  /// arguments typed `RefTo<CloudflareOriginCaCertificate>`.
  RefTo<CloudflareOriginCaCertificate> get ref =>
      refAs<CloudflareOriginCaCertificate>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `csr` attribute.
  TfRef<String> get csr => TfRef.attribute<String>(this, 'csr');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `hostnames` attribute.
  TfRef<List<String>> get hostnames =>
      TfRef.attribute<List<String>>(this, 'hostnames');

  /// Reference to `request_type` attribute.
  TfRef<String> get requestType =>
      TfRef.attribute<String>(this, 'request_type');

  /// Reference to `requested_validity` attribute.
  TfRef<num> get requestedValidity =>
      TfRef.attribute<num>(this, 'requested_validity');

  /// Reference to `revoked_at` attribute.
  TfRef<String> get revokedAt => TfRef.attribute<String>(this, 'revoked_at');

  /// Reference to `certificate_id` attribute.
  TfRef<String> get certificateId =>
      TfRef.attribute<String>(this, 'certificate_id');
}
