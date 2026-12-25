// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../filestore/google_filestore_instance.dart'
    show GoogleFilestoreInstance;

/// Sensitive field paths for `google_filestore_snapshot`.
const Set<String> _googleFilestoreSnapshotSensitive = <String>{};

/// Factory wrapper for `google_filestore_snapshot`.
///
/// A Google Cloud Filestore snapshot.
///
/// Cloud Filestore snapshot — lightweight share snapshot.
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - [name]: snapshot ID (unique within the instance).
/// - [location]: region matching the source instance.
/// - [instance]: parent instance — `nfs.id`.
///
/// Example:
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final nfs = add(GoogleFilestoreInstance(
///   'nfs',
///   name: .literal('nfs'),
///   tier: FilestoreInstanceTier.basicHdd,
///   fileShares: FilestoreInstanceFileShares(
///     capacityGb: .literal(1024),
///     name: .literal('share'),
///   ),
///   networks: [
///     FilestoreInstanceNetworks(
///       modes: .literal([.modeIpv4]),
///       network: vpc.ref,
///     ),
///   ],
/// ));
/// GoogleFilestoreSnapshot(
///   'share_snap',
///   name: TfArg.literal('share-snap-1'),
///   location: TfArg.literal('asia-northeast1'),
///   instance: nfs.ref,
/// );
/// ```
final class GoogleFilestoreSnapshot extends Resource {
  GoogleFilestoreSnapshot(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required RefTo<GoogleFilestoreInstance> instance,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'location': location,
           'instance': instance.encodeAs('name'),
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_filestore_snapshot';

  @override
  Set<String> get sensitiveFields => _googleFilestoreSnapshotSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleFilestoreSnapshot>`.
  RefTo<GoogleFilestoreSnapshot> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `filesystem_used_bytes` attribute.
  TfRef<String> get filesystemUsedBytes =>
      TfRef.attribute<String>(this, 'filesystem_used_bytes');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
