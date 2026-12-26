// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_workers_custom_domain.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_workers_custom_domain`.
const Set<String> _cloudflareWorkersCustomDomainSensitive = <String>{};

/// Exactly one of `domain_id`, `filter` on `data.cloudflare_workers_custom_domain`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.domainId(...)`.
sealed class DataWorkersCustomDomainLookup {
  const DataWorkersCustomDomainLookup();

  /// Sets `domain_id`.
  const factory DataWorkersCustomDomainLookup.domainId(TfArg<String> domainId) =
      DataWorkersCustomDomainLookupDomainId;

  /// Sets `filter`.
  const factory DataWorkersCustomDomainLookup.filter(
    DataWorkersCustomDomainFilter filter,
  ) = DataWorkersCustomDomainLookupFilter;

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

/// The [DataWorkersCustomDomainLookup.domainId] choice: sets `domain_id`.
final class DataWorkersCustomDomainLookupDomainId
    extends DataWorkersCustomDomainLookup {
  const DataWorkersCustomDomainLookupDomainId(this.domainId);

  final TfArg<String> domainId;

  @internal
  @override
  String get blockKey => 'domain_id';

  @internal
  @override
  Map<String, Object?> encode() => {'domain_id': domainId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'domain_id': domainId};
}

/// The [DataWorkersCustomDomainLookup.filter] choice: sets `filter`.
final class DataWorkersCustomDomainLookupFilter
    extends DataWorkersCustomDomainLookup {
  const DataWorkersCustomDomainLookupFilter(this.filter);

  final DataWorkersCustomDomainFilter filter;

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
/// `cloudflare_workers_custom_domain` (derived from provider schema).
@immutable
final class DataWorkersCustomDomainFilter {
  const DataWorkersCustomDomainFilter({
    this.enabled,
    this.environment,
    this.hostname,
    this.previewsEnabled,
    this.service,
    this.zoneId,
    this.zoneName,
  });

  final TfArg<bool>? enabled;

  final TfArg<String>? environment;

  final TfArg<String>? hostname;

  final TfArg<bool>? previewsEnabled;

  final TfArg<String>? service;

  final RefTo<CloudflareZone>? zoneId;

  final RefTo<CloudflareZone>? zoneName;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'environment': ?environment?.toTfJson(),
    'hostname': ?hostname?.toTfJson(),
    'previews_enabled': ?previewsEnabled?.toTfJson(),
    'service': ?service?.toTfJson(),
    'zone_id': ?zoneId?.encodeAs('id').toTfJson(),
    'zone_name': ?zoneName?.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_workers_custom_domain`.
///
/// Accepted Permissions
///
/// - `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` -
/// `Workers Metadata Read-Only` - `Workers Scripts Read` - `Workers Scripts
/// Write`
final class DataCloudflareWorkersCustomDomain extends Data {
  DataCloudflareWorkersCustomDomain(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataWorkersCustomDomainLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_workers_custom_domain';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersCustomDomainSensitive;

  /// A reference to the `cloudflare_workers_custom_domain` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersCustomDomain>`.
  RefTo<CloudflareWorkersCustomDomain> get ref =>
      refAs<CloudflareWorkersCustomDomain>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cert_id` attribute.
  TfRef<String> get certId => TfRef.attribute<String>(this, 'cert_id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `environment` attribute.
  TfRef<String> get environment => TfRef.attribute<String>(this, 'environment');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `previews_enabled` attribute.
  TfRef<bool> get previewsEnabled =>
      TfRef.attribute<bool>(this, 'previews_enabled');

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');

  /// Reference to `zone_name` attribute.
  TfRef<String> get zoneName => TfRef.attribute<String>(this, 'zone_name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `domain_id` attribute.
  TfRef<String> get domainId => TfRef.attribute<String>(this, 'domain_id');
}
