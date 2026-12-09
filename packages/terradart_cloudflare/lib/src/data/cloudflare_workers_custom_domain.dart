// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import '../workers/cloudflare_workers_custom_domain.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_workers_custom_domain`.
const Set<String> _cloudflareWorkersCustomDomainSensitive = <String>{};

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

  final TfArg<String>? zoneName;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'environment': ?environment?.toTfJson(),
    'hostname': ?hostname?.toTfJson(),
    'previews_enabled': ?previewsEnabled?.toTfJson(),
    'service': ?service?.toTfJson(),
    'zone_id': ?zoneId?.encodeAs('id').toTfJson(),
    'zone_name': ?zoneName?.toTfJson(),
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
  static const String tfType = 'cloudflare_workers_custom_domain';

  DataCloudflareWorkersCustomDomain(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? domainId,
    DataWorkersCustomDomainFilter? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'domain_id': ?domainId,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersCustomDomainSensitive;

  /// A reference to the `cloudflare_workers_custom_domain` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersCustomDomain>`.
  RefTo<CloudflareWorkersCustomDomain> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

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
