// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_metric_alarm.dart'
    show AwsCloudwatchMetricAlarm;
import '../sagemaker/aws_sagemaker_endpoint_configuration.dart'
    show AwsSagemakerEndpointConfiguration;

/// Sensitive field paths for `aws_sagemaker_endpoint`.
const Set<String> _awsSagemakerEndpointSensitive = <String>{};

/// Typed helper for the `deployment_config` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointDeploymentConfig {
  const SagemakerEndpointDeploymentConfig({
    this.autoRollbackConfiguration,
    required this.updatePolicy,
  });

  final SagemakerEndpointAutoRollbackConfiguration? autoRollbackConfiguration;

  final SagemakerEndpointUpdatePolicy updatePolicy;

  @internal
  Map<String, Object?> encode() => {
    'auto_rollback_configuration': ?autoRollbackConfiguration?.encode(),
    ...updatePolicy.encode(),
  };
}

/// Exactly one of `blue_green_update_policy`, `rolling_update_policy` on the `deployment_config` block of `aws_sagemaker_endpoint`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.blueGreenUpdatePolicy(...)`.
sealed class SagemakerEndpointUpdatePolicy {
  const SagemakerEndpointUpdatePolicy();

  /// Sets `blue_green_update_policy`.
  const factory SagemakerEndpointUpdatePolicy.blueGreenUpdatePolicy(
    SagemakerEndpointBlueGreenUpdatePolicy blueGreenUpdatePolicy,
  ) = SagemakerEndpointBlueGreenUpdatePolicyChoice;

  /// Sets `rolling_update_policy`.
  const factory SagemakerEndpointUpdatePolicy.rollingUpdatePolicy(
    SagemakerEndpointRollingUpdatePolicy rollingUpdatePolicy,
  ) = SagemakerEndpointRollingUpdatePolicyChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [SagemakerEndpointUpdatePolicy.blueGreenUpdatePolicy] choice: sets `blue_green_update_policy`.
final class SagemakerEndpointBlueGreenUpdatePolicyChoice
    extends SagemakerEndpointUpdatePolicy {
  const SagemakerEndpointBlueGreenUpdatePolicyChoice(
    this.blueGreenUpdatePolicy,
  );

  final SagemakerEndpointBlueGreenUpdatePolicy blueGreenUpdatePolicy;

  @internal
  @override
  String get blockKey => 'blue_green_update_policy';

  @internal
  @override
  Map<String, Object?> encode() => {
    'blue_green_update_policy': blueGreenUpdatePolicy.encode(),
  };
}

/// The [SagemakerEndpointUpdatePolicy.rollingUpdatePolicy] choice: sets `rolling_update_policy`.
final class SagemakerEndpointRollingUpdatePolicyChoice
    extends SagemakerEndpointUpdatePolicy {
  const SagemakerEndpointRollingUpdatePolicyChoice(this.rollingUpdatePolicy);

  final SagemakerEndpointRollingUpdatePolicy rollingUpdatePolicy;

  @internal
  @override
  String get blockKey => 'rolling_update_policy';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rolling_update_policy': rollingUpdatePolicy.encode(),
  };
}

/// Typed helper for the `deployment_config.auto_rollback_configuration` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointAutoRollbackConfiguration {
  const SagemakerEndpointAutoRollbackConfiguration({this.alarms});

  final List<SagemakerEndpointAlarms>? alarms;

  @internal
  Map<String, Object?> encode() => {
    if (alarms != null) 'alarms': [for (final e in alarms!) e.encode()],
  };
}

/// Typed helper for the `deployment_config.auto_rollback_configuration.alarms` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointAlarms {
  const SagemakerEndpointAlarms({required this.alarmName});

  final RefTo<AwsCloudwatchMetricAlarm> alarmName;

  @internal
  Map<String, Object?> encode() => {
    'alarm_name': alarmName.encodeAs('alarm_name').toTfJson(),
  };
}

/// Typed helper for the `deployment_config.blue_green_update_policy` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointBlueGreenUpdatePolicy {
  const SagemakerEndpointBlueGreenUpdatePolicy({
    this.maximumExecutionTimeoutInSeconds,
    this.terminationWaitInSeconds,
    required this.trafficRoutingConfiguration,
  });

  final TfArg<num>? maximumExecutionTimeoutInSeconds;

  final TfArg<num>? terminationWaitInSeconds;

  final SagemakerEndpointTrafficRoutingConfiguration
  trafficRoutingConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'maximum_execution_timeout_in_seconds': ?maximumExecutionTimeoutInSeconds
        ?.toTfJson(),
    'termination_wait_in_seconds': ?terminationWaitInSeconds?.toTfJson(),
    'traffic_routing_configuration': trafficRoutingConfiguration.encode(),
  };
}

/// Typed helper for the `deployment_config.blue_green_update_policy.traffic_routing_configuration` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointTrafficRoutingConfiguration {
  const SagemakerEndpointTrafficRoutingConfiguration({
    required this.type,
    required this.waitIntervalInSeconds,
    this.canarySize,
    this.linearStepSize,
  });

  final SagemakerEndpointTrafficRoutingConfigurationType type;

  final TfArg<num> waitIntervalInSeconds;

  final SagemakerEndpointCanarySize? canarySize;

  final SagemakerEndpointLinearStepSize? linearStepSize;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'wait_interval_in_seconds': waitIntervalInSeconds.toTfJson(),
    'canary_size': ?canarySize?.encode(),
    'linear_step_size': ?linearStepSize?.encode(),
  };
}

