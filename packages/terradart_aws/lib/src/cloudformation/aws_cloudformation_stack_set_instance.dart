// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudformation/aws_cloudformation_stack_set.dart'
    show AwsCloudformationStackSet;

/// Sensitive field paths for `aws_cloudformation_stack_set_instance`.
const Set<String> _awsCloudformationStackSetInstanceSensitive = <String>{};

/// Cloudformation Stack Set Instance Call enum for `call_as`.
extension type const CloudformationStackSetInstanceCallAs._(TfArg<String> _)
    implements TfArg<String> {
  CloudformationStackSetInstanceCallAs.variable(String name)
    : this._(TfArg.variable(name));
  CloudformationStackSetInstanceCallAs.expression(String template)
    : this._(TfArg.expression(template));
  const CloudformationStackSetInstanceCallAs.arg(TfArg<String> arg)
    : this._(arg);

  static const self = CloudformationStackSetInstanceCallAs._(
    TfArgLiteral('SELF'),
  );
  static const delegatedAdmin = CloudformationStackSetInstanceCallAs._(
    TfArgLiteral('DELEGATED_ADMIN'),
  );

  static const List<CloudformationStackSetInstanceCallAs> values = [
    self,
    delegatedAdmin,
  ];
}

/// At most one of `account_id`, `deployment_targets` on `aws_cloudformation_stack_set_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class CloudformationStackSetInstanceTarget {
  const CloudformationStackSetInstanceTarget();

  /// Sets `account_id`.
  const factory CloudformationStackSetInstanceTarget.accountId(
    TfArg<String> accountId,
  ) = CloudformationStackSetInstanceTargetAccountId;

  /// Sets `deployment_targets`.
  const factory CloudformationStackSetInstanceTarget.deploymentTargets(
    CloudformationStackSetInstanceDeploymentTargets deploymentTargets,
  ) = CloudformationStackSetInstanceTargetDeploymentTargets;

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

/// The [CloudformationStackSetInstanceTarget.accountId] choice: sets `account_id`.
final class CloudformationStackSetInstanceTargetAccountId
    extends CloudformationStackSetInstanceTarget {
  const CloudformationStackSetInstanceTargetAccountId(this.accountId);

  final TfArg<String> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {'account_id': accountId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'account_id': accountId};
}

/// The [CloudformationStackSetInstanceTarget.deploymentTargets] choice: sets `deployment_targets`.
final class CloudformationStackSetInstanceTargetDeploymentTargets
    extends CloudformationStackSetInstanceTarget {
  const CloudformationStackSetInstanceTargetDeploymentTargets(
    this.deploymentTargets,
  );

  final CloudformationStackSetInstanceDeploymentTargets deploymentTargets;

  @internal
  @override
  String get blockKey => 'deployment_targets';

  @internal
  @override
  Map<String, Object?> encode() => {
    'deployment_targets': deploymentTargets.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'deployment_targets': TfArg.literal(deploymentTargets.encode()),
  };
}

/// At most one of `region`, `stack_set_instance_region` on `aws_cloudformation_stack_set_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.region(...)`.
sealed class CloudformationStackSetInstanceTargetRegion {
  const CloudformationStackSetInstanceTargetRegion();

  /// Sets `region`.
  const factory CloudformationStackSetInstanceTargetRegion.region(
    TfArg<String> region,
  ) = CloudformationStackSetInstanceTargetRegionChoice;

