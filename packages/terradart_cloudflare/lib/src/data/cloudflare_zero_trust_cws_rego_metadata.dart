// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_rego_metadata.dart';

/// Sensitive field paths for `cloudflare_zero_trust_cws_rego_metadata`.
const Set<String> _cloudflareZeroTrustCwsRegoMetadataSensitive = <String>{};

/// Exactly one of `rego_metadata_id`, `filter` on `data.cloudflare_zero_trust_cws_rego_metadata`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.regoMetadataId(...)`.
sealed class DataZeroTrustCwsRegoMetadataLookup {
  const DataZeroTrustCwsRegoMetadataLookup();

  /// Sets `rego_metadata_id`.
  const factory DataZeroTrustCwsRegoMetadataLookup.regoMetadataId(
    TfArg<String> regoMetadataId,
  ) = DataZeroTrustCwsRegoMetadataLookupRegoMetadataId;

  /// Sets `filter`.
  const factory DataZeroTrustCwsRegoMetadataLookup.filter(
    DataZeroTrustCwsRegoMetadataFilter filter,
  ) = DataZeroTrustCwsRegoMetadataLookupFilter;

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

/// The [DataZeroTrustCwsRegoMetadataLookup.regoMetadataId] choice: sets `rego_metadata_id`.
final class DataZeroTrustCwsRegoMetadataLookupRegoMetadataId
    extends DataZeroTrustCwsRegoMetadataLookup {
  const DataZeroTrustCwsRegoMetadataLookupRegoMetadataId(this.regoMetadataId);

  final TfArg<String> regoMetadataId;

  @internal
  @override
  String get blockKey => 'rego_metadata_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rego_metadata_id': regoMetadataId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'rego_metadata_id': regoMetadataId,
  };
}

/// The [DataZeroTrustCwsRegoMetadataLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsRegoMetadataLookupFilter
    extends DataZeroTrustCwsRegoMetadataLookup {
  const DataZeroTrustCwsRegoMetadataLookupFilter(this.filter);

  final DataZeroTrustCwsRegoMetadataFilter filter;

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
/// `cloudflare_zero_trust_cws_rego_metadata` (derived from provider schema).
@immutable
final class DataZeroTrustCwsRegoMetadataFilter {
  const DataZeroTrustCwsRegoMetadataFilter({
    this.direction,
    this.importPath,
    this.name,
    this.order,
  });

  final DataZeroTrustCwsRegoMetadataDirection? direction;

  final TfArg<String>? importPath;

  final TfArg<String>? name;

  final DataZeroTrustCwsRegoMetadataOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'import_path': ?importPath?.toTfJson(),
    'name': ?name?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsRegoMetadataDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsRegoMetadataDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsRegoMetadataDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsRegoMetadataDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCwsRegoMetadataDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCwsRegoMetadataDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsRegoMetadataDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsRegoMetadataOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsRegoMetadataOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsRegoMetadataOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsRegoMetadataOrder.arg(TfArg<String> arg) : this._(arg);

  static const name = DataZeroTrustCwsRegoMetadataOrder._(TfArgLiteral('name'));
  static const createdAt = DataZeroTrustCwsRegoMetadataOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsRegoMetadataOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsRegoMetadataOrder> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_rego_metadata`.
final class DataCloudflareZeroTrustCwsRegoMetadata extends Data {
  DataCloudflareZeroTrustCwsRegoMetadata(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsRegoMetadataLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_cws_rego_metadata';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsRegoMetadataSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_rego_metadata` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsRegoMetadata>`.
  RefTo<CloudflareZeroTrustCwsRegoMetadata> get ref =>
      refAs<CloudflareZeroTrustCwsRegoMetadata>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `data` attribute.
  TfRef<String> get data => TfRef.attribute<String>(this, 'data');

  /// Reference to `import_path` attribute.
  TfRef<String> get importPath => TfRef.attribute<String>(this, 'import_path');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `rego_metadata_id` attribute.
  TfRef<String> get regoMetadataId =>
      TfRef.attribute<String>(this, 'rego_metadata_id');
}
