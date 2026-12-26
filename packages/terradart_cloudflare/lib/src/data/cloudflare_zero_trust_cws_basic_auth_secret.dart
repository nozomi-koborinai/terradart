// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_basic_auth_credential.dart'
    show CloudflareZeroTrustCwsBasicAuthCredential;
import '../zero_trust/cloudflare_zero_trust_cws_basic_auth_secret.dart';

/// Sensitive field paths for `cloudflare_zero_trust_cws_basic_auth_secret`.
const Set<String> _cloudflareZeroTrustCwsBasicAuthSecretSensitive = <String>{};

/// Exactly one of `secret_id`, `filter` on `data.cloudflare_zero_trust_cws_basic_auth_secret`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.secretId(...)`.
sealed class DataZeroTrustCwsBasicAuthSecretLookup {
  const DataZeroTrustCwsBasicAuthSecretLookup();

  /// Sets `secret_id`.
  const factory DataZeroTrustCwsBasicAuthSecretLookup.secretId(
    TfArg<String> secretId,
  ) = DataZeroTrustCwsBasicAuthSecretLookupSecretId;

  /// Sets `filter`.
  const factory DataZeroTrustCwsBasicAuthSecretLookup.filter(
    DataZeroTrustCwsBasicAuthSecretFilter filter,
  ) = DataZeroTrustCwsBasicAuthSecretLookupFilter;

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

/// The [DataZeroTrustCwsBasicAuthSecretLookup.secretId] choice: sets `secret_id`.
final class DataZeroTrustCwsBasicAuthSecretLookupSecretId
    extends DataZeroTrustCwsBasicAuthSecretLookup {
  const DataZeroTrustCwsBasicAuthSecretLookupSecretId(this.secretId);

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

/// The [DataZeroTrustCwsBasicAuthSecretLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsBasicAuthSecretLookupFilter
    extends DataZeroTrustCwsBasicAuthSecretLookup {
  const DataZeroTrustCwsBasicAuthSecretLookupFilter(this.filter);

  final DataZeroTrustCwsBasicAuthSecretFilter filter;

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
/// `cloudflare_zero_trust_cws_basic_auth_secret` (derived from provider schema).
@immutable
final class DataZeroTrustCwsBasicAuthSecretFilter {
  const DataZeroTrustCwsBasicAuthSecretFilter({this.direction, this.order});

  final DataZeroTrustCwsBasicAuthSecretDirection? direction;

  final DataZeroTrustCwsBasicAuthSecretOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsBasicAuthSecretDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsBasicAuthSecretDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsBasicAuthSecretDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsBasicAuthSecretDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCwsBasicAuthSecretDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCwsBasicAuthSecretDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsBasicAuthSecretDirection> values = [
    asc,
    desc,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsBasicAuthSecretOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsBasicAuthSecretOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsBasicAuthSecretOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsBasicAuthSecretOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const createdAt = DataZeroTrustCwsBasicAuthSecretOrder._(
    TfArgLiteral('created_at'),
  );

  static const List<DataZeroTrustCwsBasicAuthSecretOrder> values = [createdAt];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_basic_auth_secret`.
final class DataCloudflareZeroTrustCwsBasicAuthSecret extends Data {
  DataCloudflareZeroTrustCwsBasicAuthSecret(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustCwsBasicAuthCredential> credentialId,
    required DataZeroTrustCwsBasicAuthSecretLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'credential_id': credentialId.encodeAs('id'),
           ...lookup.argMap,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_cws_basic_auth_secret';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsBasicAuthSecretSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_basic_auth_secret` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsBasicAuthSecret>`.
  RefTo<CloudflareZeroTrustCwsBasicAuthSecret> get ref =>
      refAs<CloudflareZeroTrustCwsBasicAuthSecret>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `credential_id` attribute.
  TfRef<String> get credentialId =>
      TfRef.attribute<String>(this, 'credential_id');

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');
}
