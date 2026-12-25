// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../filestore/google_filestore_instance.dart'
    show GoogleFilestoreInstance;
import '../netapp/google_netapp_volume.dart' show GoogleNetappVolume;

/// Sensitive field paths for `google_vmwareengine_datastore`.
const Set<String> _googleVmwareengineDatastoreSensitive = <String>{};

/// Typed helper for the `nfs_datastore` block of
/// `google_vmwareengine_datastore` (derived from provider schema).
@immutable
final class VmwareengineDatastoreNfsDatastore {
  const VmwareengineDatastoreNfsDatastore({
    this.googleFileService,
    this.thirdPartyFileService,
  });

  final VmwareengineDatastoreGoogleFileService? googleFileService;

  final VmwareengineDatastoreThirdPartyFileService? thirdPartyFileService;

  @internal
  Map<String, Object?> encode() => {
    'google_file_service': ?googleFileService?.encode(),
    'third_party_file_service': ?thirdPartyFileService?.encode(),
  };
}

/// Typed helper for the `nfs_datastore.google_file_service` block of
/// `google_vmwareengine_datastore` (derived from provider schema).
@immutable
final class VmwareengineDatastoreGoogleFileService {
  const VmwareengineDatastoreGoogleFileService({
    this.filestoreInstance,
    this.netappVolume,
  });

  final RefTo<GoogleFilestoreInstance>? filestoreInstance;

  final RefTo<GoogleNetappVolume>? netappVolume;

  @internal
  Map<String, Object?> encode() => {
    'filestore_instance': ?filestoreInstance?.encodeAs('id').toTfJson(),
    'netapp_volume': ?netappVolume?.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `nfs_datastore.third_party_file_service` block of
/// `google_vmwareengine_datastore` (derived from provider schema).
@immutable
final class VmwareengineDatastoreThirdPartyFileService {
  const VmwareengineDatastoreThirdPartyFileService({
    required this.fileShare,
    required this.network,
    required this.servers,
  });

  final TfArg<String> fileShare;

  final RefTo<GoogleComputeNetwork> network;

  final TfArg<List<String>> servers;

  @internal
  Map<String, Object?> encode() => {
    'file_share': fileShare.toTfJson(),
    'network': network.encodeAs('id').toTfJson(),
    'servers': servers.toTfJson(),
  };
}

/// Factory wrapper for `google_vmwareengine_datastore`.
///
/// A datastore resource that can be mounted on a VMware Engine cluster.
///
/// ~> **Note:** To mount a datastore on a VMware Engine cluster, configure the
/// `datastore_mount_config` block within the `google_vmwareengine_cluster`
/// resource. A datastore cannot be mounted directly using the
/// `google_vmwareengine_datastore` resource.
///
/// If you are mounting a datastore that was already created outside of
/// Terraform (or in a separate Terraform configuration), reference it directly
/// by its full resource URI in the `datastore_mount_config.datastore` field
/// inside the cluster resource: ```terraform datastore_mount_config { datastore
/// = "projects/PROJECT_ID/locations/LOCATION/datastores/DATASTORE_ID"
/// datastore_network { # ... } } ```
///
/// Google Cloud VMware Engine **datastore** — NFS datastore backed by
/// Filestore / NetApp / third-party file service, attachable to clusters.
///
/// **Cost / apply:** No dedicated datastore SKU on VMware Engine
/// `C079-64FE-9109` after MCP lookup; underlying Filestore/NetApp capacity
/// and never_apply private-cloud node hours (e.g. SKU `00C9-4870-5751`
/// **$15.11/h**) dominate. Debt-only — **never** wire into apply-smoke.
///
/// Enable `vmwareengine.googleapis.com` via [GoogleProjectService] before
/// apply. [nfsDatastore] is required.
final class GoogleVmwareengineDatastore extends Resource {
  GoogleVmwareengineDatastore(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required VmwareengineDatastoreNfsDatastore nfsDatastore,
    TfArg<String>? description,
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
           'nfs_datastore': TfArg.literal(nfsDatastore.encode()),
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_vmwareengine_datastore';

  @override
  Set<String> get sensitiveFields => _googleVmwareengineDatastoreSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVmwareengineDatastore>`.
  RefTo<GoogleVmwareengineDatastore> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `clusters` attribute.
  TfRef<List<String>> get clusters =>
      TfRef.attribute<List<String>>(this, 'clusters');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
