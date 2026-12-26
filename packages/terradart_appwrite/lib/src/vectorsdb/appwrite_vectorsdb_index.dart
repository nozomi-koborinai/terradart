// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;
import '../vectorsdb/appwrite_vectorsdb.dart' show AppwriteVectorsdb;
import '../vectorsdb/appwrite_vectorsdb_collection.dart'
    show AppwriteVectorsdbCollection;

/// Sensitive field paths for `appwrite_vectorsdb_index`.
const Set<String> _appwriteVectorsdbIndexSensitive = <String>{};

/// Factory wrapper for `appwrite_vectorsdb_index`.
///
/// Manages an index on a collection in an Appwrite VectorsDB database. Indexes
/// have no update route, so changing any argument replaces the index. Creation
/// is asynchronous; Terraform waits for the index to become available so a
/// dependent resource is not handed one that is still building.
final class AppwriteVectorsdbIndex extends Resource {
  AppwriteVectorsdbIndex(
    super.localName, {
    required RefTo<AppwriteVectorsdb> databaseId,
    required RefTo<AppwriteVectorsdbCollection> collectionId,
    required TfArg<String> key,
    required TfArg<String> type,
    required TfArg<List<String>> attributes,
    TfArg<List<String>>? orders,
    TfArg<List<num>>? lengths,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database_id': databaseId.encodeAs('id'),
           'collection_id': collectionId.encodeAs('id'),
           'key': key,
           'type': type,
           'attributes': attributes,
           'orders': ?orders,
           'lengths': ?lengths,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_vectorsdb_index';

  @override
  Set<String> get sensitiveFields => _appwriteVectorsdbIndexSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteVectorsdbIndex>`.
  RefTo<AppwriteVectorsdbIndex> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `error` attribute.
  TfRef<String> get error => TfRef.attribute<String>(this, 'error');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `attributes` attribute.
  TfRef<List<String>> get attributes =>
      TfRef.attribute<List<String>>(this, 'attributes');

  /// Reference to `collection_id` attribute.
  TfRef<String> get collectionId =>
      TfRef.attribute<String>(this, 'collection_id');

  /// Reference to `database_id` attribute.
  TfRef<String> get databaseId => TfRef.attribute<String>(this, 'database_id');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `lengths` attribute.
  TfRef<List<num>> get lengths => TfRef.attribute<List<num>>(this, 'lengths');

  /// Reference to `orders` attribute.
  TfRef<List<String>> get orders =>
      TfRef.attribute<List<String>>(this, 'orders');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
