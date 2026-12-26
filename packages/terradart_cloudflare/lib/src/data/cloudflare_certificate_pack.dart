// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssl/cloudflare_certificate_pack.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_certificate_pack`.
const Set<String> _cloudflareCertificatePackSensitive = <String>{};

/// Exactly one of `certificate_pack_id`, `filter` on `data.cloudflare_certificate_pack`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.certificatePackId(...)`.
sealed class DataCertificatePackLookup {
  const DataCertificatePackLookup();

  /// Sets `certificate_pack_id`.
  const factory DataCertificatePackLookup.certificatePackId(
    TfArg<String> certificatePackId,
  ) = DataCertificatePackLookupCertificatePackId;

  /// Sets `filter`.
  const factory DataCertificatePackLookup.filter(
    DataCertificatePackFilter filter,
  ) = DataCertificatePackLookupFilter;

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

/// The [DataCertificatePackLookup.certificatePackId] choice: sets `certificate_pack_id`.
final class DataCertificatePackLookupCertificatePackId
    extends DataCertificatePackLookup {
  const DataCertificatePackLookupCertificatePackId(this.certificatePackId);

  final TfArg<String> certificatePackId;

  @internal
  @override
  String get blockKey => 'certificate_pack_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'certificate_pack_id': certificatePackId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'certificate_pack_id': certificatePackId,
  };
}

/// The [DataCertificatePackLookup.filter] choice: sets `filter`.
final class DataCertificatePackLookupFilter extends DataCertificatePackLookup {
  const DataCertificatePackLookupFilter(this.filter);

  final DataCertificatePackFilter filter;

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
/// `cloudflare_certificate_pack` (derived from provider schema).
@immutable
final class DataCertificatePackFilter {
  const DataCertificatePackFilter({this.deploy, this.status});

  final DataCertificatePackDeploy? deploy;

  final DataCertificatePackFilterStatus? status;

  @internal
  Map<String, Object?> encode() => {
    'deploy': ?deploy?.toTfJson(),
    'status': ?status?.toTfJson(),
  };
}

/// `deploy` — derived from the provider schema description.
extension type const DataCertificatePackDeploy._(TfArg<String> _)
    implements TfArg<String> {
  DataCertificatePackDeploy.variable(String name)
    : this._(TfArg.variable(name));
  DataCertificatePackDeploy.expression(String template)
    : this._(TfArg.expression(template));
  const DataCertificatePackDeploy.arg(TfArg<String> arg) : this._(arg);

  static const staging = DataCertificatePackDeploy._(TfArgLiteral('staging'));
  static const production = DataCertificatePackDeploy._(
    TfArgLiteral('production'),
  );

  static const List<DataCertificatePackDeploy> values = [staging, production];
}

/// `status` — derived from the provider schema description.
extension type const DataCertificatePackFilterStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataCertificatePackFilterStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataCertificatePackFilterStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataCertificatePackFilterStatus.arg(TfArg<String> arg) : this._(arg);

  static const all = DataCertificatePackFilterStatus._(TfArgLiteral('all'));

  static const List<DataCertificatePackFilterStatus> values = [all];
}

/// Factory wrapper for `cloudflare_certificate_pack`.
///
/// Accepted Permissions
///
/// - `SSL and Certificates Read` - `SSL and Certificates Write`
final class DataCloudflareCertificatePack extends Data {
  DataCloudflareCertificatePack(
    super.localName, {
    required DataCertificatePackLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_certificate_pack';

  @override
  Set<String> get sensitiveFields => _cloudflareCertificatePackSensitive;

  /// A reference to the `cloudflare_certificate_pack` this data source reads, for
  /// arguments typed `RefTo<CloudflareCertificatePack>`.
  RefTo<CloudflareCertificatePack> get ref =>
      refAs<CloudflareCertificatePack>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_authority` attribute.
  TfRef<String> get certificateAuthority =>
      TfRef.attribute<String>(this, 'certificate_authority');

  /// Reference to `cloudflare_branding` attribute.
  TfRef<bool> get cloudflareBranding =>
      TfRef.attribute<bool>(this, 'cloudflare_branding');

  /// Reference to `hosts` attribute.
  TfRef<List<String>> get hosts => TfRef.attribute<List<String>>(this, 'hosts');

  /// Reference to `primary_certificate` attribute.
  TfRef<String> get primaryCertificate =>
      TfRef.attribute<String>(this, 'primary_certificate');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `validation_method` attribute.
  TfRef<String> get validationMethod =>
      TfRef.attribute<String>(this, 'validation_method');

  /// Reference to `validity_days` attribute.
  TfRef<num> get validityDays => TfRef.attribute<num>(this, 'validity_days');

  /// Reference to `certificate_pack_id` attribute.
  TfRef<String> get certificatePackId =>
      TfRef.attribute<String>(this, 'certificate_pack_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
