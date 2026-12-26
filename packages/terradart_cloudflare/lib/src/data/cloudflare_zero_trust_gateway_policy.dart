// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_gateway_policy.dart';

/// Sensitive field paths for `cloudflare_zero_trust_gateway_policy`.
const Set<String> _cloudflareZeroTrustGatewayPolicySensitive = <String>{};

/// Exactly one of `rule_id`, `filter` on `data.cloudflare_zero_trust_gateway_policy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.ruleId(...)`.
sealed class DataZeroTrustGatewayPolicyLookup {
  const DataZeroTrustGatewayPolicyLookup();

  /// Sets `rule_id`.
  const factory DataZeroTrustGatewayPolicyLookup.ruleId(TfArg<String> ruleId) =
      DataZeroTrustGatewayPolicyLookupRuleId;

  /// Sets `filter`.
  const factory DataZeroTrustGatewayPolicyLookup.filter(
    DataZeroTrustGatewayPolicyFilter filter,
  ) = DataZeroTrustGatewayPolicyLookupFilter;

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

/// The [DataZeroTrustGatewayPolicyLookup.ruleId] choice: sets `rule_id`.
final class DataZeroTrustGatewayPolicyLookupRuleId
    extends DataZeroTrustGatewayPolicyLookup {
  const DataZeroTrustGatewayPolicyLookupRuleId(this.ruleId);

  final TfArg<String> ruleId;

  @internal
  @override
  String get blockKey => 'rule_id';

  @internal
  @override
  Map<String, Object?> encode() => {'rule_id': ruleId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'rule_id': ruleId};
}

/// The [DataZeroTrustGatewayPolicyLookup.filter] choice: sets `filter`.
final class DataZeroTrustGatewayPolicyLookupFilter
    extends DataZeroTrustGatewayPolicyLookup {
  const DataZeroTrustGatewayPolicyLookupFilter(this.filter);

  final DataZeroTrustGatewayPolicyFilter filter;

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
/// `cloudflare_zero_trust_gateway_policy` (derived from provider schema).
@immutable
final class DataZeroTrustGatewayPolicyFilter {
  const DataZeroTrustGatewayPolicyFilter({
    this.direction,
    this.filter,
    this.orderBy,
    this.search,
  });

  final DataZeroTrustGatewayPolicyDirection? direction;

  final TfArg<List<String>>? filter;

  final DataZeroTrustGatewayPolicyOrderBy? orderBy;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'filter': ?filter?.toTfJson(),
    'order_by': ?orderBy?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustGatewayPolicyDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustGatewayPolicyDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustGatewayPolicyDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustGatewayPolicyDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const asc = DataZeroTrustGatewayPolicyDirection._(TfArgLiteral('asc'));
  static const desc = DataZeroTrustGatewayPolicyDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustGatewayPolicyDirection> values = [asc, desc];
}

/// `order_by` — derived from the provider schema description.
extension type const DataZeroTrustGatewayPolicyOrderBy._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustGatewayPolicyOrderBy.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustGatewayPolicyOrderBy.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustGatewayPolicyOrderBy.arg(TfArg<String> arg) : this._(arg);

  static const name = DataZeroTrustGatewayPolicyOrderBy._(TfArgLiteral('name'));
  static const createdAt = DataZeroTrustGatewayPolicyOrderBy._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustGatewayPolicyOrderBy._(
    TfArgLiteral('updated_at'),
  );
  static const precedence = DataZeroTrustGatewayPolicyOrderBy._(
    TfArgLiteral('precedence'),
  );

  static const List<DataZeroTrustGatewayPolicyOrderBy> values = [
    name,
    createdAt,
    updatedAt,
    precedence,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_gateway_policy`.
///
/// Accepted Permissions
///
/// - `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustGatewayPolicy extends Data {
  DataCloudflareZeroTrustGatewayPolicy(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustGatewayPolicyLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_gateway_policy';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustGatewayPolicySensitive;

  /// A reference to the `cloudflare_zero_trust_gateway_policy` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustGatewayPolicy>`.
  RefTo<CloudflareZeroTrustGatewayPolicy> get ref =>
      refAs<CloudflareZeroTrustGatewayPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `deleted_at` attribute.
  TfRef<String> get deletedAt => TfRef.attribute<String>(this, 'deleted_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `device_posture` attribute.
  TfRef<String> get devicePosture =>
      TfRef.attribute<String>(this, 'device_posture');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `filters` attribute.
  TfRef<List<String>> get filters =>
      TfRef.attribute<List<String>>(this, 'filters');

  /// Reference to `identity` attribute.
  TfRef<String> get identity => TfRef.attribute<String>(this, 'identity');

  /// Reference to `precedence` attribute.
  TfRef<num> get precedence => TfRef.attribute<num>(this, 'precedence');

  /// Reference to `read_only` attribute.
  TfRef<bool> get readOnly => TfRef.attribute<bool>(this, 'read_only');

  /// Reference to `sharable` attribute.
  TfRef<bool> get sharable => TfRef.attribute<bool>(this, 'sharable');

  /// Reference to `source_account` attribute.
  TfRef<String> get sourceAccount =>
      TfRef.attribute<String>(this, 'source_account');

  /// Reference to `traffic` attribute.
  TfRef<String> get traffic => TfRef.attribute<String>(this, 'traffic');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');

  /// Reference to `warning_status` attribute.
  TfRef<String> get warningStatus =>
      TfRef.attribute<String>(this, 'warning_status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `rule_id` attribute.
  TfRef<String> get ruleId => TfRef.attribute<String>(this, 'rule_id');
}
