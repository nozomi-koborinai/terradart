// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_instance.dart' show AwsInstance;

/// Sensitive field paths for `aws_outposts_capacity_task`.
const Set<String> _awsOutpostsCapacityTaskSensitive = <String>{};

/// Outposts Capacity Task Action On Blocking enum for `task_action_on_blocking_instances`.
extension type const OutpostsCapacityTaskActionOnBlockingInstances._(
  TfArg<String> _
)
    implements TfArg<String> {
  OutpostsCapacityTaskActionOnBlockingInstances.variable(String name)
    : this._(TfArg.variable(name));
  OutpostsCapacityTaskActionOnBlockingInstances.expression(String template)
    : this._(TfArg.expression(template));
  const OutpostsCapacityTaskActionOnBlockingInstances.arg(TfArg<String> arg)
    : this._(arg);

  static const waitForEvacuation =
      OutpostsCapacityTaskActionOnBlockingInstances._(
        TfArgLiteral('WAIT_FOR_EVACUATION'),
      );
  static const failTask = OutpostsCapacityTaskActionOnBlockingInstances._(
    TfArgLiteral('FAIL_TASK'),
  );

  static const List<OutpostsCapacityTaskActionOnBlockingInstances> values = [
    waitForEvacuation,
    failTask,
  ];
}

/// Typed helper for the `instance_pool` block of
/// `aws_outposts_capacity_task` (derived from provider schema).
@immutable
final class OutpostsCapacityTaskInstancePool {
  const OutpostsCapacityTaskInstancePool({
    required this.count,
    required this.instanceType,
  });

  final TfArg<num> count;

  final TfArg<String> instanceType;

  @internal
  Map<String, Object?> encode() => {
    'count': count.toTfJson(),
    'instance_type': instanceType.toTfJson(),
  };
}

/// Typed helper for the `instances_to_exclude` block of
/// `aws_outposts_capacity_task` (derived from provider schema).
@immutable
final class OutpostsCapacityTaskInstancesToExclude {
  const OutpostsCapacityTaskInstancesToExclude({required this.instances});

  final TfArg<List<RefTo<AwsInstance>>> instances;

  @internal
  Map<String, Object?> encode() => {
    'instances': instances.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_outposts_capacity_task`.
final class AwsOutpostsCapacityTask extends Resource {
  AwsOutpostsCapacityTask(
    super.localName, {
    TfArg<String>? assetId,
    TfArg<String>? orderId,
    required TfArg<String> outpostIdentifier,
    TfArg<String>? region,
    OutpostsCapacityTaskActionOnBlockingInstances?
    taskActionOnBlockingInstances,
    List<OutpostsCapacityTaskInstancePool>? instancePool,
    List<OutpostsCapacityTaskInstancesToExclude>? instancesToExclude,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'asset_id': ?assetId,
           'order_id': ?orderId,
           'outpost_identifier': outpostIdentifier,
           'region': ?region,
           'task_action_on_blocking_instances': ?taskActionOnBlockingInstances,
           if (instancePool != null)
             'instance_pool': TfArg.literal([
               for (final e in instancePool) e.encode(),
             ]),
           if (instancesToExclude != null)
             'instances_to_exclude': TfArg.literal([
               for (final e in instancesToExclude) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_outposts_capacity_task';

  @override
  Set<String> get sensitiveFields => _awsOutpostsCapacityTaskSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOutpostsCapacityTask>`.
  RefTo<AwsOutpostsCapacityTask> get ref => RefTo.of(this);

  /// Reference to `capacity_task_id` attribute.
  TfRef<String> get capacityTaskId =>
      TfRef.attribute<String>(this, 'capacity_task_id');

  /// Reference to `completion_date` attribute.
  TfRef<String> get completionDate =>
      TfRef.attribute<String>(this, 'completion_date');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `failure_reason` attribute.
  TfRef<String> get failureReason =>
      TfRef.attribute<String>(this, 'failure_reason');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `asset_id` attribute.
  TfRef<String> get assetId => TfRef.attribute<String>(this, 'asset_id');

  /// Reference to `order_id` attribute.
  TfRef<String> get orderId => TfRef.attribute<String>(this, 'order_id');

  /// Reference to `outpost_identifier` attribute.
  TfRef<String> get outpostIdentifier =>
      TfRef.attribute<String>(this, 'outpost_identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `task_action_on_blocking_instances` attribute.
  TfRef<String> get taskActionOnBlockingInstances =>
      TfRef.attribute<String>(this, 'task_action_on_blocking_instances');
}
