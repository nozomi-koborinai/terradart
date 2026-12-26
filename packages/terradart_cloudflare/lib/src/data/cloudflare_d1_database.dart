// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../d1/cloudflare_d1_database.dart';

/// Sensitive field paths for `cloudflare_d1_database`.
const Set<String> _cloudflareD1DatabaseSensitive = <String>{};

/// Data D1 Database enum for `fields`.
extension type const DataD1DatabaseFields._(TfArg<String> _)
    implements TfArg<String> {
  DataD1DatabaseFields.variable(String name) : this._(TfArg.variable(name));
  DataD1DatabaseFields.expression(String template)
    : this._(TfArg.expression(template));
  const DataD1DatabaseFields.arg(TfArg<String> arg) : this._(arg);
  DataD1DatabaseFields.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const uuid = DataD1DatabaseFields._(TfArgLiteral('uuid'));
  static const name = DataD1DatabaseFields._(TfArgLiteral('name'));
  static const createdAt = DataD1DatabaseFields._(TfArgLiteral('created_at'));
  static const version = DataD1DatabaseFields._(TfArgLiteral('version'));
  static const jurisdiction = DataD1DatabaseFields._(
    TfArgLiteral('jurisdiction'),
  );
  static const numTables = DataD1DatabaseFields._(TfArgLiteral('num_tables'));
  static const fileSize = DataD1DatabaseFields._(TfArgLiteral('file_size'));
  static const runningInRegion = DataD1DatabaseFields._(
    TfArgLiteral('running_in_region'),
  );
  static const readReplication = DataD1DatabaseFields._(
    TfArgLiteral('read_replication'),
  );

  static const List<DataD1DatabaseFields> values = [
    uuid,
    name,
    createdAt,
    version,
    jurisdiction,
    numTables,
    fileSize,
    runningInRegion,
    readReplication,
  ];
}

/// Exactly one of `database_id`, `filter` on `data.cloudflare_d1_database`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.databaseId(...)`.
sealed class DataD1DatabaseLookup {
  const DataD1DatabaseLookup();

  /// Sets `database_id`.
  const factory DataD1DatabaseLookup.databaseId(TfArg<String> databaseId) =
      DataD1DatabaseLookupDatabaseId;

  /// Sets `filter`.
  const factory DataD1DatabaseLookup.filter(DataD1DatabaseFilter filter) =
      DataD1DatabaseLookupFilter;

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

/// The [DataD1DatabaseLookup.databaseId] choice: sets `database_id`.
final class DataD1DatabaseLookupDatabaseId extends DataD1DatabaseLookup {
  const DataD1DatabaseLookupDatabaseId(this.databaseId);

  final TfArg<String> databaseId;

  @internal
  @override
  String get blockKey => 'database_id';

  @internal
  @override
  Map<String, Object?> encode() => {'database_id': databaseId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'database_id': databaseId};
}

/// The [DataD1DatabaseLookup.filter] choice: sets `filter`.
final class DataD1DatabaseLookupFilter extends DataD1DatabaseLookup {
  const DataD1DatabaseLookupFilter(this.filter);

  final DataD1DatabaseFilter filter;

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
/// `cloudflare_d1_database` (derived from provider schema).
@immutable
final class DataD1DatabaseFilter {
  const DataD1DatabaseFilter({this.fields, this.name});

  final List<DataD1DatabaseFilterFields>? fields;

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {
    'fields': ?fields?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// `fields` — derived from the provider schema description.
extension type const DataD1DatabaseFilterFields._(TfArg<String> _)
    implements TfArg<String> {
  DataD1DatabaseFilterFields.variable(String name)
    : this._(TfArg.variable(name));
  DataD1DatabaseFilterFields.expression(String template)
    : this._(TfArg.expression(template));
  const DataD1DatabaseFilterFields.arg(TfArg<String> arg) : this._(arg);
  DataD1DatabaseFilterFields.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const uuid = DataD1DatabaseFilterFields._(TfArgLiteral('uuid'));
  static const name = DataD1DatabaseFilterFields._(TfArgLiteral('name'));
  static const createdAt = DataD1DatabaseFilterFields._(
    TfArgLiteral('created_at'),
  );
  static const version = DataD1DatabaseFilterFields._(TfArgLiteral('version'));
  static const jurisdiction = DataD1DatabaseFilterFields._(
    TfArgLiteral('jurisdiction'),
  );
  static const numTables = DataD1DatabaseFilterFields._(
    TfArgLiteral('num_tables'),
  );
  static const fileSize = DataD1DatabaseFilterFields._(
    TfArgLiteral('file_size'),
  );
  static const recommendationCount = DataD1DatabaseFilterFields._(
    TfArgLiteral('recommendation_count'),
  );

  static const List<DataD1DatabaseFilterFields> values = [
    uuid,
    name,
    createdAt,
    version,
    jurisdiction,
    numTables,
    fileSize,
    recommendationCount,
  ];
}

/// Factory wrapper for `cloudflare_d1_database`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `D1 Metadata Read` - `D1 Read` - `D1 Write`
final class DataCloudflareD1Database extends Data {
  DataCloudflareD1Database(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataD1DatabaseLookup lookup,
    List<DataD1DatabaseFields>? fields,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           ...lookup.argMap,
           'fields': ?fields?.encode(),
         },
       );

  static const String tfType = 'cloudflare_d1_database';

  @override
  Set<String> get sensitiveFields => _cloudflareD1DatabaseSensitive;

  /// A reference to the `cloudflare_d1_database` this data source reads, for
  /// arguments typed `RefTo<CloudflareD1Database>`.
  RefTo<CloudflareD1Database> get ref => refAs<CloudflareD1Database>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `file_size` attribute.
  TfRef<num> get fileSize => TfRef.attribute<num>(this, 'file_size');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `num_tables` attribute.
  TfRef<num> get numTables => TfRef.attribute<num>(this, 'num_tables');

  /// Reference to `uuid` attribute.
  TfRef<String> get uuid => TfRef.attribute<String>(this, 'uuid');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `database_id` attribute.
  TfRef<String> get databaseId => TfRef.attribute<String>(this, 'database_id');

  /// Reference to `fields` attribute.
  TfRef<List<String>> get fields =>
      TfRef.attribute<List<String>>(this, 'fields');
}
