// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_secret_version.dart'
    show GoogleSecretManagerSecretVersion;

/// Sensitive field paths for `google_network_services_edge_cache_keyset`.
const Set<String> _googleNetworkServicesEdgeCacheKeysetSensitive = <String>{
  'public_key.value',
};

/// Typed helper for the `public_key` block of
/// `google_network_services_edge_cache_keyset` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheKeysetPublicKey {
  const NetworkServicesEdgeCacheKeysetPublicKey({
    required this.id,
    this.managed,
    this.value,
  });

  final TfArg<String> id;

  final TfArg<bool>? managed;

  final Sensitive<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'managed': ?managed?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `validation_shared_keys` block of
/// `google_network_services_edge_cache_keyset` (derived from provider schema).
@immutable
final class NetworkServicesEdgeCacheKeysetValidationSharedKeys {
  const NetworkServicesEdgeCacheKeysetValidationSharedKeys({
    required this.secretVersion,
  });

  final RefTo<GoogleSecretManagerSecretVersion> secretVersion;

  @internal
  Map<String, Object?> encode() => {
    'secret_version': secretVersion.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `google_network_services_edge_cache_keyset`.
///
/// EdgeCacheKeyset represents a collection of public keys used for validating
/// signed requests.
///
/// Media CDN **Edge Cache keyset** — public / shared keys for signed
/// requests on an Edge Cache service.
///
/// **Cost / apply:** gcp-cost: Networking `E505-1604-58F8` Media CDN Capacity
/// Reservation per Tbps North America SKU `7393-8C37-77E1` **$20,000/mo**
/// (plus Edge Cache Data Transfer North America `E2B8-D4FA-6E05`
/// **$0.02/GiBy**). billing-behavior: keysets are part of the Media CDN Edge
/// Cache data plane; working stacks can accrue high egress and this product
/// family includes existence-billed Tbps capacity reservations. **Never**
/// wire into apply-smoke.
///
/// Enable `networkservices.googleapis.com` before apply.
final class GoogleNetworkServicesEdgeCacheKeyset extends Resource {
  GoogleNetworkServicesEdgeCacheKeyset(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? description,
    List<NetworkServicesEdgeCacheKeysetPublicKey>? publicKey,
    List<NetworkServicesEdgeCacheKeysetValidationSharedKeys>?
    validationSharedKeys,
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
           'description': ?description,
           if (publicKey != null)
             'public_key': TfArg.literal([
               for (final e in publicKey) e.encode(),
             ]),
           if (validationSharedKeys != null)
             'validation_shared_keys': TfArg.literal([
               for (final e in validationSharedKeys) e.encode(),
             ]),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_services_edge_cache_keyset';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesEdgeCacheKeysetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesEdgeCacheKeyset>`.
  RefTo<GoogleNetworkServicesEdgeCacheKeyset> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
