// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../acmpca/aws_acmpca_certificate_authority.dart'
    show AwsAcmpcaCertificateAuthority;
import '../cloudwatch/aws_cloudwatch_metric_alarm.dart'
    show AwsCloudwatchMetricAlarm;
import '../ec2/aws_ebs_snapshot.dart' show AwsEbsSnapshot;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../ecs/aws_ecs_capacity_provider.dart' show AwsEcsCapacityProvider;
import '../ecs/aws_ecs_cluster.dart' show AwsEcsCluster;
import '../ecs/aws_ecs_task_definition.dart' show AwsEcsTaskDefinition;
import '../elb/aws_elb.dart' show AwsElb;
import '../elb/aws_lb_listener_rule.dart' show AwsLbListenerRule;
import '../elb/aws_lb_target_group.dart' show AwsLbTargetGroup;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;
import '../service_discovery/aws_service_discovery_http_namespace.dart'
    show AwsServiceDiscoveryHttpNamespace;
import '../service_discovery/aws_service_discovery_service.dart'
    show AwsServiceDiscoveryService;
import '../vpclattice/aws_vpclattice_target_group.dart'
    show AwsVpclatticeTargetGroup;

/// Sensitive field paths for `aws_ecs_service`.
const Set<String> _awsEcsServiceSensitive = <String>{};

/// Ecs Service Availability Zone enum for `availability_zone_rebalancing`.
extension type const EcsServiceAvailabilityZoneRebalancing._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceAvailabilityZoneRebalancing.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceAvailabilityZoneRebalancing.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceAvailabilityZoneRebalancing.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = EcsServiceAvailabilityZoneRebalancing._(
    TfArgLiteral('ENABLED'),
  );
  static const disabled = EcsServiceAvailabilityZoneRebalancing._(
    TfArgLiteral('DISABLED'),
  );

  static const List<EcsServiceAvailabilityZoneRebalancing> values = [
    enabled,
    disabled,
  ];
}

/// Ecs Service Launch enum for `launch_type`.
extension type const EcsServiceLaunchType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceLaunchType.variable(String name) : this._(TfArg.variable(name));
  EcsServiceLaunchType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceLaunchType.arg(TfArg<String> arg) : this._(arg);

  static const ec2 = EcsServiceLaunchType._(TfArgLiteral('EC2'));
  static const fargate = EcsServiceLaunchType._(TfArgLiteral('FARGATE'));
  static const external = EcsServiceLaunchType._(TfArgLiteral('EXTERNAL'));
  static const managedInstances = EcsServiceLaunchType._(
    TfArgLiteral('MANAGED_INSTANCES'),
  );

  static const List<EcsServiceLaunchType> values = [
    ec2,
    fargate,
    external,
    managedInstances,
  ];
}

/// Ecs Service Propagate enum for `propagate_tags`.
extension type const EcsServicePropagateTags._(TfArg<String> _)
    implements TfArg<String> {
  EcsServicePropagateTags.variable(String name) : this._(TfArg.variable(name));
  EcsServicePropagateTags.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServicePropagateTags.arg(TfArg<String> arg) : this._(arg);

  static const taskDefinition = EcsServicePropagateTags._(
    TfArgLiteral('TASK_DEFINITION'),
  );
  static const service = EcsServicePropagateTags._(TfArgLiteral('SERVICE'));
  static const none = EcsServicePropagateTags._(TfArgLiteral('NONE'));

  static const List<EcsServicePropagateTags> values = [
    taskDefinition,
    service,
    none,
  ];
}

/// Ecs Service Scheduling enum for `scheduling_strategy`.
extension type const EcsServiceSchedulingStrategy._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceSchedulingStrategy.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceSchedulingStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceSchedulingStrategy.arg(TfArg<String> arg) : this._(arg);

  static const replica = EcsServiceSchedulingStrategy._(
    TfArgLiteral('REPLICA'),
  );
  static const daemon = EcsServiceSchedulingStrategy._(TfArgLiteral('DAEMON'));

  static const List<EcsServiceSchedulingStrategy> values = [replica, daemon];
}

/// Typed helper for the `alarms` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceAlarms {
  const EcsServiceAlarms({
    required this.alarmNames,
    required this.enable,
    required this.rollback,
  });

  final List<RefTo<AwsCloudwatchMetricAlarm>> alarmNames;

  final TfArg<bool> enable;

  final TfArg<bool> rollback;

  @internal
  Map<String, Object?> encode() => {
    'alarm_names': alarmNames.encodeAs('alarm_name').toTfJson(),
    'enable': enable.toTfJson(),
    'rollback': rollback.toTfJson(),
  };
}

/// Typed helper for the `capacity_provider_strategy` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceCapacityProviderStrategy {
  const EcsServiceCapacityProviderStrategy({
    this.base,
    required this.capacityProvider,
    this.weight,
  });

  final TfArg<num>? base;

  final RefTo<AwsEcsCapacityProvider> capacityProvider;

  final TfArg<num>? weight;

  @internal
  Map<String, Object?> encode() => {
    'base': ?base?.toTfJson(),
    'capacity_provider': capacityProvider.encodeAs('name').toTfJson(),
    'weight': ?weight?.toTfJson(),
  };
}

