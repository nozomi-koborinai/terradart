// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elasticache/aws_elasticache_parameter_group.dart'
    show AwsElasticacheParameterGroup;
import '../elasticache/aws_elasticache_replication_group.dart'
    show AwsElasticacheReplicationGroup;

/// Sensitive field paths for `aws_elasticache_global_replication_group`.
const Set<String> _awsElasticacheGlobalReplicationGroupSensitive = <String>{};

/// Elasticache Global Replication Group enum for `engine`.
extension type const ElasticacheGlobalReplicationGroupEngine._(TfArg<String> _)
    implements TfArg<String> {
  ElasticacheGlobalReplicationGroupEngine.variable(String name)
    : this._(TfArg.variable(name));
  ElasticacheGlobalReplicationGroupEngine.expression(String template)
    : this._(TfArg.expression(template));
  const ElasticacheGlobalReplicationGroupEngine.arg(TfArg<String> arg)
    : this._(arg);

  static const redis = ElasticacheGlobalReplicationGroupEngine._(
    TfArgLiteral('redis'),
  );
  static const valkey = ElasticacheGlobalReplicationGroupEngine._(
    TfArgLiteral('valkey'),
  );

  static const List<ElasticacheGlobalReplicationGroupEngine> values = [
    redis,
    valkey,
  ];
}

/// Factory wrapper for `aws_elasticache_global_replication_group`.
final class AwsElasticacheGlobalReplicationGroup extends Resource {
  AwsElasticacheGlobalReplicationGroup(
    super.localName, {
    TfArg<bool>? automaticFailoverEnabled,
    TfArg<String>? cacheNodeType,
    ElasticacheGlobalReplicationGroupEngine? engine,
    TfArg<String>? engineVersion,
    TfArg<String>? globalReplicationGroupDescription,
    required TfArg<String> globalReplicationGroupIdSuffix,
    TfArg<num>? numNodeGroups,
    RefTo<AwsElasticacheParameterGroup>? parameterGroupName,
    required RefTo<AwsElasticacheReplicationGroup> primaryReplicationGroupId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'automatic_failover_enabled': ?automaticFailoverEnabled,
           'cache_node_type': ?cacheNodeType,
           'engine': ?engine,
           'engine_version': ?engineVersion,
           'global_replication_group_description':
               ?globalReplicationGroupDescription,
           'global_replication_group_id_suffix': globalReplicationGroupIdSuffix,
           'num_node_groups': ?numNodeGroups,
           'parameter_group_name': ?parameterGroupName?.encodeAs('name'),
           'primary_replication_group_id': primaryReplicationGroupId.encodeAs(
             'id',
           ),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_elasticache_global_replication_group';

  @override
  Set<String> get sensitiveFields =>
      _awsElasticacheGlobalReplicationGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsElasticacheGlobalReplicationGroup>`.
  RefTo<AwsElasticacheGlobalReplicationGroup> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `at_rest_encryption_enabled` attribute.
  TfRef<bool> get atRestEncryptionEnabled =>
      TfRef.attribute<bool>(this, 'at_rest_encryption_enabled');

  /// Reference to `auth_token_enabled` attribute.
  TfRef<bool> get authTokenEnabled =>
      TfRef.attribute<bool>(this, 'auth_token_enabled');

  /// Reference to `cluster_enabled` attribute.
  TfRef<bool> get clusterEnabled =>
      TfRef.attribute<bool>(this, 'cluster_enabled');

  /// Reference to `engine_version_actual` attribute.
  TfRef<String> get engineVersionActual =>
      TfRef.attribute<String>(this, 'engine_version_actual');

  /// Reference to `global_node_groups` attribute.
  TfRef<List<Map<String, Object?>>> get globalNodeGroups =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'global_node_groups');

  /// Reference to `global_replication_group_id` attribute.
  TfRef<String> get globalReplicationGroupId =>
      TfRef.attribute<String>(this, 'global_replication_group_id');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `transit_encryption_enabled` attribute.
  TfRef<bool> get transitEncryptionEnabled =>
      TfRef.attribute<bool>(this, 'transit_encryption_enabled');

  /// Reference to `automatic_failover_enabled` attribute.
  TfRef<bool> get automaticFailoverEnabled =>
      TfRef.attribute<bool>(this, 'automatic_failover_enabled');

  /// Reference to `cache_node_type` attribute.
  TfRef<String> get cacheNodeType =>
      TfRef.attribute<String>(this, 'cache_node_type');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `global_replication_group_description` attribute.
  TfRef<String> get globalReplicationGroupDescription =>
      TfRef.attribute<String>(this, 'global_replication_group_description');

  /// Reference to `global_replication_group_id_suffix` attribute.
  TfRef<String> get globalReplicationGroupIdSuffix =>
      TfRef.attribute<String>(this, 'global_replication_group_id_suffix');

  /// Reference to `num_node_groups` attribute.
  TfRef<num> get numNodeGroups => TfRef.attribute<num>(this, 'num_node_groups');

  /// Reference to `parameter_group_name` attribute.
  TfRef<String> get parameterGroupName =>
      TfRef.attribute<String>(this, 'parameter_group_name');

  /// Reference to `primary_replication_group_id` attribute.
  TfRef<String> get primaryReplicationGroupId =>
      TfRef.attribute<String>(this, 'primary_replication_group_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
