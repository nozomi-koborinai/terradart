// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_gateway.dart' show CloudflareAiGateway;
import '../ai/cloudflare_ai_search_namespace.dart'
    show CloudflareAiSearchNamespace;
import '../ai/cloudflare_ai_search_token.dart' show CloudflareAiSearchToken;

/// Sensitive field paths for `cloudflare_ai_search_instance`.
const Set<String> _cloudflareAiSearchInstanceSensitive = <String>{};

/// Ai Search Instance Cache enum for `cache_threshold`.
extension type const AiSearchInstanceCacheThreshold._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceCacheThreshold.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceCacheThreshold.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceCacheThreshold.arg(TfArg<String> arg) : this._(arg);

  static const superStrictMatch = AiSearchInstanceCacheThreshold._(
    TfArgLiteral('super_strict_match'),
  );
  static const closeEnough = AiSearchInstanceCacheThreshold._(
    TfArgLiteral('close_enough'),
  );
  static const flexibleFriend = AiSearchInstanceCacheThreshold._(
    TfArgLiteral('flexible_friend'),
  );
  static const anythingGoes = AiSearchInstanceCacheThreshold._(
    TfArgLiteral('anything_goes'),
  );

  static const List<AiSearchInstanceCacheThreshold> values = [
    superStrictMatch,
    closeEnough,
    flexibleFriend,
    anythingGoes,
  ];
}

/// Ai Search Instance Fusion enum for `fusion_method`.
extension type const AiSearchInstanceFusionMethod._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceFusionMethod.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceFusionMethod.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceFusionMethod.arg(TfArg<String> arg) : this._(arg);

  static const max = AiSearchInstanceFusionMethod._(TfArgLiteral('max'));
  static const rrf = AiSearchInstanceFusionMethod._(TfArgLiteral('rrf'));

  static const List<AiSearchInstanceFusionMethod> values = [max, rrf];
}

/// Ai Search Instance enum for `type`.
extension type const AiSearchInstanceType._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceType.variable(String name) : this._(TfArg.variable(name));
  AiSearchInstanceType.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceType.arg(TfArg<String> arg) : this._(arg);

  static const r2 = AiSearchInstanceType._(TfArgLiteral('r2'));
  static const webCrawler = AiSearchInstanceType._(TfArgLiteral('web-crawler'));
  static const d1 = AiSearchInstanceType._(TfArgLiteral('d1'));

  static const List<AiSearchInstanceType> values = [r2, webCrawler, d1];
}

/// Typed helper for the `custom_metadata` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceCustomMetadata {
  const AiSearchInstanceCustomMetadata({
    required this.dataType,
    required this.fieldName,
  });

  final AiSearchInstanceDataType dataType;

  final TfArg<String> fieldName;

  @internal
  Map<String, Object?> encode() => {
    'data_type': dataType.toTfJson(),
    'field_name': fieldName.toTfJson(),
  };
}

/// `data_type` — derived from the provider schema description.
extension type const AiSearchInstanceDataType._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceDataType.variable(String name) : this._(TfArg.variable(name));
  AiSearchInstanceDataType.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceDataType.arg(TfArg<String> arg) : this._(arg);

  static const text = AiSearchInstanceDataType._(TfArgLiteral('text'));
  static const number = AiSearchInstanceDataType._(TfArgLiteral('number'));
  static const boolean = AiSearchInstanceDataType._(TfArgLiteral('boolean'));
  static const datetime = AiSearchInstanceDataType._(TfArgLiteral('datetime'));

  static const List<AiSearchInstanceDataType> values = [
    text,
    number,
    boolean,
    datetime,
  ];
}

/// Typed helper for the `index_method` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceIndexMethod {
  const AiSearchInstanceIndexMethod({this.keyword, this.vector});

  final TfArg<bool>? keyword;

  final TfArg<bool>? vector;

  @internal
  Map<String, Object?> encode() => {
    'keyword': ?keyword?.toTfJson(),
    'vector': ?vector?.toTfJson(),
  };
}

/// Typed helper for the `indexing_options` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceIndexingOptions {
  const AiSearchInstanceIndexingOptions({
    this.fileSummary,
    this.keywordTokenizer,
    this.useOcr,
  });

  final TfArg<bool>? fileSummary;

  final AiSearchInstanceKeywordTokenizer? keywordTokenizer;

  final TfArg<bool>? useOcr;

  @internal
  Map<String, Object?> encode() => {
    'file_summary': ?fileSummary?.toTfJson(),
    'keyword_tokenizer': ?keywordTokenizer?.toTfJson(),
    'use_ocr': ?useOcr?.toTfJson(),
  };
}