/// Typed helper for the `deployment_circuit_breaker` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceDeploymentCircuitBreaker {
  const EcsServiceDeploymentCircuitBreaker({
    required this.enable,
    required this.rollback,
  });

  final TfArg<bool> enable;

  final TfArg<bool> rollback;

  @internal
  Map<String, Object?> encode() => {
    'enable': enable.toTfJson(),
    'rollback': rollback.toTfJson(),
  };
}

/// Typed helper for the `deployment_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceDeploymentConfiguration {
  const EcsServiceDeploymentConfiguration({
    this.bakeTimeInMinutes,
    this.strategy,
    this.canaryConfiguration,
    this.lifecycleHook,
    this.linearConfiguration,
  });

  final TfArg<String>? bakeTimeInMinutes;

  final EcsServiceStrategy? strategy;

  final EcsServiceCanaryConfiguration? canaryConfiguration;

  final List<EcsServiceLifecycleHook>? lifecycleHook;

  final EcsServiceLinearConfiguration? linearConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'bake_time_in_minutes': ?bakeTimeInMinutes?.toTfJson(),
    'strategy': ?strategy?.toTfJson(),
    'canary_configuration': ?canaryConfiguration?.encode(),
    if (lifecycleHook != null)
      'lifecycle_hook': [for (final e in lifecycleHook!) e.encode()],
    'linear_configuration': ?linearConfiguration?.encode(),
  };
}

/// `strategy` — derived from the provider schema description.
extension type const EcsServiceStrategy._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceStrategy.variable(String name) : this._(TfArg.variable(name));
  EcsServiceStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceStrategy.arg(TfArg<String> arg) : this._(arg);

  static const rolling = EcsServiceStrategy._(TfArgLiteral('ROLLING'));
  static const blueGreen = EcsServiceStrategy._(TfArgLiteral('BLUE_GREEN'));
  static const linear = EcsServiceStrategy._(TfArgLiteral('LINEAR'));
  static const canary = EcsServiceStrategy._(TfArgLiteral('CANARY'));

  static const List<EcsServiceStrategy> values = [
    rolling,
    blueGreen,
    linear,
    canary,
  ];
}

/// Typed helper for the `deployment_configuration.canary_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceCanaryConfiguration {
  const EcsServiceCanaryConfiguration({
    this.canaryBakeTimeInMinutes,
    this.canaryPercent,
  });

  final TfArg<String>? canaryBakeTimeInMinutes;

  final TfArg<num>? canaryPercent;

  @internal
  Map<String, Object?> encode() => {
    'canary_bake_time_in_minutes': ?canaryBakeTimeInMinutes?.toTfJson(),
    'canary_percent': ?canaryPercent?.toTfJson(),
  };
}

/// Typed helper for the `deployment_configuration.lifecycle_hook` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceLifecycleHook {
  const EcsServiceLifecycleHook({
    this.hookDetails,
    this.hookTargetArn,
    required this.lifecycleStages,
    this.roleArn,
    this.targetType,
    this.timeoutConfiguration,
  });

  final TfArg<String>? hookDetails;

  final RefTo<AwsLambdaFunction>? hookTargetArn;

  final List<EcsServiceLifecycleStages> lifecycleStages;

  final RefTo<AwsIamRole>? roleArn;

  final EcsServiceTargetType? targetType;

  final EcsServiceTimeoutConfiguration? timeoutConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'hook_details': ?hookDetails?.toTfJson(),
    'hook_target_arn': ?hookTargetArn?.encodeAs('arn').toTfJson(),
    'lifecycle_stages': lifecycleStages.toTfJson(),
    'role_arn': ?roleArn?.encodeAs('arn').toTfJson(),
    'target_type': ?targetType?.toTfJson(),
    'timeout_configuration': ?timeoutConfiguration?.encode(),
  };
}

/// `lifecycle_stages` — derived from the provider schema description.
extension type const EcsServiceLifecycleStages._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceLifecycleStages.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceLifecycleStages.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceLifecycleStages.arg(TfArg<String> arg) : this._(arg);
  EcsServiceLifecycleStages.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const reconcileService = EcsServiceLifecycleStages._(
    TfArgLiteral('RECONCILE_SERVICE'),
  );
  static const preScaleUp = EcsServiceLifecycleStages._(
    TfArgLiteral('PRE_SCALE_UP'),
  );
  static const postScaleUp = EcsServiceLifecycleStages._(
    TfArgLiteral('POST_SCALE_UP'),
  );
  static const testTrafficShift = EcsServiceLifecycleStages._(
    TfArgLiteral('TEST_TRAFFIC_SHIFT'),
  );
  static const postTestTrafficShift = EcsServiceLifecycleStages._(
    TfArgLiteral('POST_TEST_TRAFFIC_SHIFT'),
  );
  static const preProductionTrafficShift = EcsServiceLifecycleStages._(
    TfArgLiteral('PRE_PRODUCTION_TRAFFIC_SHIFT'),
  );
  static const productionTrafficShift = EcsServiceLifecycleStages._(
    TfArgLiteral('PRODUCTION_TRAFFIC_SHIFT'),
  );
  static const postProductionTrafficShift = EcsServiceLifecycleStages._(
    TfArgLiteral('POST_PRODUCTION_TRAFFIC_SHIFT'),
  );

  static const List<EcsServiceLifecycleStages> values = [
    reconcileService,
    preScaleUp,
    postScaleUp,
    testTrafficShift,
    postTestTrafficShift,
    preProductionTrafficShift,
    productionTrafficShift,
    postProductionTrafficShift,
  ];
}

