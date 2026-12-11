// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;
import '../tablesdb/appwrite_tablesdb.dart';

/// Sensitive field paths for `appwrite_tablesdb`.
const Set<String> _appwriteTablesdbSensitive = <String>{};

/// Factory wrapper for `appwrite_tablesdb`.
///
/// Fetches an Appwrite database by ID.
final class DataAppwriteTablesdb extends Data {
  DataAppwriteTablesdb(
    super.localName, {
    required TfArg<String> id,
    RefTo<AppwriteProject>? projectId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': id, 'project_id': ?projectId?.encodeAs('id')},
       );

  static const String tfType = 'appwrite_tablesdb';

  @override
  Set<String> get sensitiveFields => _appwriteTablesdbSensitive;

  /// A reference to the `appwrite_tablesdb` this data source reads, for
  /// arguments typed `RefTo<AppwriteTablesdb>`.
  RefTo<AppwriteTablesdb> get ref => refAs<AppwriteTablesdb>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