/// `keyword_tokenizer` — derived from the provider schema description.
extension type const AiSearchInstanceKeywordTokenizer._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceKeywordTokenizer.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceKeywordTokenizer.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceKeywordTokenizer.arg(TfArg<String> arg) : this._(arg);

  static const porter = AiSearchInstanceKeywordTokenizer._(
    TfArgLiteral('porter'),
  );
  static const trigram = AiSearchInstanceKeywordTokenizer._(
    TfArgLiteral('trigram'),
  );

  static const List<AiSearchInstanceKeywordTokenizer> values = [
    porter,
    trigram,
  ];
}

/// Typed helper for the `metadata` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceMetadata {
  const AiSearchInstanceMetadata({
    this.createdFromAisearchWizard,
    this.workerDomain,
    this.createdFromEmdashPlugin,
  });

  final TfArg<bool>? createdFromAisearchWizard;

  final TfArg<String>? workerDomain;

  final AiSearchInstanceCreatedFromEmdashPlugin? createdFromEmdashPlugin;

  @internal
  Map<String, Object?> encode() => {
    'created_from_aisearch_wizard': ?createdFromAisearchWizard?.toTfJson(),
    'worker_domain': ?workerDomain?.toTfJson(),
    'created_from_emdash_plugin': ?createdFromEmdashPlugin?.encode(),
  };
}

/// Typed helper for the `metadata.created_from_emdash_plugin` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceCreatedFromEmdashPlugin {
  const AiSearchInstanceCreatedFromEmdashPlugin({
    required this.type,
    required this.version,
  });

  final AiSearchInstanceCreatedFromEmdashPluginType type;

  final TfArg<String> version;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'version': version.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const AiSearchInstanceCreatedFromEmdashPluginType._(
  TfArg<String> _
)
    implements TfArg<String> {
  AiSearchInstanceCreatedFromEmdashPluginType.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceCreatedFromEmdashPluginType.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceCreatedFromEmdashPluginType.arg(TfArg<String> arg)
    : this._(arg);

  static const native = AiSearchInstanceCreatedFromEmdashPluginType._(
    TfArgLiteral('native'),
  );
  static const rest = AiSearchInstanceCreatedFromEmdashPluginType._(
    TfArgLiteral('rest'),
  );

  static const List<AiSearchInstanceCreatedFromEmdashPluginType> values = [
    native,
    rest,
  ];
}

/// Typed helper for the `public_endpoint_params` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstancePublicEndpointParams {
  const AiSearchInstancePublicEndpointParams({
    this.authorizedHosts,
    this.customDomains,
    this.defaultDomainEnabled,
    this.enabled,
    this.chatCompletionsEndpoint,
    this.mcp,
    this.rateLimit,
    this.searchEndpoint,
  });

  final TfArg<List<String>>? authorizedHosts;

  final TfArg<List<String>>? customDomains;

  final TfArg<bool>? defaultDomainEnabled;

  final TfArg<bool>? enabled;

  final AiSearchInstanceChatCompletionsEndpoint? chatCompletionsEndpoint;

  final AiSearchInstanceMcp? mcp;

  final AiSearchInstanceRateLimit? rateLimit;

  final AiSearchInstanceSearchEndpoint? searchEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'authorized_hosts': ?authorizedHosts?.toTfJson(),
    'custom_domains': ?customDomains?.toTfJson(),
    'default_domain_enabled': ?defaultDomainEnabled?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'chat_completions_endpoint': ?chatCompletionsEndpoint?.encode(),
    'mcp': ?mcp?.encode(),
    'rate_limit': ?rateLimit?.encode(),
    'search_endpoint': ?searchEndpoint?.encode(),
  };
}

/// Typed helper for the `public_endpoint_params.chat_completions_endpoint` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceChatCompletionsEndpoint {
  const AiSearchInstanceChatCompletionsEndpoint({this.disabled});

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': ?disabled?.toTfJson()};
}

/// Typed helper for the `public_endpoint_params.mcp` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceMcp {
  const AiSearchInstanceMcp({this.description, this.disabled});

  final TfArg<String>? description;

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'disabled': ?disabled?.toTfJson(),
  };
}

