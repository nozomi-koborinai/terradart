// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../rds/aws_rds_cluster.dart' show AwsRdsCluster;

/// Sensitive field paths for `aws_rds_shard_group`.
const Set<String> _awsRdsShardGroupSensitive = <String>{};

/// Factory wrapper for `aws_rds_shard_group`.
final class AwsRdsShardGroup extends Resource {
  AwsRdsShardGroup(
    super.localName, {
    TfArg<num>? computeRedundancy,
    required RefTo<AwsRdsCluster> dbClusterIdentifier,
    required TfArg<String> dbShardGroupIdentifier,
    required TfArg<num> maxAcu,
    TfArg<num>? minAcu,
    TfArg<bool>? publiclyAccessible,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'compute_redundancy': ?computeRedundancy,
           'db_cluster_identifier': dbClusterIdentifier.encodeAs('id'),
           'db_shard_group_identifier': dbShardGroupIdentifier,
           'max_acu': maxAcu,
           'min_acu': ?minAcu,
           'publicly_accessible': ?publiclyAccessible,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_rds_shard_group';

  @override
  Set<String> get sensitiveFields => _awsRdsShardGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRdsShardGroup>`.
  RefTo<AwsRdsShardGroup> get ref => RefTo.of(this);

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `db_shard_group_resource_id` attribute.
  TfRef<String> get dbShardGroupResourceId =>
      TfRef.attribute<String>(this, 'db_shard_group_resource_id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `compute_redundancy` attribute.
  TfRef<num> get computeRedundancy =>
      TfRef.attribute<num>(this, 'compute_redundancy');

  /// Reference to `db_cluster_identifier` attribute.
  TfRef<String> get dbClusterIdentifier =>
      TfRef.attribute<String>(this, 'db_cluster_identifier');

  /// Reference to `db_shard_group_identifier` attribute.
  TfRef<String> get dbShardGroupIdentifier =>
      TfRef.attribute<String>(this, 'db_shard_group_identifier');

  /// Reference to `max_acu` attribute.
  TfRef<num> get maxAcu => TfRef.attribute<num>(this, 'max_acu');

  /// Reference to `min_acu` attribute.
  TfRef<num> get minAcu => TfRef.attribute<num>(this, 'min_acu');

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
