// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../auth/appwrite_permission.dart' show AppwritePermission;
import '../project/appwrite_project.dart' show AppwriteProject;
import '../vectorsdb/appwrite_vectorsdb.dart' show AppwriteVectorsdb;
import '../vectorsdb/appwrite_vectorsdb_collection.dart'
    show AppwriteVectorsdbCollection;

/// Sensitive field paths for `appwrite_vectorsdb_document`.
const Set<String> _appwriteVectorsdbDocumentSensitive = <String>{};

/// Factory wrapper for `appwrite_vectorsdb_document`.
///
/// Manages a document in an Appwrite VectorsDB collection.
///
/// This manages data rather than infrastructure, so it suits seed and reference
/// records. Documents written by an application at runtime should not be
/// managed here.
final class AppwriteVectorsdbDocument extends Resource {
  AppwriteVectorsdbDocument(
    super.localName, {
    required RefTo<AppwriteVectorsdbCollection> collectionId,
    required TfArg<String> data,
    required RefTo<AppwriteVectorsdb> databaseId,
    List<AppwritePermission>? permissions,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'collection_id': collectionId.encodeAs('id'),
           'data': data,
           'database_id': databaseId.encodeAs('id'),
           'permissions': ?permissions?.encode(),
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_vectorsdb_document';

  @override
  Set<String> get sensitiveFields => _appwriteVectorsdbDocumentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteVectorsdbDocument>`.
  RefTo<AppwriteVectorsdbDocument> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `collection_id` attribute.
  TfRef<String> get collectionId =>
      TfRef.attribute<String>(this, 'collection_id');

  /// Reference to `data` attribute.
  TfRef<String> get data => TfRef.attribute<String>(this, 'data');

  /// Reference to `database_id` attribute.
  TfRef<String> get databaseId => TfRef.attribute<String>(this, 'database_id');

  /// Reference to `permissions` attribute.
  TfRef<List<String>> get permissions =>
      TfRef.attribute<List<String>>(this, 'permissions');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