/// `target_type` — derived from the provider schema description.
extension type const EcsServiceTargetType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceTargetType.variable(String name) : this._(TfArg.variable(name));
  EcsServiceTargetType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceTargetType.arg(TfArg<String> arg) : this._(arg);

  static const awsLambda = EcsServiceTargetType._(TfArgLiteral('AWS_LAMBDA'));
  static const pause = EcsServiceTargetType._(TfArgLiteral('PAUSE'));

  static const List<EcsServiceTargetType> values = [awsLambda, pause];
}

/// Typed helper for the `deployment_configuration.lifecycle_hook.timeout_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceTimeoutConfiguration {
  const EcsServiceTimeoutConfiguration({this.action, this.timeoutInMinutes});

  final EcsServiceAction? action;

  final TfArg<String>? timeoutInMinutes;

  @internal
  Map<String, Object?> encode() => {
    'action': ?action?.toTfJson(),
    'timeout_in_minutes': ?timeoutInMinutes?.toTfJson(),
  };
}

/// `action` — derived from the provider schema description.
extension type const EcsServiceAction._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceAction.variable(String name) : this._(TfArg.variable(name));
  EcsServiceAction.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceAction.arg(TfArg<String> arg) : this._(arg);

  static const rollback = EcsServiceAction._(TfArgLiteral('ROLLBACK'));
  static const continueCase = EcsServiceAction._(TfArgLiteral('CONTINUE'));

  static const List<EcsServiceAction> values = [rollback, continueCase];
}

/// Typed helper for the `deployment_configuration.linear_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceLinearConfiguration {
  const EcsServiceLinearConfiguration({
    this.stepBakeTimeInMinutes,
    this.stepPercent,
  });

  final TfArg<String>? stepBakeTimeInMinutes;

  final TfArg<num>? stepPercent;

  @internal
  Map<String, Object?> encode() => {
    'step_bake_time_in_minutes': ?stepBakeTimeInMinutes?.toTfJson(),
    'step_percent': ?stepPercent?.toTfJson(),
  };
}

/// Typed helper for the `deployment_controller` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceDeploymentController {
  const EcsServiceDeploymentController({this.type});

  final EcsServiceDeploymentControllerType? type;

  @internal
  Map<String, Object?> encode() => {'type': ?type?.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const EcsServiceDeploymentControllerType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceDeploymentControllerType.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceDeploymentControllerType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceDeploymentControllerType.arg(TfArg<String> arg) : this._(arg);

  static const ecs = EcsServiceDeploymentControllerType._(TfArgLiteral('ECS'));
  static const codeDeploy = EcsServiceDeploymentControllerType._(
    TfArgLiteral('CODE_DEPLOY'),
  );
  static const external = EcsServiceDeploymentControllerType._(
    TfArgLiteral('EXTERNAL'),
  );

  static const List<EcsServiceDeploymentControllerType> values = [
    ecs,
    codeDeploy,
    external,
  ];
}

/// Typed helper for the `load_balancer` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceLoadBalancer {
  const EcsServiceLoadBalancer({
    required this.containerName,
    required this.containerPort,
    this.elbName,
    this.targetGroupArn,
    this.advancedConfiguration,
  });

  final TfArg<String> containerName;

  final TfArg<num> containerPort;

  final RefTo<AwsElb>? elbName;

  final TfArg<String>? targetGroupArn;

  final EcsServiceAdvancedConfiguration? advancedConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'container_name': containerName.toTfJson(),
    'container_port': containerPort.toTfJson(),
    'elb_name': ?elbName?.encodeAs('id').toTfJson(),
    'target_group_arn': ?targetGroupArn?.toTfJson(),
    'advanced_configuration': ?advancedConfiguration?.encode(),
  };
}

