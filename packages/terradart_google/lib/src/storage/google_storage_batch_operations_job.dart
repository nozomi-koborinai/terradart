// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../kms/google_kms_crypto_key.dart' show GoogleKmsCryptoKey;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_storage_batch_operations_job`.
const Set<String> _googleStorageBatchOperationsJobSensitive = <String>{};

/// Exactly one of `delete_object`, `put_metadata`, `rewrite_object`, `put_object_hold` on `google_storage_batch_operations_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.deleteObject(...)`.
sealed class StorageBatchOperationsJobOperation {
  const StorageBatchOperationsJobOperation();

  /// Sets `delete_object`.
  const factory StorageBatchOperationsJobOperation.deleteObject(
    StorageBatchOperationsJobDeleteObject deleteObject,
  ) = StorageBatchOperationsJobOperationDeleteObject;

  /// Sets `put_metadata`.
  const factory StorageBatchOperationsJobOperation.putMetadata(
    StorageBatchOperationsJobPutMetadata putMetadata,
  ) = StorageBatchOperationsJobOperationPutMetadata;

  /// Sets `rewrite_object`.
  const factory StorageBatchOperationsJobOperation.rewriteObject(
    StorageBatchOperationsJobRewriteObject rewriteObject,
  ) = StorageBatchOperationsJobOperationRewriteObject;

  /// Sets `put_object_hold`.
  const factory StorageBatchOperationsJobOperation.putObjectHold(
    StorageBatchOperationsJobPutObjectHold putObjectHold,
  ) = StorageBatchOperationsJobOperationPutObjectHold;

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

/// The [StorageBatchOperationsJobOperation.deleteObject] choice: sets `delete_object`.
final class StorageBatchOperationsJobOperationDeleteObject
    extends StorageBatchOperationsJobOperation {
  const StorageBatchOperationsJobOperationDeleteObject(this.deleteObject);

  final StorageBatchOperationsJobDeleteObject deleteObject;

  @internal
  @override
  String get blockKey => 'delete_object';

  @internal
  @override
  Map<String, Object?> encode() => {'delete_object': deleteObject.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'delete_object': TfArg.literal(deleteObject.encode()),
  };
}

/// The [StorageBatchOperationsJobOperation.putMetadata] choice: sets `put_metadata`.
final class StorageBatchOperationsJobOperationPutMetadata
    extends StorageBatchOperationsJobOperation {
  const StorageBatchOperationsJobOperationPutMetadata(this.putMetadata);

  final StorageBatchOperationsJobPutMetadata putMetadata;

  @internal
  @override
  String get blockKey => 'put_metadata';

  @internal
  @override
  Map<String, Object?> encode() => {'put_metadata': putMetadata.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'put_metadata': TfArg.literal(putMetadata.encode()),
  };
}

/// The [StorageBatchOperationsJobOperation.rewriteObject] choice: sets `rewrite_object`.
final class StorageBatchOperationsJobOperationRewriteObject
    extends StorageBatchOperationsJobOperation {
  const StorageBatchOperationsJobOperationRewriteObject(this.rewriteObject);

  final StorageBatchOperationsJobRewriteObject rewriteObject;

  @internal
  @override
  String get blockKey => 'rewrite_object';

  @internal
  @override
  Map<String, Object?> encode() => {'rewrite_object': rewriteObject.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'rewrite_object': TfArg.literal(rewriteObject.encode()),
  };
}

/// The [StorageBatchOperationsJobOperation.putObjectHold] choice: sets `put_object_hold`.
final class StorageBatchOperationsJobOperationPutObjectHold
    extends StorageBatchOperationsJobOperation {
  const StorageBatchOperationsJobOperationPutObjectHold(this.putObjectHold);

  final StorageBatchOperationsJobPutObjectHold putObjectHold;

  @internal
  @override
  String get blockKey => 'put_object_hold';

  @internal
  @override
  Map<String, Object?> encode() => {'put_object_hold': putObjectHold.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'put_object_hold': TfArg.literal(putObjectHold.encode()),
  };
}

/// Typed helper for the `bucket_list` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobBucketList {
  const StorageBatchOperationsJobBucketList({required this.buckets});

