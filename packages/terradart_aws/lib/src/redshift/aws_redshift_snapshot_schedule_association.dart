// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../redshift/aws_redshift_cluster.dart' show AwsRedshiftCluster;
import '../redshift/aws_redshift_snapshot_schedule.dart'
    show AwsRedshiftSnapshotSchedule;

/// Sensitive field paths for `aws_redshift_snapshot_schedule_association`.
const Set<String> _awsRedshiftSnapshotScheduleAssociationSensitive = <String>{};

/// Factory wrapper for `aws_redshift_snapshot_schedule_association`.
final class AwsRedshiftSnapshotScheduleAssociation extends Resource {
  AwsRedshiftSnapshotScheduleAssociation(
    super.localName, {
    required RefTo<AwsRedshiftCluster> clusterIdentifier,
    TfArg<String>? region,
    required RefTo<AwsRedshiftSnapshotSchedule> scheduleIdentifier,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_identifier': clusterIdentifier.encodeAs('id'),
           'region': ?region,
           'schedule_identifier': scheduleIdentifier.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_redshift_snapshot_schedule_association';

  @override
  Set<String> get sensitiveFields =>
      _awsRedshiftSnapshotScheduleAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftSnapshotScheduleAssociation>`.
  RefTo<AwsRedshiftSnapshotScheduleAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_identifier` attribute.
  TfRef<String> get clusterIdentifier =>
      TfRef.attribute<String>(this, 'cluster_identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `schedule_identifier` attribute.
  TfRef<String> get scheduleIdentifier =>
      TfRef.attribute<String>(this, 'schedule_identifier');
}
