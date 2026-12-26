// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_search_namespace.dart';

/// Sensitive field paths for `cloudflare_ai_search_namespace`.
const Set<String> _cloudflareAiSearchNamespaceSensitive = <String>{};

/// Exactly one of `name`, `filter` on `data.cloudflare_ai_search_namespace`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataAiSearchNamespaceLookup {
  const DataAiSearchNamespaceLookup();

  /// Sets `name`.
  const factory DataAiSearchNamespaceLookup.name(TfArg<String> name) =
      DataAiSearchNamespaceLookupName;

  /// Sets `filter`.
  const factory DataAiSearchNamespaceLookup.filter(
    DataAiSearchNamespaceFilter filter,
  ) = DataAiSearchNamespaceLookupFilter;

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

/// The [DataAiSearchNamespaceLookup.name] choice: sets `name`.
final class DataAiSearchNamespaceLookupName
    extends DataAiSearchNamespaceLookup {
  const DataAiSearchNamespaceLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [DataAiSearchNamespaceLookup.filter] choice: sets `filter`.
final class DataAiSearchNamespaceLookupFilter
    extends DataAiSearchNamespaceLookup {
  const DataAiSearchNamespaceLookupFilter(this.filter);

  final DataAiSearchNamespaceFilter filter;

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
/// `cloudflare_ai_search_namespace` (derived from provider schema).
@immutable
final class DataAiSearchNamespaceFilter {
  const DataAiSearchNamespaceFilter({this.search});

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {'search': ?search?.toTfJson()};
}

/// Factory wrapper for `cloudflare_ai_search_namespace`.
///
/// Accepted Permissions
///
/// - `AI Search Metadata Read` - `AI Search Read` - `AI Search Write` - `Auto
/// Rag Read` - `Auto Rag Write`
final class DataCloudflareAiSearchNamespace extends Data {
  DataCloudflareAiSearchNamespace(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataAiSearchNamespaceLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_ai_search_namespace';

  @override
  Set<String> get sensitiveFields => _cloudflareAiSearchNamespaceSensitive;

  /// A reference to the `cloudflare_ai_search_namespace` this data source reads, for
  /// arguments typed `RefTo<CloudflareAiSearchNamespace>`.
  RefTo<CloudflareAiSearchNamespace> get ref =>
      refAs<CloudflareAiSearchNamespace>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `public_endpoint_id` attribute.
  TfRef<String> get publicEndpointId =>
      TfRef.attribute<String>(this, 'public_endpoint_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