/// Typed helper for the `public_endpoint_params.rate_limit` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceRateLimit {
  const AiSearchInstanceRateLimit({
    this.periodMs,
    this.requests,
    this.technique,
  });

  final TfArg<num>? periodMs;

  final TfArg<num>? requests;

  final AiSearchInstanceTechnique? technique;

  @internal
  Map<String, Object?> encode() => {
    'period_ms': ?periodMs?.toTfJson(),
    'requests': ?requests?.toTfJson(),
    'technique': ?technique?.toTfJson(),
  };
}

/// `technique` — derived from the provider schema description.
extension type const AiSearchInstanceTechnique._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceTechnique.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceTechnique.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceTechnique.arg(TfArg<String> arg) : this._(arg);

  static const fixed = AiSearchInstanceTechnique._(TfArgLiteral('fixed'));
  static const sliding = AiSearchInstanceTechnique._(TfArgLiteral('sliding'));

  static const List<AiSearchInstanceTechnique> values = [fixed, sliding];
}

/// Typed helper for the `public_endpoint_params.search_endpoint` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceSearchEndpoint {
  const AiSearchInstanceSearchEndpoint({this.disabled});

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': ?disabled?.toTfJson()};
}

/// Typed helper for the `retrieval_options` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceRetrievalOptions {
  const AiSearchInstanceRetrievalOptions({this.keywordMatchMode, this.boostBy});

  final AiSearchInstanceKeywordMatchMode? keywordMatchMode;

  final List<AiSearchInstanceBoostBy>? boostBy;

  @internal
  Map<String, Object?> encode() => {
    'keyword_match_mode': ?keywordMatchMode?.toTfJson(),
    if (boostBy != null) 'boost_by': [for (final e in boostBy!) e.encode()],
  };
}

/// `keyword_match_mode` — derived from the provider schema description.
extension type const AiSearchInstanceKeywordMatchMode._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceKeywordMatchMode.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceKeywordMatchMode.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceKeywordMatchMode.arg(TfArg<String> arg) : this._(arg);

  static const and = AiSearchInstanceKeywordMatchMode._(TfArgLiteral('and'));
  static const or = AiSearchInstanceKeywordMatchMode._(TfArgLiteral('or'));

  static const List<AiSearchInstanceKeywordMatchMode> values = [and, or];
}

/// Typed helper for the `retrieval_options.boost_by` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceBoostBy {
  const AiSearchInstanceBoostBy({this.direction, required this.field});

  final AiSearchInstanceDirection? direction;

  final TfArg<String> field;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'field': field.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const AiSearchInstanceDirection._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceDirection.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceDirection.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = AiSearchInstanceDirection._(TfArgLiteral('asc'));
  static const desc = AiSearchInstanceDirection._(TfArgLiteral('desc'));
  static const exists = AiSearchInstanceDirection._(TfArgLiteral('exists'));
  static const notExists = AiSearchInstanceDirection._(
    TfArgLiteral('not_exists'),
  );

  static const List<AiSearchInstanceDirection> values = [
    asc,
    desc,
    exists,
    notExists,
  ];
}

/// Typed helper for the `source_params` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceSourceParams {
  const AiSearchInstanceSourceParams({
    this.excludeItems,
    this.includeItems,
    this.prefix,
    this.r2Jurisdiction,
    this.d1,
    this.webCrawler,
  });

  final TfArg<List<String>>? excludeItems;

  final TfArg<List<String>>? includeItems;

  final TfArg<String>? prefix;

  final TfArg<String>? r2Jurisdiction;

  final AiSearchInstanceD1? d1;

  final AiSearchInstanceWebCrawler? webCrawler;

  @internal
  Map<String, Object?> encode() => {
    'exclude_items': ?excludeItems?.toTfJson(),
    'include_items': ?includeItems?.toTfJson(),
    'prefix': ?prefix?.toTfJson(),
    'r2_jurisdiction': ?r2Jurisdiction?.toTfJson(),
    'd1': ?d1?.encode(),
    'web_crawler': ?webCrawler?.encode(),
  };
}

/// Typed helper for the `source_params.d1` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceD1 {
  const AiSearchInstanceD1({required this.query, this.template});

  final TfArg<String> query;

  final AiSearchInstanceTemplate? template;

  @internal
  Map<String, Object?> encode() => {
    'query': query.toTfJson(),
    'template': ?template?.toTfJson(),
  };
}

