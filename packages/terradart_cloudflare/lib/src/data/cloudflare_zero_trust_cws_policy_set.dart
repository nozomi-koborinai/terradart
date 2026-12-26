// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_deployment.dart'
    show CloudflareZeroTrustCwsDeployment;
import '../zero_trust/cloudflare_zero_trust_cws_policy_set.dart';

/// Sensitive field paths for `cloudflare_zero_trust_cws_policy_set`.
const Set<String> _cloudflareZeroTrustCwsPolicySetSensitive = <String>{};

/// Exactly one of `policy_set_id`, `filter` on `data.cloudflare_zero_trust_cws_policy_set`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.policySetId(...)`.
sealed class DataZeroTrustCwsPolicySetLookup {
  const DataZeroTrustCwsPolicySetLookup();

  /// Sets `policy_set_id`.
  const factory DataZeroTrustCwsPolicySetLookup.policySetId(
    TfArg<String> policySetId,
  ) = DataZeroTrustCwsPolicySetLookupPolicySetId;

  /// Sets `filter`.
  const factory DataZeroTrustCwsPolicySetLookup.filter(
    DataZeroTrustCwsPolicySetFilter filter,
  ) = DataZeroTrustCwsPolicySetLookupFilter;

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

/// The [DataZeroTrustCwsPolicySetLookup.policySetId] choice: sets `policy_set_id`.
final class DataZeroTrustCwsPolicySetLookupPolicySetId
    extends DataZeroTrustCwsPolicySetLookup {
  const DataZeroTrustCwsPolicySetLookupPolicySetId(this.policySetId);

  final TfArg<String> policySetId;

  @internal
  @override
  String get blockKey => 'policy_set_id';

  @internal
  @override
  Map<String, Object?> encode() => {'policy_set_id': policySetId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'policy_set_id': policySetId};
}

/// The [DataZeroTrustCwsPolicySetLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsPolicySetLookupFilter
    extends DataZeroTrustCwsPolicySetLookup {
  const DataZeroTrustCwsPolicySetLookupFilter(this.filter);

  final DataZeroTrustCwsPolicySetFilter filter;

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
/// `cloudflare_zero_trust_cws_policy_set` (derived from provider schema).
@immutable
final class DataZeroTrustCwsPolicySetFilter {
  const DataZeroTrustCwsPolicySetFilter({
    this.deploymentId,
    this.direction,
    this.name,
    this.order,
  });

  final RefTo<CloudflareZeroTrustCwsDeployment>? deploymentId;

  final DataZeroTrustCwsPolicySetDirection? direction;

  final TfArg<String>? name;

  final DataZeroTrustCwsPolicySetOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'deployment_id': ?deploymentId?.encodeAs('id').toTfJson(),
    'direction': ?direction?.toTfJson(),
    'name': ?name?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsPolicySetDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsPolicySetDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsPolicySetDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsPolicySetDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataZeroTrustCwsPolicySetDirection._(TfArgLiteral('asc'));
  static const desc = DataZeroTrustCwsPolicySetDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsPolicySetDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsPolicySetOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsPolicySetOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsPolicySetOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsPolicySetOrder.arg(TfArg<String> arg) : this._(arg);

  static const name = DataZeroTrustCwsPolicySetOrder._(TfArgLiteral('name'));
  static const createdAt = DataZeroTrustCwsPolicySetOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsPolicySetOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsPolicySetOrder> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_policy_set`.
final class DataCloudflareZeroTrustCwsPolicySet extends Data {
  DataCloudflareZeroTrustCwsPolicySet(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsPolicySetLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_cws_policy_set';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustCwsPolicySetSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_policy_set` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsPolicySet>`.
  RefTo<CloudflareZeroTrustCwsPolicySet> get ref =>
      refAs<CloudflareZeroTrustCwsPolicySet>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `exclude_workload_ids` attribute.
  TfRef<List<String>> get excludeWorkloadIds =>
      TfRef.attribute<List<String>>(this, 'exclude_workload_ids');

  /// Reference to `include_workload_ids` attribute.
  TfRef<List<String>> get includeWorkloadIds =>
      TfRef.attribute<List<String>>(this, 'include_workload_ids');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `policy_set_id` attribute.
  TfRef<String> get policySetId =>
      TfRef.attribute<String>(this, 'policy_set_id');
}