  /// Sets `stack_set_instance_region`.
  const factory CloudformationStackSetInstanceTargetRegion.stackSetInstanceRegion(
    TfArg<String> stackSetInstanceRegion,
  ) = CloudformationStackSetInstanceTargetRegionStackSetInstanceRegion;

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

/// The [CloudformationStackSetInstanceTargetRegion.region] choice: sets `region`.
final class CloudformationStackSetInstanceTargetRegionChoice
    extends CloudformationStackSetInstanceTargetRegion {
  const CloudformationStackSetInstanceTargetRegionChoice(this.region);

  final TfArg<String> region;

  @internal
  @override
  String get blockKey => 'region';

  @internal
  @override
  Map<String, Object?> encode() => {'region': region.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'region': region};
}

/// The [CloudformationStackSetInstanceTargetRegion.stackSetInstanceRegion] choice: sets `stack_set_instance_region`.
final class CloudformationStackSetInstanceTargetRegionStackSetInstanceRegion
    extends CloudformationStackSetInstanceTargetRegion {
  const CloudformationStackSetInstanceTargetRegionStackSetInstanceRegion(
    this.stackSetInstanceRegion,
  );

  final TfArg<String> stackSetInstanceRegion;

  @internal
  @override
  String get blockKey => 'stack_set_instance_region';

  @internal
  @override
  Map<String, Object?> encode() => {
    'stack_set_instance_region': stackSetInstanceRegion.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'stack_set_instance_region': stackSetInstanceRegion,
  };
}

/// Typed helper for the `deployment_targets` block of
/// `aws_cloudformation_stack_set_instance` (derived from provider schema).
@immutable
final class CloudformationStackSetInstanceDeploymentTargets {
  const CloudformationStackSetInstanceDeploymentTargets({
    this.accountFilterType,
    this.accounts,
    this.accountsUrl,
    this.organizationalUnitIds,
  });

  final CloudformationStackSetInstanceAccountFilterType? accountFilterType;

  final TfArg<List<String>>? accounts;

  final TfArg<String>? accountsUrl;

  final TfArg<List<String>>? organizationalUnitIds;

  @internal
  Map<String, Object?> encode() => {
    'account_filter_type': ?accountFilterType?.toTfJson(),
    'accounts': ?accounts?.toTfJson(),
    'accounts_url': ?accountsUrl?.toTfJson(),
    'organizational_unit_ids': ?organizationalUnitIds?.toTfJson(),
  };
}

/// `account_filter_type` — derived from the provider schema description.
extension type const CloudformationStackSetInstanceAccountFilterType._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudformationStackSetInstanceAccountFilterType.variable(String name)
    : this._(TfArg.variable(name));
  CloudformationStackSetInstanceAccountFilterType.expression(String template)
    : this._(TfArg.expression(template));
  const CloudformationStackSetInstanceAccountFilterType.arg(TfArg<String> arg)
    : this._(arg);

  static const none = CloudformationStackSetInstanceAccountFilterType._(
    TfArgLiteral('NONE'),
  );
  static const intersection = CloudformationStackSetInstanceAccountFilterType._(
    TfArgLiteral('INTERSECTION'),
  );
  static const difference = CloudformationStackSetInstanceAccountFilterType._(
    TfArgLiteral('DIFFERENCE'),
  );
  static const union = CloudformationStackSetInstanceAccountFilterType._(
    TfArgLiteral('UNION'),
  );

  static const List<CloudformationStackSetInstanceAccountFilterType> values = [
    none,
    intersection,
    difference,
    union,
  ];
}

/// Typed helper for the `operation_preferences` block of
/// `aws_cloudformation_stack_set_instance` (derived from provider schema).
@immutable
final class CloudformationStackSetInstanceOperationPreferences {
  const CloudformationStackSetInstanceOperationPreferences({
    this.concurrencyMode,
    this.failureTolerance,
    this.maxConcurrent,
    this.regionConcurrencyType,
    this.regionOrder,
  });

  final CloudformationStackSetInstanceConcurrencyMode? concurrencyMode;

  final CloudformationStackSetInstanceFailureTolerance? failureTolerance;

  final CloudformationStackSetInstanceMaxConcurrent? maxConcurrent;

  final CloudformationStackSetInstanceRegionConcurrencyType?
  regionConcurrencyType;

  final TfArg<List<String>>? regionOrder;

  @internal
  Map<String, Object?> encode() => {
    'concurrency_mode': ?concurrencyMode?.toTfJson(),
    ...?failureTolerance?.encode(),
    ...?maxConcurrent?.encode(),
    'region_concurrency_type': ?regionConcurrencyType?.toTfJson(),
    'region_order': ?regionOrder?.toTfJson(),
  };
}

/// At most one of `failure_tolerance_count`, `failure_tolerance_percentage` on the `operation_preferences` block of `aws_cloudformation_stack_set_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.failureToleranceCount(...)`.
sealed class CloudformationStackSetInstanceFailureTolerance {
  const CloudformationStackSetInstanceFailureTolerance();

