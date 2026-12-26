// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_workers_kv.dart';
import '../workers/cloudflare_workers_kv_namespace.dart'
    show CloudflareWorkersKvNamespace;

/// Sensitive field paths for `cloudflare_workers_kv`.
const Set<String> _cloudflareWorkersKvSensitive = <String>{};

/// Factory wrapper for `cloudflare_workers_kv`.
///
/// Accepted Permissions
///
/// - `Workers KV Storage Read` - `Workers KV Storage Write`
final class DataCloudflareWorkersKv extends Data {
  DataCloudflareWorkersKv(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> keyName,
    required RefTo<CloudflareWorkersKvNamespace> namespaceId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'key_name': keyName,
           'namespace_id': namespaceId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_workers_kv';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersKvSensitive;

  /// A reference to the `cloudflare_workers_kv` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersKv>`.
  RefTo<CloudflareWorkersKv> get ref => refAs<CloudflareWorkersKv>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `key_name` attribute.
  TfRef<String> get keyName => TfRef.attribute<String>(this, 'key_name');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');
}
