// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_deployment.dart'
    show CloudflareZeroTrustCwsDeployment;
import '../zero_trust/cloudflare_zero_trust_cws_domain_acl.dart';

/// Sensitive field paths for `cloudflare_zero_trust_cws_domain_acl`.
const Set<String> _cloudflareZeroTrustCwsDomainAclSensitive = <String>{};

/// Exactly one of `domain_acl_id`, `filter` on `data.cloudflare_zero_trust_cws_domain_acl`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.domainAclId(...)`.
sealed class DataZeroTrustCwsDomainAclLookup {
  const DataZeroTrustCwsDomainAclLookup();

  /// Sets `domain_acl_id`.
  const factory DataZeroTrustCwsDomainAclLookup.domainAclId(
    TfArg<String> domainAclId,
  ) = DataZeroTrustCwsDomainAclLookupDomainAclId;

  /// Sets `filter`.
  const factory DataZeroTrustCwsDomainAclLookup.filter(
    DataZeroTrustCwsDomainAclFilter filter,
  ) = DataZeroTrustCwsDomainAclLookupFilter;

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

/// The [DataZeroTrustCwsDomainAclLookup.domainAclId] choice: sets `domain_acl_id`.
final class DataZeroTrustCwsDomainAclLookupDomainAclId
    extends DataZeroTrustCwsDomainAclLookup {
  const DataZeroTrustCwsDomainAclLookupDomainAclId(this.domainAclId);

  final TfArg<String> domainAclId;

  @internal
  @override
  String get blockKey => 'domain_acl_id';

  @internal
  @override
  Map<String, Object?> encode() => {'domain_acl_id': domainAclId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'domain_acl_id': domainAclId};
}

/// The [DataZeroTrustCwsDomainAclLookup.filter] choice: sets `filter`.
final class DataZeroTrustCwsDomainAclLookupFilter
    extends DataZeroTrustCwsDomainAclLookup {
  const DataZeroTrustCwsDomainAclLookupFilter(this.filter);

  final DataZeroTrustCwsDomainAclFilter filter;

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
/// `cloudflare_zero_trust_cws_domain_acl` (derived from provider schema).
@immutable
final class DataZeroTrustCwsDomainAclFilter {
  const DataZeroTrustCwsDomainAclFilter({
    this.deploymentId,
    this.direction,
    this.name,
    this.order,
  });

  final RefTo<CloudflareZeroTrustCwsDeployment>? deploymentId;

  final DataZeroTrustCwsDomainAclDirection? direction;

  final TfArg<String>? name;

  final DataZeroTrustCwsDomainAclOrder? order;

  @internal
  Map<String, Object?> encode() => {
    'deployment_id': ?deploymentId?.encodeAs('id').toTfJson(),
    'direction': ?direction?.toTfJson(),
    'name': ?name?.toTfJson(),
    'order': ?order?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataZeroTrustCwsDomainAclDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsDomainAclDirection.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsDomainAclDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsDomainAclDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataZeroTrustCwsDomainAclDirection._(TfArgLiteral('asc'));
  static const desc = DataZeroTrustCwsDomainAclDirection._(
    TfArgLiteral('desc'),
  );

  static const List<DataZeroTrustCwsDomainAclDirection> values = [asc, desc];
}

/// `order` — derived from the provider schema description.
extension type const DataZeroTrustCwsDomainAclOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustCwsDomainAclOrder.variable(String name)
    : this._(TfArg.variable(name));
  DataZeroTrustCwsDomainAclOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustCwsDomainAclOrder.arg(TfArg<String> arg) : this._(arg);

  static const name = DataZeroTrustCwsDomainAclOrder._(TfArgLiteral('name'));
  static const createdAt = DataZeroTrustCwsDomainAclOrder._(
    TfArgLiteral('created_at'),
  );
  static const updatedAt = DataZeroTrustCwsDomainAclOrder._(
    TfArgLiteral('updated_at'),
  );

  static const List<DataZeroTrustCwsDomainAclOrder> values = [
    name,
    createdAt,
    updatedAt,
  ];
}

/// Factory wrapper for `cloudflare_zero_trust_cws_domain_acl`.
final class DataCloudflareZeroTrustCwsDomainAcl extends Data {
  DataCloudflareZeroTrustCwsDomainAcl(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataZeroTrustCwsDomainAclLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_cws_domain_acl';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustCwsDomainAclSensitive;

  /// A reference to the `cloudflare_zero_trust_cws_domain_acl` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustCwsDomainAcl>`.
  RefTo<CloudflareZeroTrustCwsDomainAcl> get ref =>
      refAs<CloudflareZeroTrustCwsDomainAcl>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `default_action` attribute.
  TfRef<String> get defaultAction =>
      TfRef.attribute<String>(this, 'default_action');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `domain_acl_id` attribute.
  TfRef<String> get domainAclId =>
      TfRef.attribute<String>(this, 'domain_acl_id');
}
