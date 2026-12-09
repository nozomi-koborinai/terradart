// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_workers_for_platforms_dispatch_namespace`.
const Set<String> _cloudflareWorkersForPlatformsDispatchNamespaceSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_workers_for_platforms_dispatch_namespace`.
///
/// Accepted Permissions
///
/// - `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` -
/// `Workers Metadata Read-Only` - `Workers Namespace Admin` - `Workers Scripts
/// Read` - `Workers Scripts Write` - `Workers Tail Read`
final class CloudflareWorkersForPlatformsDispatchNamespace extends Resource {
  static const String tfType =
      'cloudflare_workers_for_platforms_dispatch_namespace';

  CloudflareWorkersForPlatformsDispatchNamespace(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? name,
    TfArg<bool>? trustedWorkers,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'name': ?name,
           'trusted_workers': ?trustedWorkers,
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _cloudflareWorkersForPlatformsDispatchNamespaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareWorkersForPlatformsDispatchNamespace>`.
  RefTo<CloudflareWorkersForPlatformsDispatchNamespace> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `script_count` attribute.
  TfRef<num> get scriptCount => TfRef.attribute<num>(this, 'script_count');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `trusted_workers` attribute.
  TfRef<bool> get trustedWorkers =>
      TfRef.attribute<bool>(this, 'trusted_workers');
}
