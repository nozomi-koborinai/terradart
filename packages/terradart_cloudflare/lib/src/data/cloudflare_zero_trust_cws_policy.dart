// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_policy.dart';
import '../zero_trust/cloudflare_zero_trust_cws_policy_set.dart'
    show CloudflareZeroTrustCwsPolicySet;

/// Sensitive field paths for `cloudflare_zero_trust_cws_policy`.
const Set<String> _cloudflareZeroTrustCwsPolicySensitive = <String>{};

/// Exactly one of `find_one_by`, `policy_id` on `data.cloudflare_zero_trust_cws_policy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.findOneBy(...)`.
sealed class DataZeroTrustCwsPolicyLookup {
  const DataZeroTrustCwsPolicyLookup();

  /// Sets `find_one_by`.
  const factory DataZeroTrustCwsPolicyLookup.findOneBy(
    DataZeroTrustCwsPolicyFindOneBy findOneBy,
  ) = DataZeroTrustCwsPolicyLookupFindOneBy;

  /// Sets `policy_id`.
  const factory DataZeroTrustCwsPolicyLookup.policyId(TfArg<String> policyId) =
      DataZeroTrustCwsPolicyLookupPolicyId;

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

/// The [DataZeroTrustCwsPolicyLookup.findOneBy] choice: sets `find_one_by`.
final class DataZeroTrustCwsPolicyLookupFindOneBy
    extends DataZeroTrustCwsPolicyLookup {
  const DataZeroTrustCwsPolicyLookupFindOneBy(this.findOneBy);

  final DataZeroTrustCwsPolicyFindOneBy findOneBy;

  @internal
  @override
  String get blockKey => 'find_one_by';

  @internal
  @override
  Map<String, Object?> encode() => {'find_one_by': findOneBy.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'find_one_by': TfArg.literal(findOneBy.encode()),
  };
}

/// The [DataZeroTrustCwsPolicyLookup.policyId] choice: sets `policy_id`.
final class DataZeroTrustCwsPolicyLookupPolicyId
    extends DataZeroTrustCwsPolicyLookup {
  const DataZeroTrustCwsPolicyLookupPolicyId(this.policyId);

  final TfArg<String> policyId;

  @internal
  @override
  String get blockKey => 'policy_id';

  @internal
  @override
  Map<String, Object?> encode() => {'policy_id': policyId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'policy_id': policyId};
}

/// Typed helper for the `find_one_by` block of
/// `cloudflare_zero_trust_cws_policy` (derived from provider schema).
@immutable
final class DataZeroTrustCwsPolicyFindOneBy {
  const DataZeroTrustCwsPolicyFindOneBy({
    this.direction,
    this.name,
    this.order,
    this.packagePath,
    this.policySetId,
  });

  final DataZeroTrustCwsPolicyDirection? direction;

  final TfArg<String>? name;

  final DataZeroTrustCwsPolicyOrder? order;

  final TfArg<String>? packagePath;

  final RefTo<CloudflareZeroTrustCwsPolicySet>? policySetId;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'name': ?name?.toTfJson(),
    'order': ?order?.toTfJson(),
    'package_path': ?packagePath?.toTfJson(),
    'policy_set_id': ?policySetId?.encodeAs('id').toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsPolicyDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsPolicyDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsPolicyDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsPolicyDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataZeroTrustCwsPolicyDirection._(TfArgLiteral('asc'));
  static const desc = DataZeroTrustCwsPolicyDirection._(TfArgLiteral('desc'));

  static const List<DataZeroTrustCwsPolicyDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsPolicyOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsPolicyOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsPolicyOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsPolicyOrder.arg(TfArg<String> arg) : this._(arg);

  static const name = DataZeroTrustCwsPolicyOrder._(TfArgLiteral('name'));
  static const createdAt = DataZeroTrustCwsPolicyOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsPolicyOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsPolicyOrder> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_policy`.
final class DataCloudflareZeroTrustCwsPolicy extends Data {
  DataCloudflareZeroTrustCwsPolicy(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsPolicyLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_cws_policy';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustCwsPolicySensitive;

  /// A reference to the `cloudflare_zero_trust_cws_policy` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsPolicy>`.
  RefTo<CloudflareZeroTrustCwsPolicy> get ref =>
      refAs<CloudflareZeroTrustCwsPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `entrypoint` attribute.
  TfRef<String> get entrypoint => TfRef.attribute<String>(this, 'entrypoint');

  /// Reference to `filter` attribute.
  TfRef<String> get filter => TfRef.attribute<String>(this, 'filter');

  /// Reference to `package_path` attribute.
  TfRef<String> get packagePath =>
      TfRef.attribute<String>(this, 'package_path');

  /// Reference to `rego_source` attribute.
  TfRef<String> get regoSource => TfRef.attribute<String>(this, 'rego_source');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');
}
