// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../redshift/aws_redshift_cluster.dart' show AwsRedshiftCluster;
import '../redshift/aws_redshift_snapshot_copy_grant.dart'
    show AwsRedshiftSnapshotCopyGrant;

/// Sensitive field paths for `aws_redshift_snapshot_copy`.
const Set<String> _awsRedshiftSnapshotCopySensitive = <String>{};

/// Factory wrapper for `aws_redshift_snapshot_copy`.
final class AwsRedshiftSnapshotCopy extends Resource {
  AwsRedshiftSnapshotCopy(
    super.localName, {
    required RefTo<AwsRedshiftCluster> clusterIdentifier,
    required TfArg<String> destinationRegion,
    TfArg<num>? manualSnapshotRetentionPeriod,
    TfArg<String>? region,
    TfArg<num>? retentionPeriod,
    RefTo<AwsRedshiftSnapshotCopyGrant>? snapshotCopyGrantName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_identifier': clusterIdentifier.encodeAs('id'),
           'destination_region': destinationRegion,
           'manual_snapshot_retention_period': ?manualSnapshotRetentionPeriod,
           'region': ?region,
           'retention_period': ?retentionPeriod,
           'snapshot_copy_grant_name': ?snapshotCopyGrantName?.encodeAs(
             'snapshot_copy_grant_name',
           ),
         },
       );

  static const String tfType = 'aws_redshift_snapshot_copy';

  @override
  Set<String> get sensitiveFields => _awsRedshiftSnapshotCopySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftSnapshotCopy>`.
  RefTo<AwsRedshiftSnapshotCopy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_identifier` attribute.
  TfRef<String> get clusterIdentifier =>
      TfRef.attribute<String>(this, 'cluster_identifier');

  /// Reference to `destination_region` attribute.
  TfRef<String> get destinationRegion =>
      TfRef.attribute<String>(this, 'destination_region');

  /// Reference to `manual_snapshot_retention_period` attribute.
  TfRef<num> get manualSnapshotRetentionPeriod =>
      TfRef.attribute<num>(this, 'manual_snapshot_retention_period');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `retention_period` attribute.
  TfRef<num> get retentionPeriod =>
      TfRef.attribute<num>(this, 'retention_period');

  /// Reference to `snapshot_copy_grant_name` attribute.
  TfRef<String> get snapshotCopyGrantName =>
      TfRef.attribute<String>(this, 'snapshot_copy_grant_name');
}