/// Typed helper for the `load_balancer.advanced_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceAdvancedConfiguration {
  const EcsServiceAdvancedConfiguration({
    required this.alternateTargetGroupArn,
    required this.productionListenerRule,
    required this.roleArn,
    this.testListenerRule,
  });

  final RefTo<AwsLbTargetGroup> alternateTargetGroupArn;

  final RefTo<AwsLbListenerRule> productionListenerRule;

  final RefTo<AwsIamRole> roleArn;

  final RefTo<AwsLbListenerRule>? testListenerRule;

  @internal
  Map<String, Object?> encode() => {
    'alternate_target_group_arn': alternateTargetGroupArn
        .encodeAs('arn')
        .toTfJson(),
    'production_listener_rule': productionListenerRule
        .encodeAs('arn')
        .toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'test_listener_rule': ?testListenerRule?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `network_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceNetworkConfiguration {
  const EcsServiceNetworkConfiguration({
    this.assignPublicIp,
    this.securityGroups,
    required this.subnets,
  });

  final TfArg<bool>? assignPublicIp;

  final List<RefTo<AwsSecurityGroup>>? securityGroups;

  final List<RefTo<AwsSubnet>> subnets;

  @internal
  Map<String, Object?> encode() => {
    'assign_public_ip': ?assignPublicIp?.toTfJson(),
    'security_groups': ?securityGroups?.encodeAs('id').toTfJson(),
    'subnets': subnets.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `ordered_placement_strategy` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceOrderedPlacementStrategy {
  const EcsServiceOrderedPlacementStrategy({this.field, required this.type});

  final TfArg<String>? field;

  final EcsServiceOrderedPlacementStrategyType type;

  @internal
  Map<String, Object?> encode() => {
    'field': ?field?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const EcsServiceOrderedPlacementStrategyType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceOrderedPlacementStrategyType.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceOrderedPlacementStrategyType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceOrderedPlacementStrategyType.arg(TfArg<String> arg)
    : this._(arg);

  static const random = EcsServiceOrderedPlacementStrategyType._(
    TfArgLiteral('random'),
  );
  static const spread = EcsServiceOrderedPlacementStrategyType._(
    TfArgLiteral('spread'),
  );
  static const binpack = EcsServiceOrderedPlacementStrategyType._(
    TfArgLiteral('binpack'),
  );

  static const List<EcsServiceOrderedPlacementStrategyType> values = [
    random,
    spread,
    binpack,
  ];
}

/// Typed helper for the `placement_constraints` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServicePlacementConstraints {
  const EcsServicePlacementConstraints({this.expression, required this.type});

  final TfArg<String>? expression;

  final EcsServicePlacementConstraintsType type;

  @internal
  Map<String, Object?> encode() => {
    'expression': ?expression?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const EcsServicePlacementConstraintsType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServicePlacementConstraintsType.variable(String name)
    : this._(TfArg.variable(name));
  EcsServicePlacementConstraintsType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServicePlacementConstraintsType.arg(TfArg<String> arg) : this._(arg);

  static const distinctinstance = EcsServicePlacementConstraintsType._(
    TfArgLiteral('distinctInstance'),
  );
  static const memberof = EcsServicePlacementConstraintsType._(
    TfArgLiteral('memberOf'),
  );

  static const List<EcsServicePlacementConstraintsType> values = [
    distinctinstance,
    memberof,
  ];
}

/// Typed helper for the `service_connect_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceConnectConfiguration {
  const EcsServiceConnectConfiguration({
    required this.enabled,
    this.namespace,
    this.accessLogConfiguration,
    this.logConfiguration,
    this.service,
  });

  final TfArg<bool> enabled;

  final RefTo<AwsServiceDiscoveryHttpNamespace>? namespace;

  final EcsServiceAccessLogConfiguration? accessLogConfiguration;

  final EcsServiceLogConfiguration? logConfiguration;

  final List<EcsService>? service;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'namespace': ?namespace?.encodeAs('arn').toTfJson(),
    'access_log_configuration': ?accessLogConfiguration?.encode(),
    'log_configuration': ?logConfiguration?.encode(),
    if (service != null) 'service': [for (final e in service!) e.encode()],
  };
}

/// Typed helper for the `service_connect_configuration.access_log_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceAccessLogConfiguration {
  const EcsServiceAccessLogConfiguration({
    required this.format,
    this.includeQueryParameters,
  });

  final EcsServiceFormat format;

  final EcsServiceIncludeQueryParameters? includeQueryParameters;

  @internal
  Map<String, Object?> encode() => {
    'format': format.toTfJson(),
    'include_query_parameters': ?includeQueryParameters?.toTfJson(),
  };
}

/// `format` — derived from the provider schema description.
extension type const EcsServiceFormat._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceFormat.variable(String name) : this._(TfArg.variable(name));
  EcsServiceFormat.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceFormat.arg(TfArg<String> arg) : this._(arg);

  static const text = EcsServiceFormat._(TfArgLiteral('TEXT'));
  static const json = EcsServiceFormat._(TfArgLiteral('JSON'));

  static const List<EcsServiceFormat> values = [text, json];
}

/// `include_query_parameters` — derived from the provider schema description.
extension type const EcsServiceIncludeQueryParameters._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceIncludeQueryParameters.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceIncludeQueryParameters.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceIncludeQueryParameters.arg(TfArg<String> arg) : this._(arg);

  static const disabled = EcsServiceIncludeQueryParameters._(
    TfArgLiteral('DISABLED'),
  );
  static const enabled = EcsServiceIncludeQueryParameters._(
    TfArgLiteral('ENABLED'),
  );

  static const List<EcsServiceIncludeQueryParameters> values = [
    disabled,
    enabled,
  ];
}

