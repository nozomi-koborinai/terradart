// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../db/aws_db_proxy.dart' show AwsDbProxy;
import '../db/aws_db_proxy_default_target_group.dart'
    show AwsDbProxyDefaultTargetGroup;
import '../rds/aws_rds_cluster.dart' show AwsRdsCluster;

/// Sensitive field paths for `aws_db_proxy_target`.
const Set<String> _awsDbProxyTargetSensitive = <String>{};

/// Exactly one of `db_cluster_identifier`, `db_instance_identifier` on `aws_db_proxy_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.dbClusterIdentifier(...)`.
sealed class DbProxyTargetDatabase {
  const DbProxyTargetDatabase();

  /// Sets `db_cluster_identifier`.
  const factory DbProxyTargetDatabase.dbClusterIdentifier(
    RefTo<AwsRdsCluster> dbClusterIdentifier,
  ) = DbProxyTargetDatabaseDbClusterIdentifier;

  /// Sets `db_instance_identifier`.
  const factory DbProxyTargetDatabase.dbInstanceIdentifier(
    TfArg<String> dbInstanceIdentifier,
  ) = DbProxyTargetDatabaseDbInstanceIdentifier;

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

/// The [DbProxyTargetDatabase.dbClusterIdentifier] choice: sets `db_cluster_identifier`.
final class DbProxyTargetDatabaseDbClusterIdentifier
    extends DbProxyTargetDatabase {
  const DbProxyTargetDatabaseDbClusterIdentifier(this.dbClusterIdentifier);

  final RefTo<AwsRdsCluster> dbClusterIdentifier;

  @internal
  @override
  String get blockKey => 'db_cluster_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'db_cluster_identifier': dbClusterIdentifier
        .encodeAs('cluster_identifier')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'db_cluster_identifier': dbClusterIdentifier.encodeAs('cluster_identifier'),
  };
}

/// The [DbProxyTargetDatabase.dbInstanceIdentifier] choice: sets `db_instance_identifier`.
final class DbProxyTargetDatabaseDbInstanceIdentifier
    extends DbProxyTargetDatabase {
  const DbProxyTargetDatabaseDbInstanceIdentifier(this.dbInstanceIdentifier);

  final TfArg<String> dbInstanceIdentifier;

  @internal
  @override
  String get blockKey => 'db_instance_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'db_instance_identifier': dbInstanceIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'db_instance_identifier': dbInstanceIdentifier,
  };
}

/// Factory wrapper for `aws_db_proxy_target`.
final class AwsDbProxyTarget extends Resource {
  AwsDbProxyTarget(
    super.localName, {
    required DbProxyTargetDatabase database,
    required RefTo<AwsDbProxy> dbProxyName,
    TfArg<String>? region,
    required RefTo<AwsDbProxyDefaultTargetGroup> targetGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...database.argMap,
           'db_proxy_name': dbProxyName.encodeAs('name'),
           'region': ?region,
           'target_group_name': targetGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_db_proxy_target';

  @override
  Set<String> get sensitiveFields => _awsDbProxyTargetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDbProxyTarget>`.
  RefTo<AwsDbProxyTarget> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `rds_resource_id` attribute.
  TfRef<String> get rdsResourceId =>
      TfRef.attribute<String>(this, 'rds_resource_id');

  /// Reference to `target_arn` attribute.
  TfRef<String> get targetArn => TfRef.attribute<String>(this, 'target_arn');

  /// Reference to `tracked_cluster_id` attribute.
  TfRef<String> get trackedClusterId =>
      TfRef.attribute<String>(this, 'tracked_cluster_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `db_cluster_identifier` attribute.
  TfRef<String> get dbClusterIdentifier =>
      TfRef.attribute<String>(this, 'db_cluster_identifier');

  /// Reference to `db_instance_identifier` attribute.
  TfRef<String> get dbInstanceIdentifier =>
      TfRef.attribute<String>(this, 'db_instance_identifier');

  /// Reference to `db_proxy_name` attribute.
  TfRef<String> get dbProxyName =>
      TfRef.attribute<String>(this, 'db_proxy_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target_group_name` attribute.
  TfRef<String> get targetGroupName =>
      TfRef.attribute<String>(this, 'target_group_name');
}
