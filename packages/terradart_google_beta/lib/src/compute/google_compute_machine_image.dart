// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_google/terradart_google.dart'
    show GoogleComputeInstance, GoogleKmsCryptoKey, GoogleServiceAccount;

/// Sensitive field paths for `google_compute_machine_image`.
const Set<String> _googleComputeMachineImageSensitive = <String>{
  'machine_image_encryption_key.raw_key',
};

/// Typed helper for the `machine_image_encryption_key` block of
/// `google_compute_machine_image` (derived from provider schema).
@immutable
final class ComputeMachineImageEncryptionKey {
  const ComputeMachineImageEncryptionKey({
    this.kmsKeyName,
    this.kmsKeyServiceAccount,
    this.rawKey,
  });

  final RefTo<GoogleKmsCryptoKey>? kmsKeyName;

  final RefTo<GoogleServiceAccount>? kmsKeyServiceAccount;

  final Sensitive<String>? rawKey;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_name': ?kmsKeyName?.encodeAs('id').toTfJson(),
    'kms_key_service_account': ?kmsKeyServiceAccount
        ?.encodeAs('email')
        .toTfJson(),
    'raw_key': ?rawKey?.toTfJson(),
  };
}

/// Typed helper for the `params` block of
/// `google_compute_machine_image` (derived from provider schema).
@immutable
final class ComputeMachineImageParams {
  const ComputeMachineImageParams({this.resourceManagerTags});

  final TfArg<Map<String, String>>? resourceManagerTags;

  @internal
  Map<String, Object?> encode() => {
    'resource_manager_tags': ?resourceManagerTags?.toTfJson(),
  };
}

/// Factory wrapper for `google_compute_machine_image`.
///
/// Represents a Machine Image resource. Machine images store all the
/// configuration, metadata, permissions, and data from one or more disks
/// required to create a Virtual machine (VM) instance.
final class GoogleComputeMachineImage extends Resource {
  GoogleComputeMachineImage(
    super.localName, {
    TfArg<String>? deletionPolicy,
    TfArg<String>? description,
    TfArg<bool>? guestFlush,
    required TfArg<String> name,
    TfArg<String>? project,
    required RefTo<GoogleComputeInstance> sourceInstance,
    ComputeMachineImageEncryptionKey? machineImageEncryptionKey,
    ComputeMachineImageParams? params,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'description': ?description,
           'guest_flush': ?guestFlush,
           'name': name,
           'project': ?project,
           'source_instance': sourceInstance.encodeAs('self_link'),
           if (machineImageEncryptionKey != null)
             'machine_image_encryption_key': TfArg.literal(
               machineImageEncryptionKey.encode(),
             ),
           if (params != null) 'params': TfArg.literal(params.encode()),
         },
       );

  static const String tfType = 'google_compute_machine_image';

  @override
  Set<String> get sensitiveFields => _googleComputeMachineImageSensitive;

  @override
  String get defaultProvider => 'google-beta';

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeMachineImage>`.
  RefTo<GoogleComputeMachineImage> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `storage_locations` attribute.
  TfRef<List<String>> get storageLocations =>
      TfRef.attribute<List<String>>(this, 'storage_locations');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `guest_flush` attribute.
  TfRef<bool> get guestFlush => TfRef.attribute<bool>(this, 'guest_flush');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `source_instance` attribute.
  TfRef<String> get sourceInstance =>
      TfRef.attribute<String>(this, 'source_instance');
}
