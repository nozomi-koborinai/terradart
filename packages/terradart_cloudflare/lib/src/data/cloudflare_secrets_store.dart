// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../secrets/cloudflare_secrets_store.dart';

/// Sensitive field paths for `cloudflare_secrets_store`.
const Set<String> _cloudflareSecretsStoreSensitive = <String>{};

/// Exactly one of `store_id`, `filter` on `data.cloudflare_secrets_store`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.storeId(...)`.
sealed class DataSecretsStoreLookup {
  const DataSecretsStoreLookup();

  /// Sets `store_id`.
  const factory DataSecretsStoreLookup.storeId(TfArg<String> storeId) =
      DataSecretsStoreLookupStoreId;

  /// Sets `filter`.
  const factory DataSecretsStoreLookup.filter(DataSecretsStoreFilter filter) =
      DataSecretsStoreLookupFilter;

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

/// The [DataSecretsStoreLookup.storeId] choice: sets `store_id`.
final class DataSecretsStoreLookupStoreId extends DataSecretsStoreLookup {
  const DataSecretsStoreLookupStoreId(this.storeId);

  final TfArg<String> storeId;

  @internal
  @override
  String get blockKey => 'store_id';

  @internal
  @override
  Map<String, Object?> encode() => {'store_id': storeId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'store_id': storeId};
}

/// The [DataSecretsStoreLookup.filter] choice: sets `filter`.
final class DataSecretsStoreLookupFilter extends DataSecretsStoreLookup {
  const DataSecretsStoreLookupFilter(this.filter);

  final DataSecretsStoreFilter filter;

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
/// `cloudflare_secrets_store` (derived from provider schema).
@immutable
final class DataSecretsStoreFilter {
  const DataSecretsStoreFilter({this.direction, this.order});

  final DataSecretsStoreDirection? direction;

  final DataSecretsStoreOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataSecretsStoreDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataSecretsStoreDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataSecretsStoreDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataSecretsStoreDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataSecretsStoreDirection._(TfArgLiteral('asc'));
  static const desc = DataSecretsStoreDirection._(TfArgLiteral('desc'));

  static const List<DataSecretsStoreDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataSecretsStoreOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataSecretsStoreOrder.variable(String name) : this._(TfArg.variable(name));
  DataSecretsStoreOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataSecretsStoreOrder.arg(TfArg<String> arg) : this._(arg);

  static const name = DataSecretsStoreOrder._(TfArgLiteral('name'));
  static const created = DataSecretsStoreOrder._(TfArgLiteral('created'));
  static const modified = DataSecretsStoreOrder._(TfArgLiteral('modified'));

  static const List<DataSecretsStoreOrder> values = [name, created, modified];
}

/// Factory wrapper for `cloudflare_secrets_store`.
///
/// Accepted Permissions
///
/// - `Secrets Store Read` - `Secrets Store Write`
final class DataCloudflareSecretsStore extends Data {
  DataCloudflareSecretsStore(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataSecretsStoreLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_secrets_store';

  @override
  Set<String> get sensitiveFields => _cloudflareSecretsStoreSensitive;

  /// A reference to the `cloudflare_secrets_store` this data source reads, for
  /// arguments typed `RefTo<CloudflareSecretsStore>`.
  RefTo<CloudflareSecretsStore> get ref => refAs<CloudflareSecretsStore>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `store_id` attribute.
  TfRef<String> get storeId => TfRef.attribute<String>(this, 'store_id');
}
