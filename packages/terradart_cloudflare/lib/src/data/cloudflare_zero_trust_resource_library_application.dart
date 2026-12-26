// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_resource_library_application.dart';

/// Sensitive field paths for `cloudflare_zero_trust_resource_library_application`.
const Set<String> _cloudflareZeroTrustResourceLibraryApplicationSensitive =
    <String>{};

/// Exactly one of `id`, `filter` on `data.cloudflare_zero_trust_resource_library_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataZeroTrustResourceLibraryApplicationLookup {
  const DataZeroTrustResourceLibraryApplicationLookup();

  /// Sets `id`.
  const factory DataZeroTrustResourceLibraryApplicationLookup.id(
    TfArg<num> id,
  ) = DataZeroTrustResourceLibraryApplicationLookupId;

  /// Sets `filter`.
  const factory DataZeroTrustResourceLibraryApplicationLookup.filter(
    DataZeroTrustResourceLibraryApplicationFilter filter,
  ) = DataZeroTrustResourceLibraryApplicationLookupFilter;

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

/// The [DataZeroTrustResourceLibraryApplicationLookup.id] choice: sets `id`.
final class DataZeroTrustResourceLibraryApplicationLookupId
    extends DataZeroTrustResourceLibraryApplicationLookup {
  const DataZeroTrustResourceLibraryApplicationLookupId(this.id);

  final TfArg<num> id;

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

/// The [DataZeroTrustResourceLibraryApplicationLookup.filter] choice: sets `filter`.
final class DataZeroTrustResourceLibraryApplicationLookupFilter
    extends DataZeroTrustResourceLibraryApplicationLookup {
  const DataZeroTrustResourceLibraryApplicationLookupFilter(this.filter);

  final DataZeroTrustResourceLibraryApplicationFilter filter;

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
/// `cloudflare_zero_trust_resource_library_application` (derived from provider schema).
@immutable
final class DataZeroTrustResourceLibraryApplicationFilter {
  const DataZeroTrustResourceLibraryApplicationFilter({
    this.fields,
    this.filter,
    this.limit,
    this.lookup,
    this.offset,
    this.orderBy,
    this.search,
  });

  final TfArg<String>? fields;

  final TfArg<String>? filter;

  final TfArg<num>? limit;

  final TfArg<String>? lookup;

  final TfArg<num>? offset;

  final TfArg<String>? orderBy;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'fields': ?fields?.toTfJson(),
    'filter': ?filter?.toTfJson(),
    'limit': ?limit?.toTfJson(),
    'lookup': ?lookup?.toTfJson(),
    'offset': ?offset?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_resource_library_application`.
///
/// Accepted Permissions
///
/// - `Resource Library Read` - `Resource Library Write` - `Zero Trust Read` -
/// `Zero Trust Write`
final class DataCloudflareZeroTrustResourceLibraryApplication extends Data {
  DataCloudflareZeroTrustResourceLibraryApplication(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustResourceLibraryApplicationLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType =
      'cloudflare_zero_trust_resource_library_application';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustResourceLibraryApplicationSensitive;

  /// A reference to the `cloudflare_zero_trust_resource_library_application` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustResourceLibraryApplication>`.
  RefTo<CloudflareZeroTrustResourceLibraryApplication> get ref =>
      refAs<CloudflareZeroTrustResourceLibraryApplication>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application_confidence_score` attribute.
  TfRef<num> get applicationConfidenceScore =>
      TfRef.attribute<num>(this, 'application_confidence_score');

  /// Reference to `application_score_composition` attribute.
  TfRef<String> get applicationScoreComposition =>
      TfRef.attribute<String>(this, 'application_score_composition');

  /// Reference to `application_source` attribute.
  TfRef<String> get applicationSource =>
      TfRef.attribute<String>(this, 'application_source');

  /// Reference to `application_type` attribute.
  TfRef<String> get applicationType =>
      TfRef.attribute<String>(this, 'application_type');

  /// Reference to `application_type_description` attribute.
  TfRef<String> get applicationTypeDescription =>
      TfRef.attribute<String>(this, 'application_type_description');

  /// Reference to `category_id` attribute.
  TfRef<num> get categoryId => TfRef.attribute<num>(this, 'category_id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `gen_ai_score` attribute.
  TfRef<num> get genAiScore => TfRef.attribute<num>(this, 'gen_ai_score');

  /// Reference to `hostnames` attribute.
  TfRef<List<String>> get hostnames =>
      TfRef.attribute<List<String>>(this, 'hostnames');

  /// Reference to `human_id` attribute.
  TfRef<String> get humanId => TfRef.attribute<String>(this, 'human_id');

  /// Reference to `ip_subnets` attribute.
  TfRef<List<String>> get ipSubnets =>
      TfRef.attribute<List<String>>(this, 'ip_subnets');

  /// Reference to `port_protocols` attribute.
  TfRef<List<String>> get portProtocols =>
      TfRef.attribute<List<String>>(this, 'port_protocols');

  /// Reference to `support_domains` attribute.
  TfRef<List<String>> get supportDomains =>
      TfRef.attribute<List<String>>(this, 'support_domains');

  /// Reference to `supported` attribute.
  TfRef<List<String>> get supported =>
      TfRef.attribute<List<String>>(this, 'supported');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