/// `type` — derived from the provider schema description.
extension type const SagemakerEndpointTrafficRoutingConfigurationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  SagemakerEndpointTrafficRoutingConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  SagemakerEndpointTrafficRoutingConfigurationType.expression(String template)
    : this._(TfArg.expression(template));
  const SagemakerEndpointTrafficRoutingConfigurationType.arg(TfArg<String> arg)
    : this._(arg);

  static const allAtOnce = SagemakerEndpointTrafficRoutingConfigurationType._(
    TfArgLiteral('ALL_AT_ONCE'),
  );
  static const canary = SagemakerEndpointTrafficRoutingConfigurationType._(
    TfArgLiteral('CANARY'),
  );
  static const linear = SagemakerEndpointTrafficRoutingConfigurationType._(
    TfArgLiteral('LINEAR'),
  );

  static const List<SagemakerEndpointTrafficRoutingConfigurationType> values = [
    allAtOnce,
    canary,
    linear,
  ];
}

/// Typed helper for the `deployment_config.blue_green_update_policy.traffic_routing_configuration.canary_size` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointCanarySize {
  const SagemakerEndpointCanarySize({required this.type, required this.value});

  final SagemakerEndpointMaximumBatchSizeType type;

  final TfArg<num> value;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const SagemakerEndpointMaximumBatchSizeType._(TfArg<String> _)
    implements TfArg<String> {
  SagemakerEndpointMaximumBatchSizeType.variable(String name)
    : this._(TfArg.variable(name));
  SagemakerEndpointMaximumBatchSizeType.expression(String template)
    : this._(TfArg.expression(template));
  const SagemakerEndpointMaximumBatchSizeType.arg(TfArg<String> arg)
    : this._(arg);

  static const instanceCount = SagemakerEndpointMaximumBatchSizeType._(
    TfArgLiteral('INSTANCE_COUNT'),
  );
  static const capacityPercent = SagemakerEndpointMaximumBatchSizeType._(
    TfArgLiteral('CAPACITY_PERCENT'),
  );

  static const List<SagemakerEndpointMaximumBatchSizeType> values = [
    instanceCount,
    capacityPercent,
  ];
}

/// Typed helper for the `deployment_config.blue_green_update_policy.traffic_routing_configuration.linear_step_size` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointLinearStepSize {
  const SagemakerEndpointLinearStepSize({
    required this.type,
    required this.value,
  });

  final SagemakerEndpointMaximumBatchSizeType type;

  final TfArg<num> value;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `deployment_config.rolling_update_policy` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointRollingUpdatePolicy {
  const SagemakerEndpointRollingUpdatePolicy({
    this.maximumExecutionTimeoutInSeconds,
    required this.waitIntervalInSeconds,
    required this.maximumBatchSize,
    this.rollbackMaximumBatchSize,
  });

  final TfArg<num>? maximumExecutionTimeoutInSeconds;

  final TfArg<num> waitIntervalInSeconds;

  final SagemakerEndpointMaximumBatchSize maximumBatchSize;

  final SagemakerEndpointRollbackMaximumBatchSize? rollbackMaximumBatchSize;

  @internal
  Map<String, Object?> encode() => {
    'maximum_execution_timeout_in_seconds': ?maximumExecutionTimeoutInSeconds
        ?.toTfJson(),
    'wait_interval_in_seconds': waitIntervalInSeconds.toTfJson(),
    'maximum_batch_size': maximumBatchSize.encode(),
    'rollback_maximum_batch_size': ?rollbackMaximumBatchSize?.encode(),
  };
}

/// Typed helper for the `deployment_config.rolling_update_policy.maximum_batch_size` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointMaximumBatchSize {
  const SagemakerEndpointMaximumBatchSize({
    required this.type,
    required this.value,
  });

  final SagemakerEndpointMaximumBatchSizeType type;

  final TfArg<num> value;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `deployment_config.rolling_update_policy.rollback_maximum_batch_size` block of
/// `aws_sagemaker_endpoint` (derived from provider schema).
@immutable
final class SagemakerEndpointRollbackMaximumBatchSize {
  const SagemakerEndpointRollbackMaximumBatchSize({
    required this.type,
    required this.value,
  });

  final SagemakerEndpointMaximumBatchSizeType type;

  final TfArg<num> value;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `aws_sagemaker_endpoint`.
final class AwsSagemakerEndpoint extends Resource {
  AwsSagemakerEndpoint(
    super.localName, {
    required RefTo<AwsSagemakerEndpointConfiguration> endpointConfigName,
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    SagemakerEndpointDeploymentConfig? deploymentConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'endpoint_config_name': endpointConfigName.encodeAs('name'),
           'name': ?name,
           'region': ?region,
           'tags': ?tags,
           if (deploymentConfig != null)
             'deployment_config': TfArg.literal(deploymentConfig.encode()),
         },
       );

  static const String tfType = 'aws_sagemaker_endpoint';

  @override
  Set<String> get sensitiveFields => _awsSagemakerEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSagemakerEndpoint>`.
  RefTo<AwsSagemakerEndpoint> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `endpoint_config_name` attribute.
  TfRef<String> get endpointConfigName =>
      TfRef.attribute<String>(this, 'endpoint_config_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