/// `template` — derived from the provider schema description.
extension type const AiSearchInstanceTemplate._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceTemplate.variable(String name) : this._(TfArg.variable(name));
  AiSearchInstanceTemplate.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceTemplate.arg(TfArg<String> arg) : this._(arg);

  static const labelled = AiSearchInstanceTemplate._(TfArgLiteral('labelled'));
  static const contentOnly = AiSearchInstanceTemplate._(
    TfArgLiteral('content_only'),
  );
  static const keyValue = AiSearchInstanceTemplate._(TfArgLiteral('key_value'));
  static const json = AiSearchInstanceTemplate._(TfArgLiteral('json'));

  static const List<AiSearchInstanceTemplate> values = [
    labelled,
    contentOnly,
    keyValue,
    json,
  ];
}

/// Typed helper for the `source_params.web_crawler` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceWebCrawler {
  const AiSearchInstanceWebCrawler({
    this.parseType,
    this.discoverOptions,
    this.parseOptions,
  });

  final AiSearchInstanceParseType? parseType;

  final AiSearchInstanceDiscoverOptions? discoverOptions;

  final AiSearchInstanceParseOptions? parseOptions;

  @internal
  Map<String, Object?> encode() => {
    'parse_type': ?parseType?.toTfJson(),
    'discover_options': ?discoverOptions?.encode(),
    'parse_options': ?parseOptions?.encode(),
  };
}

/// `parse_type` — derived from the provider schema description.
extension type const AiSearchInstanceParseType._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceParseType.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceParseType.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceParseType.arg(TfArg<String> arg) : this._(arg);

  static const sitemap = AiSearchInstanceParseType._(TfArgLiteral('sitemap'));
  static const discover = AiSearchInstanceParseType._(TfArgLiteral('discover'));

  static const List<AiSearchInstanceParseType> values = [sitemap, discover];
}

/// Typed helper for the `source_params.web_crawler.discover_options` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceDiscoverOptions {
  const AiSearchInstanceDiscoverOptions({
    this.depth,
    this.includeExternalLinks,
    this.includeSubdomains,
    this.limit,
    this.maxAge,
    this.source,
  });

  final TfArg<num>? depth;

  final TfArg<bool>? includeExternalLinks;

  final TfArg<bool>? includeSubdomains;

  final TfArg<num>? limit;

  final TfArg<num>? maxAge;

  final AiSearchInstanceDiscoverOptionsSource? source;

  @internal
  Map<String, Object?> encode() => {
    'depth': ?depth?.toTfJson(),
    'include_external_links': ?includeExternalLinks?.toTfJson(),
    'include_subdomains': ?includeSubdomains?.toTfJson(),
    'limit': ?limit?.toTfJson(),
    'max_age': ?maxAge?.toTfJson(),
    'source': ?source?.toTfJson(),
  };
}

/// `source` — derived from the provider schema description.
extension type const AiSearchInstanceDiscoverOptionsSource._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchInstanceDiscoverOptionsSource.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceDiscoverOptionsSource.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceDiscoverOptionsSource.arg(TfArg<String> arg)
    : this._(arg);

  static const all = AiSearchInstanceDiscoverOptionsSource._(
    TfArgLiteral('all'),
  );
  static const sitemaps = AiSearchInstanceDiscoverOptionsSource._(
    TfArgLiteral('sitemaps'),
  );
  static const links = AiSearchInstanceDiscoverOptionsSource._(
    TfArgLiteral('links'),
  );

  static const List<AiSearchInstanceDiscoverOptionsSource> values = [
    all,
    sitemaps,
    links,
  ];
}

/// Typed helper for the `source_params.web_crawler.parse_options` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceParseOptions {
  const AiSearchInstanceParseOptions({
    this.browserRenderingWaitUntil,
    this.includeHeaders,
    this.includeImages,
    this.specificSitemaps,
    this.useBrowserRendering,
    this.contentSelector,
  });

  final AiSearchInstanceBrowserRenderingWaitUntil? browserRenderingWaitUntil;

  final TfArg<Map<String, String>>? includeHeaders;

  final TfArg<bool>? includeImages;

  final TfArg<List<String>>? specificSitemaps;

  final TfArg<bool>? useBrowserRendering;

  final List<AiSearchInstanceContentSelector>? contentSelector;

  @internal
  Map<String, Object?> encode() => {
    'browser_rendering_wait_until': ?browserRenderingWaitUntil?.toTfJson(),
    'include_headers': ?includeHeaders?.toTfJson(),
    'include_images': ?includeImages?.toTfJson(),
    'specific_sitemaps': ?specificSitemaps?.toTfJson(),
    'use_browser_rendering': ?useBrowserRendering?.toTfJson(),
    if (contentSelector != null)
      'content_selector': [for (final e in contentSelector!) e.encode()],
  };
}

