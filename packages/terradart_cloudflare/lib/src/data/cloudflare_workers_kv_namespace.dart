// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_workers_kv_namespace.dart';

/// Sensitive field paths for `cloudflare_workers_kv_namespace`.
const Set<String> _cloudflareWorkersKvNamespaceSensitive = <String>{};

/// Exactly one of `namespace_id`, `filter` on `data.cloudflare_workers_kv_namespace`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.namespaceId(...)`.
sealed class DataWorkersKvNamespaceLookup {
  const DataWorkersKvNamespaceLookup();

  /// Sets `namespace_id`.
  const factory DataWorkersKvNamespaceLookup.namespaceId(
    TfArg<String> namespaceId,
  ) = DataWorkersKvNamespaceLookupNamespaceId;

  /// Sets `filter`.
  const factory DataWorkersKvNamespaceLookup.filter(
    DataWorkersKvNamespaceFilter filter,
  ) = DataWorkersKvNamespaceLookupFilter;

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

/// The [DataWorkersKvNamespaceLookup.namespaceId] choice: sets `namespace_id`.
final class DataWorkersKvNamespaceLookupNamespaceId
    extends DataWorkersKvNamespaceLookup {
  const DataWorkersKvNamespaceLookupNamespaceId(this.namespaceId);

  final TfArg<String> namespaceId;

  @internal
  @override
  String get blockKey => 'namespace_id';

  @internal
  @override
  Map<String, Object?> encode() => {'namespace_id': namespaceId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'namespace_id': namespaceId};
}

/// The [DataWorkersKvNamespaceLookup.filter] choice: sets `filter`.
final class DataWorkersKvNamespaceLookupFilter
    extends DataWorkersKvNamespaceLookup {
  const DataWorkersKvNamespaceLookupFilter(this.filter);

  final DataWorkersKvNamespaceFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_workers_kv_namespace` (derived from provider schema).
@immutable
final class DataWorkersKvNamespaceFilter {
  const DataWorkersKvNamespaceFilter({this.direction, this.order});

  final DataWorkersKvNamespaceDirection? direction;

  final DataWorkersKvNamespaceOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataWorkersKvNamespaceDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataWorkersKvNamespaceDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataWorkersKvNamespaceDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataWorkersKvNamespaceDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataWorkersKvNamespaceDirection._(TfArgLiteral('asc'));
  static const desc = DataWorkersKvNamespaceDirection._(TfArgLiteral('desc'));

  static const List<DataWorkersKvNamespaceDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataWorkersKvNamespaceOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataWorkersKvNamespaceOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataWorkersKvNamespaceOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataWorkersKvNamespaceOrder.arg(TfArg<String> arg) : this._(arg);

  static const id = DataWorkersKvNamespaceOrder._(TfArgLiteral('id'));
  static const title = DataWorkersKvNamespaceOrder._(TfArgLiteral('title'));

  static const List<DataWorkersKvNamespaceOrder> values = [id, title];
}

/// Factory wrapper for `cloudflare_workers_kv_namespace`.
///
/// Accepted Permissions
///
/// - `Workers KV Storage Metadata Read` - `Workers KV Storage Read` - `Workers
/// KV Storage Write`
final class DataCloudflareWorkersKvNamespace extends Data {
  DataCloudflareWorkersKvNamespace(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataWorkersKvNamespaceLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_workers_kv_namespace';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersKvNamespaceSensitive;

  /// A reference to the `cloudflare_workers_kv_namespace` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersKvNamespace>`.
  RefTo<CloudflareWorkersKvNamespace> get ref =>
      refAs<CloudflareWorkersKvNamespace>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `mode` attribute.
  TfRef<String> get mode => TfRef.attribute<String>(this, 'mode');

  /// Reference to `supports_url_encoding` attribute.
  TfRef<bool> get supportsUrlEncoding =>
      TfRef.attribute<bool>(this, 'supports_url_encoding');

  /// Reference to `title` attribute.
  TfRef<String> get title => TfRef.attribute<String>(this, 'title');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');
}
