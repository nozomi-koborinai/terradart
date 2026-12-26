// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../ecs/aws_ecs_capacity_provider.dart' show AwsEcsCapacityProvider;
import '../ecs/aws_ecs_cluster.dart' show AwsEcsCluster;
import '../ecs/aws_ecs_task_definition.dart' show AwsEcsTaskDefinition;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_ecs_task_execution`.
const Set<String> _awsEcsTaskExecutionSensitive = <String>{};

/// Data Ecs Task Execution Launch enum for `launch_type`.
extension type const DataEcsTaskExecutionLaunchType._(TfArg<String> _)
    implements TfArg<String> {
  DataEcsTaskExecutionLaunchType.variable(String name)
    : this._(TfArg.variable(name));
  DataEcsTaskExecutionLaunchType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcsTaskExecutionLaunchType.arg(TfArg<String> arg) : this._(arg);

  static const ec2 = DataEcsTaskExecutionLaunchType._(TfArgLiteral('EC2'));
  static const fargate = DataEcsTaskExecutionLaunchType._(
    TfArgLiteral('FARGATE'),
  );
  static const external = DataEcsTaskExecutionLaunchType._(
    TfArgLiteral('EXTERNAL'),
  );
  static const managedInstances = DataEcsTaskExecutionLaunchType._(
    TfArgLiteral('MANAGED_INSTANCES'),
  );

  static const List<DataEcsTaskExecutionLaunchType> values = [
    ec2,
    fargate,
    external,
    managedInstances,
  ];
}

/// Data Ecs Task Execution Propagate enum for `propagate_tags`.
extension type const DataEcsTaskExecutionPropagateTags._(TfArg<String> _)
    implements TfArg<String> {
  DataEcsTaskExecutionPropagateTags.variable(String name)
    : this._(TfArg.variable(name));
  DataEcsTaskExecutionPropagateTags.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcsTaskExecutionPropagateTags.arg(TfArg<String> arg) : this._(arg);

  static const taskDefinition = DataEcsTaskExecutionPropagateTags._(
    TfArgLiteral('TASK_DEFINITION'),
  );
  static const service = DataEcsTaskExecutionPropagateTags._(
    TfArgLiteral('SERVICE'),
  );
  static const none = DataEcsTaskExecutionPropagateTags._(TfArgLiteral('NONE'));

  static const List<DataEcsTaskExecutionPropagateTags> values = [
    taskDefinition,
    service,
    none,
  ];
}

/// Typed helper for the `capacity_provider_strategy` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionCapacityProviderStrategy {
  const DataEcsTaskExecutionCapacityProviderStrategy({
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

/// Typed helper for the `network_configuration` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionNetworkConfiguration {
  const DataEcsTaskExecutionNetworkConfiguration({
    this.assignPublicIp,
    this.securityGroups,
    required this.subnets,
  });

  final TfArg<bool>? assignPublicIp;

  final TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroups;

  final TfArg<List<RefTo<AwsSubnet>>> subnets;

  @internal
  Map<String, Object?> encode() => {
    'assign_public_ip': ?assignPublicIp?.toTfJson(),
    'security_groups': ?securityGroups?.encodeAs('id').toTfJson(),
    'subnets': subnets.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `overrides` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionOverrides {
  const DataEcsTaskExecutionOverrides({
    this.cpu,
    this.executionRoleArn,
    this.memory,
    this.taskRoleArn,
    this.containerOverrides,
  });

  final TfArg<String>? cpu;

  final RefTo<AwsIamRole>? executionRoleArn;

  final TfArg<String>? memory;

  final RefTo<AwsIamRole>? taskRoleArn;

  final List<DataEcsTaskExecutionContainerOverrides>? containerOverrides;

  @internal
  Map<String, Object?> encode() => {
    'cpu': ?cpu?.toTfJson(),
    'execution_role_arn': ?executionRoleArn?.encodeAs('arn').toTfJson(),
    'memory': ?memory?.toTfJson(),
    'task_role_arn': ?taskRoleArn?.encodeAs('arn').toTfJson(),
    if (containerOverrides != null)
      'container_overrides': [for (final e in containerOverrides!) e.encode()],
  };
}

/// Typed helper for the `overrides.container_overrides` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionContainerOverrides {
  const DataEcsTaskExecutionContainerOverrides({
    this.command,
    this.cpu,
    this.memory,
    this.memoryReservation,
    required this.name,
    this.environment,
    this.resourceRequirements,
  });

  final TfArg<List<String>>? command;

  final TfArg<num>? cpu;

  final TfArg<num>? memory;

  final TfArg<num>? memoryReservation;

  final TfArg<String> name;

  final List<DataEcsTaskExecutionEnvironment>? environment;

  final List<DataEcsTaskExecutionResourceRequirements>? resourceRequirements;

  @internal
  Map<String, Object?> encode() => {
    'command': ?command?.toTfJson(),
    'cpu': ?cpu?.toTfJson(),
    'memory': ?memory?.toTfJson(),
    'memory_reservation': ?memoryReservation?.toTfJson(),
    'name': name.toTfJson(),
    if (environment != null)
      'environment': [for (final e in environment!) e.encode()],
    if (resourceRequirements != null)
      'resource_requirements': [
        for (final e in resourceRequirements!) e.encode(),
      ],
  };
}

/// Typed helper for the `overrides.container_overrides.environment` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionEnvironment {
  const DataEcsTaskExecutionEnvironment({
    required this.key,
    required this.value,
  });

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `overrides.container_overrides.resource_requirements` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionResourceRequirements {
  const DataEcsTaskExecutionResourceRequirements({
    required this.type,
    required this.value,
  });

  final DataEcsTaskExecutionResourceRequirementsType type;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataEcsTaskExecutionResourceRequirementsType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEcsTaskExecutionResourceRequirementsType.variable(String name)
    : this._(TfArg.variable(name));
  DataEcsTaskExecutionResourceRequirementsType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcsTaskExecutionResourceRequirementsType.arg(TfArg<String> arg)
    : this._(arg);

  static const gpu = DataEcsTaskExecutionResourceRequirementsType._(
    TfArgLiteral('GPU'),
  );
  static const inferenceaccelerator =
      DataEcsTaskExecutionResourceRequirementsType._(
        TfArgLiteral('InferenceAccelerator'),
      );
  static const neurondevice = DataEcsTaskExecutionResourceRequirementsType._(
    TfArgLiteral('NeuronDevice'),
  );

  static const List<DataEcsTaskExecutionResourceRequirementsType> values = [
    gpu,
    inferenceaccelerator,
    neurondevice,
  ];
}

/// Typed helper for the `placement_constraints` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionPlacementConstraints {
  const DataEcsTaskExecutionPlacementConstraints({
    this.expression,
    required this.type,
  });

  final TfArg<String>? expression;

  final DataEcsTaskExecutionType type;

  @internal
  Map<String, Object?> encode() => {
    'expression': ?expression?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataEcsTaskExecutionType._(TfArg<String> _)
    implements TfArg<String> {
  DataEcsTaskExecutionType.variable(String name) : this._(TfArg.variable(name));
  DataEcsTaskExecutionType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcsTaskExecutionType.arg(TfArg<String> arg) : this._(arg);

  static const distinctinstance = DataEcsTaskExecutionType._(
    TfArgLiteral('distinctInstance'),
  );
  static const memberof = DataEcsTaskExecutionType._(TfArgLiteral('memberOf'));

  static const List<DataEcsTaskExecutionType> values = [
    distinctinstance,
    memberof,
  ];
}

/// Typed helper for the `placement_strategy` block of
/// `aws_ecs_task_execution` (derived from provider schema).
@immutable
final class DataEcsTaskExecutionPlacementStrategy {
  const DataEcsTaskExecutionPlacementStrategy({this.field, required this.type});

  final TfArg<String>? field;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'field': ?field?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Factory wrapper for `aws_ecs_task_execution`.
final class DataAwsEcsTaskExecution extends Data {
  DataAwsEcsTaskExecution(
    super.localName, {
    TfArg<String>? clientToken,
    required RefTo<AwsEcsCluster> cluster,
    TfArg<num>? desiredCount,
    TfArg<bool>? enableEcsManagedTags,
    TfArg<bool>? enableExecuteCommand,
    TfArg<String>? group,
    DataEcsTaskExecutionLaunchType? launchType,
    TfArg<String>? platformVersion,
    DataEcsTaskExecutionPropagateTags? propagateTags,
    TfArg<String>? referenceId,
    TfArg<String>? region,
    TfArg<String>? startedBy,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEcsTaskDefinition> taskDefinition,
    List<DataEcsTaskExecutionCapacityProviderStrategy>?
    capacityProviderStrategy,
    DataEcsTaskExecutionNetworkConfiguration? networkConfiguration,
    DataEcsTaskExecutionOverrides? overrides,
    List<DataEcsTaskExecutionPlacementConstraints>? placementConstraints,
    List<DataEcsTaskExecutionPlacementStrategy>? placementStrategy,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_token': ?clientToken,
           'cluster': cluster.encodeAs('arn'),
           'desired_count': ?desiredCount,
           'enable_ecs_managed_tags': ?enableEcsManagedTags,
           'enable_execute_command': ?enableExecuteCommand,
           'group': ?group,
           'launch_type': ?launchType,
           'platform_version': ?platformVersion,
           'propagate_tags': ?propagateTags,
           'reference_id': ?referenceId,
           'region': ?region,
           'started_by': ?startedBy,
           'tags': ?tags,
           'task_definition': taskDefinition.encodeAs('arn'),
           if (capacityProviderStrategy != null)
             'capacity_provider_strategy': TfArg.literal([
               for (final e in capacityProviderStrategy) e.encode(),
             ]),
           if (networkConfiguration != null)
             'network_configuration': TfArg.literal(
               networkConfiguration.encode(),
             ),
           if (overrides != null)
             'overrides': TfArg.literal(overrides.encode()),
           if (placementConstraints != null)
             'placement_constraints': TfArg.literal([
               for (final e in placementConstraints) e.encode(),
             ]),
           if (placementStrategy != null)
             'placement_strategy': TfArg.literal([
               for (final e in placementStrategy) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_ecs_task_execution';

  @override
  Set<String> get sensitiveFields => _awsEcsTaskExecutionSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `task_arns` attribute.
  TfRef<List<String>> get taskArns =>
      TfRef.attribute<List<String>>(this, 'task_arns');

  /// Reference to `client_token` attribute.
  TfRef<String> get clientToken =>
      TfRef.attribute<String>(this, 'client_token');

  /// Reference to `cluster` attribute.
  TfRef<String> get cluster => TfRef.attribute<String>(this, 'cluster');

  /// Reference to `desired_count` attribute.
  TfRef<num> get desiredCount => TfRef.attribute<num>(this, 'desired_count');

  /// Reference to `enable_ecs_managed_tags` attribute.
  TfRef<bool> get enableEcsManagedTags =>
      TfRef.attribute<bool>(this, 'enable_ecs_managed_tags');

  /// Reference to `enable_execute_command` attribute.
  TfRef<bool> get enableExecuteCommand =>
      TfRef.attribute<bool>(this, 'enable_execute_command');

  /// Reference to `group` attribute.
  TfRef<String> get group => TfRef.attribute<String>(this, 'group');

  /// Reference to `launch_type` attribute.
  TfRef<String> get launchType => TfRef.attribute<String>(this, 'launch_type');

  /// Reference to `platform_version` attribute.
  TfRef<String> get platformVersion =>
      TfRef.attribute<String>(this, 'platform_version');

  /// Reference to `propagate_tags` attribute.
  TfRef<String> get propagateTags =>
      TfRef.attribute<String>(this, 'propagate_tags');

  /// Reference to `reference_id` attribute.
  TfRef<String> get referenceId =>
      TfRef.attribute<String>(this, 'reference_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `started_by` attribute.
  TfRef<String> get startedBy => TfRef.attribute<String>(this, 'started_by');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `task_definition` attribute.
  TfRef<String> get taskDefinition =>
      TfRef.attribute<String>(this, 'task_definition');
}
