// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../firestore/google_firestore_database.dart'
    show GoogleFirestoreDatabase;

/// Sensitive field paths for `google_firestore_document`.
const Set<String> _googleFirestoreDocumentSensitive = <String>{};

/// Factory wrapper for `google_firestore_document`.
///
/// In Cloud Firestore, the unit of storage is the document. A document is a
/// lightweight record that contains fields, which map to values. Each document
/// is identified by a name.
///
/// Manages a single document in a Cloud Firestore collection as an
/// Infrastructure-as-Code resource. Intended for **small fixed
/// master-data sets** (feature flags, pricing tiers, lookup tables,
/// regional config) where reproducibility-via-IaC outweighs the
/// drift risk of app-side writes.
///
/// **For production-scale datasets (1000s of documents, frequent
/// app-side writes) prefer a separate seed script using the Firebase
/// Admin SDK** — IaC ownership of frequently-modified collections
/// causes Terraform state to diverge from Firestore reality.
///
/// The `fields` argument expects a JSON-encoded string in Firestore's
/// type-discriminated wire format. Use [FirestoreFields.encode] to
/// build it from a Dart map:
///
/// ```dart
/// final db = add(GoogleFirestoreDatabase(
///   'db',
///   name: .literal('(default)'),
///   locationId: .literal('us-central1'),
///   type: FirestoreDatabaseType.firestoreNative,
/// ));
/// final flag = GoogleFirestoreDocument(
///   'dark_mode',
///   collection: TfArg.literal('feature_flags'),
///   documentId: TfArg.literal('dark_mode'),
///   fields: FirestoreFields.encode({
///     'enabled': true,
///     'rollout_pct': 100,
///   }),
///   dependsOn: [db],
/// );
/// ```
///
/// Required identity:
/// - [localName]: Terraform local name (address segment after
///   `google_firestore_document.`).
/// - `collection`: collection path relative to the database root, e.g.
///   `'feature_flags'` or `'users/u1/messages'` (deeper paths must
///   contain an odd number of segments — collection paths alternate
///   collection / document IDs).
/// - `documentId`: the document's client-assigned ID (string).
/// - `fields`: JSON-encoded Firestore wire format. Use
///   [FirestoreFields.encode].
///
/// Optional:
/// - `database`: Firestore database ID. Defaults to `'(default)'`.
/// - `project`: GCP project. Defaults to the provider's project.
final class GoogleFirestoreDocument extends Resource {
  GoogleFirestoreDocument(
    super.localName, {
    required TfArg<String> collection,
    required TfArg<String> documentId,
    required TfArg<String> fields,
    RefTo<GoogleFirestoreDatabase>? database,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'collection': collection,
           'document_id': documentId,
           'fields': fields,
           'database': ?database?.encodeAs('name'),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_firestore_document';

  @override
  Set<String> get sensitiveFields => _googleFirestoreDocumentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleFirestoreDocument>`.
  RefTo<GoogleFirestoreDocument> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `path` attribute.
  TfRef<String> get path => TfRef.attribute<String>(this, 'path');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `collection` attribute.
  TfRef<String> get collection => TfRef.attribute<String>(this, 'collection');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `document_id` attribute.
  TfRef<String> get documentId => TfRef.attribute<String>(this, 'document_id');

  /// Reference to `fields` attribute.
  TfRef<String> get fields => TfRef.attribute<String>(this, 'fields');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
