// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;
import '../storage/appwrite_storage_bucket.dart' show AppwriteStorageBucket;
import '../storage/appwrite_storage_file.dart' show AppwriteStorageFile;

/// Sensitive field paths for `appwrite_storage_file_token`.
const Set<String> _appwriteStorageFileTokenSensitive = <String>{'secret'};

/// Factory wrapper for `appwrite_storage_file_token`.
///
/// Manages a token for a file in an Appwrite storage bucket. Anyone holding the
/// token's secret can view or download the file, whatever the bucket's and
/// file's permissions say.
///
/// The token in [secret] is stored in Terraform state.
final class AppwriteStorageFileToken extends Resource {
  AppwriteStorageFileToken(
    super.localName, {
    required RefTo<AppwriteStorageBucket> bucketId,
    required RefTo<AppwriteStorageFile> fileId,
    TfArg<String>? expire,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket_id': bucketId.encodeAs('id'),
           'file_id': fileId.encodeAs('id'),
           'expire': ?expire,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_storage_file_token';

  @override
  Set<String> get sensitiveFields => _appwriteStorageFileTokenSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteStorageFileToken>`.
  RefTo<AppwriteStorageFileToken> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `accessed_at` attribute.
  TfRef<String> get accessedAt => TfRef.attribute<String>(this, 'accessed_at');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `bucket_id` attribute.
  TfRef<String> get bucketId => TfRef.attribute<String>(this, 'bucket_id');

  /// Reference to `expire` attribute.
  TfRef<String> get expire => TfRef.attribute<String>(this, 'expire');

  /// Reference to `file_id` attribute.
  TfRef<String> get fileId => TfRef.attribute<String>(this, 'file_id');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');
}