/// `browser_rendering_wait_until` — derived from the provider schema description.
extension type const AiSearchInstanceBrowserRenderingWaitUntil._(
  TfArg<String> _
)
    implements TfArg<String> {
  AiSearchInstanceBrowserRenderingWaitUntil.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchInstanceBrowserRenderingWaitUntil.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchInstanceBrowserRenderingWaitUntil.arg(TfArg<String> arg)
    : this._(arg);

  static const load = AiSearchInstanceBrowserRenderingWaitUntil._(
    TfArgLiteral('load'),
  );
  static const domcontentloaded = AiSearchInstanceBrowserRenderingWaitUntil._(
    TfArgLiteral('domcontentloaded'),
  );
  static const networkidle0 = AiSearchInstanceBrowserRenderingWaitUntil._(
    TfArgLiteral('networkidle0'),
  );
  static const networkidle2 = AiSearchInstanceBrowserRenderingWaitUntil._(
    TfArgLiteral('networkidle2'),
  );

  static const List<AiSearchInstanceBrowserRenderingWaitUntil> values = [
    load,
    domcontentloaded,
    networkidle0,
    networkidle2,
  ];
}

/// Typed helper for the `source_params.web_crawler.parse_options.content_selector` block of
/// `cloudflare_ai_search_instance` (derived from provider schema).
@immutable
final class AiSearchInstanceContentSelector {
  const AiSearchInstanceContentSelector({
    required this.path,
    required this.selector,
  });

  final TfArg<String> path;

  final TfArg<String> selector;