  final StorageBatchOperationsJobBuckets buckets;

  @internal
  Map<String, Object?> encode() => {'buckets': buckets.encode()};
}

/// Typed helper for the `bucket_list.buckets` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobBuckets {
  const StorageBatchOperationsJobBuckets({
    required this.bucket,
    required this.objects,
  });

  final RefTo<GoogleStorageBucket> bucket;

  final StorageBatchOperationsJobObjects objects;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('name').toTfJson(),
    ...objects.encode(),
  };
}

/// Exactly one of `prefix_list`, `manifest` on the `bucket_list.buckets` block of `google_storage_batch_operations_job`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.prefixList(...)`.
sealed class StorageBatchOperationsJobObjects {
  const StorageBatchOperationsJobObjects();

  /// Sets `prefix_list`.
  const factory StorageBatchOperationsJobObjects.prefixList(
    StorageBatchOperationsJobPrefixList prefixList,
  ) = StorageBatchOperationsJobObjectsPrefixList;

  /// Sets `manifest`.
  const factory StorageBatchOperationsJobObjects.manifest(
    StorageBatchOperationsJobManifest manifest,
  ) = StorageBatchOperationsJobObjectsManifest;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [StorageBatchOperationsJobObjects.prefixList] choice: sets `prefix_list`.
final class StorageBatchOperationsJobObjectsPrefixList
    extends StorageBatchOperationsJobObjects {
  const StorageBatchOperationsJobObjectsPrefixList(this.prefixList);

  final StorageBatchOperationsJobPrefixList prefixList;

  @internal
  @override
  String get blockKey => 'prefix_list';

  @internal
  @override
  Map<String, Object?> encode() => {'prefix_list': prefixList.encode()};
}

/// The [StorageBatchOperationsJobObjects.manifest] choice: sets `manifest`.
final class StorageBatchOperationsJobObjectsManifest
    extends StorageBatchOperationsJobObjects {
  const StorageBatchOperationsJobObjectsManifest(this.manifest);

  final StorageBatchOperationsJobManifest manifest;

  @internal
  @override
  String get blockKey => 'manifest';

  @internal
  @override
  Map<String, Object?> encode() => {'manifest': manifest.encode()};
}

/// Typed helper for the `bucket_list.buckets.manifest` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobManifest {
  const StorageBatchOperationsJobManifest({this.manifestLocation});

  final TfArg<String>? manifestLocation;

  @internal
  Map<String, Object?> encode() => {
    'manifest_location': ?manifestLocation?.toTfJson(),
  };
}

/// Typed helper for the `bucket_list.buckets.prefix_list` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobPrefixList {
  const StorageBatchOperationsJobPrefixList({this.includedObjectPrefixes});

  final TfArg<List<String>>? includedObjectPrefixes;

  @internal
  Map<String, Object?> encode() => {
    'included_object_prefixes': ?includedObjectPrefixes?.toTfJson(),
  };
}

/// Typed helper for the `delete_object` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobDeleteObject {
  const StorageBatchOperationsJobDeleteObject({
    required this.permanentObjectDeletionEnabled,
  });

  final TfArg<bool> permanentObjectDeletionEnabled;

  @internal
  Map<String, Object?> encode() => {
    'permanent_object_deletion_enabled': permanentObjectDeletionEnabled
        .toTfJson(),
  };
}

/// Typed helper for the `logging_config` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobLoggingConfig {
  const StorageBatchOperationsJobLoggingConfig({
    required this.logActionStates,
    required this.logActions,
  });

  final List<StorageBatchOperationsJobLogActionStates> logActionStates;

  final List<StorageBatchOperationsJobLogActions> logActions;

  @internal
  Map<String, Object?> encode() => {
    'log_action_states': logActionStates.toTfJson(),
    'log_actions': logActions.toTfJson(),
  };
}