/// Typed helper for the `service_connect_configuration.log_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceLogConfiguration {
  const EcsServiceLogConfiguration({
    required this.logDriver,
    this.options,
    this.secretOption,
  });

  final EcsServiceLogDriver logDriver;

  final TfArg<Map<String, String>>? options;

  final List<EcsServiceSecretOption>? secretOption;

  @internal
  Map<String, Object?> encode() => {
    'log_driver': logDriver.toTfJson(),
    'options': ?options?.toTfJson(),
    if (secretOption != null)
      'secret_option': [for (final e in secretOption!) e.encode()],
  };
}

/// `log_driver` — derived from the provider schema description.
extension type const EcsServiceLogDriver._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceLogDriver.variable(String name) : this._(TfArg.variable(name));
  EcsServiceLogDriver.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceLogDriver.arg(TfArg<String> arg) : this._(arg);

  static const jsonFile = EcsServiceLogDriver._(TfArgLiteral('json-file'));
  static const syslog = EcsServiceLogDriver._(TfArgLiteral('syslog'));
  static const journald = EcsServiceLogDriver._(TfArgLiteral('journald'));
  static const gelf = EcsServiceLogDriver._(TfArgLiteral('gelf'));
  static const fluentd = EcsServiceLogDriver._(TfArgLiteral('fluentd'));
  static const awslogs = EcsServiceLogDriver._(TfArgLiteral('awslogs'));
  static const splunk = EcsServiceLogDriver._(TfArgLiteral('splunk'));
  static const awsfirelens = EcsServiceLogDriver._(TfArgLiteral('awsfirelens'));

  static const List<EcsServiceLogDriver> values = [
    jsonFile,
    syslog,
    journald,
    gelf,
    fluentd,
    awslogs,
    splunk,
    awsfirelens,
  ];
}

/// Typed helper for the `service_connect_configuration.log_configuration.secret_option` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceSecretOption {
  const EcsServiceSecretOption({required this.name, required this.valueFrom});

  final TfArg<String> name;

  final TfArg<String> valueFrom;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value_from': valueFrom.toTfJson(),
  };
}

/// Typed helper for the `service_connect_configuration.service` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsService {
  const EcsService({
    this.discoveryName,
    this.ingressPortOverride,
    required this.portName,
    this.clientAlias,
    this.timeout,
    this.tls,
  });

  final TfArg<String>? discoveryName;

  final TfArg<num>? ingressPortOverride;

  final TfArg<String> portName;

  final EcsServiceClientAlias? clientAlias;

  final EcsServiceTimeout? timeout;

  final EcsServiceTls? tls;

  @internal
  Map<String, Object?> encode() => {
    'discovery_name': ?discoveryName?.toTfJson(),
    'ingress_port_override': ?ingressPortOverride?.toTfJson(),
    'port_name': portName.toTfJson(),
    'client_alias': ?clientAlias?.encode(),
    'timeout': ?timeout?.encode(),
    'tls': ?tls?.encode(),
  };
}

/// Typed helper for the `service_connect_configuration.service.client_alias` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceClientAlias {
  const EcsServiceClientAlias({
    this.dnsName,
    required this.port,
    this.testTrafficRules,
  });

  final TfArg<String>? dnsName;

  final TfArg<num> port;

  final List<EcsServiceTestTrafficRules>? testTrafficRules;

  @internal
  Map<String, Object?> encode() => {
    'dns_name': ?dnsName?.toTfJson(),
    'port': port.toTfJson(),
    if (testTrafficRules != null)
      'test_traffic_rules': [for (final e in testTrafficRules!) e.encode()],
  };
}

/// Typed helper for the `service_connect_configuration.service.client_alias.test_traffic_rules` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceTestTrafficRules {
  const EcsServiceTestTrafficRules({this.header});

  final EcsServiceHeader? header;

  @internal
  Map<String, Object?> encode() => {'header': ?header?.encode()};
}

/// Typed helper for the `service_connect_configuration.service.client_alias.test_traffic_rules.header` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceHeader {
  const EcsServiceHeader({required this.name, required this.value});

  final TfArg<String> name;

  final EcsServiceValue value;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'value': value.encode(),
  };
}

/// Typed helper for the `service_connect_configuration.service.client_alias.test_traffic_rules.header.value` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceValue {
  const EcsServiceValue({required this.exact});

  final TfArg<String> exact;

  @internal
  Map<String, Object?> encode() => {'exact': exact.toTfJson()};
}

/// Typed helper for the `service_connect_configuration.service.timeout` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceTimeout {
  const EcsServiceTimeout({
    this.idleTimeoutSeconds,
    this.perRequestTimeoutSeconds,
  });

  final TfArg<num>? idleTimeoutSeconds;

  final TfArg<num>? perRequestTimeoutSeconds;

  @internal
  Map<String, Object?> encode() => {
    'idle_timeout_seconds': ?idleTimeoutSeconds?.toTfJson(),
    'per_request_timeout_seconds': ?perRequestTimeoutSeconds?.toTfJson(),
  };
}

