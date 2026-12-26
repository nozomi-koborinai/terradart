// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_networksecuritymanager_scope`.
const Set<String> _awsNetworksecuritymanagerScopeSensitive = <String>{};

/// Networksecuritymanager Scope Specialized Scope enum for `specialized_scope_type`.
extension type const NetworksecuritymanagerScopeSpecializedScopeType._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworksecuritymanagerScopeSpecializedScopeType.variable(String name)
    : this._(TfArg.variable(name));
  NetworksecuritymanagerScopeSpecializedScopeType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworksecuritymanagerScopeSpecializedScopeType.arg(TfArg<String> arg)
    : this._(arg);

  static const igwFirewallSubnetConnectivityOverride =
      NetworksecuritymanagerScopeSpecializedScopeType._(
        TfArgLiteral('IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE'),
      );

  static const List<NetworksecuritymanagerScopeSpecializedScopeType> values = [
    igwFirewallSubnetConnectivityOverride,
  ];
}

/// Typed helper for the `scope_configuration` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
@immutable
final class NetworksecuritymanagerScopeConfiguration {
  const NetworksecuritymanagerScopeConfiguration({
    this.accountFilter,
    this.resourceScope,
  });

  final List<NetworksecuritymanagerScopeAccountFilter>? accountFilter;

  final List<NetworksecuritymanagerScopeResourceScope>? resourceScope;

  @internal
  Map<String, Object?> encode() => {
    if (accountFilter != null)
      'account_filter': [for (final e in accountFilter!) e.encode()],
    if (resourceScope != null)
      'resource_scope': [for (final e in resourceScope!) e.encode()],
  };
}

/// Exactly one of `exclude`, `include`, `include_all` on the `scope_configuration.account_filter` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.exclude(...)`.
sealed class NetworksecuritymanagerScopeAccountFilter {
  const NetworksecuritymanagerScopeAccountFilter();

  /// Sets `exclude`.
  const factory NetworksecuritymanagerScopeAccountFilter.exclude(
    List<NetworksecuritymanagerScopeAccountFilterExclude> exclude,
  ) = NetworksecuritymanagerScopeAccountFilterExcludeChoice;

  /// Sets `include`.
  const factory NetworksecuritymanagerScopeAccountFilter.include(
    List<NetworksecuritymanagerScopeAccountFilterInclude> include,
  ) = NetworksecuritymanagerScopeAccountFilterIncludeChoice;

  /// Sets `include_all`.
  const factory NetworksecuritymanagerScopeAccountFilter.includeAll(
    TfArg<bool> includeAll,
  ) = NetworksecuritymanagerScopeAccountFilterIncludeAll;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeAccountFilter.exclude] choice: sets `exclude`.
