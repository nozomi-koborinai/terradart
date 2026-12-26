// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../account/cloudflare_account_token.dart';

/// Sensitive field paths for `cloudflare_account_token`.
const Set<String> _cloudflareAccountTokenSensitive = <String>{};

/// Exactly one of `token_id`, `filter` on `data.cloudflare_account_token`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.tokenId(...)`.
sealed class DataAccountTokenLookup {
  const DataAccountTokenLookup();

  /// Sets `token_id`.
  const factory DataAccountTokenLookup.tokenId(TfArg<String> tokenId) =
      DataAccountTokenLookupTokenId;

  /// Sets `filter`.
  const factory DataAccountTokenLookup.filter(DataAccountTokenFilter filter) =
      DataAccountTokenLookupFilter;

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

/// The [DataAccountTokenLookup.tokenId] choice: sets `token_id`.
final class DataAccountTokenLookupTokenId extends DataAccountTokenLookup {
  const DataAccountTokenLookupTokenId(this.tokenId);

  final TfArg<String> tokenId;

  @internal
  @override
  String get blockKey => 'token_id';

  @internal
  @override
  Map<String, Object?> encode() => {'token_id': tokenId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'token_id': tokenId};
}

/// The [DataAccountTokenLookup.filter] choice: sets `filter`.
final class DataAccountTokenLookupFilter extends DataAccountTokenLookup {
  const DataAccountTokenLookupFilter(this.filter);

  final DataAccountTokenFilter filter;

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
/// `cloudflare_account_token` (derived from provider schema).
@immutable
final class DataAccountTokenFilter {
  const DataAccountTokenFilter({this.direction, this.includeExpired});

  final DataAccountTokenDirection? direction;

  final TfArg<bool>? includeExpired;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'include_expired': ?includeExpired?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataAccountTokenDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataAccountTokenDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataAccountTokenDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataAccountTokenDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataAccountTokenDirection._(TfArgLiteral('asc'));
  static const desc = DataAccountTokenDirection._(TfArgLiteral('desc'));

  static const List<DataAccountTokenDirection> values = [asc, desc];
}

/// Factory wrapper for `cloudflare_account_token`.
///
/// Accepted Permissions
///
/// - `Account API Tokens Read` - `Account API Tokens Write`
final class DataCloudflareAccountToken extends Data {
  DataCloudflareAccountToken(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataAccountTokenLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_account_token';

  @override
  Set<String> get sensitiveFields => _cloudflareAccountTokenSensitive;

  /// A reference to the `cloudflare_account_token` this data source reads, for
  /// arguments typed `RefTo<CloudflareAccountToken>`.
  RefTo<CloudflareAccountToken> get ref => refAs<CloudflareAccountToken>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creator_email_at_creation` attribute.
  TfRef<String> get creatorEmailAtCreation =>
      TfRef.attribute<String>(this, 'creator_email_at_creation');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `issued_on` attribute.
  TfRef<String> get issuedOn => TfRef.attribute<String>(this, 'issued_on');

  /// Reference to `last_used_on` attribute.
  TfRef<String> get lastUsedOn => TfRef.attribute<String>(this, 'last_used_on');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `not_before` attribute.
  TfRef<String> get notBefore => TfRef.attribute<String>(this, 'not_before');

  /// Reference to `provisioner_id` attribute.
  TfRef<String> get provisionerId =>
      TfRef.attribute<String>(this, 'provisioner_id');

  /// Reference to `provisioner_type` attribute.
  TfRef<String> get provisionerType =>
      TfRef.attribute<String>(this, 'provisioner_type');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `token_prefix` attribute.
  TfRef<String> get tokenPrefix =>
      TfRef.attribute<String>(this, 'token_prefix');

  /// Reference to `token_suffix` attribute.
  TfRef<String> get tokenSuffix =>
      TfRef.attribute<String>(this, 'token_suffix');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `token_id` attribute.
  TfRef<String> get tokenId => TfRef.attribute<String>(this, 'token_id');
}
