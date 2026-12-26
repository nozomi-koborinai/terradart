// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_connector.dart';

/// Sensitive field paths for `cloudflare_magic_transit_connector`.
const Set<String> _cloudflareMagicTransitConnectorSensitive = <String>{};

/// Exactly one of `connector_id`, `filter` on `data.cloudflare_magic_transit_connector`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.connectorId(...)`.
sealed class DataMagicTransitConnectorLookup {
  const DataMagicTransitConnectorLookup();

  /// Sets `connector_id`.
  const factory DataMagicTransitConnectorLookup.connectorId(
    TfArg<String> connectorId,
  ) = DataMagicTransitConnectorLookupConnectorId;

  /// Sets `filter`.
  const factory DataMagicTransitConnectorLookup.filter(
    DataMagicTransitConnectorFilter filter,
  ) = DataMagicTransitConnectorLookupFilter;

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

/// The [DataMagicTransitConnectorLookup.connectorId] choice: sets `connector_id`.
final class DataMagicTransitConnectorLookupConnectorId
    extends DataMagicTransitConnectorLookup {
  const DataMagicTransitConnectorLookupConnectorId(this.connectorId);

  final TfArg<String> connectorId;

  @internal
  @override
  String get blockKey => 'connector_id';

  @internal
  @override
  Map<String, Object?> encode() => {'connector_id': connectorId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'connector_id': connectorId};
}

/// The [DataMagicTransitConnectorLookup.filter] choice: sets `filter`.
final class DataMagicTransitConnectorLookupFilter
    extends DataMagicTransitConnectorLookup {
  const DataMagicTransitConnectorLookupFilter(this.filter);

  final DataMagicTransitConnectorFilter filter;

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
/// `cloudflare_magic_transit_connector` (derived from provider schema).
@immutable
final class DataMagicTransitConnectorFilter {
  const DataMagicTransitConnectorFilter({this.deviceType});

  final DataMagicTransitConnectorDeviceType? deviceType;

  @internal
  Map<String, Object?> encode() => {'device_type': ?deviceType?.toTfJson()};
}

/// `device_type` — derived from the provider schema description.
extension type const DataMagicTransitConnectorDeviceType._(TfArg<String> _)
    implements TfArg<String> {
  DataMagicTransitConnectorDeviceType.variable(String name)
    : this._(TfArg.variable(name));
  DataMagicTransitConnectorDeviceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataMagicTransitConnectorDeviceType.arg(TfArg<String> arg)
    : this._(arg);

  static const managed = DataMagicTransitConnectorDeviceType._(
    TfArgLiteral('MANAGED'),
  );
  static const licensed = DataMagicTransitConnectorDeviceType._(
    TfArgLiteral('LICENSED'),
  );

  static const List<DataMagicTransitConnectorDeviceType> values = [
    managed,
    licensed,
  ];
}

/// Factory wrapper for `cloudflare_magic_transit_connector`.
///
/// Accepted Permissions
///
/// - `Magic WAN Read` - `Magic WAN Write`
final class DataCloudflareMagicTransitConnector extends Data {
  DataCloudflareMagicTransitConnector(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataMagicTransitConnectorLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_magic_transit_connector';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitConnectorSensitive;

  /// A reference to the `cloudflare_magic_transit_connector` this data source reads, for
  /// arguments typed `RefTo<CloudflareMagicTransitConnector>`.
  RefTo<CloudflareMagicTransitConnector> get ref =>
      refAs<CloudflareMagicTransitConnector>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `activated` attribute.
  TfRef<bool> get activated => TfRef.attribute<bool>(this, 'activated');

  /// Reference to `interrupt_window_days_of_week` attribute.
  TfRef<List<String>> get interruptWindowDaysOfWeek =>
      TfRef.attribute<List<String>>(this, 'interrupt_window_days_of_week');

  /// Reference to `interrupt_window_duration_hours` attribute.
  TfRef<num> get interruptWindowDurationHours =>
      TfRef.attribute<num>(this, 'interrupt_window_duration_hours');

  /// Reference to `interrupt_window_embargo_dates` attribute.
  TfRef<List<String>> get interruptWindowEmbargoDates =>
      TfRef.attribute<List<String>>(this, 'interrupt_window_embargo_dates');

  /// Reference to `interrupt_window_hour_of_day` attribute.
  TfRef<num> get interruptWindowHourOfDay =>
      TfRef.attribute<num>(this, 'interrupt_window_hour_of_day');

  /// Reference to `last_heartbeat` attribute.
  TfRef<String> get lastHeartbeat =>
      TfRef.attribute<String>(this, 'last_heartbeat');

  /// Reference to `last_seen_version` attribute.
  TfRef<String> get lastSeenVersion =>
      TfRef.attribute<String>(this, 'last_seen_version');

  /// Reference to `last_updated` attribute.
  TfRef<String> get lastUpdated =>
      TfRef.attribute<String>(this, 'last_updated');

  /// Reference to `license_key` attribute.
  TfRef<String> get licenseKey => TfRef.attribute<String>(this, 'license_key');

  /// Reference to `notes` attribute.
  TfRef<String> get notes => TfRef.attribute<String>(this, 'notes');

  /// Reference to `timezone` attribute.
  TfRef<String> get timezone => TfRef.attribute<String>(this, 'timezone');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `connector_id` attribute.
  TfRef<String> get connectorId =>
      TfRef.attribute<String>(this, 'connector_id');
}
