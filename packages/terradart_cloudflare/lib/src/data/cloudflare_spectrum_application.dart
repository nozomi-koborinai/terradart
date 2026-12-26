// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../spectrum/cloudflare_spectrum_application.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_spectrum_application`.
const Set<String> _cloudflareSpectrumApplicationSensitive = <String>{};

/// Exactly one of `app_id`, `filter` on `data.cloudflare_spectrum_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.appId(...)`.
sealed class DataSpectrumApplicationLookup {
  const DataSpectrumApplicationLookup();

  /// Sets `app_id`.
  const factory DataSpectrumApplicationLookup.appId(TfArg<String> appId) =
      DataSpectrumApplicationLookupAppId;

  /// Sets `filter`.
  const factory DataSpectrumApplicationLookup.filter(
    DataSpectrumApplicationFilter filter,
  ) = DataSpectrumApplicationLookupFilter;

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

/// The [DataSpectrumApplicationLookup.appId] choice: sets `app_id`.
final class DataSpectrumApplicationLookupAppId
    extends DataSpectrumApplicationLookup {
  const DataSpectrumApplicationLookupAppId(this.appId);

  final TfArg<String> appId;

  @internal
  @override
  String get blockKey => 'app_id';

  @internal
  @override
  Map<String, Object?> encode() => {'app_id': appId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'app_id': appId};
}

/// The [DataSpectrumApplicationLookup.filter] choice: sets `filter`.
final class DataSpectrumApplicationLookupFilter
    extends DataSpectrumApplicationLookup {
  const DataSpectrumApplicationLookupFilter(this.filter);

  final DataSpectrumApplicationFilter filter;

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
/// `cloudflare_spectrum_application` (derived from provider schema).
@immutable
final class DataSpectrumApplicationFilter {
  const DataSpectrumApplicationFilter({this.direction, this.order});

  final DataSpectrumApplicationDirection? direction;

  final DataSpectrumApplicationOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataSpectrumApplicationDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataSpectrumApplicationDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataSpectrumApplicationDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataSpectrumApplicationDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataSpectrumApplicationDirection._(TfArgLiteral('asc'));
  static const desc = DataSpectrumApplicationDirection._(TfArgLiteral('desc'));

  static const List<DataSpectrumApplicationDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataSpectrumApplicationOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataSpectrumApplicationOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataSpectrumApplicationOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataSpectrumApplicationOrder.arg(TfArg<String> arg) : this._(arg);

  static const protocol = DataSpectrumApplicationOrder._(
    TfArgLiteral('protocol'),
  );
  static const appId = DataSpectrumApplicationOrder._(TfArgLiteral('app_id'));
  static const createdOn = DataSpectrumApplicationOrder._(
    TfArgLiteral('created_on'),
  );
  static const modifiedOn = DataSpectrumApplicationOrder._(
    TfArgLiteral('modified_on'),
  );
  static const dns = DataSpectrumApplicationOrder._(TfArgLiteral('dns'));

  static const List<DataSpectrumApplicationOrder> values = [
    protocol,
    appId,
    createdOn,
    modifiedOn,
    dns,
  ];
}

/// Factory wrapper for `cloudflare_spectrum_application`.
///
/// Accepted Permissions
///
/// - `Zone Settings Read` - `Zone Settings Write`
final class DataCloudflareSpectrumApplication extends Data {
  DataCloudflareSpectrumApplication(
    super.localName, {
    required DataSpectrumApplicationLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_spectrum_application';

  @override
  Set<String> get sensitiveFields => _cloudflareSpectrumApplicationSensitive;

  /// A reference to the `cloudflare_spectrum_application` this data source reads, for
  /// arguments typed `RefTo<CloudflareSpectrumApplication>`.
  RefTo<CloudflareSpectrumApplication> get ref =>
      refAs<CloudflareSpectrumApplication>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `argo_smart_routing` attribute.
  TfRef<bool> get argoSmartRouting =>
      TfRef.attribute<bool>(this, 'argo_smart_routing');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `edge_alpn_protocols` attribute.
  TfRef<List<String>> get edgeAlpnProtocols =>
      TfRef.attribute<List<String>>(this, 'edge_alpn_protocols');

  /// Reference to `ip_firewall` attribute.
  TfRef<bool> get ipFirewall => TfRef.attribute<bool>(this, 'ip_firewall');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `origin_direct` attribute.
  TfRef<List<String>> get originDirect =>
      TfRef.attribute<List<String>>(this, 'origin_direct');

  /// Reference to `origin_port` attribute.
  TfRef<Object?> get originPort =>
      TfRef.attribute<Object?>(this, 'origin_port');

  /// Reference to `origin_worker_id` attribute.
  TfRef<String> get originWorkerId =>
      TfRef.attribute<String>(this, 'origin_worker_id');

  /// Reference to `origin_worker_name` attribute.
  TfRef<String> get originWorkerName =>
      TfRef.attribute<String>(this, 'origin_worker_name');

  /// Reference to `origin_worker_status` attribute.
  TfRef<String> get originWorkerStatus =>
      TfRef.attribute<String>(this, 'origin_worker_status');

  /// Reference to `protocol` attribute.
  TfRef<String> get protocol => TfRef.attribute<String>(this, 'protocol');

  /// Reference to `proxy_protocol` attribute.
  TfRef<String> get proxyProtocol =>
      TfRef.attribute<String>(this, 'proxy_protocol');

  /// Reference to `tls` attribute.
  TfRef<String> get tls => TfRef.attribute<String>(this, 'tls');

  /// Reference to `traffic_type` attribute.
  TfRef<String> get trafficType =>
      TfRef.attribute<String>(this, 'traffic_type');

  /// Reference to `virtual_network_id` attribute.
  TfRef<String> get virtualNetworkId =>
      TfRef.attribute<String>(this, 'virtual_network_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