  @internal
  Map<String, Object?> encode() => {
    'path': path.toTfJson(),
    'selector': selector.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_ai_search_instance`.
///
/// Accepted Permissions
///
/// - `AI Search Metadata Read` - `AI Search Read` - `AI Search Write` - `Auto
/// Rag Read` - `Auto Rag Write`
final class CloudflareAiSearchInstance extends Resource {
  CloudflareAiSearchInstance(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    RefTo<CloudflareAiGateway>? aiGatewayId,
    TfArg<String>? aisearchModel,
    TfArg<bool>? cache,
    AiSearchInstanceCacheThreshold? cacheThreshold,
    TfArg<num>? cacheTtl,
    TfArg<bool>? chunk,
    TfArg<num>? chunkOverlap,
    TfArg<num>? chunkSize,
    TfArg<String>? embeddingModel,
    AiSearchInstanceFusionMethod? fusionMethod,
    TfArg<bool>? hybridSearchEnabled,
    required TfArg<String> id,
    TfArg<num>? maxNumResults,
    RefTo<CloudflareAiSearchNamespace>? namespace,
    TfArg<bool>? paused,
    TfArg<bool>? reranking,
    TfArg<String>? rerankingModel,
    TfArg<String>? rewriteModel,
    TfArg<bool>? rewriteQuery,
    TfArg<num>? scoreThreshold,
    TfArg<String>? source,
    TfArg<bool>? summarization,
    TfArg<String>? summarizationModel,
    TfArg<num>? syncInterval,
    TfArg<String>? systemPromptAisearch,
    TfArg<String>? systemPromptIndexSummarization,
    TfArg<String>? systemPromptRewriteQuery,
    RefTo<CloudflareAiSearchToken>? tokenId,
    AiSearchInstanceType? type,
    List<AiSearchInstanceCustomMetadata>? customMetadata,
    AiSearchInstanceIndexMethod? indexMethod,
    AiSearchInstanceIndexingOptions? indexingOptions,
    AiSearchInstanceMetadata? metadata,
    AiSearchInstancePublicEndpointParams? publicEndpointParams,
    AiSearchInstanceRetrievalOptions? retrievalOptions,
    AiSearchInstanceSourceParams? sourceParams,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'ai_gateway_id': ?aiGatewayId?.encodeAs('id'),
           'aisearch_model': ?aisearchModel,
           'cache': ?cache,
           'cache_threshold': ?cacheThreshold,
           'cache_ttl': ?cacheTtl,
           'chunk': ?chunk,
           'chunk_overlap': ?chunkOverlap,
           'chunk_size': ?chunkSize,
           'embedding_model': ?embeddingModel,
           'fusion_method': ?fusionMethod,
           'hybrid_search_enabled': ?hybridSearchEnabled,
           'id': id,
           'max_num_results': ?maxNumResults,
           'namespace': ?namespace?.encodeAs('name'),
           'paused': ?paused,
           'reranking': ?reranking,
           'reranking_model': ?rerankingModel,
           'rewrite_model': ?rewriteModel,
           'rewrite_query': ?rewriteQuery,
           'score_threshold': ?scoreThreshold,
           'source': ?source,
           'summarization': ?summarization,
           'summarization_model': ?summarizationModel,
           'sync_interval': ?syncInterval,
           'system_prompt_aisearch': ?systemPromptAisearch,
           'system_prompt_index_summarization': ?systemPromptIndexSummarization,
           'system_prompt_rewrite_query': ?systemPromptRewriteQuery,
           'token_id': ?tokenId?.encodeAs('id'),
           'type': ?type,
           if (customMetadata != null)
             'custom_metadata': TfArg.literal([
               for (final e in customMetadata) e.encode(),
             ]),
           if (indexMethod != null)
             'index_method': TfArg.literal(indexMethod.encode()),
           if (indexingOptions != null)
             'indexing_options': TfArg.literal(indexingOptions.encode()),
           if (metadata != null) 'metadata': TfArg.literal(metadata.encode()),
           if (publicEndpointParams != null)
             'public_endpoint_params': TfArg.literal(
               publicEndpointParams.encode(),
             ),
           if (retrievalOptions != null)
             'retrieval_options': TfArg.literal(retrievalOptions.encode()),
           if (sourceParams != null)
             'source_params': TfArg.literal(sourceParams.encode()),
         },
       );

  static const String tfType = 'cloudflare_ai_search_instance';

  @override
  Set<String> get sensitiveFields => _cloudflareAiSearchInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareAiSearchInstance>`.
  RefTo<CloudflareAiSearchInstance> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `enable` attribute.
  TfRef<bool> get enable => TfRef.attribute<bool>(this, 'enable');

  /// Reference to `engine_version` attribute.
  TfRef<num> get engineVersion => TfRef.attribute<num>(this, 'engine_version');

  /// Reference to `last_activity` attribute.
  TfRef<String> get lastActivity =>
      TfRef.attribute<String>(this, 'last_activity');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `public_endpoint_id` attribute.
  TfRef<String> get publicEndpointId =>
      TfRef.attribute<String>(this, 'public_endpoint_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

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

  /// Reference to `chunk` attribute.
  TfRef<bool> get chunk => TfRef.attribute<bool>(this, 'chunk');

  /// Reference to `chunk_overlap` attribute.
  TfRef<num> get chunkOverlap => TfRef.attribute<num>(this, 'chunk_overlap');

  /// Reference to `chunk_size` attribute.
  TfRef<num> get chunkSize => TfRef.attribute<num>(this, 'chunk_size');

  /// Reference to `embedding_model` attribute.
  TfRef<String> get embeddingModel =>
      TfRef.attribute<String>(this, 'embedding_model');

  /// Reference to `fusion_method` attribute.
  TfRef<String> get fusionMethod =>
      TfRef.attribute<String>(this, 'fusion_method');

  /// Reference to `hybrid_search_enabled` attribute.
  TfRef<bool> get hybridSearchEnabled =>
      TfRef.attribute<bool>(this, 'hybrid_search_enabled');

  /// Reference to `max_num_results` attribute.
  TfRef<num> get maxNumResults => TfRef.attribute<num>(this, 'max_num_results');

  /// Reference to `namespace` attribute.
  TfRef<String> get namespace => TfRef.attribute<String>(this, 'namespace');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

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

  /// Reference to `summarization` attribute.
  TfRef<bool> get summarization => TfRef.attribute<bool>(this, 'summarization');

  /// Reference to `summarization_model` attribute.
  TfRef<String> get summarizationModel =>
      TfRef.attribute<String>(this, 'summarization_model');

  /// Reference to `sync_interval` attribute.
  TfRef<num> get syncInterval => TfRef.attribute<num>(this, 'sync_interval');

  /// Reference to `system_prompt_aisearch` attribute.
  TfRef<String> get systemPromptAisearch =>
      TfRef.attribute<String>(this, 'system_prompt_aisearch');

  /// Reference to `system_prompt_index_summarization` attribute.
  TfRef<String> get systemPromptIndexSummarization =>
      TfRef.attribute<String>(this, 'system_prompt_index_summarization');

  /// Reference to `system_prompt_rewrite_query` attribute.
  TfRef<String> get systemPromptRewriteQuery =>
      TfRef.attribute<String>(this, 'system_prompt_rewrite_query');

  /// Reference to `token_id` attribute.
  TfRef<String> get tokenId => TfRef.attribute<String>(this, 'token_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