final class NetworksecuritymanagerScopeAccountFilterExcludeChoice
    extends NetworksecuritymanagerScopeAccountFilter {
  const NetworksecuritymanagerScopeAccountFilterExcludeChoice(this.exclude);

  final List<NetworksecuritymanagerScopeAccountFilterExclude> exclude;

  @internal
  @override
  String get blockKey => 'exclude';

  @internal
  @override
  Map<String, Object?> encode() => {
    'exclude': [for (final e in exclude) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeAccountFilter.include] choice: sets `include`.
final class NetworksecuritymanagerScopeAccountFilterIncludeChoice
    extends NetworksecuritymanagerScopeAccountFilter {
  const NetworksecuritymanagerScopeAccountFilterIncludeChoice(this.include);

  final List<NetworksecuritymanagerScopeAccountFilterInclude> include;

  @internal
  @override
  String get blockKey => 'include';

  @internal
  @override
  Map<String, Object?> encode() => {
    'include': [for (final e in include) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeAccountFilter.includeAll] choice: sets `include_all`.
final class NetworksecuritymanagerScopeAccountFilterIncludeAll
    extends NetworksecuritymanagerScopeAccountFilter {
  const NetworksecuritymanagerScopeAccountFilterIncludeAll(this.includeAll);

  final TfArg<bool> includeAll;

  @internal
  @override
  String get blockKey => 'include_all';

  @internal
  @override
  Map<String, Object?> encode() => {'include_all': includeAll.toTfJson()};
}

/// Typed helper for the `scope_configuration.account_filter.exclude` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
@immutable
final class NetworksecuritymanagerScopeAccountFilterExclude {
  const NetworksecuritymanagerScopeAccountFilterExclude({
    this.accountIds,
    this.organizationalUnits,
  });

  final TfArg<List<String>>? accountIds;

  final TfArg<List<String>>? organizationalUnits;

  @internal
  Map<String, Object?> encode() => {
    'account_ids': ?accountIds?.toTfJson(),
    'organizational_units': ?organizationalUnits?.toTfJson(),
  };
}

/// Typed helper for the `scope_configuration.account_filter.include` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
@immutable
final class NetworksecuritymanagerScopeAccountFilterInclude {
  const NetworksecuritymanagerScopeAccountFilterInclude({
    this.accountIds,
    this.organizationalUnits,
  });

  final TfArg<List<String>>? accountIds;

  final TfArg<List<String>>? organizationalUnits;

  @internal
  Map<String, Object?> encode() => {
    'account_ids': ?accountIds?.toTfJson(),
    'organizational_units': ?organizationalUnits?.toTfJson(),
  };
}

/// Typed helper for the `scope_configuration.resource_scope` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
@immutable
final class NetworksecuritymanagerScopeResourceScope {
  const NetworksecuritymanagerScopeResourceScope({
    required this.excludeOrIncludeOrIncludeAll,
    required this.resourceType,
  });

  final NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll
  excludeOrIncludeOrIncludeAll;

  final NetworksecuritymanagerScopeResourceType resourceType;

  @internal
  Map<String, Object?> encode() => {
    ...excludeOrIncludeOrIncludeAll.encode(),
    'resource_type': resourceType.toTfJson(),
  };
}

/// Exactly one of `exclude`, `include`, `include_all` on the `scope_configuration.resource_scope` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.exclude(...)`.
sealed class NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll {
  const NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll();

  /// Sets `exclude`.
  const factory NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll.exclude(
    List<NetworksecuritymanagerScopeResourceScopeExclude> exclude,
  ) = NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllExclude;

  /// Sets `include`.
  const factory NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll.include(
    List<NetworksecuritymanagerScopeResourceScopeInclude> include,
  ) = NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllInclude;

  /// Sets `include_all`.
  const factory NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll.includeAll(
    TfArg<bool> includeAll,
  ) = NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll.exclude] choice: sets `exclude`.
final class NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllExclude
    extends
        NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll {
  const NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllExclude(
    this.exclude,
  );

  final List<NetworksecuritymanagerScopeResourceScopeExclude> exclude;

  @internal
  @override
  String get blockKey => 'exclude';

  @internal
  @override
  Map<String, Object?> encode() => {
    'exclude': [for (final e in exclude) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll.include] choice: sets `include`.
final class NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllInclude
    extends
        NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll {
  const NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllInclude(
    this.include,
  );

  final List<NetworksecuritymanagerScopeResourceScopeInclude> include;

  @internal
  @override
  String get blockKey => 'include';

  @internal
  @override
  Map<String, Object?> encode() => {
    'include': [for (final e in include) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll.includeAll] choice: sets `include_all`.
final class NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllChoice
    extends
        NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAll {
  const NetworksecuritymanagerScopeResourceScopeExcludeOrIncludeOrIncludeAllChoice(
    this.includeAll,
  );

  final TfArg<bool> includeAll;

  @internal
  @override
  String get blockKey => 'include_all';

  @internal
  @override
  Map<String, Object?> encode() => {'include_all': includeAll.toTfJson()};
}

/// `resource_type` — derived from the provider schema description.
extension type const NetworksecuritymanagerScopeResourceType._(TfArg<String> _)
    implements TfArg<String> {
  NetworksecuritymanagerScopeResourceType.variable(String name)
    : this._(TfArg.variable(name));
  NetworksecuritymanagerScopeResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworksecuritymanagerScopeResourceType.arg(TfArg<String> arg)
    : this._(arg);

  static const awsApiGatewayStage = NetworksecuritymanagerScopeResourceType._(
    TfArgLiteral('AWS::ApiGateway::Stage'),
  );
  static const awsCloudFrontDistribution =
      NetworksecuritymanagerScopeResourceType._(
        TfArgLiteral('AWS::CloudFront::Distribution'),
      );
  static const awsEc2Eip = NetworksecuritymanagerScopeResourceType._(
    TfArgLiteral('AWS::EC2::EIP'),
  );
  static const awsElasticLoadBalancingV2LoadBalancerApplication =
      NetworksecuritymanagerScopeResourceType._(
        TfArgLiteral('AWS::ElasticLoadBalancingV2::LoadBalancer::application'),
      );
  static const awsElasticLoadBalancingLoadBalancer =
      NetworksecuritymanagerScopeResourceType._(
        TfArgLiteral('AWS::ElasticLoadBalancing::LoadBalancer'),
      );
  static const awsEc2Vpc = NetworksecuritymanagerScopeResourceType._(
    TfArgLiteral('AWS::EC2::VPC'),
  );
  static const awsEc2Subnet = NetworksecuritymanagerScopeResourceType._(
    TfArgLiteral('AWS::EC2::Subnet'),
  );

  static const List<NetworksecuritymanagerScopeResourceType> values = [
    awsApiGatewayStage,
    awsCloudFrontDistribution,
    awsEc2Eip,
    awsElasticLoadBalancingV2LoadBalancerApplication,
    awsElasticLoadBalancingLoadBalancer,
    awsEc2Vpc,
    awsEc2Subnet,
  ];
}

/// Typed helper for the `scope_configuration.resource_scope.exclude` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
@immutable
final class NetworksecuritymanagerScopeResourceScopeExclude {
  const NetworksecuritymanagerScopeResourceScopeExclude({
    this.explicitArns,
    this.expression,
  });

  final TfArg<List<String>>? explicitArns;

  final List<NetworksecuritymanagerScopeExpression>? expression;

  @internal
  Map<String, Object?> encode() => {
    'explicit_arns': ?explicitArns?.toTfJson(),
    if (expression != null)
      'expression': [for (final e in expression!) e.encode()],
  };
}

/// Exactly one of `and`, `criteria`, `not`, `or` on the `scope_configuration.resource_scope.exclude.expression` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.and(...)`.
sealed class NetworksecuritymanagerScopeExpression {
  const NetworksecuritymanagerScopeExpression();

  /// Sets `and`.
  const factory NetworksecuritymanagerScopeExpression.and(
    List<NetworksecuritymanagerScopeAnd> and,
  ) = NetworksecuritymanagerScopeExpressionAnd;

  /// Sets `criteria`.
  const factory NetworksecuritymanagerScopeExpression.criteria(
    List<NetworksecuritymanagerScopeCriteria> criteria,
  ) = NetworksecuritymanagerScopeExpressionCriteria;

  /// Sets `not`.
  const factory NetworksecuritymanagerScopeExpression.not(
    List<NetworksecuritymanagerScopeNot> not,
  ) = NetworksecuritymanagerScopeExpressionNot;

  /// Sets `or`.
  const factory NetworksecuritymanagerScopeExpression.or(
    List<NetworksecuritymanagerScopeOr> or,
  ) = NetworksecuritymanagerScopeExpressionOr;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeExpression.and] choice: sets `and`.
final class NetworksecuritymanagerScopeExpressionAnd
    extends NetworksecuritymanagerScopeExpression {
  const NetworksecuritymanagerScopeExpressionAnd(this.and);

  final List<NetworksecuritymanagerScopeAnd> and;

  @internal
  @override
  String get blockKey => 'and';

  @internal
  @override
  Map<String, Object?> encode() => {
    'and': [for (final e in and) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeExpression.criteria] choice: sets `criteria`.
final class NetworksecuritymanagerScopeExpressionCriteria
    extends NetworksecuritymanagerScopeExpression {
  const NetworksecuritymanagerScopeExpressionCriteria(this.criteria);

  final List<NetworksecuritymanagerScopeCriteria> criteria;

  @internal
  @override
  String get blockKey => 'criteria';

  @internal
  @override
  Map<String, Object?> encode() => {
    'criteria': [for (final e in criteria) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeExpression.not] choice: sets `not`.
final class NetworksecuritymanagerScopeExpressionNot
    extends NetworksecuritymanagerScopeExpression {
  const NetworksecuritymanagerScopeExpressionNot(this.not);

  final List<NetworksecuritymanagerScopeNot> not;

  @internal
  @override
  String get blockKey => 'not';

  @internal
  @override
  Map<String, Object?> encode() => {
    'not': [for (final e in not) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeExpression.or] choice: sets `or`.
final class NetworksecuritymanagerScopeExpressionOr
    extends NetworksecuritymanagerScopeExpression {
  const NetworksecuritymanagerScopeExpressionOr(this.or);

  final List<NetworksecuritymanagerScopeOr> or;

  @internal
  @override
  String get blockKey => 'or';

  @internal
  @override
  Map<String, Object?> encode() => {
    'or': [for (final e in or) e.encode()],
  };
}

/// Exactly one of `alb_config`, `tags` on the `scope_configuration.resource_scope.exclude.expression.and` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.albConfig(...)`.
sealed class NetworksecuritymanagerScopeAnd {
  const NetworksecuritymanagerScopeAnd();

  /// Sets `alb_config`.
  const factory NetworksecuritymanagerScopeAnd.albConfig(
    List<NetworksecuritymanagerScopeAlbConfig> albConfig,
  ) = NetworksecuritymanagerScopeAndAlbConfig;

  /// Sets `tags`.
  const factory NetworksecuritymanagerScopeAnd.tags(
    TfArg<Map<String, String>> tags,
  ) = NetworksecuritymanagerScopeAndTags;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeAnd.albConfig] choice: sets `alb_config`.
final class NetworksecuritymanagerScopeAndAlbConfig
    extends NetworksecuritymanagerScopeAnd {
  const NetworksecuritymanagerScopeAndAlbConfig(this.albConfig);

  final List<NetworksecuritymanagerScopeAlbConfig> albConfig;

  @internal
  @override
  String get blockKey => 'alb_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'alb_config': [for (final e in albConfig) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeAnd.tags] choice: sets `tags`.
final class NetworksecuritymanagerScopeAndTags
    extends NetworksecuritymanagerScopeAnd {
  const NetworksecuritymanagerScopeAndTags(this.tags);

  final TfArg<Map<String, String>> tags;

  @internal
  @override
  String get blockKey => 'tags';

  @internal
  @override
  Map<String, Object?> encode() => {'tags': tags.toTfJson()};
}

/// Typed helper for the `scope_configuration.resource_scope.exclude.expression.and.alb_config` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class NetworksecuritymanagerScopeAlbConfig {
  const NetworksecuritymanagerScopeAlbConfig({this.ipAddressType, this.scheme});

  final NetworksecuritymanagerScopeIpAddressType? ipAddressType;

  final NetworksecuritymanagerScopeScheme? scheme;

  @internal
  Map<String, Object?> encode() => {
    'ip_address_type': ?ipAddressType?.toTfJson(),
    'scheme': ?scheme?.toTfJson(),
  };
}

/// `ip_address_type` — derived from the provider schema description.
extension type const NetworksecuritymanagerScopeIpAddressType._(TfArg<String> _)
    implements TfArg<String> {
  NetworksecuritymanagerScopeIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  NetworksecuritymanagerScopeIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const NetworksecuritymanagerScopeIpAddressType.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = NetworksecuritymanagerScopeIpAddressType._(
    TfArgLiteral('ipv4'),
  );
  static const dualstack = NetworksecuritymanagerScopeIpAddressType._(
    TfArgLiteral('dualstack'),
  );
  static const dualstackWithoutPublicIpv4 =
      NetworksecuritymanagerScopeIpAddressType._(
        TfArgLiteral('dualstack-without-public-ipv4'),
      );

  static const List<NetworksecuritymanagerScopeIpAddressType> values = [
    ipv4,
    dualstack,
    dualstackWithoutPublicIpv4,
  ];
}

/// `scheme` — derived from the provider schema description.
extension type const NetworksecuritymanagerScopeScheme._(TfArg<String> _)
    implements TfArg<String> {
  NetworksecuritymanagerScopeScheme.variable(String name)
    : this._(TfArg.variable(name));
  NetworksecuritymanagerScopeScheme.expression(String template)
    : this._(TfArg.expression(template));
  const NetworksecuritymanagerScopeScheme.arg(TfArg<String> arg) : this._(arg);

  static const internetFacing = NetworksecuritymanagerScopeScheme._(
    TfArgLiteral('internet-facing'),
  );
  static const internal = NetworksecuritymanagerScopeScheme._(
    TfArgLiteral('internal'),
  );

  static const List<NetworksecuritymanagerScopeScheme> values = [
    internetFacing,
    internal,
  ];
}

/// Exactly one of `alb_config`, `tags` on the `scope_configuration.resource_scope.exclude.expression.criteria` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.albConfig(...)`.
sealed class NetworksecuritymanagerScopeCriteria {
  const NetworksecuritymanagerScopeCriteria();

  /// Sets `alb_config`.
  const factory NetworksecuritymanagerScopeCriteria.albConfig(
    List<NetworksecuritymanagerScopeAlbConfig> albConfig,
  ) = NetworksecuritymanagerScopeCriteriaAlbConfig;

  /// Sets `tags`.
  const factory NetworksecuritymanagerScopeCriteria.tags(
    TfArg<Map<String, String>> tags,
  ) = NetworksecuritymanagerScopeCriteriaTags;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeCriteria.albConfig] choice: sets `alb_config`.
final class NetworksecuritymanagerScopeCriteriaAlbConfig
    extends NetworksecuritymanagerScopeCriteria {
  const NetworksecuritymanagerScopeCriteriaAlbConfig(this.albConfig);

  final List<NetworksecuritymanagerScopeAlbConfig> albConfig;

  @internal
  @override
  String get blockKey => 'alb_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'alb_config': [for (final e in albConfig) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeCriteria.tags] choice: sets `tags`.
final class NetworksecuritymanagerScopeCriteriaTags
    extends NetworksecuritymanagerScopeCriteria {
  const NetworksecuritymanagerScopeCriteriaTags(this.tags);

  final TfArg<Map<String, String>> tags;

  @internal
  @override
  String get blockKey => 'tags';

  @internal
  @override
  Map<String, Object?> encode() => {'tags': tags.toTfJson()};
}

/// Exactly one of `alb_config`, `tags` on the `scope_configuration.resource_scope.exclude.expression.not` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.albConfig(...)`.
sealed class NetworksecuritymanagerScopeNot {
  const NetworksecuritymanagerScopeNot();

  /// Sets `alb_config`.
  const factory NetworksecuritymanagerScopeNot.albConfig(
    List<NetworksecuritymanagerScopeAlbConfig> albConfig,
  ) = NetworksecuritymanagerScopeNotAlbConfig;

  /// Sets `tags`.
  const factory NetworksecuritymanagerScopeNot.tags(
    TfArg<Map<String, String>> tags,
  ) = NetworksecuritymanagerScopeNotTags;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeNot.albConfig] choice: sets `alb_config`.
final class NetworksecuritymanagerScopeNotAlbConfig
    extends NetworksecuritymanagerScopeNot {
  const NetworksecuritymanagerScopeNotAlbConfig(this.albConfig);

  final List<NetworksecuritymanagerScopeAlbConfig> albConfig;

  @internal
  @override
  String get blockKey => 'alb_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'alb_config': [for (final e in albConfig) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeNot.tags] choice: sets `tags`.
final class NetworksecuritymanagerScopeNotTags
    extends NetworksecuritymanagerScopeNot {
  const NetworksecuritymanagerScopeNotTags(this.tags);

  final TfArg<Map<String, String>> tags;

  @internal
  @override
  String get blockKey => 'tags';

  @internal
  @override
  Map<String, Object?> encode() => {'tags': tags.toTfJson()};
}

/// Exactly one of `alb_config`, `tags` on the `scope_configuration.resource_scope.exclude.expression.or` block of `aws_networksecuritymanager_scope`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.albConfig(...)`.
sealed class NetworksecuritymanagerScopeOr {
  const NetworksecuritymanagerScopeOr();

  /// Sets `alb_config`.
  const factory NetworksecuritymanagerScopeOr.albConfig(
    List<NetworksecuritymanagerScopeAlbConfig> albConfig,
  ) = NetworksecuritymanagerScopeOrAlbConfig;

  /// Sets `tags`.
  const factory NetworksecuritymanagerScopeOr.tags(
    TfArg<Map<String, String>> tags,
  ) = NetworksecuritymanagerScopeOrTags;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [NetworksecuritymanagerScopeOr.albConfig] choice: sets `alb_config`.
final class NetworksecuritymanagerScopeOrAlbConfig
    extends NetworksecuritymanagerScopeOr {
  const NetworksecuritymanagerScopeOrAlbConfig(this.albConfig);

  final List<NetworksecuritymanagerScopeAlbConfig> albConfig;

  @internal
  @override
  String get blockKey => 'alb_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'alb_config': [for (final e in albConfig) e.encode()],
  };
}

/// The [NetworksecuritymanagerScopeOr.tags] choice: sets `tags`.
final class NetworksecuritymanagerScopeOrTags
    extends NetworksecuritymanagerScopeOr {
  const NetworksecuritymanagerScopeOrTags(this.tags);

  final TfArg<Map<String, String>> tags;

  @internal
  @override
  String get blockKey => 'tags';

  @internal
  @override
  Map<String, Object?> encode() => {'tags': tags.toTfJson()};
}

/// Typed helper for the `scope_configuration.resource_scope.include` block of
/// `aws_networksecuritymanager_scope` (derived from provider schema).
@immutable
final class NetworksecuritymanagerScopeResourceScopeInclude {
  const NetworksecuritymanagerScopeResourceScopeInclude({
    this.explicitArns,
    this.expression,
  });

  final TfArg<List<String>>? explicitArns;

  final List<NetworksecuritymanagerScopeExpression>? expression;

  @internal
  Map<String, Object?> encode() => {
    'explicit_arns': ?explicitArns?.toTfJson(),
    if (expression != null)
      'expression': [for (final e in expression!) e.encode()],
  };
}

/// Factory wrapper for `aws_networksecuritymanager_scope`.
final class AwsNetworksecuritymanagerScope extends Resource {
  AwsNetworksecuritymanagerScope(
    super.localName, {
    TfArg<String>? description,
    TfArg<bool>? isPublished,
    required TfArg<String> name,
    TfArg<String>? region,
    NetworksecuritymanagerScopeSpecializedScopeType? specializedScopeType,
    TfArg<Map<String, String>>? tags,
    List<NetworksecuritymanagerScopeConfiguration>? scopeConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'is_published': ?isPublished,
           'name': name,
           'region': ?region,
           'specialized_scope_type': ?specializedScopeType,
           'tags': ?tags,
           if (scopeConfiguration != null)
             'scope_configuration': TfArg.literal([
               for (final e in scopeConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_networksecuritymanager_scope';

  @override
  Set<String> get sensitiveFields => _awsNetworksecuritymanagerScopeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNetworksecuritymanagerScope>`.
  RefTo<AwsNetworksecuritymanagerScope> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `is_published` attribute.
  TfRef<bool> get isPublished => TfRef.attribute<bool>(this, 'is_published');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `specialized_scope_type` attribute.
  TfRef<String> get specializedScopeType =>
      TfRef.attribute<String>(this, 'specialized_scope_type');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