/// Typed helper for the `service_connect_configuration.service.tls` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceTls {
  const EcsServiceTls({
    this.kmsKey,
    this.roleArn,
    required this.issuerCertAuthority,
  });

  final RefTo<AwsKmsKey>? kmsKey;

  final RefTo<AwsIamRole>? roleArn;

  final EcsServiceIssuerCertAuthority issuerCertAuthority;

  @internal
  Map<String, Object?> encode() => {
    'kms_key': ?kmsKey?.encodeAs('arn').toTfJson(),
    'role_arn': ?roleArn?.encodeAs('arn').toTfJson(),
    'issuer_cert_authority': issuerCertAuthority.encode(),
  };
}

/// Typed helper for the `service_connect_configuration.service.tls.issuer_cert_authority` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceIssuerCertAuthority {
  const EcsServiceIssuerCertAuthority({required this.awsPcaAuthorityArn});

  final RefTo<AwsAcmpcaCertificateAuthority> awsPcaAuthorityArn;

  @internal
  Map<String, Object?> encode() => {
    'aws_pca_authority_arn': awsPcaAuthorityArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `service_registries` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceRegistries {
  const EcsServiceRegistries({
    this.containerName,
    this.containerPort,
    this.port,
    required this.registryArn,
  });

  final TfArg<String>? containerName;

  final TfArg<num>? containerPort;

  final TfArg<num>? port;

  final RefTo<AwsServiceDiscoveryService> registryArn;

  @internal
  Map<String, Object?> encode() => {
    'container_name': ?containerName?.toTfJson(),
    'container_port': ?containerPort?.toTfJson(),
    'port': ?port?.toTfJson(),
    'registry_arn': registryArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `volume_configuration` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceVolumeConfiguration {
  const EcsServiceVolumeConfiguration({
    required this.name,
    required this.managedEbsVolume,
  });

  final TfArg<String> name;

  final EcsServiceManagedEbsVolume managedEbsVolume;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'managed_ebs_volume': managedEbsVolume.encode(),
  };
}

/// Typed helper for the `volume_configuration.managed_ebs_volume` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceManagedEbsVolume {
  const EcsServiceManagedEbsVolume({
    this.encrypted,
    this.fileSystemType,
    this.iops,
    this.kmsKeyId,
    required this.roleArn,
    this.sizeInGb,
    this.snapshotId,
    this.throughput,
    this.volumeInitializationRate,
    this.volumeType,
    this.tagSpecifications,
  });

  final TfArg<bool>? encrypted;

  final EcsServiceFileSystemType? fileSystemType;

  final TfArg<num>? iops;

  final RefTo<AwsKmsKey>? kmsKeyId;

  final RefTo<AwsIamRole> roleArn;

  final TfArg<num>? sizeInGb;

  final RefTo<AwsEbsSnapshot>? snapshotId;

  final TfArg<num>? throughput;

  final TfArg<num>? volumeInitializationRate;

  final TfArg<String>? volumeType;

  final List<EcsServiceTagSpecifications>? tagSpecifications;

  @internal
  Map<String, Object?> encode() => {
    'encrypted': ?encrypted?.toTfJson(),
    'file_system_type': ?fileSystemType?.toTfJson(),
    'iops': ?iops?.toTfJson(),
    'kms_key_id': ?kmsKeyId?.encodeAs('arn').toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'size_in_gb': ?sizeInGb?.toTfJson(),
    'snapshot_id': ?snapshotId?.encodeAs('id').toTfJson(),
    'throughput': ?throughput?.toTfJson(),
    'volume_initialization_rate': ?volumeInitializationRate?.toTfJson(),
    'volume_type': ?volumeType?.toTfJson(),
    if (tagSpecifications != null)
      'tag_specifications': [for (final e in tagSpecifications!) e.encode()],
  };
}

/// `file_system_type` — derived from the provider schema description.
extension type const EcsServiceFileSystemType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceFileSystemType.variable(String name) : this._(TfArg.variable(name));
  EcsServiceFileSystemType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceFileSystemType.arg(TfArg<String> arg) : this._(arg);

  static const ext3 = EcsServiceFileSystemType._(TfArgLiteral('ext3'));
  static const ext4 = EcsServiceFileSystemType._(TfArgLiteral('ext4'));
  static const xfs = EcsServiceFileSystemType._(TfArgLiteral('xfs'));
  static const ntfs = EcsServiceFileSystemType._(TfArgLiteral('ntfs'));

  static const List<EcsServiceFileSystemType> values = [ext3, ext4, xfs, ntfs];
}

/// Typed helper for the `volume_configuration.managed_ebs_volume.tag_specifications` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceTagSpecifications {
  const EcsServiceTagSpecifications({
    this.propagateTags,
    required this.resourceType,
    this.tags,
  });

  final EcsServiceTagSpecificationsPropagateTags? propagateTags;

  final EcsServiceResourceType resourceType;

  final TfArg<Map<String, String>>? tags;

  @internal
  Map<String, Object?> encode() => {
    'propagate_tags': ?propagateTags?.toTfJson(),
    'resource_type': resourceType.toTfJson(),
    'tags': ?tags?.toTfJson(),
  };
}

