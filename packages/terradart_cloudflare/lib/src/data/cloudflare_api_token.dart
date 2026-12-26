// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_api_token.dart';

/// Sensitive field paths for `cloudflare_api_token`.
const Set<String> _cloudflareApiTokenSensitive = <String>{};

/// Exactly one of `token_id`, `filter` on `data.cloudflare_api_token`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.tokenId(...)`.
sealed class DataApiTokenLookup {
  const DataApiTokenLookup();

  /// Sets `token_id`.
  const factory DataApiTokenLookup.tokenId(TfArg<String> tokenId) =
      DataApiTokenLookupTokenId;

  /// Sets `filter`.
  const factory DataApiTokenLookup.filter(DataApiTokenFilter filter) =
      DataApiTokenLookupFilter;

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

/// The [DataApiTokenLookup.tokenId] choice: sets `token_id`.
final class DataApiTokenLookupTokenId extends DataApiTokenLookup {
  const DataApiTokenLookupTokenId(this.tokenId);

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

/// The [DataApiTokenLookup.filter] choice: sets `filter`.
final class DataApiTokenLookupFilter extends DataApiTokenLookup {
  const DataApiTokenLookupFilter(this.filter);

  final DataApiTokenFilter filter;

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
/// `cloudflare_api_token` (derived from provider schema).
@immutable
final class DataApiTokenFilter {
  const DataApiTokenFilter({this.direction, this.includeExpired});

  final DataApiTokenDirection? direction;

  final TfArg<bool>? includeExpired;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'include_expired': ?includeExpired?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataApiTokenDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataApiTokenDirection.variable(String name) : this._(TfArg.variable(name));
  DataApiTokenDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiTokenDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataApiTokenDirection._(TfArgLiteral('asc'));
  static const desc = DataApiTokenDirection._(TfArgLiteral('desc'));

  static const List<DataApiTokenDirection> values = [asc, desc];
}

/// Factory wrapper for `cloudflare_api_token`.
///
/// Accepted Permissions
///
/// - `API Tokens Read` - `API Tokens Write`
final class DataCloudflareApiToken extends Data {
  DataCloudflareApiToken(
    super.localName, {
    required DataApiTokenLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'cloudflare_api_token';

  @override
  Set<String> get sensitiveFields => _cloudflareApiTokenSensitive;

  /// A reference to the `cloudflare_api_token` this data source reads, for
  /// arguments typed `RefTo<CloudflareApiToken>`.
  RefTo<CloudflareApiToken> get ref => refAs<CloudflareApiToken>();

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

  /// Reference to `token_id` attribute.
  TfRef<String> get tokenId => TfRef.attribute<String>(this, 'token_id');
}
