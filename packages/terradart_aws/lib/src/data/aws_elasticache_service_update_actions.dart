// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../elasticache/aws_elasticache_cluster.dart' show AwsElasticacheCluster;
import '../elasticache/aws_elasticache_replication_group.dart'
    show AwsElasticacheReplicationGroup;

/// Sensitive field paths for `aws_elasticache_service_update_actions`.
const Set<String> _awsElasticacheServiceUpdateActionsSensitive = <String>{};

/// Data Elasticache Service Update Actions Service Update enum for `service_update_status`.
extension type const DataElasticacheServiceUpdateActionsServiceUpdateStatus._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataElasticacheServiceUpdateActionsServiceUpdateStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataElasticacheServiceUpdateActionsServiceUpdateStatus.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataElasticacheServiceUpdateActionsServiceUpdateStatus.arg(
    TfArg<String> arg,
  ) : this._(arg);
  DataElasticacheServiceUpdateActionsServiceUpdateStatus.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const available =
      DataElasticacheServiceUpdateActionsServiceUpdateStatus._(
        TfArgLiteral('available'),
      );
  static const cancelled =
      DataElasticacheServiceUpdateActionsServiceUpdateStatus._(
        TfArgLiteral('cancelled'),
      );
  static const expired =
      DataElasticacheServiceUpdateActionsServiceUpdateStatus._(
        TfArgLiteral('expired'),
      );

  static const List<DataElasticacheServiceUpdateActionsServiceUpdateStatus>
  values = [available, cancelled, expired];
}

/// At most one of `cache_cluster_id`, `replication_group_id` on `data.aws_elasticache_service_update_actions`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.cacheClusterId(...)`.
sealed class DataElasticacheServiceUpdateActionsLookup {
  const DataElasticacheServiceUpdateActionsLookup();

  /// Sets `cache_cluster_id`.
  const factory DataElasticacheServiceUpdateActionsLookup.cacheClusterId(
    RefTo<AwsElasticacheCluster> cacheClusterId,
  ) = DataElasticacheServiceUpdateActionsLookupCacheClusterId;

  /// Sets `replication_group_id`.
  const factory DataElasticacheServiceUpdateActionsLookup.replicationGroupId(
    RefTo<AwsElasticacheReplicationGroup> replicationGroupId,
  ) = DataElasticacheServiceUpdateActionsLookupReplicationGroupId;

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

/// The [DataElasticacheServiceUpdateActionsLookup.cacheClusterId] choice: sets `cache_cluster_id`.
final class DataElasticacheServiceUpdateActionsLookupCacheClusterId
    extends DataElasticacheServiceUpdateActionsLookup {
  const DataElasticacheServiceUpdateActionsLookupCacheClusterId(
    this.cacheClusterId,
  );

  final RefTo<AwsElasticacheCluster> cacheClusterId;

  @internal
  @override
  String get blockKey => 'cache_cluster_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'cache_cluster_id': cacheClusterId.encodeAs('cluster_id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'cache_cluster_id': cacheClusterId.encodeAs('cluster_id'),
  };
}

/// The [DataElasticacheServiceUpdateActionsLookup.replicationGroupId] choice: sets `replication_group_id`.
final class DataElasticacheServiceUpdateActionsLookupReplicationGroupId
    extends DataElasticacheServiceUpdateActionsLookup {
  const DataElasticacheServiceUpdateActionsLookupReplicationGroupId(
    this.replicationGroupId,
  );

  final RefTo<AwsElasticacheReplicationGroup> replicationGroupId;

  @internal
  @override
  String get blockKey => 'replication_group_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'replication_group_id': replicationGroupId
        .encodeAs('replication_group_id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'replication_group_id': replicationGroupId.encodeAs('replication_group_id'),
  };
}

/// Factory wrapper for `aws_elasticache_service_update_actions`.
final class DataAwsElasticacheServiceUpdateActions extends Data {
  DataAwsElasticacheServiceUpdateActions(
    super.localName, {
    DataElasticacheServiceUpdateActionsLookup? lookup,
    TfArg<String>? region,
    List<DataElasticacheServiceUpdateActionsServiceUpdateStatus>?
    serviceUpdateStatus,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?lookup?.argMap,
           'region': ?region,
           'service_update_status': ?serviceUpdateStatus?.encode(),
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