  /// Sets `failure_tolerance_count`.
  const factory CloudformationStackSetInstanceFailureTolerance.failureToleranceCount(
    TfArg<num> failureToleranceCount,
  ) = CloudformationStackSetInstanceFailureToleranceCount;

  /// Sets `failure_tolerance_percentage`.
  const factory CloudformationStackSetInstanceFailureTolerance.failureTolerancePercentage(
    TfArg<num> failureTolerancePercentage,
  ) = CloudformationStackSetInstanceFailureTolerancePercentage;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudformationStackSetInstanceFailureTolerance.failureToleranceCount] choice: sets `failure_tolerance_count`.
final class CloudformationStackSetInstanceFailureToleranceCount
    extends CloudformationStackSetInstanceFailureTolerance {
  const CloudformationStackSetInstanceFailureToleranceCount(
    this.failureToleranceCount,
  );

  final TfArg<num> failureToleranceCount;

  @internal
  @override
  String get blockKey => 'failure_tolerance_count';

  @internal
  @override
  Map<String, Object?> encode() => {
    'failure_tolerance_count': failureToleranceCount.toTfJson(),
  };
}

/// The [CloudformationStackSetInstanceFailureTolerance.failureTolerancePercentage] choice: sets `failure_tolerance_percentage`.
final class CloudformationStackSetInstanceFailureTolerancePercentage
    extends CloudformationStackSetInstanceFailureTolerance {
  const CloudformationStackSetInstanceFailureTolerancePercentage(
    this.failureTolerancePercentage,
  );

  final TfArg<num> failureTolerancePercentage;

  @internal
  @override
  String get blockKey => 'failure_tolerance_percentage';

  @internal
  @override
  Map<String, Object?> encode() => {
    'failure_tolerance_percentage': failureTolerancePercentage.toTfJson(),
  };
}

/// At most one of `max_concurrent_count`, `max_concurrent_percentage` on the `operation_preferences` block of `aws_cloudformation_stack_set_instance`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.maxConcurrentCount(...)`.
sealed class CloudformationStackSetInstanceMaxConcurrent {
  const CloudformationStackSetInstanceMaxConcurrent();

  /// Sets `max_concurrent_count`.
  const factory CloudformationStackSetInstanceMaxConcurrent.maxConcurrentCount(
    TfArg<num> maxConcurrentCount,
  ) = CloudformationStackSetInstanceMaxConcurrentCount;

  /// Sets `max_concurrent_percentage`.
  const factory CloudformationStackSetInstanceMaxConcurrent.maxConcurrentPercentage(
    TfArg<num> maxConcurrentPercentage,
  ) = CloudformationStackSetInstanceMaxConcurrentPercentage;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudformationStackSetInstanceMaxConcurrent.maxConcurrentCount] choice: sets `max_concurrent_count`.
final class CloudformationStackSetInstanceMaxConcurrentCount
    extends CloudformationStackSetInstanceMaxConcurrent {
  const CloudformationStackSetInstanceMaxConcurrentCount(
    this.maxConcurrentCount,
  );

  final TfArg<num> maxConcurrentCount;

  @internal
  @override
  String get blockKey => 'max_concurrent_count';

  @internal
  @override
  Map<String, Object?> encode() => {
    'max_concurrent_count': maxConcurrentCount.toTfJson(),
  };
}

/// The [CloudformationStackSetInstanceMaxConcurrent.maxConcurrentPercentage] choice: sets `max_concurrent_percentage`.
final class CloudformationStackSetInstanceMaxConcurrentPercentage
    extends CloudformationStackSetInstanceMaxConcurrent {
  const CloudformationStackSetInstanceMaxConcurrentPercentage(
    this.maxConcurrentPercentage,
  );

  final TfArg<num> maxConcurrentPercentage;

  @internal
  @override
  String get blockKey => 'max_concurrent_percentage';

  @internal
  @override
  Map<String, Object?> encode() => {
    'max_concurrent_percentage': maxConcurrentPercentage.toTfJson(),
  };
}

