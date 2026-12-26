// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_shield/cloudflare_schema_validation_schemas.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_schema_validation_schemas`.
const Set<String> _cloudflareSchemaValidationSchemasSensitive = <String>{};

/// Exactly one of `schema_id`, `filter` on `data.cloudflare_schema_validation_schemas`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.schemaId(...)`.
sealed class DataSchemaValidationSchemasLookup {
  const DataSchemaValidationSchemasLookup();

  /// Sets `schema_id`.
  const factory DataSchemaValidationSchemasLookup.schemaId(
    TfArg<String> schemaId,
  ) = DataSchemaValidationSchemasLookupSchemaId;

  /// Sets `filter`.
  const factory DataSchemaValidationSchemasLookup.filter(
    DataSchemaValidationSchemasFilter filter,
  ) = DataSchemaValidationSchemasLookupFilter;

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

/// The [DataSchemaValidationSchemasLookup.schemaId] choice: sets `schema_id`.
final class DataSchemaValidationSchemasLookupSchemaId
    extends DataSchemaValidationSchemasLookup {
  const DataSchemaValidationSchemasLookupSchemaId(this.schemaId);

  final TfArg<String> schemaId;

  @internal
  @override
  String get blockKey => 'schema_id';

  @internal
  @override
  Map<String, Object?> encode() => {'schema_id': schemaId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'schema_id': schemaId};
}

/// The [DataSchemaValidationSchemasLookup.filter] choice: sets `filter`.
final class DataSchemaValidationSchemasLookupFilter
    extends DataSchemaValidationSchemasLookup {
  const DataSchemaValidationSchemasLookupFilter(this.filter);

  final DataSchemaValidationSchemasFilter filter;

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
/// `cloudflare_schema_validation_schemas` (derived from provider schema).
@immutable
final class DataSchemaValidationSchemasFilter {
  const DataSchemaValidationSchemasFilter({this.validationEnabled});

  final TfArg<bool>? validationEnabled;

  @internal
  Map<String, Object?> encode() => {
    'validation_enabled': ?validationEnabled?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_schema_validation_schemas`.
///
/// Accepted Permissions
///
/// - `Account API Gateway` - `Account API Gateway Read` - `Domain API Gateway`
/// - `Domain API Gateway Read`
final class DataCloudflareSchemaValidationSchemas extends Data {
  DataCloudflareSchemaValidationSchemas(
    super.localName, {
    TfArg<bool>? omitSource,
    required DataSchemaValidationSchemasLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'omit_source': ?omitSource,
           ...lookup.argMap,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_schema_validation_schemas';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareSchemaValidationSchemasSensitive;

  /// A reference to the `cloudflare_schema_validation_schemas` this data source reads, for
  /// arguments typed `RefTo<CloudflareSchemaValidationSchemas>`.
  RefTo<CloudflareSchemaValidationSchemas> get ref =>
      refAs<CloudflareSchemaValidationSchemas>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');

  /// Reference to `validation_enabled` attribute.
  TfRef<bool> get validationEnabled =>
      TfRef.attribute<bool>(this, 'validation_enabled');

  /// Reference to `omit_source` attribute.
  TfRef<bool> get omitSource => TfRef.attribute<bool>(this, 'omit_source');

  /// Reference to `schema_id` attribute.
  TfRef<String> get schemaId => TfRef.attribute<String>(this, 'schema_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
