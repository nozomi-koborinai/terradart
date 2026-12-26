// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../secrets/cloudflare_secrets_store.dart' show CloudflareSecretsStore;
import '../secrets/cloudflare_secrets_store_secret.dart';

/// Sensitive field paths for `cloudflare_secrets_store_secret`.
const Set<String> _cloudflareSecretsStoreSecretSensitive = <String>{};

/// Exactly one of `secret_id`, `filter` on `data.cloudflare_secrets_store_secret`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.secretId(...)`.
sealed class DataSecretsStoreSecretLookup {
  const DataSecretsStoreSecretLookup();

  /// Sets `secret_id`.
  const factory DataSecretsStoreSecretLookup.secretId(TfArg<String> secretId) =
      DataSecretsStoreSecretLookupSecretId;

  /// Sets `filter`.
  const factory DataSecretsStoreSecretLookup.filter(
    DataSecretsStoreSecretFilter filter,
  ) = DataSecretsStoreSecretLookupFilter;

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

/// The [DataSecretsStoreSecretLookup.secretId] choice: sets `secret_id`.
final class DataSecretsStoreSecretLookupSecretId
    extends DataSecretsStoreSecretLookup {
  const DataSecretsStoreSecretLookupSecretId(this.secretId);

  final TfArg<String> secretId;

  @internal
  @override
  String get blockKey => 'secret_id';

  @internal
  @override
  Map<String, Object?> encode() => {'secret_id': secretId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'secret_id': secretId};
}

/// The [DataSecretsStoreSecretLookup.filter] choice: sets `filter`.
final class DataSecretsStoreSecretLookupFilter
    extends DataSecretsStoreSecretLookup {
  const DataSecretsStoreSecretLookupFilter(this.filter);

  final DataSecretsStoreSecretFilter filter;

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
/// `cloudflare_secrets_store_secret` (derived from provider schema).
@immutable
final class DataSecretsStoreSecretFilter {
  const DataSecretsStoreSecretFilter({
    this.direction,
    this.order,
    this.scopes,
    this.search,
  });

  final DataSecretsStoreSecretDirection? direction;

  final DataSecretsStoreSecretOrder? order;

  final List<DataSecretsStoreSecretFilterScopes>? scopes;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
    'scopes': ?scopes?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataSecretsStoreSecretDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataSecretsStoreSecretDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataSecretsStoreSecretDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataSecretsStoreSecretDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataSecretsStoreSecretDirection._(TfArgLiteral('asc'));
  static const desc = DataSecretsStoreSecretDirection._(TfArgLiteral('desc'));

  static const List<DataSecretsStoreSecretDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataSecretsStoreSecretOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataSecretsStoreSecretOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataSecretsStoreSecretOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataSecretsStoreSecretOrder.arg(TfArg<String> arg) : this._(arg);

  static const name = DataSecretsStoreSecretOrder._(TfArgLiteral('name'));
  static const comment = DataSecretsStoreSecretOrder._(TfArgLiteral('comment'));
  static const created = DataSecretsStoreSecretOrder._(TfArgLiteral('created'));
  static const modified = DataSecretsStoreSecretOrder._(
    TfArgLiteral('modified'),
  );
  static const status = DataSecretsStoreSecretOrder._(TfArgLiteral('status'));

  static const List<DataSecretsStoreSecretOrder> values = [
    name,
    comment,
    created,
    modified,
    status,
  ];
}

/// `scopes` — derived from the provider schema description.
extension type const DataSecretsStoreSecretFilterScopes._(TfArg<String> _)
    implements TfArg<String> {
  DataSecretsStoreSecretFilterScopes.variable(String name)
    : this._(TfArg.variable(name));
  DataSecretsStoreSecretFilterScopes.expression(String template)
    : this._(TfArg.expression(template));
  const DataSecretsStoreSecretFilterScopes.arg(TfArg<String> arg) : this._(arg);
  DataSecretsStoreSecretFilterScopes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const workers = DataSecretsStoreSecretFilterScopes._(
    TfArgLiteral('workers'),
  );
  static const aiGateway = DataSecretsStoreSecretFilterScopes._(
    TfArgLiteral('ai_gateway'),
  );
  static const dex = DataSecretsStoreSecretFilterScopes._(TfArgLiteral('dex'));
  static const access = DataSecretsStoreSecretFilterScopes._(
    TfArgLiteral('access'),
  );
  static const containers = DataSecretsStoreSecretFilterScopes._(
    TfArgLiteral('containers'),
  );
  static const websearch = DataSecretsStoreSecretFilterScopes._(
    TfArgLiteral('websearch'),
  );
  static const agents = DataSecretsStoreSecretFilterScopes._(
    TfArgLiteral('agents'),
  );

  static const List<DataSecretsStoreSecretFilterScopes> values = [
    workers,
    aiGateway,
    dex,
    access,
    containers,
    websearch,
    agents,
  ];
}

/// Factory wrapper for `cloudflare_secrets_store_secret`.
///
/// Accepted Permissions
///
/// - `Secrets Store Read` - `Secrets Store Write`
final class DataCloudflareSecretsStoreSecret extends Data {
  DataCloudflareSecretsStoreSecret(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataSecretsStoreSecretLookup lookup,
    required RefTo<CloudflareSecretsStore> storeId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           ...lookup.argMap,
           'store_id': storeId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_secrets_store_secret';

  @override
  Set<String> get sensitiveFields => _cloudflareSecretsStoreSecretSensitive;

  /// A reference to the `cloudflare_secrets_store_secret` this data source reads, for
  /// arguments typed `RefTo<CloudflareSecretsStoreSecret>`.
  RefTo<CloudflareSecretsStoreSecret> get ref =>
      refAs<CloudflareSecretsStoreSecret>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `scopes` attribute.
  TfRef<List<String>> get scopes =>
      TfRef.attribute<List<String>>(this, 'scopes');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');

  /// Reference to `store_id` attribute.
  TfRef<String> get storeId => TfRef.attribute<String>(this, 'store_id');
}