/// `concurrency_mode` — derived from the provider schema description.
extension type const CloudformationStackSetInstanceConcurrencyMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudformationStackSetInstanceConcurrencyMode.variable(String name)
    : this._(TfArg.variable(name));
  CloudformationStackSetInstanceConcurrencyMode.expression(String template)
    : this._(TfArg.expression(template));
  const CloudformationStackSetInstanceConcurrencyMode.arg(TfArg<String> arg)
    : this._(arg);

  static const strictFailureTolerance =
      CloudformationStackSetInstanceConcurrencyMode._(
        TfArgLiteral('STRICT_FAILURE_TOLERANCE'),
      );
  static const softFailureTolerance =
      CloudformationStackSetInstanceConcurrencyMode._(
        TfArgLiteral('SOFT_FAILURE_TOLERANCE'),
      );

  static const List<CloudformationStackSetInstanceConcurrencyMode> values = [
    strictFailureTolerance,
    softFailureTolerance,
  ];
}

/// `region_concurrency_type` — derived from the provider schema description.
extension type const CloudformationStackSetInstanceRegionConcurrencyType._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudformationStackSetInstanceRegionConcurrencyType.variable(String name)
    : this._(TfArg.variable(name));
  CloudformationStackSetInstanceRegionConcurrencyType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const CloudformationStackSetInstanceRegionConcurrencyType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const sequential =
      CloudformationStackSetInstanceRegionConcurrencyType._(
        TfArgLiteral('SEQUENTIAL'),
      );
  static const parallel = CloudformationStackSetInstanceRegionConcurrencyType._(
    TfArgLiteral('PARALLEL'),
  );

  static const List<CloudformationStackSetInstanceRegionConcurrencyType>
  values = [sequential, parallel];
}

/// Factory wrapper for `aws_cloudformation_stack_set_instance`.
final class AwsCloudformationStackSetInstance extends Resource {
  AwsCloudformationStackSetInstance(
    super.localName, {
    CloudformationStackSetInstanceTarget? target,
    CloudformationStackSetInstanceCallAs? callAs,
    TfArg<Map<String, String>>? parameterOverrides,
    CloudformationStackSetInstanceTargetRegion? targetRegion,
    TfArg<bool>? retainStack,
    required RefTo<AwsCloudformationStackSet> stackSetName,
    CloudformationStackSetInstanceOperationPreferences? operationPreferences,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?target?.argMap,
           'call_as': ?callAs,
           'parameter_overrides': ?parameterOverrides,
           ...?targetRegion?.argMap,
           'retain_stack': ?retainStack,
           'stack_set_name': stackSetName.encodeAs('name'),
           if (operationPreferences != null)
             'operation_preferences': TfArg.literal(
               operationPreferences.encode(),
             ),
         },
       );

  static const String tfType = 'aws_cloudformation_stack_set_instance';

  @override
  Set<String> get sensitiveFields =>
      _awsCloudformationStackSetInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudformationStackSetInstance>`.
  RefTo<AwsCloudformationStackSetInstance> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `organizational_unit_id` attribute.
  TfRef<String> get organizationalUnitId =>
      TfRef.attribute<String>(this, 'organizational_unit_id');

  /// Reference to `stack_id` attribute.
  TfRef<String> get stackId => TfRef.attribute<String>(this, 'stack_id');

  /// Reference to `stack_instance_summaries` attribute.
  TfRef<List<Map<String, Object?>>> get stackInstanceSummaries =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'stack_instance_summaries',
      );

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `call_as` attribute.
  TfRef<String> get callAs => TfRef.attribute<String>(this, 'call_as');

  /// Reference to `parameter_overrides` attribute.
  TfRef<Map<String, String>> get parameterOverrides =>
      TfRef.attribute<Map<String, String>>(this, 'parameter_overrides');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `retain_stack` attribute.
  TfRef<bool> get retainStack => TfRef.attribute<bool>(this, 'retain_stack');

  /// Reference to `stack_set_instance_region` attribute.
  TfRef<String> get stackSetInstanceRegion =>
      TfRef.attribute<String>(this, 'stack_set_instance_region');

  /// Reference to `stack_set_name` attribute.
  TfRef<String> get stackSetName =>
      TfRef.attribute<String>(this, 'stack_set_name');
}
