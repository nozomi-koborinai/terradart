// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import '../d1/cloudflare_d1_database.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_d1_database`.
const Set<String> _cloudflareD1DatabaseSensitive = <String>{};

/// Typed helper for the `filter` block of
/// `cloudflare_d1_database` (derived from provider schema).
@immutable
final class DataD1DatabaseFilter {
  const DataD1DatabaseFilter({this.fields, this.name});

  final TfArg<List<String>>? fields;

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {
    'fields': ?fields?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_d1_database`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `D1 Metadata Read` - `D1 Read` - `D1 Write`
final class DataCloudflareD1Database extends Data {
  static const String tfType = 'cloudflare_d1_database';

  DataCloudflareD1Database(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? databaseId,
    TfArg<List<String>>? fields,
    DataD1DatabaseFilter? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'database_id': ?databaseId,
           'fields': ?fields,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareD1DatabaseSensitive;

  /// A reference to the `cloudflare_d1_database` this data source reads, for
  /// arguments typed `RefTo<CloudflareD1Database>`.
  RefTo<CloudflareD1Database> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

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
