// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_workers_kv_namespace.dart'
    show CloudflareWorkersKvNamespace;

/// Sensitive field paths for `cloudflare_workers_kv`.
const Set<String> _cloudflareWorkersKvSensitive = <String>{};

/// Factory wrapper for `cloudflare_workers_kv`.
///
/// Accepted Permissions
///
/// - `Workers KV Storage Read` - `Workers KV Storage Write`
final class CloudflareWorkersKv extends Resource {
  CloudflareWorkersKv(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<num>? expiration,
    TfArg<num>? expirationTtl,
    required TfArg<String> keyName,
    TfArg<String>? metadata,
    required RefTo<CloudflareWorkersKvNamespace> namespaceId,
    required TfArg<String> value,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'expiration': ?expiration,
           'expiration_ttl': ?expirationTtl,
           'key_name': keyName,
           'metadata': ?metadata,
           'namespace_id': namespaceId.encodeAs('id'),
           'value': value,
         },
       );

  static const String tfType = 'cloudflare_workers_kv';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersKvSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareWorkersKv>`.
  RefTo<CloudflareWorkersKv> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `expiration` attribute.
  TfRef<num> get expiration => TfRef.attribute<num>(this, 'expiration');

  /// Reference to `expiration_ttl` attribute.
  TfRef<num> get expirationTtl => TfRef.attribute<num>(this, 'expiration_ttl');

  /// Reference to `key_name` attribute.
  TfRef<String> get keyName => TfRef.attribute<String>(this, 'key_name');

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');
}
