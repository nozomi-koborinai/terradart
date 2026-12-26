// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_search_instance.dart';
import '../ai/cloudflare_ai_search_namespace.dart'
    show CloudflareAiSearchNamespace;

/// Sensitive field paths for `cloudflare_ai_search_instance`.
const Set<String> _cloudflareAiSearchInstanceSensitive = <String>{};

/// Exactly one of `id`, `filter` on `data.cloudflare_ai_search_instance`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataAiSearchInstanceLookup {
  const DataAiSearchInstanceLookup();

  /// Sets `id`.
  const factory DataAiSearchInstanceLookup.id(TfArg<String> id) =
      DataAiSearchInstanceLookupId;

  /// Sets `filter`.
  const factory DataAiSearchInstanceLookup.filter(
    DataAiSearchInstanceFilter filter,
  ) = DataAiSearchInstanceLookupFilter;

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

/// The [DataAiSearchInstanceLookup.id] choice: sets `id`.
final class DataAiSearchInstanceLookupId extends DataAiSearchInstanceLookup {
  const DataAiSearchInstanceLookupId(this.id);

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

/// The [DataAiSearchInstanceLookup.filter] choice: sets `filter`.
final class DataAiSearchInstanceLookupFilter
    extends DataAiSearchInstanceLookup {
  const DataAiSearchInstanceLookupFilter(this.filter);

  final DataAiSearchInstanceFilter filter;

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
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class DataAiSearchInstanceFilter {
  const DataAiSearchInstanceFilter({
    this.hostname,
    this.orderBy,
    this.orderByDirection,
    this.search,
  });

  final TfArg<String>? hostname;

  final DataAiSearchInstanceOrderBy? orderBy;

  final DataAiSearchInstanceOrderByDirection? orderByDirection;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'hostname': ?hostname?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'order_by_direction': ?orderByDirection?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `order_by` — derived from the provider schema description.
extension type const DataAiSearchInstanceOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataAiSearchInstanceOrderBy.variable(String name)
    : this._(TfArg.variable(name));
  DataAiSearchInstanceOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataAiSearchInstanceOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const createdAt = DataAiSearchInstanceOrderBy._(
    TfArgLiteral('created_at'),
  );

  static const List<DataAiSearchInstanceOrderBy> values = [createdAt];
}

/// `order_by_direction` — derived from the provider schema description.
extension type const DataAiSearchInstanceOrderByDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataAiSearchInstanceOrderByDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataAiSearchInstanceOrderByDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataAiSearchInstanceOrderByDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataAiSearchInstanceOrderByDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataAiSearchInstanceOrderByDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataAiSearchInstanceOrderByDirection> values = [asc, desc];
}

/// Factory wrapper for `cloudflare_ai_search_instance`.
///
/// Accepted Permissions
///
/// - `AI Search Metadata Read` - `AI Search Read` - `AI Search Write` - `Auto
/// Rag Read` - `Auto Rag Write`
final class DataCloudflareAiSearchInstance extends Data {
  DataCloudflareAiSearchInstance(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataAiSearchInstanceLookup lookup,
    RefTo<CloudflareAiSearchNamespace>? namespace,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           ...lookup.argMap,
           'namespace': ?namespace?.encodeAs('name'),
         },
       );

  static const String tfType = 'cloudflare_ai_search_instance';

  @override
  Set<String> get sensitiveFields => _cloudflareAiSearchInstanceSensitive;

  /// A reference to the `cloudflare_ai_search_instance` this data source reads, for
  /// arguments typed `RefTo<CloudflareAiSearchInstance>`.
  RefTo<CloudflareAiSearchInstance> get ref =>
      refAs<CloudflareAiSearchInstance>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ai_gateway_id` attribute.
  TfRef<String> get aiGatewayId =>
      TfRef.attribute<String>(this, 'ai_gateway_id');

  /// Reference to `aisearch_model` attribute.
  TfRef<String> get aisearchModel =>
      TfRef.attribute<String>(this, 'aisearch_model');

  /// Reference to `cache` attribute.
  TfRef<bool> get cache => TfRef.attribute<bool>(this, 'cache');

  /// Reference to `cache_threshold` attribute.
  TfRef<String> get cacheThreshold =>
      TfRef.attribute<String>(this, 'cache_threshold');

  /// Reference to `cache_ttl` attribute.
  TfRef<num> get cacheTtl => TfRef.attribute<num>(this, 'cache_ttl');

  /// Reference to `chunk_overlap` attribute.
  TfRef<num> get chunkOverlap => TfRef.attribute<num>(this, 'chunk_overlap');

  /// Reference to `chunk_size` attribute.
  TfRef<num> get chunkSize => TfRef.attribute<num>(this, 'chunk_size');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `embedding_model` attribute.
  TfRef<String> get embeddingModel =>
      TfRef.attribute<String>(this, 'embedding_model');

  /// Reference to `enable` attribute.
  TfRef<bool> get enable => TfRef.attribute<bool>(this, 'enable');

  /// Reference to `engine_version` attribute.
  TfRef<num> get engineVersion => TfRef.attribute<num>(this, 'engine_version');

  /// Reference to `fusion_method` attribute.
  TfRef<String> get fusionMethod =>
      TfRef.attribute<String>(this, 'fusion_method');

  /// Reference to `hybrid_search_enabled` attribute.
  TfRef<bool> get hybridSearchEnabled =>
      TfRef.attribute<bool>(this, 'hybrid_search_enabled');

  /// Reference to `last_activity` attribute.
  TfRef<String> get lastActivity =>
      TfRef.attribute<String>(this, 'last_activity');

  /// Reference to `max_num_results` attribute.
  TfRef<num> get maxNumResults => TfRef.attribute<num>(this, 'max_num_results');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `public_endpoint_id` attribute.
  TfRef<String> get publicEndpointId =>
      TfRef.attribute<String>(this, 'public_endpoint_id');

  /// Reference to `reranking` attribute.
  TfRef<bool> get reranking => TfRef.attribute<bool>(this, 'reranking');

  /// Reference to `reranking_model` attribute.
  TfRef<String> get rerankingModel =>
      TfRef.attribute<String>(this, 'reranking_model');

  /// Reference to `rewrite_model` attribute.
  TfRef<String> get rewriteModel =>
      TfRef.attribute<String>(this, 'rewrite_model');

  /// Reference to `rewrite_query` attribute.
  TfRef<bool> get rewriteQuery => TfRef.attribute<bool>(this, 'rewrite_query');

  /// Reference to `score_threshold` attribute.
  TfRef<num> get scoreThreshold =>
      TfRef.attribute<num>(this, 'score_threshold');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `sync_interval` attribute.
  TfRef<num> get syncInterval => TfRef.attribute<num>(this, 'sync_interval');

  /// Reference to `token_id` attribute.
  TfRef<String> get tokenId => TfRef.attribute<String>(this, 'token_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `namespace` attribute.
  TfRef<String> get namespace => TfRef.attribute<String>(this, 'namespace');
}
