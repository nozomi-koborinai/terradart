// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_tenant_structure.dart';

/// Sensitive field paths for `cloudflare_zero_trust_cws_tenant_structure`.
const Set<String> _cloudflareZeroTrustCwsTenantStructureSensitive = <String>{};

/// Exactly one of `structure_id`, `filter` on `data.cloudflare_zero_trust_cws_tenant_structure`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.structureId(...)`.
sealed class DataZeroTrustCwsTenantStructureLookup {
  const DataZeroTrustCwsTenantStructureLookup();

  /// Sets `structure_id`.
  const factory DataZeroTrustCwsTenantStructureLookup.structureId(
    TfArg<String> structureId,
  ) = DataZeroTrustCwsTenantStructureLookupStructureId;

  /// Sets `filter`.
  const factory DataZeroTrustCwsTenantStructureLookup.filter(
    DataZeroTrustCwsTenantStructureFilter filter,
  ) = DataZeroTrustCwsTenantStructureLookupFilter;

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

/// The [DataZeroTrustCwsTenantStructureLookup.structureId] choice: sets `structure_id`.
final class DataZeroTrustCwsTenantStructureLookupStructureId
    extends DataZeroTrustCwsTenantStructureLookup {
  const DataZeroTrustCwsTenantStructureLookupStructureId(this.structureId);

  final TfArg<String> structureId;

  @internal
  @override
  String get blockKey => 'structure_id';

  @internal
  @override
  Map<String, Object?> encode() => {'structure_id': structureId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'structure_id': structureId};
}

/// The [DataZeroTrustCwsTenantStructureLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsTenantStructureLookupFilter
    extends DataZeroTrustCwsTenantStructureLookup {
  const DataZeroTrustCwsTenantStructureLookupFilter(this.filter);

  final DataZeroTrustCwsTenantStructureFilter filter;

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
/// `cloudflare_zero_trust_cws_tenant_structure` (derived from provider schema).
@immutable
final class DataZeroTrustCwsTenantStructureFilter {
  const DataZeroTrustCwsTenantStructureFilter({
    this.direction,
    this.importPath,
    this.name,
    this.order,
  });

  final DataZeroTrustCwsTenantStructureDirection? direction;

  final TfArg<String>? importPath;

  final TfArg<String>? name;

  final DataZeroTrustCwsTenantStructureOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'import_path': ?importPath?.toTfJson(),
    'name': ?name?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsTenantStructureDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsTenantStructureDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsTenantStructureDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsTenantStructureDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCwsTenantStructureDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCwsTenantStructureDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsTenantStructureDirection> values = [
    asc,
    desc,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsTenantStructureOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsTenantStructureOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsTenantStructureOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsTenantStructureOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const name = DataZeroTrustCwsTenantStructureOrder._(
    TfArgLiteral('name'),
  );
  static const createdAt = DataZeroTrustCwsTenantStructureOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsTenantStructureOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsTenantStructureOrder> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_tenant_structure`.
final class DataCloudflareZeroTrustCwsTenantStructure extends Data {
  DataCloudflareZeroTrustCwsTenantStructure(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsTenantStructureLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_cws_tenant_structure';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsTenantStructureSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_tenant_structure` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsTenantStructure>`.
  RefTo<CloudflareZeroTrustCwsTenantStructure> get ref =>
      refAs<CloudflareZeroTrustCwsTenantStructure>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application` attribute.
  TfRef<String> get application => TfRef.attribute<String>(this, 'application');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `import_path` attribute.
  TfRef<String> get importPath => TfRef.attribute<String>(this, 'import_path');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `structure_id` attribute.
  TfRef<String> get structureId =>
      TfRef.attribute<String>(this, 'structure_id');
}
