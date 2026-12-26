// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_d1_databases`.
const Set<String> _cloudflareD1DatabasesSensitive = <String>{};

/// Data D1 Databases enum for `fields`.
extension type const DataD1DatabasesFields._(TfArg<String> _)
    implements TfArg<String> {
  DataD1DatabasesFields.variable(String name) : this._(TfArg.variable(name));
  DataD1DatabasesFields.expression(String template)
    : this._(TfArg.expression(template));
  const DataD1DatabasesFields.arg(TfArg<String> arg) : this._(arg);
  DataD1DatabasesFields.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const uuid = DataD1DatabasesFields._(TfArgLiteral('uuid'));
  static const name = DataD1DatabasesFields._(TfArgLiteral('name'));
  static const createdAt = DataD1DatabasesFields._(TfArgLiteral('created_at'));
  static const version = DataD1DatabasesFields._(TfArgLiteral('version'));
  static const jurisdiction = DataD1DatabasesFields._(
    TfArgLiteral('jurisdiction'),
  );
  static const numTables = DataD1DatabasesFields._(TfArgLiteral('num_tables'));
  static const fileSize = DataD1DatabasesFields._(TfArgLiteral('file_size'));
  static const recommendationCount = DataD1DatabasesFields._(
    TfArgLiteral('recommendation_count'),
  );

  static const List<DataD1DatabasesFields> values = [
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

/// Factory wrapper for `cloudflare_d1_databases`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `D1 Metadata Read` - `D1 Read` - `D1 Write`
final class DataCloudflareD1Databases extends Data {
  DataCloudflareD1Databases(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    List<DataD1DatabasesFields>? fields,
    TfArg<num>? maxItems,
    TfArg<String>? name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'fields': ?fields?.encode(),
           'max_items': ?maxItems,
           'name': ?name,
         },
       );

  static const String tfType = 'cloudflare_d1_databases';

  @override
  Set<String> get sensitiveFields => _cloudflareD1DatabasesSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `fields` attribute.
  TfRef<List<String>> get fields =>
      TfRef.attribute<List<String>>(this, 'fields');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
