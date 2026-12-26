// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_gateway.dart';

/// Sensitive field paths for `cloudflare_ai_gateway`.
const Set<String> _cloudflareAiGatewaySensitive = <String>{};

/// Exactly one of `id`, `filter` on `data.cloudflare_ai_gateway`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataAiGatewayLookup {
  const DataAiGatewayLookup();

  /// Sets `id`.
  const factory DataAiGatewayLookup.id(TfArg<String> id) =
      DataAiGatewayLookupId;

  /// Sets `filter`.
  const factory DataAiGatewayLookup.filter(DataAiGatewayFilter filter) =
      DataAiGatewayLookupFilter;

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

/// The [DataAiGatewayLookup.id] choice: sets `id`.
final class DataAiGatewayLookupId extends DataAiGatewayLookup {
  const DataAiGatewayLookupId(this.id);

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

/// The [DataAiGatewayLookup.filter] choice: sets `filter`.
final class DataAiGatewayLookupFilter extends DataAiGatewayLookup {
  const DataAiGatewayLookupFilter(this.filter);

  final DataAiGatewayFilter filter;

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
/// `cloudflare_ai_gateway` (derived from provider schema).
@immutable
final class DataAiGatewayFilter {
  const DataAiGatewayFilter({this.search});

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {'search': ?search?.toTfJson()};
}

/// Factory wrapper for `cloudflare_ai_gateway`.
///
/// Accepted Permissions
///
/// - `AI Gateway Metadata Read` - `AI Gateway Read` - `AI Gateway Write` - `AI
/// Search Index Engine` - `Auto Rag Write Run Engine`
final class DataCloudflareAiGateway extends Data {
  DataCloudflareAiGateway(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataAiGatewayLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_ai_gateway';

  @override
  Set<String> get sensitiveFields => _cloudflareAiGatewaySensitive;

  /// A reference to the `cloudflare_ai_gateway` this data source reads, for
  /// arguments typed `RefTo<CloudflareAiGateway>`.
  RefTo<CloudflareAiGateway> get ref => refAs<CloudflareAiGateway>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication` attribute.
  TfRef<bool> get authentication =>
      TfRef.attribute<bool>(this, 'authentication');

  /// Reference to `byok_only` attribute.
  TfRef<bool> get byokOnly => TfRef.attribute<bool>(this, 'byok_only');

  /// Reference to `cache_invalidate_on_update` attribute.
  TfRef<bool> get cacheInvalidateOnUpdate =>
      TfRef.attribute<bool>(this, 'cache_invalidate_on_update');

  /// Reference to `cache_ttl` attribute.
  TfRef<num> get cacheTtl => TfRef.attribute<num>(this, 'cache_ttl');

  /// Reference to `collect_logs` attribute.
  TfRef<bool> get collectLogs => TfRef.attribute<bool>(this, 'collect_logs');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `fedramp_level` attribute.
  TfRef<String> get fedrampLevel =>
      TfRef.attribute<String>(this, 'fedramp_level');

  /// Reference to `fedramp_mode` attribute.
  TfRef<String> get fedrampMode =>
      TfRef.attribute<String>(this, 'fedramp_mode');

  /// Reference to `internal_id` attribute.
  TfRef<String> get internalId => TfRef.attribute<String>(this, 'internal_id');

  /// Reference to `is_default` attribute.
  TfRef<bool> get isDefault => TfRef.attribute<bool>(this, 'is_default');

  /// Reference to `log_classification` attribute.
  TfRef<bool> get logClassification =>
      TfRef.attribute<bool>(this, 'log_classification');

  /// Reference to `log_management` attribute.
  TfRef<num> get logManagement => TfRef.attribute<num>(this, 'log_management');

  /// Reference to `log_management_strategy` attribute.
  TfRef<String> get logManagementStrategy =>
      TfRef.attribute<String>(this, 'log_management_strategy');

  /// Reference to `logpush` attribute.
  TfRef<bool> get logpush => TfRef.attribute<bool>(this, 'logpush');

  /// Reference to `logpush_public_key` attribute.
  TfRef<String> get logpushPublicKey =>
      TfRef.attribute<String>(this, 'logpush_public_key');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `multiprovider_enabled` attribute.
  TfRef<bool> get multiproviderEnabled =>
      TfRef.attribute<bool>(this, 'multiprovider_enabled');

  /// Reference to `rate_limiting_interval` attribute.
  TfRef<num> get rateLimitingInterval =>
      TfRef.attribute<num>(this, 'rate_limiting_interval');

  /// Reference to `rate_limiting_limit` attribute.
  TfRef<num> get rateLimitingLimit =>
      TfRef.attribute<num>(this, 'rate_limiting_limit');

  /// Reference to `rate_limiting_technique` attribute.
  TfRef<String> get rateLimitingTechnique =>
      TfRef.attribute<String>(this, 'rate_limiting_technique');

  /// Reference to `retry_backoff` attribute.
  TfRef<String> get retryBackoff =>
      TfRef.attribute<String>(this, 'retry_backoff');

  /// Reference to `retry_delay` attribute.
  TfRef<num> get retryDelay => TfRef.attribute<num>(this, 'retry_delay');

  /// Reference to `retry_max_attempts` attribute.
  TfRef<num> get retryMaxAttempts =>
      TfRef.attribute<num>(this, 'retry_max_attempts');

  /// Reference to `store_id` attribute.
  TfRef<String> get storeId => TfRef.attribute<String>(this, 'store_id');

  /// Reference to `workers_ai_billing_mode` attribute.
  TfRef<String> get workersAiBillingMode =>
      TfRef.attribute<String>(this, 'workers_ai_billing_mode');

  /// Reference to `zdr` attribute.
  TfRef<bool> get zdr => TfRef.attribute<bool>(this, 'zdr');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