/// `log_action_states` — derived from the provider schema description.
extension type const StorageBatchOperationsJobLogActionStates._(TfArg<String> _)
    implements TfArg<String> {
  StorageBatchOperationsJobLogActionStates.variable(String name)
    : this._(TfArg.variable(name));
  StorageBatchOperationsJobLogActionStates.expression(String template)
    : this._(TfArg.expression(template));
  const StorageBatchOperationsJobLogActionStates.arg(TfArg<String> arg)
    : this._(arg);
  StorageBatchOperationsJobLogActionStates.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const succeeded = StorageBatchOperationsJobLogActionStates._(
    TfArgLiteral('SUCCEEDED'),
  );
  static const failed = StorageBatchOperationsJobLogActionStates._(
    TfArgLiteral('FAILED'),
  );

  static const List<StorageBatchOperationsJobLogActionStates> values = [
    succeeded,
    failed,
  ];
}

/// `log_actions` — derived from the provider schema description.
extension type const StorageBatchOperationsJobLogActions._(TfArg<String> _)
    implements TfArg<String> {
  StorageBatchOperationsJobLogActions.variable(String name)
    : this._(TfArg.variable(name));
  StorageBatchOperationsJobLogActions.expression(String template)
    : this._(TfArg.expression(template));
  const StorageBatchOperationsJobLogActions.arg(TfArg<String> arg)
    : this._(arg);
  StorageBatchOperationsJobLogActions.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const transform = StorageBatchOperationsJobLogActions._(
    TfArgLiteral('TRANSFORM'),
  );

  static const List<StorageBatchOperationsJobLogActions> values = [transform];
}

/// Typed helper for the `put_metadata` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobPutMetadata {
  const StorageBatchOperationsJobPutMetadata({
    this.cacheControl,
    this.contentDisposition,
    this.contentEncoding,
    this.contentLanguage,
    this.contentType,
    this.customMetadata,
    this.customTime,
  });

  final TfArg<String>? cacheControl;

  final TfArg<String>? contentDisposition;

  final TfArg<String>? contentEncoding;

  final TfArg<String>? contentLanguage;

  final TfArg<String>? contentType;

  final TfArg<Map<String, String>>? customMetadata;

  final TfArg<String>? customTime;

  @internal
  Map<String, Object?> encode() => {
    'cache_control': ?cacheControl?.toTfJson(),
    'content_disposition': ?contentDisposition?.toTfJson(),
    'content_encoding': ?contentEncoding?.toTfJson(),
    'content_language': ?contentLanguage?.toTfJson(),
    'content_type': ?contentType?.toTfJson(),
    'custom_metadata': ?customMetadata?.toTfJson(),
    'custom_time': ?customTime?.toTfJson(),
  };
}

/// Typed helper for the `put_object_hold` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobPutObjectHold {
  const StorageBatchOperationsJobPutObjectHold({
    this.eventBasedHold,
    this.temporaryHold,
  });

  final StorageBatchOperationsJobEventBasedHold? eventBasedHold;

  final StorageBatchOperationsJobTemporaryHold? temporaryHold;

  @internal
  Map<String, Object?> encode() => {
    'event_based_hold': ?eventBasedHold?.toTfJson(),
    'temporary_hold': ?temporaryHold?.toTfJson(),
  };
}

/// `event_based_hold` — derived from the provider schema description.
extension type const StorageBatchOperationsJobEventBasedHold._(TfArg<String> _)
    implements TfArg<String> {
  StorageBatchOperationsJobEventBasedHold.variable(String name)
    : this._(TfArg.variable(name));
  StorageBatchOperationsJobEventBasedHold.expression(String template)
    : this._(TfArg.expression(template));
  const StorageBatchOperationsJobEventBasedHold.arg(TfArg<String> arg)
    : this._(arg);

  static const set = StorageBatchOperationsJobEventBasedHold._(
    TfArgLiteral('SET'),
  );
  static const unset = StorageBatchOperationsJobEventBasedHold._(
    TfArgLiteral('UNSET'),
  );

  static const List<StorageBatchOperationsJobEventBasedHold> values = [
    set,
    unset,
  ];
}

