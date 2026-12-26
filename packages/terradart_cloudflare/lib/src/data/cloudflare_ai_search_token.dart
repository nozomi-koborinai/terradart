// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_search_token.dart';

/// Sensitive field paths for `cloudflare_ai_search_token`.
const Set<String> _cloudflareAiSearchTokenSensitive = <String>{};

/// Exactly one of `id`, `filter` on `data.cloudflare_ai_search_token`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataAiSearchTokenLookup {
  const DataAiSearchTokenLookup();

  /// Sets `id`.
  const factory DataAiSearchTokenLookup.id(TfArg<String> id) =
      DataAiSearchTokenLookupId;

  /// Sets `filter`.
  const factory DataAiSearchTokenLookup.filter(DataAiSearchTokenFilter filter) =
      DataAiSearchTokenLookupFilter;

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

/// The [DataAiSearchTokenLookup.id] choice: sets `id`.
final class DataAiSearchTokenLookupId extends DataAiSearchTokenLookup {
  const DataAiSearchTokenLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataAiSearchTokenLookup.filter] choice: sets `filter`.
final class DataAiSearchTokenLookupFilter extends DataAiSearchTokenLookup {
  const DataAiSearchTokenLookupFilter(this.filter);

  final DataAiSearchTokenFilter filter;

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
/// `cloudflare_ai_search_token` (derived from provider schema).
@immutable
final class DataAiSearchTokenFilter {
  const DataAiSearchTokenFilter({this.search});

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {'search': ?search?.toTfJson()};
}

/// Factory wrapper for `cloudflare_ai_search_token`.
///
/// Accepted Permissions
///
/// - `AI Search Metadata Read` - `AI Search Read` - `AI Search Write` - `Auto
/// Rag Read` - `Auto Rag Write`
final class DataCloudflareAiSearchToken extends Data {
  DataCloudflareAiSearchToken(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataAiSearchTokenLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_ai_search_token';

  @override
  Set<String> get sensitiveFields => _cloudflareAiSearchTokenSensitive;

  /// A reference to the `cloudflare_ai_search_token` this data source reads, for
  /// arguments typed `RefTo<CloudflareAiSearchToken>`.
  RefTo<CloudflareAiSearchToken> get ref => refAs<CloudflareAiSearchToken>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cf_api_id` attribute.
  TfRef<String> get cfApiId => TfRef.attribute<String>(this, 'cf_api_id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `legacy` attribute.
  TfRef<bool> get legacy => TfRef.attribute<bool>(this, 'legacy');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
