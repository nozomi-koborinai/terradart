// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../batch/aws_batch_compute_environment.dart'
    show AwsBatchComputeEnvironment;
import '../batch/aws_batch_scheduling_policy.dart'
    show AwsBatchSchedulingPolicy;

/// Sensitive field paths for `aws_batch_job_queue`.
const Set<String> _awsBatchJobQueueSensitive = <String>{};

/// Typed helper for the `compute_environment_order` block of
/// `aws_batch_job_queue` (derived from provider schema).
@immutable
final class BatchJobQueueComputeEnvironmentOrder {
  const BatchJobQueueComputeEnvironmentOrder({
    required this.computeEnvironment,
    required this.order,
  });

  final RefTo<AwsBatchComputeEnvironment> computeEnvironment;

  final TfArg<num> order;

  @internal
  Map<String, Object?> encode() => {
    'compute_environment': computeEnvironment.encodeAs('arn').toTfJson(),
    'order': order.toTfJson(),
  };
}

/// Typed helper for the `job_state_time_limit_action` block of
/// `aws_batch_job_queue` (derived from provider schema).
@immutable
final class BatchJobQueueJobStateTimeLimitAction {
  const BatchJobQueueJobStateTimeLimitAction({
    required this.action,
    required this.maxTimeSeconds,
    required this.reason,
    required this.state,
  });

  final TfArg<String> action;

  final TfArg<num> maxTimeSeconds;

  final TfArg<String> reason;

  final TfArg<String> state;

  @internal
  Map<String, Object?> encode() => {
    'action': action.toTfJson(),
    'max_time_seconds': maxTimeSeconds.toTfJson(),
    'reason': reason.toTfJson(),
    'state': state.toTfJson(),
  };
}

/// Factory wrapper for `aws_batch_job_queue`.
final class AwsBatchJobQueue extends Resource {
  AwsBatchJobQueue(
    super.localName, {
    required TfArg<String> name,
    required TfArg<num> priority,
    TfArg<String>? region,
    RefTo<AwsBatchSchedulingPolicy>? schedulingPolicyArn,
    required TfArg<String> state,
    TfArg<Map<String, String>>? tags,
    List<BatchJobQueueComputeEnvironmentOrder>? computeEnvironmentOrder,
    List<BatchJobQueueJobStateTimeLimitAction>? jobStateTimeLimitAction,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'priority': priority,
           'region': ?region,
           'scheduling_policy_arn': ?schedulingPolicyArn?.encodeAs('arn'),
           'state': state,
           'tags': ?tags,
           if (computeEnvironmentOrder != null)
             'compute_environment_order': TfArg.literal([
               for (final e in computeEnvironmentOrder) e.encode(),
             ]),
           if (jobStateTimeLimitAction != null)
             'job_state_time_limit_action': TfArg.literal([
               for (final e in jobStateTimeLimitAction) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_batch_job_queue';

  @override
  Set<String> get sensitiveFields => _awsBatchJobQueueSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBatchJobQueue>`.
  RefTo<AwsBatchJobQueue> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scheduling_policy_arn` attribute.
  TfRef<String> get schedulingPolicyArn =>
      TfRef.attribute<String>(this, 'scheduling_policy_arn');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
