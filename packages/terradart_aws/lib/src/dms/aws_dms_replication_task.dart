// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dms/aws_dms_endpoint.dart' show AwsDmsEndpoint;
import '../dms/aws_dms_replication_instance.dart'
    show AwsDmsReplicationInstance;

/// Sensitive field paths for `aws_dms_replication_task`.
const Set<String> _awsDmsReplicationTaskSensitive = <String>{};

/// Dms Replication Task Migration enum for `migration_type`.
extension type const DmsReplicationTaskMigrationType._(TfArg<String> _)
    implements TfArg<String> {
  DmsReplicationTaskMigrationType.variable(String name)
    : this._(TfArg.variable(name));
  DmsReplicationTaskMigrationType.expression(String template)
    : this._(TfArg.expression(template));
  const DmsReplicationTaskMigrationType.arg(TfArg<String> arg) : this._(arg);

  static const fullLoad = DmsReplicationTaskMigrationType._(
    TfArgLiteral('full-load'),
  );
  static const cdc = DmsReplicationTaskMigrationType._(TfArgLiteral('cdc'));
  static const fullLoadAndCdc = DmsReplicationTaskMigrationType._(
    TfArgLiteral('full-load-and-cdc'),
  );

  static const List<DmsReplicationTaskMigrationType> values = [
    fullLoad,
    cdc,
    fullLoadAndCdc,
  ];
}

/// At most one of `cdc_start_position`, `cdc_start_time` on `aws_dms_replication_task`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.cdcStartPosition(...)`.
sealed class DmsReplicationTaskCdcStart {
  const DmsReplicationTaskCdcStart();

  /// Sets `cdc_start_position`.
  const factory DmsReplicationTaskCdcStart.cdcStartPosition(
    TfArg<String> cdcStartPosition,
  ) = DmsReplicationTaskCdcStartPosition;

  /// Sets `cdc_start_time`.
  const factory DmsReplicationTaskCdcStart.cdcStartTime(
    TfArg<String> cdcStartTime,
  ) = DmsReplicationTaskCdcStartTime;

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

/// The [DmsReplicationTaskCdcStart.cdcStartPosition] choice: sets `cdc_start_position`.
final class DmsReplicationTaskCdcStartPosition
    extends DmsReplicationTaskCdcStart {
  const DmsReplicationTaskCdcStartPosition(this.cdcStartPosition);

  final TfArg<String> cdcStartPosition;

  @internal
  @override
  String get blockKey => 'cdc_start_position';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cdc_start_position': cdcStartPosition.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'cdc_start_position': cdcStartPosition,
  };
}

/// The [DmsReplicationTaskCdcStart.cdcStartTime] choice: sets `cdc_start_time`.
final class DmsReplicationTaskCdcStartTime extends DmsReplicationTaskCdcStart {
  const DmsReplicationTaskCdcStartTime(this.cdcStartTime);

  final TfArg<String> cdcStartTime;

  @internal
  @override
  String get blockKey => 'cdc_start_time';

  @internal
  @override
  Map<String, Object?> encode() => {'cdc_start_time': cdcStartTime.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'cdc_start_time': cdcStartTime};
}

/// Factory wrapper for `aws_dms_replication_task`.
final class AwsDmsReplicationTask extends Resource {
  AwsDmsReplicationTask(
    super.localName, {
    DmsReplicationTaskCdcStart? cdcStart,
    required DmsReplicationTaskMigrationType migrationType,
    TfArg<String>? region,
    required RefTo<AwsDmsReplicationInstance> replicationInstanceArn,
    required TfArg<String> replicationTaskId,
    TfArg<String>? replicationTaskSettings,
    TfArg<String>? resourceIdentifier,
    required TfArg<String> sourceEndpointArn,
    TfArg<bool>? startReplicationTask,
    required TfArg<String> tableMappings,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsDmsEndpoint> targetEndpointArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?cdcStart?.argMap,
           'migration_type': migrationType,
           'region': ?region,
           'replication_instance_arn': replicationInstanceArn.encodeAs(
             'replication_instance_arn',
           ),
           'replication_task_id': replicationTaskId,
           'replication_task_settings': ?replicationTaskSettings,
           'resource_identifier': ?resourceIdentifier,
           'source_endpoint_arn': sourceEndpointArn,
           'start_replication_task': ?startReplicationTask,
           'table_mappings': tableMappings,
           'tags': ?tags,
           'target_endpoint_arn': targetEndpointArn.encodeAs('endpoint_arn'),
         },
       );

  static const String tfType = 'aws_dms_replication_task';

  @override
  Set<String> get sensitiveFields => _awsDmsReplicationTaskSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDmsReplicationTask>`.
  RefTo<AwsDmsReplicationTask> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `replication_task_arn` attribute.
  TfRef<String> get replicationTaskArn =>
      TfRef.attribute<String>(this, 'replication_task_arn');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `cdc_start_position` attribute.
  TfRef<String> get cdcStartPosition =>
      TfRef.attribute<String>(this, 'cdc_start_position');

  /// Reference to `cdc_start_time` attribute.
  TfRef<String> get cdcStartTime =>
      TfRef.attribute<String>(this, 'cdc_start_time');

  /// Reference to `migration_type` attribute.
  TfRef<String> get migrationType =>
      TfRef.attribute<String>(this, 'migration_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `replication_instance_arn` attribute.
  TfRef<String> get replicationInstanceArn =>
      TfRef.attribute<String>(this, 'replication_instance_arn');

  /// Reference to `replication_task_id` attribute.
  TfRef<String> get replicationTaskId =>
      TfRef.attribute<String>(this, 'replication_task_id');

  /// Reference to `replication_task_settings` attribute.
  TfRef<String> get replicationTaskSettings =>
      TfRef.attribute<String>(this, 'replication_task_settings');

  /// Reference to `resource_identifier` attribute.
  TfRef<String> get resourceIdentifier =>
      TfRef.attribute<String>(this, 'resource_identifier');

  /// Reference to `source_endpoint_arn` attribute.
  TfRef<String> get sourceEndpointArn =>
      TfRef.attribute<String>(this, 'source_endpoint_arn');

  /// Reference to `start_replication_task` attribute.
  TfRef<bool> get startReplicationTask =>
      TfRef.attribute<bool>(this, 'start_replication_task');

  /// Reference to `table_mappings` attribute.
  TfRef<String> get tableMappings =>
      TfRef.attribute<String>(this, 'table_mappings');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_endpoint_arn` attribute.
  TfRef<String> get targetEndpointArn =>
      TfRef.attribute<String>(this, 'target_endpoint_arn');
}
