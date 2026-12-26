// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_security_policy.dart'
    show GoogleComputeSecurityPolicy;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_compute_backend_bucket`.
const Set<String> _googleComputeBackendBucketSensitive = <String>{};

// ===========================================================================
// Top-level enums
// ===========================================================================

/// `compression_mode` — Brotli / gzip negotiation based on the client's
/// `Accept-Encoding` header. Note: this is a *distinct type* from
/// `BackendServiceCompressionMode` even though the wire values
/// (`AUTOMATIC` / `DISABLED`) coincide.
extension type const BackendBucketCompressionMode._(TfArg<String> _)
    implements TfArg<String> {
  BackendBucketCompressionMode.variable(String name)
    : this._(TfArg.variable(name));
  BackendBucketCompressionMode.expression(String template)
    : this._(TfArg.expression(template));
  const BackendBucketCompressionMode.arg(TfArg<String> arg) : this._(arg);

  static const automatic = BackendBucketCompressionMode._(
    TfArgLiteral('AUTOMATIC'),
  );
  static const disabled = BackendBucketCompressionMode._(
    TfArgLiteral('DISABLED'),
  );

  static const List<BackendBucketCompressionMode> values = [
    automatic,
    disabled,
  ];
}

/// `load_balancing_scheme`. The bucket can be left scheme-less (the
/// usual case — works with classic global external and global
/// application external load balancers) or set to
/// [internalManaged] for cross-region internal layer-7 load balancing.
/// Important: when [internalManaged] is set, `enable_cdn` **must** be
/// `false` (Cloud CDN is not available for internal schemes).
extension type const BackendBucketLoadBalancingScheme._(TfArg<String> _)
    implements TfArg<String> {
  BackendBucketLoadBalancingScheme.variable(String name)
    : this._(TfArg.variable(name));
  BackendBucketLoadBalancingScheme.expression(String template)
    : this._(TfArg.expression(template));
  const BackendBucketLoadBalancingScheme.arg(TfArg<String> arg) : this._(arg);

  static const internalManaged = BackendBucketLoadBalancingScheme._(
    TfArgLiteral('INTERNAL_MANAGED'),
  );

  static const List<BackendBucketLoadBalancingScheme> values = [
    internalManaged,
  ];
}

/// `cdn_policy.cache_mode`. Enabling CDN (`enable_cdn = true`) without
/// setting this defaults to `CACHE_ALL_STATIC`. Note: this is a
/// *distinct type* from `BackendServiceCacheMode` — bucket-side CDN
/// policies are not interchangeable with service-side policies.
extension type const BackendBucketCacheMode._(TfArg<String> _)
    implements TfArg<String> {
  BackendBucketCacheMode.variable(String name) : this._(TfArg.variable(name));
  BackendBucketCacheMode.expression(String template)
    : this._(TfArg.expression(template));
  const BackendBucketCacheMode.arg(TfArg<String> arg) : this._(arg);

  static const useOriginHeaders = BackendBucketCacheMode._(
    TfArgLiteral('USE_ORIGIN_HEADERS'),
  );
  static const forceCacheAll = BackendBucketCacheMode._(
    TfArgLiteral('FORCE_CACHE_ALL'),
  );
  static const cacheAllStatic = BackendBucketCacheMode._(
    TfArgLiteral('CACHE_ALL_STATIC'),
  );

  static const List<BackendBucketCacheMode> values = [
    useOriginHeaders,
    forceCacheAll,
    cacheAllStatic,
  ];
}

// ===========================================================================
// cdn_policy block (max_items=1) and its sub-blocks
// ===========================================================================

/// `cdn_policy` block — Cloud CDN configuration for this backend
/// bucket. Only honored when [GoogleComputeBackendBucket.enableCdn] is
/// `true`. **Distinct type** from `BackendServiceCdnPolicy`: the shape
/// is similar but the schema has bucket-specific quirks (no
/// [cacheKeyPolicy.includeHost] / [includeProtocol] /
/// [includeQueryString] — buckets only expose the
/// [queryStringWhitelist] / [includeHttpHeaders] axes).
@immutable
class ComputeBackendBucketCdnPolicy {
  const ComputeBackendBucketCdnPolicy({
    this.cacheMode,
    this.clientTtl,
    this.defaultTtl,
    this.maxTtl,
    this.negativeCaching,
    this.requestCoalescing,
    this.serveWhileStale,
    this.signedUrlCacheMaxAgeSec,
    this.bypassCacheOnRequestHeaders,
    this.cacheKeyPolicy,
    this.negativeCachingPolicy,
  });

  /// Cache mode. Defaults to `CACHE_ALL_STATIC` when CDN is enabled.
  final BackendBucketCacheMode? cacheMode;

  /// Max TTL (seconds) the cache will serve content to clients for.
  /// Must be omitted when [cacheMode] is
  /// [BackendBucketCacheMode.useOriginHeaders].
  final TfArg<int>? clientTtl;

  /// Default TTL for cached content with no upstream `Cache-Control`.
  /// Must be omitted when [cacheMode] is
  /// [BackendBucketCacheMode.useOriginHeaders].
  final TfArg<int>? defaultTtl;

  /// Hard ceiling on cached content TTL. Must be omitted when
  /// [cacheMode] is [BackendBucketCacheMode.useOriginHeaders].
  final TfArg<int>? maxTtl;

  /// Negative caching for selected status codes. Pair with
  /// [negativeCachingPolicy] for per-code TTLs.
  final TfArg<bool>? negativeCaching;

  /// Coalesce concurrent cache-fill requests to the origin.
  final TfArg<bool>? requestCoalescing;

  /// Serve cached content during origin revalidation or errors
  /// (seconds).
  final TfArg<int>? serveWhileStale;

  /// TTL for signed-URL responses (defaults to 3600 if unset).
  final TfArg<int>? signedUrlCacheMaxAgeSec;

  /// Bypass the cache when any of these request headers is present.
  /// Up to 5 entries.
  final List<ComputeBackendBucketCdnBypassCacheOnRequestHeader>?
  bypassCacheOnRequestHeaders;

  /// Cache key policy — which request components participate in the
  /// cache key.
  final ComputeBackendBucketCdnCacheKeyPolicy? cacheKeyPolicy;

  /// Per-status-code negative-cache TTLs. Only honored when
  /// [negativeCaching] is `true`.
  final List<ComputeBackendBucketCdnNegativeCachingPolicy>?
  negativeCachingPolicy;

  Map<String, Object?> toArgMap() => {
    if (cacheMode != null) 'cache_mode': cacheMode!.toTfJson(),
    if (clientTtl != null) 'client_ttl': clientTtl!.toTfJson(),
    if (defaultTtl != null) 'default_ttl': defaultTtl!.toTfJson(),
    if (maxTtl != null) 'max_ttl': maxTtl!.toTfJson(),
    if (negativeCaching != null)
      'negative_caching': negativeCaching!.toTfJson(),
    if (requestCoalescing != null)
      'request_coalescing': requestCoalescing!.toTfJson(),
    if (serveWhileStale != null)
      'serve_while_stale': serveWhileStale!.toTfJson(),
    if (signedUrlCacheMaxAgeSec != null)
      'signed_url_cache_max_age_sec': signedUrlCacheMaxAgeSec!.toTfJson(),
    if (bypassCacheOnRequestHeaders != null)
      'bypass_cache_on_request_headers': bypassCacheOnRequestHeaders!
          .map((h) => h.toArgMap())
          .toList(),
    if (cacheKeyPolicy != null)
      'cache_key_policy': [cacheKeyPolicy!.toArgMap()],
    if (negativeCachingPolicy != null)
      'negative_caching_policy': negativeCachingPolicy!
          .map((p) => p.toArgMap())
          .toList(),
  };
}

/// Cache-bypass rule keyed on a request header name (one entry in
/// `cdn_policy.bypass_cache_on_request_headers`, max 5 entries).
@immutable
class ComputeBackendBucketCdnBypassCacheOnRequestHeader {
  const ComputeBackendBucketCdnBypassCacheOnRequestHeader({
    required this.headerName,
  });

  /// Header field name (case-insensitive).
  final TfArg<String> headerName;

  Map<String, Object?> toArgMap() => {'header_name': headerName.toTfJson()};
}

/// `cdn_policy.cache_key_policy` (max_items=1). Buckets only expose
/// the [queryStringWhitelist] / [includeHttpHeaders] axes — unlike
/// `BackendServiceCdnCacheKeyPolicy`, there is no host / protocol /
/// query-string-as-a-whole toggle.
@immutable
class ComputeBackendBucketCdnCacheKeyPolicy {
  const ComputeBackendBucketCdnCacheKeyPolicy({
    this.includeHttpHeaders,
    this.queryStringWhitelist,
  });

  /// Allows HTTP request headers (by name) to be used in the cache
  /// key.
  final TfArg<List<String>>? includeHttpHeaders;

  /// Names of query-string parameters to include in cache keys.
  /// Default parameters are always included. `&` and `=` are
  /// percent-encoded rather than treated as delimiters.
  final TfArg<List<String>>? queryStringWhitelist;

  Map<String, Object?> toArgMap() => {
    if (includeHttpHeaders != null)
      'include_http_headers': includeHttpHeaders!.toTfJson(),
    if (queryStringWhitelist != null)
      'query_string_whitelist': queryStringWhitelist!.toTfJson(),
  };
}

/// One row in `cdn_policy.negative_caching_policy`.
@immutable
class ComputeBackendBucketCdnNegativeCachingPolicy {
  const ComputeBackendBucketCdnNegativeCachingPolicy({this.code, this.ttl});

  /// HTTP status code to apply a TTL to. Valid values per schema:
  /// 300, 301, 308, 404, 405, 410, 421, 451, 501. Each code may
  /// appear at most once.
  final TfArg<int>? code;

  /// TTL in seconds. Max allowed value 1800 (30 minutes).
  final TfArg<int>? ttl;

  Map<String, Object?> toArgMap() => {
    if (code != null) 'code': code!.toTfJson(),
    if (ttl != null) 'ttl': ttl!.toTfJson(),
  };
}

// ===========================================================================
// params (max_items=1)
// ===========================================================================

/// `params` block — currently only carries resource-manager tags
/// applied at creation time. Immutable: changes force replacement.
@immutable
class ComputeBackendBucketParams {
  const ComputeBackendBucketParams({this.resourceManagerTags});

  /// `{tagKeys/<id>: tagValues/<id>}` map of resource-manager tag
  /// bindings.
  final TfArg<Map<String, String>>? resourceManagerTags;

  Map<String, Object?> toArgMap() => {
    if (resourceManagerTags != null)
      'resource_manager_tags': resourceManagerTags!.toTfJson(),
  };
}

/// Factory wrapper for `google_compute_backend_bucket`.
///
/// Backend buckets allow you to use Google Cloud Storage buckets with HTTP(S)
/// load balancing.
///
/// An HTTP(S) load balancer can direct traffic to specified URLs to a backend
/// bucket rather than a backend service. It can send requests for static
/// content to a Cloud Storage bucket and requests for dynamic content to a
/// virtual machine instance.
///
/// A **global** backend bucket — the load-balancing target that points
/// an HTTPS load balancer at a Google Cloud Storage bucket of static
/// objects. Use this when the load balancer needs to serve static
/// content (images, JS/CSS bundles, downloadable assets) directly out
/// of GCS without routing through a VM or serverless backend. Pair it
/// with a URL map (a `google_compute_url_map` `path_matcher` typically
/// has the form `default_service = backendService` and
/// `path_rule = backendBucket` for a `/static/*` prefix).
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_compute_backend_bucket.`).
/// - `name`: GCP resource name (1-63 chars, lowercase RFC1035).
/// - `bucket_name`: the **name** of an existing Cloud Storage bucket
///   (e.g. `'my-static-assets'`). This is the bucket name only — not a
///   `gs://` URI and not the bucket's self-link. The bucket must exist
///   in the same project and be readable by the load balancer's service
///   identity (`allUsers`-readable for public CDN serving, or granted
///   via the Cloud CDN signed-URL key for private content).
///
/// Cross-resource references:
/// - [edgeSecurityPolicy] is the self-link of a
///   `google_compute_security_policy` of type `CLOUD_ARMOR_EDGE`
///   (distinct from a regular Cloud Armor policy — edge policies attach
///   at the load balancer's edge, ahead of the cache). Use
///   `var.security_policy_id` in real configs, such as
///   `projects/p/global/securityPolicies/edge-deny-all`.
/// - The compositional inverse is at a URL map: a
///   `google_compute_url_map.path_rule.service` references this
///   bucket's [selfLink].
///
/// Example (CDN-fronted static assets with custom cache headers):
/// ```dart
/// final assets = GoogleComputeBackendBucket(
///   'static_assets',
///   name: TfArg.literal('static-assets'),
///   bucketName: .literal('my-static-assets'),
///   enableCdn: TfArg.literal(true),
///   cdnPolicy: ComputeBackendBucketCdnPolicy(
///     cacheMode: BackendBucketCacheMode.cacheAllStatic,
///     defaultTtl: .literal(3600),
///     maxTtl: .literal(86400),
///     clientTtl: .literal(3600),
///     negativeCaching: .literal(true),
///     negativeCachingPolicy: [
///       .new(code: .literal(404), ttl: .literal(120)),
///       .new(code: .literal(410), ttl: .literal(120)),
///     ],
///     serveWhileStale: .literal(60),
///   ),
///   customResponseHeaders: TfArg.literal([
///     'X-Cache: \$(cache_status)',
///   ]),
///   compressionMode:
///       BackendBucketCompressionMode.automatic,
/// );
/// ```
///
/// Example (private bucket fronted by Cloud Armor edge policy):
/// ```dart
/// final secured = GoogleComputeBackendBucket(
///   'secured_assets',
///   name: TfArg.literal('secured-assets'),
///   bucketName: .literal('private-static-assets'),
///   enableCdn: TfArg.literal(true),
///   edgeSecurityPolicy: .literal(
///     // var.security_policy_id — a CLOUD_ARMOR_EDGE-typed
///     // google_compute_security_policy self-link.
///     'projects/p/global/securityPolicies/edge-rate-limit',
///   ),
/// );
/// ```
///
/// Nested-type prefix: every helper class for a `cdn_policy` sub-block
/// is `BackendBucket`-prefixed (e.g. [ComputeBackendBucketCdnPolicy],
/// [ComputeBackendBucketCdnCacheKeyPolicy],
/// [ComputeBackendBucketCdnNegativeCachingPolicy],
/// [ComputeBackendBucketCdnBypassCacheOnRequestHeader]). The shape mirrors the
/// `BackendService*` family but is a **distinct type** — the bucket and
/// service CDN configurations are not interchangeable, even where the
/// schema field names agree.
///
/// Composition pattern: extends `Resource`
/// for runtime behavior.
final class GoogleComputeBackendBucket extends Resource {
  GoogleComputeBackendBucket(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleStorageBucket> bucketName,
    TfArg<String>? description,
    TfArg<bool>? enableCdn,
    BackendBucketCompressionMode? compressionMode,
    TfArg<List<String>>? customResponseHeaders,
    RefTo<GoogleComputeSecurityPolicy>? edgeSecurityPolicy,
    BackendBucketLoadBalancingScheme? loadBalancingScheme,
    ComputeBackendBucketCdnPolicy? cdnPolicy,
    ComputeBackendBucketParams? params,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'bucket_name': bucketName.encodeAs('name'),
           'description': ?description,
           'enable_cdn': ?enableCdn,
           'compression_mode': ?compressionMode,
           'custom_response_headers': ?customResponseHeaders,
           'edge_security_policy': ?edgeSecurityPolicy?.encodeAs('id'),
           'load_balancing_scheme': ?loadBalancingScheme,
           if (cdnPolicy != null)
             'cdn_policy': TfArg.literal([cdnPolicy.toArgMap()]),
           if (params != null) 'params': TfArg.literal([params.toArgMap()]),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_backend_bucket';

  @override
  Set<String> get sensitiveFields => _googleComputeBackendBucketSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeBackendBucket>`.
  RefTo<GoogleComputeBackendBucket> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');

  /// Reference to `compression_mode` attribute.
  TfRef<String> get compressionMode =>
      TfRef.attribute<String>(this, 'compression_mode');

  /// Reference to `custom_response_headers` attribute.
  TfRef<List<String>> get customResponseHeaders =>
      TfRef.attribute<List<String>>(this, 'custom_response_headers');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `edge_security_policy` attribute.
  TfRef<String> get edgeSecurityPolicy =>
      TfRef.attribute<String>(this, 'edge_security_policy');

  /// Reference to `enable_cdn` attribute.
  TfRef<bool> get enableCdn => TfRef.attribute<bool>(this, 'enable_cdn');

  /// Reference to `load_balancing_scheme` attribute.
  TfRef<String> get loadBalancingScheme =>
      TfRef.attribute<String>(this, 'load_balancing_scheme');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
