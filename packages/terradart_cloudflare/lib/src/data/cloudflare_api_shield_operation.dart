// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_shield/cloudflare_api_shield_operation.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_api_shield_operation`.
const Set<String> _cloudflareApiShieldOperationSensitive = <String>{};

/// Data Api Shield Operation enum for `feature`.
extension type const DataApiShieldOperationFeature._(TfArg<String> _)
    implements TfArg<String> {
  DataApiShieldOperationFeature.variable(String name)
    : this._(TfArg.variable(name));
  DataApiShieldOperationFeature.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiShieldOperationFeature.arg(TfArg<String> arg) : this._(arg);
  DataApiShieldOperationFeature.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const thresholds = DataApiShieldOperationFeature._(
    TfArgLiteral('thresholds'),
  );
  static const parameterSchemas = DataApiShieldOperationFeature._(
    TfArgLiteral('parameter_schemas'),
  );
  static const schemaInfo = DataApiShieldOperationFeature._(
    TfArgLiteral('schema_info'),
  );
  static const confidenceIntervals = DataApiShieldOperationFeature._(
    TfArgLiteral('confidence_intervals'),
  );

  static const List<DataApiShieldOperationFeature> values = [
    thresholds,
    parameterSchemas,
    schemaInfo,
    confidenceIntervals,
  ];
}

/// Exactly one of `operation_id`, `filter` on `data.cloudflare_api_shield_operation`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.operationId(...)`.
sealed class DataApiShieldOperationLookup {
  const DataApiShieldOperationLookup();

  /// Sets `operation_id`.
  const factory DataApiShieldOperationLookup.operationId(
    TfArg<String> operationId,
  ) = DataApiShieldOperationLookupOperationId;

  /// Sets `filter`.
  const factory DataApiShieldOperationLookup.filter(
    DataApiShieldOperationFilter filter,
  ) = DataApiShieldOperationLookupFilter;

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

/// The [DataApiShieldOperationLookup.operationId] choice: sets `operation_id`.
final class DataApiShieldOperationLookupOperationId
    extends DataApiShieldOperationLookup {
  const DataApiShieldOperationLookupOperationId(this.operationId);

  final TfArg<String> operationId;

  @internal
  @override
  String get blockKey => 'operation_id';

  @internal
  @override
  Map<String, Object?> encode() => {'operation_id': operationId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'operation_id': operationId};
}

/// The [DataApiShieldOperationLookup.filter] choice: sets `filter`.
final class DataApiShieldOperationLookupFilter
    extends DataApiShieldOperationLookup {
  const DataApiShieldOperationLookupFilter(this.filter);

  final DataApiShieldOperationFilter filter;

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
/// `cloudflare_api_shield_operation` (derived from provider schema).
@immutable
final class DataApiShieldOperationFilter {
  const DataApiShieldOperationFilter({
    this.direction,
    this.endpoint,
    this.feature,
    this.host,
    this.method,
    this.order,
  });

  final DataApiShieldOperationDirection? direction;

  final TfArg<String>? endpoint;

  final List<DataApiShieldOperationFilterFeature>? feature;

  final TfArg<List<String>>? host;

  final TfArg<List<String>>? method;

  final DataApiShieldOperationOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'endpoint': ?endpoint?.toTfJson(),
    'feature': ?feature?.toTfJson(),
    'host': ?host?.toTfJson(),
    'method': ?method?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataApiShieldOperationDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataApiShieldOperationDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataApiShieldOperationDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiShieldOperationDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataApiShieldOperationDirection._(TfArgLiteral('asc'));
  static const desc = DataApiShieldOperationDirection._(TfArgLiteral('desc'));

  static const List<DataApiShieldOperationDirection> values = [asc, desc];
}

/// `feature` — derived from the provider schema description.
extension type const DataApiShieldOperationFilterFeature._(TfArg<String> _)
    implements TfArg<String> {
  DataApiShieldOperationFilterFeature.variable(String name)
    : this._(TfArg.variable(name));
  DataApiShieldOperationFilterFeature.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiShieldOperationFilterFeature.arg(TfArg<String> arg)
    : this._(arg);
  DataApiShieldOperationFilterFeature.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const thresholds = DataApiShieldOperationFilterFeature._(
    TfArgLiteral('thresholds'),
  );
  static const parameterSchemas = DataApiShieldOperationFilterFeature._(
    TfArgLiteral('parameter_schemas'),
  );
  static const schemaInfo = DataApiShieldOperationFilterFeature._(
    TfArgLiteral('schema_info'),
  );
  static const confidenceIntervals = DataApiShieldOperationFilterFeature._(
    TfArgLiteral('confidence_intervals'),
  );

  static const List<DataApiShieldOperationFilterFeature> values = [
    thresholds,
    parameterSchemas,
    schemaInfo,
    confidenceIntervals,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataApiShieldOperationOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataApiShieldOperationOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataApiShieldOperationOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiShieldOperationOrder.arg(TfArg<String> arg) : this._(arg);

  static const method = DataApiShieldOperationOrder._(TfArgLiteral('method'));
  static const host = DataApiShieldOperationOrder._(TfArgLiteral('host'));
  static const endpoint = DataApiShieldOperationOrder._(
    TfArgLiteral('endpoint'),
  );
  static const thresholdsKey = DataApiShieldOperationOrder._(
    TfArgLiteral('thresholds.\$key'),
  );

  static const List<DataApiShieldOperationOrder> values = [
    method,
    host,
    endpoint,
    thresholdsKey,
  ];
}

/// Factory wrapper for `cloudflare_api_shield_operation`.
///
/// Accepted Permissions
///
/// - `Account API Gateway` - `Account API Gateway Read` - `Domain API Gateway`
/// - `Domain API Gateway Read`
final class DataCloudflareApiShieldOperation extends Data {
  DataCloudflareApiShieldOperation(
    super.localName, {
    List<DataApiShieldOperationFeature>? feature,
    required DataApiShieldOperationLookup lookup,
    TfArg<bool>? withSchemas,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'feature': ?feature?.encode(),
           ...lookup.argMap,
           'with_schemas': ?withSchemas,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_api_shield_operation';

  @override
  Set<String> get sensitiveFields => _cloudflareApiShieldOperationSensitive;

  /// A reference to the `cloudflare_api_shield_operation` this data source reads, for
  /// arguments typed `RefTo<CloudflareApiShieldOperation>`.
  RefTo<CloudflareApiShieldOperation> get ref =>
      refAs<CloudflareApiShieldOperation>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `host` attribute.
  TfRef<String> get host => TfRef.attribute<String>(this, 'host');

  /// Reference to `last_updated` attribute.
  TfRef<String> get lastUpdated =>
      TfRef.attribute<String>(this, 'last_updated');

  /// Reference to `method` attribute.
  TfRef<String> get method => TfRef.attribute<String>(this, 'method');

  /// Reference to `feature` attribute.
  TfRef<List<String>> get feature =>
      TfRef.attribute<List<String>>(this, 'feature');

  /// Reference to `operation_id` attribute.
  TfRef<String> get operationId =>
      TfRef.attribute<String>(this, 'operation_id');

  /// Reference to `with_schemas` attribute.
  TfRef<bool> get withSchemas => TfRef.attribute<bool>(this, 'with_schemas');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