/// `temporary_hold` — derived from the provider schema description.
extension type const StorageBatchOperationsJobTemporaryHold._(TfArg<String> _)
    implements TfArg<String> {
  StorageBatchOperationsJobTemporaryHold.variable(String name)
    : this._(TfArg.variable(name));
  StorageBatchOperationsJobTemporaryHold.expression(String template)
    : this._(TfArg.expression(template));
  const StorageBatchOperationsJobTemporaryHold.arg(TfArg<String> arg)
    : this._(arg);

  static const set = StorageBatchOperationsJobTemporaryHold._(
    TfArgLiteral('SET'),
  );
  static const unset = StorageBatchOperationsJobTemporaryHold._(
    TfArgLiteral('UNSET'),
  );

  static const List<StorageBatchOperationsJobTemporaryHold> values = [
    set,
    unset,
  ];
}

/// Typed helper for the `rewrite_object` block of
/// `google_storage_batch_operations_job` (derived from provider schema).
@immutable
final class StorageBatchOperationsJobRewriteObject {
  const StorageBatchOperationsJobRewriteObject({required this.kmsKey});

  final RefTo<GoogleKmsCryptoKey> kmsKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key': kmsKey.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_storage_batch_operations_job`.
///
/// Storage Batch Operations (SBO) is a Cloud Storage management feature that
/// offers a seamless experience to perform single batch operations on millions
/// of GCS objects in a serverless manner.
///
/// Storage Batch Operations **job** — one serverless batch transform over
/// objects in a bucket (metadata update, hold, rewrite/KMS, or delete).
/// Provide exactly one [operation] variant.
///
/// Jobs are create-once configuration; set [deleteProtection] to `false` in
/// smoke stacks so Terraform can destroy the job record. Enable
/// `storagebatchoperations.googleapis.com` before apply.
///
/// Example (stamp custom metadata on a prefix):
/// ```dart
/// final assets = add(GoogleStorageBucket(
///   'assets',
///   name: .literal('assets'),
///   location: .literal('US'),
/// ));
/// GoogleStorageBatchOperationsJob(
///   'stamp_meta',
///   jobId: .literal('stamp-meta'),
///   deleteProtection: .literal(false),
///   bucketList: StorageBatchOperationsJobBucketList(
///     buckets: .new(
///       bucket: assets.ref,
///       objects: .prefixList(
///         .new(
///           includedObjectPrefixes: .literal(['config/']),
///         ),
///       ),
///     ),
///   ),
///   operation: .putMetadata(
///     .new(
///       customMetadata: .literal({'managed-by': 'terradart'}),
///     ),
///   ),
/// );
/// ```
final class GoogleStorageBatchOperationsJob extends Resource {
  GoogleStorageBatchOperationsJob(
    super.localName, {
    TfArg<String>? jobId,
    required StorageBatchOperationsJobBucketList bucketList,
    required StorageBatchOperationsJobOperation operation,
    StorageBatchOperationsJobLoggingConfig? loggingConfig,
    TfArg<String>? description,
    TfArg<bool>? deleteProtection,
    TfArg<bool>? dryRun,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'job_id': ?jobId,
           'bucket_list': TfArg.literal(bucketList.encode()),
           if (loggingConfig != null)
             'logging_config': TfArg.literal(loggingConfig.encode()),
           'description': ?description,
           'delete_protection': ?deleteProtection,
           'dry_run': ?dryRun,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           ...operation.argMap,
         },
       );

  static const String tfType = 'google_storage_batch_operations_job';

  @override
  Set<String> get sensitiveFields => _googleStorageBatchOperationsJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleStorageBatchOperationsJob>`.
  RefTo<GoogleStorageBatchOperationsJob> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `complete_time` attribute.
  TfRef<String> get completeTime =>
      TfRef.attribute<String>(this, 'complete_time');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `schedule_time` attribute.
  TfRef<String> get scheduleTime =>
      TfRef.attribute<String>(this, 'schedule_time');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `delete_protection` attribute.
  TfRef<bool> get deleteProtection =>
      TfRef.attribute<bool>(this, 'delete_protection');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `dry_run` attribute.
  TfRef<bool> get dryRun => TfRef.attribute<bool>(this, 'dry_run');

  /// Reference to `job_id` attribute.
  TfRef<String> get jobId => TfRef.attribute<String>(this, 'job_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
