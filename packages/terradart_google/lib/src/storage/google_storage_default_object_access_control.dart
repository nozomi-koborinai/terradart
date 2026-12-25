// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_storage_default_object_access_control`.
const Set<String> _googleStorageDefaultObjectAccessControlSensitive =
    <String>{};

/// Storage Default Object Access Control enum for `role`.
extension type const StorageDefaultObjectAccessControlRole._(TfArg<String> _)
    implements TfArg<String> {
  StorageDefaultObjectAccessControlRole.variable(String name)
    : this._(TfArg.variable(name));
  StorageDefaultObjectAccessControlRole.expression(String template)
    : this._(TfArg.expression(template));
  const StorageDefaultObjectAccessControlRole.arg(TfArg<String> arg)
    : this._(arg);

  static const owner = StorageDefaultObjectAccessControlRole._(
    TfArgLiteral('OWNER'),
  );
  static const reader = StorageDefaultObjectAccessControlRole._(
    TfArgLiteral('READER'),
  );

  static const List<StorageDefaultObjectAccessControlRole> values = [
    owner,
    reader,
  ];
}

/// Factory wrapper for `google_storage_default_object_access_control`.
///
/// The DefaultObjectAccessControls resources represent the Access Control Lists
/// (ACLs) applied to a new object within a Google Cloud Storage bucket when no
/// ACL was provided for that object. ACLs let you specify who has access to
/// your bucket contents and to what extent.
///
/// There are two roles that can be assigned to an entity:
///
/// READERs can get an object, though the acl property will not be revealed.
/// OWNERs are READERs, and they can get the acl property, update an object, and
/// call all objectAccessControls methods on the object. The owner of an object
/// is always an OWNER. For more information, see Access Control, with the
/// caveat that this API uses READER and OWNER instead of READ and FULL_CONTROL.
///
/// Default **object ACL** applied to new objects in a bucket. Requires
/// uniform bucket-level access **disabled**. Prefer IAM on modern buckets.
///
/// Example:
/// ```dart
/// final legacy = add(GoogleStorageBucket(
///   'legacy',
///   name: .literal('legacy-bucket'),
///   location: .literal('US'),
/// ));
/// GoogleStorageDefaultObjectAccessControl(
///   'default_reader',
///   bucket: legacy.ref,
///   entity: .literal('allAuthenticatedUsers'),
///   role: StorageDefaultObjectAccessControlRole.reader,
/// );
/// ```
final class GoogleStorageDefaultObjectAccessControl extends Resource {
  GoogleStorageDefaultObjectAccessControl(
    super.localName, {
    required RefTo<GoogleStorageBucket> bucket,
    required TfArg<String> entity,
    required StorageDefaultObjectAccessControlRole role,
    TfArg<String>? object,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bucket': bucket.encodeAs('name'),
           'entity': entity,
           'role': role,
           'object': ?object,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_storage_default_object_access_control';

  @override
  Set<String> get sensitiveFields =>
      _googleStorageDefaultObjectAccessControlSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleStorageDefaultObjectAccessControl>`.
  RefTo<GoogleStorageDefaultObjectAccessControl> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `entity_id` attribute.
  TfRef<String> get entityId => TfRef.attribute<String>(this, 'entity_id');

  /// Reference to `generation` attribute.
  TfRef<num> get generation => TfRef.attribute<num>(this, 'generation');

  /// Reference to `project_team` attribute.
  TfRef<List<Map<String, Object?>>> get projectTeam =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'project_team');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `entity` attribute.
  TfRef<String> get entity => TfRef.attribute<String>(this, 'entity');

  /// Reference to `object` attribute.
  TfRef<String> get object => TfRef.attribute<String>(this, 'object');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');
}
