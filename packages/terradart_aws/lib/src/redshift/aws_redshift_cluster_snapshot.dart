// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../redshift/aws_redshift_cluster.dart' show AwsRedshiftCluster;

/// Sensitive field paths for `aws_redshift_cluster_snapshot`.
const Set<String> _awsRedshiftClusterSnapshotSensitive = <String>{};

/// Factory wrapper for `aws_redshift_cluster_snapshot`.
final class AwsRedshiftClusterSnapshot extends Resource {
  AwsRedshiftClusterSnapshot(
    super.localName, {
    required RefTo<AwsRedshiftCluster> clusterIdentifier,
    TfArg<num>? manualSnapshotRetentionPeriod,
    TfArg<String>? region,
    required TfArg<String> snapshotIdentifier,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_identifier': clusterIdentifier.encodeAs(
             'cluster_identifier',
           ),
           'manual_snapshot_retention_period': ?manualSnapshotRetentionPeriod,
           'region': ?region,
           'snapshot_identifier': snapshotIdentifier,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_redshift_cluster_snapshot';

  @override
  Set<String> get sensitiveFields => _awsRedshiftClusterSnapshotSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftClusterSnapshot>`.
  RefTo<AwsRedshiftClusterSnapshot> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `owner_account` attribute.
  TfRef<String> get ownerAccount =>
      TfRef.attribute<String>(this, 'owner_account');

  /// Reference to `cluster_identifier` attribute.
  TfRef<String> get clusterIdentifier =>
      TfRef.attribute<String>(this, 'cluster_identifier');

  /// Reference to `manual_snapshot_retention_period` attribute.
  TfRef<num> get manualSnapshotRetentionPeriod =>
      TfRef.attribute<num>(this, 'manual_snapshot_retention_period');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `snapshot_identifier` attribute.
  TfRef<String> get snapshotIdentifier =>
      TfRef.attribute<String>(this, 'snapshot_identifier');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
