// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_availability_zones`.
const Set<String> _awsAvailabilityZonesSensitive = <String>{};

/// Data Availability Zones enum for `state`.
extension type const DataAvailabilityZonesState._(TfArg<String> _)
    implements TfArg<String> {
  DataAvailabilityZonesState.variable(String name)
    : this._(TfArg.variable(name));
  DataAvailabilityZonesState.expression(String template)
    : this._(TfArg.expression(template));
  const DataAvailabilityZonesState.arg(TfArg<String> arg) : this._(arg);

  static const available = DataAvailabilityZonesState._(
    TfArgLiteral('available'),
  );
  static const information = DataAvailabilityZonesState._(
    TfArgLiteral('information'),
  );
  static const impaired = DataAvailabilityZonesState._(
    TfArgLiteral('impaired'),
  );
  static const unavailable = DataAvailabilityZonesState._(
    TfArgLiteral('unavailable'),
  );
  static const constrained = DataAvailabilityZonesState._(
    TfArgLiteral('constrained'),
  );

  static const List<DataAvailabilityZonesState> values = [
    available,
    information,
    impaired,
    unavailable,
    constrained,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_availability_zones` (derived from provider schema).
@immutable
final class DataAvailabilityZonesFilter {
  const DataAvailabilityZonesFilter({required this.name, required this.values});

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_availability_zones`.
final class DataAwsAvailabilityZones extends Data {
  DataAwsAvailabilityZones(
    super.localName, {
    TfArg<bool>? allAvailabilityZones,
    TfArg<List<String>>? excludeNames,
    TfArg<List<String>>? excludeZoneIds,
    TfArg<String>? region,
    DataAvailabilityZonesState? state,
    List<DataAvailabilityZonesFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'all_availability_zones': ?allAvailabilityZones,
           'exclude_names': ?excludeNames,
           'exclude_zone_ids': ?excludeZoneIds,
           'region': ?region,
           'state': ?state,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_availability_zones';

  @override
  Set<String> get sensitiveFields => _awsAvailabilityZonesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `group_names` attribute.
  TfRef<List<String>> get groupNames =>
      TfRef.attribute<List<String>>(this, 'group_names');

  /// Reference to `names` attribute.
  TfRef<List<String>> get names => TfRef.attribute<List<String>>(this, 'names');

  /// Reference to `zone_ids` attribute.
  TfRef<List<String>> get zoneIds =>
      TfRef.attribute<List<String>>(this, 'zone_ids');

  /// Reference to `all_availability_zones` attribute.
  TfRef<bool> get allAvailabilityZones =>
      TfRef.attribute<bool>(this, 'all_availability_zones');

  /// Reference to `exclude_names` attribute.
  TfRef<List<String>> get excludeNames =>
      TfRef.attribute<List<String>>(this, 'exclude_names');

  /// Reference to `exclude_zone_ids` attribute.
  TfRef<List<String>> get excludeZoneIds =>
      TfRef.attribute<List<String>>(this, 'exclude_zone_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');
}