/// `propagate_tags` — derived from the provider schema description.
extension type const EcsServiceTagSpecificationsPropagateTags._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceTagSpecificationsPropagateTags.variable(String name)
    : this._(TfArg.variable(name));
  EcsServiceTagSpecificationsPropagateTags.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceTagSpecificationsPropagateTags.arg(TfArg<String> arg)
    : this._(arg);

  static const taskDefinition = EcsServiceTagSpecificationsPropagateTags._(
    TfArgLiteral('TASK_DEFINITION'),
  );
  static const service = EcsServiceTagSpecificationsPropagateTags._(
    TfArgLiteral('SERVICE'),
  );
  static const none = EcsServiceTagSpecificationsPropagateTags._(
    TfArgLiteral('NONE'),
  );

  static const List<EcsServiceTagSpecificationsPropagateTags> values = [
    taskDefinition,
    service,
    none,
  ];
}

/// `resource_type` — derived from the provider schema description.
extension type const EcsServiceResourceType._(TfArg<String> _)
    implements TfArg<String> {
  EcsServiceResourceType.variable(String name) : this._(TfArg.variable(name));
  EcsServiceResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const EcsServiceResourceType.arg(TfArg<String> arg) : this._(arg);

  static const volume = EcsServiceResourceType._(TfArgLiteral('volume'));

  static const List<EcsServiceResourceType> values = [volume];
}

/// Typed helper for the `vpc_lattice_configurations` block of
/// `aws_ecs_service` (derived from provider schema).
@immutable
final class EcsServiceVpcLatticeConfigurations {
  const EcsServiceVpcLatticeConfigurations({
    required this.portName,
    required this.roleArn,
    required this.targetGroupArn,
  });

  final TfArg<String> portName;

  final RefTo<AwsIamRole> roleArn;

  final RefTo<AwsVpclatticeTargetGroup> targetGroupArn;

