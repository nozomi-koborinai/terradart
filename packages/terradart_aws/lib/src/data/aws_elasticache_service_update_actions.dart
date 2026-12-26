// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elasticache/aws_elasticache_cluster.dart' show AwsElasticacheCluster;
import '../elasticache/aws_elasticache_replication_group.dart'
    show AwsElasticacheReplicationGroup;

/// Sensitive field paths for `aws_elasticache_service_update_actions`.
const Set<String> _awsElasticacheServiceUpdateActionsSensitive = <String>{};

/// Factory wrapper for `aws_elasticache_service_update_actions`.
final class DataAwsElasticacheServiceUpdateActions extends Data {
  DataAwsElasticacheServiceUpdateActions(
    super.localName, {
    RefTo<AwsElasticacheCluster>? cacheClusterId,
    TfArg<String>? region,
    RefTo<AwsElasticacheReplicationGroup>? replicationGroupId,
    TfArg<List<String>>? serviceUpdateStatus,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cache_cluster_id': ?cacheClusterId?.encodeAs('cluster_id'),
           'region': ?region,
           'replication_group_id': ?replicationGroupId?.encodeAs(
             'replication_group_id',
           ),
           'service_update_status': ?serviceUpdateStatus,
         },
       );

  static const String tfType = 'aws_elasticache_service_update_actions';

  @override
  Set<String> get sensitiveFields =>
      _awsElasticacheServiceUpdateActionsSensitive;

  /// Reference to `update_actions` attribute.
  TfRef<List<Map<String, Object?>>> get updateActions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'update_actions');

  /// Reference to `cache_cluster_id` attribute.
  TfRef<String> get cacheClusterId =>
      TfRef.attribute<String>(this, 'cache_cluster_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `replication_group_id` attribute.
  TfRef<String> get replicationGroupId =>
      TfRef.attribute<String>(this, 'replication_group_id');

  /// Reference to `service_update_status` attribute.
  TfRef<List<String>> get serviceUpdateStatus =>
      TfRef.attribute<List<String>>(this, 'service_update_status');
}
