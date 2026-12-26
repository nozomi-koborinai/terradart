// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_tenant_structure.dart'
    show CloudflareZeroTrustCwsTenantStructure;
import '../zero_trust/cloudflare_zero_trust_cws_tenant_structure_node.dart';

/// Sensitive field paths for `cloudflare_zero_trust_cws_tenant_structure_node`.
const Set<String> _cloudflareZeroTrustCwsTenantStructureNodeSensitive =
    <String>{};

/// Exactly one of `filter`, `node_id` on `data.cloudflare_zero_trust_cws_tenant_structure_node`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.filter(...)`.
sealed class DataZeroTrustCwsTenantStructureNodeLookup {
  const DataZeroTrustCwsTenantStructureNodeLookup();

  /// Sets `filter`.
  const factory DataZeroTrustCwsTenantStructureNodeLookup.filter(
    DataZeroTrustCwsTenantStructureNodeFilter filter,
  ) = DataZeroTrustCwsTenantStructureNodeLookupFilter;

  /// Sets `node_id`.
  const factory DataZeroTrustCwsTenantStructureNodeLookup.nodeId(
    TfArg<String> nodeId,
  ) = DataZeroTrustCwsTenantStructureNodeLookupNodeId;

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

/// The [DataZeroTrustCwsTenantStructureNodeLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsTenantStructureNodeLookupFilter
    extends DataZeroTrustCwsTenantStructureNodeLookup {
  const DataZeroTrustCwsTenantStructureNodeLookupFilter(this.filter);

  final DataZeroTrustCwsTenantStructureNodeFilter filter;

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

/// The [DataZeroTrustCwsTenantStructureNodeLookup.nodeId] choice: sets `node_id`.
final class DataZeroTrustCwsTenantStructureNodeLookupNodeId
    extends DataZeroTrustCwsTenantStructureNodeLookup {
  const DataZeroTrustCwsTenantStructureNodeLookupNodeId(this.nodeId);

  final TfArg<String> nodeId;

  @internal
  @override
  String get blockKey => 'node_id';

  @internal
  @override
  Map<String, Object?> encode() => {'node_id': nodeId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'node_id': nodeId};
}

/// Typed helper for the `filter` block of
/// `cloudflare_zero_trust_cws_tenant_structure_node` (derived from provider schema).
@immutable
final class DataZeroTrustCwsTenantStructureNodeFilter {
  const DataZeroTrustCwsTenantStructureNodeFilter({
    this.direction,
    this.name,
    this.nativeId,
    this.nodeKind,
    this.order,
    this.parent,
  });

  final DataZeroTrustCwsTenantStructureNodeDirection? direction;

  final TfArg<String>? name;

  final TfArg<String>? nativeId;

  final TfArg<String>? nodeKind;

  final DataZeroTrustCwsTenantStructureNodeOrder? order;

  final TfArg<String>? parent;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'name': ?name?.toTfJson(),
    'native_id': ?nativeId?.toTfJson(),
    'node_kind': ?nodeKind?.toTfJson(),
    'order': ?order?.toTfJson(),
    'parent': ?parent?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsTenantStructureNodeDirection._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataZeroTrustCwsTenantStructureNodeDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsTenantStructureNodeDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsTenantStructureNodeDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustCwsTenantStructureNodeDirection._(
    TfArgLiteral('asc'),
  );
  static const desc = DataZeroTrustCwsTenantStructureNodeDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsTenantStructureNodeDirection> values = [
    asc,
    desc,
  ];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsTenantStructureNodeOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsTenantStructureNodeOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsTenantStructureNodeOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsTenantStructureNodeOrder.arg(TfArg<String> arg)
    : this._(arg);

  static const name = DataZeroTrustCwsTenantStructureNodeOrder._(
    TfArgLiteral('name'),
  );
  static const createdAt = DataZeroTrustCwsTenantStructureNodeOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsTenantStructureNodeOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsTenantStructureNodeOrder> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_tenant_structure_node`.
final class DataCloudflareZeroTrustCwsTenantStructureNode extends Data {
  DataCloudflareZeroTrustCwsTenantStructureNode(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsTenantStructureNodeLookup lookup,
    required RefTo<CloudflareZeroTrustCwsTenantStructure> structureId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           ...lookup.argMap,
           'structure_id': structureId.encodeAs('id'),
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_cws_tenant_structure_node';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsTenantStructureNodeSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_tenant_structure_node` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsTenantStructureNode>`.
  RefTo<CloudflareZeroTrustCwsTenantStructureNode> get ref =>
      refAs<CloudflareZeroTrustCwsTenantStructureNode>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `native_id` attribute.
  TfRef<String> get nativeId => TfRef.attribute<String>(this, 'native_id');

  /// Reference to `node_kind` attribute.
  TfRef<String> get nodeKind => TfRef.attribute<String>(this, 'node_kind');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `node_id` attribute.
  TfRef<String> get nodeId => TfRef.attribute<String>(this, 'node_id');

  /// Reference to `structure_id` attribute.
  TfRef<String> get structureId =>
      TfRef.attribute<String>(this, 'structure_id');
}