  @internal
  Map<String, Object?> encode() => {
    'port_name': portName.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
    'target_group_arn': targetGroupArn.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_ecs_service`.
final class AwsEcsService extends Resource {
  AwsEcsService(
    super.localName, {
    EcsServiceAvailabilityZoneRebalancing? availabilityZoneRebalancing,
    RefTo<AwsEcsCluster>? cluster,
    TfArg<num>? deploymentMaximumPercent,
    TfArg<num>? deploymentMinimumHealthyPercent,
    TfArg<num>? desiredCount,
    TfArg<bool>? enableEcsManagedTags,
    TfArg<bool>? enableExecuteCommand,
    TfArg<bool>? forceDelete,
    TfArg<bool>? forceNewDeployment,
    TfArg<num>? healthCheckGracePeriodSeconds,
    RefTo<AwsIamRole>? iamRole,
    EcsServiceLaunchType? launchType,
    required TfArg<String> name,
    TfArg<String>? platformVersion,
    EcsServicePropagateTags? propagateTags,
    TfArg<String>? region,
    EcsServiceSchedulingStrategy? schedulingStrategy,
    TfArg<bool>? sigintRollback,
    TfArg<Map<String, String>>? tags,
    RefTo<AwsEcsTaskDefinition>? taskDefinition,
    TfArg<Map<String, String>>? triggers,
    TfArg<bool>? waitForSteadyState,
    EcsServiceAlarms? alarms,
    List<EcsServiceCapacityProviderStrategy>? capacityProviderStrategy,
    EcsServiceDeploymentCircuitBreaker? deploymentCircuitBreaker,
    EcsServiceDeploymentConfiguration? deploymentConfiguration,
    EcsServiceDeploymentController? deploymentController,
    List<EcsServiceLoadBalancer>? loadBalancer,
    EcsServiceNetworkConfiguration? networkConfiguration,
    List<EcsServiceOrderedPlacementStrategy>? orderedPlacementStrategy,
    List<EcsServicePlacementConstraints>? placementConstraints,
    EcsServiceConnectConfiguration? serviceConnectConfiguration,
    EcsServiceRegistries? serviceRegistries,
    EcsServiceVolumeConfiguration? volumeConfiguration,
    List<EcsServiceVpcLatticeConfigurations>? vpcLatticeConfigurations,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'availability_zone_rebalancing': ?availabilityZoneRebalancing,
           'cluster': ?cluster?.encodeAs('arn'),
           'deployment_maximum_percent': ?deploymentMaximumPercent,
           'deployment_minimum_healthy_percent':
               ?deploymentMinimumHealthyPercent,
           'desired_count': ?desiredCount,
           'enable_ecs_managed_tags': ?enableEcsManagedTags,
           'enable_execute_command': ?enableExecuteCommand,
           'force_delete': ?forceDelete,
           'force_new_deployment': ?forceNewDeployment,
           'health_check_grace_period_seconds': ?healthCheckGracePeriodSeconds,
           'iam_role': ?iamRole?.encodeAs('arn'),
           'launch_type': ?launchType,
           'name': name,
           'platform_version': ?platformVersion,
           'propagate_tags': ?propagateTags,
           'region': ?region,
           'scheduling_strategy': ?schedulingStrategy,
           'sigint_rollback': ?sigintRollback,
           'tags': ?tags,
           'task_definition': ?taskDefinition?.encodeAs('arn'),
           'triggers': ?triggers,
           'wait_for_steady_state': ?waitForSteadyState,
           if (alarms != null) 'alarms': TfArg.literal(alarms.encode()),
           if (capacityProviderStrategy != null)
             'capacity_provider_strategy': TfArg.literal([
               for (final e in capacityProviderStrategy) e.encode(),
             ]),
           if (deploymentCircuitBreaker != null)
             'deployment_circuit_breaker': TfArg.literal(
               deploymentCircuitBreaker.encode(),
             ),
           if (deploymentConfiguration != null)
             'deployment_configuration': TfArg.literal(
               deploymentConfiguration.encode(),
             ),
           if (deploymentController != null)
             'deployment_controller': TfArg.literal(
               deploymentController.encode(),
             ),
           if (loadBalancer != null)
             'load_balancer': TfArg.literal([
               for (final e in loadBalancer) e.encode(),
             ]),
           if (networkConfiguration != null)
             'network_configuration': TfArg.literal(
               networkConfiguration.encode(),
             ),
           if (orderedPlacementStrategy != null)
             'ordered_placement_strategy': TfArg.literal([
               for (final e in orderedPlacementStrategy) e.encode(),
             ]),
           if (placementConstraints != null)
             'placement_constraints': TfArg.literal([
               for (final e in placementConstraints) e.encode(),
             ]),
           if (serviceConnectConfiguration != null)
             'service_connect_configuration': TfArg.literal(
               serviceConnectConfiguration.encode(),
             ),
           if (serviceRegistries != null)
             'service_registries': TfArg.literal(serviceRegistries.encode()),
           if (volumeConfiguration != null)
             'volume_configuration': TfArg.literal(
               volumeConfiguration.encode(),
             ),
           if (vpcLatticeConfigurations != null)
             'vpc_lattice_configurations': TfArg.literal([
               for (final e in vpcLatticeConfigurations) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_ecs_service';

  @override
  Set<String> get sensitiveFields => _awsEcsServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEcsService>`.
  RefTo<AwsEcsService> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `availability_zone_rebalancing` attribute.
  TfRef<String> get availabilityZoneRebalancing =>
      TfRef.attribute<String>(this, 'availability_zone_rebalancing');

  /// Reference to `cluster` attribute.
  TfRef<String> get cluster => TfRef.attribute<String>(this, 'cluster');

  /// Reference to `deployment_maximum_percent` attribute.
  TfRef<num> get deploymentMaximumPercent =>
      TfRef.attribute<num>(this, 'deployment_maximum_percent');

  /// Reference to `deployment_minimum_healthy_percent` attribute.
  TfRef<num> get deploymentMinimumHealthyPercent =>
      TfRef.attribute<num>(this, 'deployment_minimum_healthy_percent');

  /// Reference to `desired_count` attribute.
  TfRef<num> get desiredCount => TfRef.attribute<num>(this, 'desired_count');

  /// Reference to `enable_ecs_managed_tags` attribute.
  TfRef<bool> get enableEcsManagedTags =>
      TfRef.attribute<bool>(this, 'enable_ecs_managed_tags');

  /// Reference to `enable_execute_command` attribute.
  TfRef<bool> get enableExecuteCommand =>
      TfRef.attribute<bool>(this, 'enable_execute_command');

  /// Reference to `force_delete` attribute.
  TfRef<bool> get forceDelete => TfRef.attribute<bool>(this, 'force_delete');

  /// Reference to `force_new_deployment` attribute.
  TfRef<bool> get forceNewDeployment =>
      TfRef.attribute<bool>(this, 'force_new_deployment');

  /// Reference to `health_check_grace_period_seconds` attribute.
  TfRef<num> get healthCheckGracePeriodSeconds =>
      TfRef.attribute<num>(this, 'health_check_grace_period_seconds');

  /// Reference to `iam_role` attribute.
  TfRef<String> get iamRole => TfRef.attribute<String>(this, 'iam_role');

  /// Reference to `launch_type` attribute.
  TfRef<String> get launchType => TfRef.attribute<String>(this, 'launch_type');

  /// Reference to `platform_version` attribute.
  TfRef<String> get platformVersion =>
      TfRef.attribute<String>(this, 'platform_version');

  /// Reference to `propagate_tags` attribute.
  TfRef<String> get propagateTags =>
      TfRef.attribute<String>(this, 'propagate_tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scheduling_strategy` attribute.
  TfRef<String> get schedulingStrategy =>
      TfRef.attribute<String>(this, 'scheduling_strategy');

  /// Reference to `sigint_rollback` attribute.
  TfRef<bool> get sigintRollback =>
      TfRef.attribute<bool>(this, 'sigint_rollback');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `task_definition` attribute.
  TfRef<String> get taskDefinition =>
      TfRef.attribute<String>(this, 'task_definition');

  /// Reference to `triggers` attribute.
  TfRef<Map<String, String>> get triggers =>
      TfRef.attribute<Map<String, String>>(this, 'triggers');

  /// Reference to `wait_for_steady_state` attribute.
  TfRef<bool> get waitForSteadyState =>
      TfRef.attribute<bool>(this, 'wait_for_steady_state');
}
