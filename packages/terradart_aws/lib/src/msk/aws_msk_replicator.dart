// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_log_group.dart' show AwsCloudwatchLogGroup;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kinesis/aws_kinesis_firehose_delivery_stream.dart'
    show AwsKinesisFirehoseDeliveryStream;
import '../msk/aws_msk_cluster.dart' show AwsMskCluster;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_msk_replicator`.
const Set<String> _awsMskReplicatorSensitive = <String>{};

/// Typed helper for the `kafka_cluster` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorKafkaCluster {
  const MskReplicatorKafkaCluster({
    this.amazonMskCluster,
    this.apacheKafkaCluster,
    this.clientAuthentication,
    this.encryptionInTransit,
    this.vpcConfig,
  });

  final MskReplicatorAmazonMskCluster? amazonMskCluster;

  final MskReplicatorApacheKafkaCluster? apacheKafkaCluster;

  final MskReplicatorClientAuthentication? clientAuthentication;

  final MskReplicatorEncryptionInTransit? encryptionInTransit;

  final MskReplicatorVpcConfig? vpcConfig;

  @internal
  Map<String, Object?> encode() => {
    'amazon_msk_cluster': ?amazonMskCluster?.encode(),
    'apache_kafka_cluster': ?apacheKafkaCluster?.encode(),
    'client_authentication': ?clientAuthentication?.encode(),
    'encryption_in_transit': ?encryptionInTransit?.encode(),
    'vpc_config': ?vpcConfig?.encode(),
  };
}

/// Typed helper for the `kafka_cluster.amazon_msk_cluster` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorAmazonMskCluster {
  const MskReplicatorAmazonMskCluster({required this.mskClusterArn});

  final RefTo<AwsMskCluster> mskClusterArn;

  @internal
  Map<String, Object?> encode() => {
    'msk_cluster_arn': mskClusterArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `kafka_cluster.apache_kafka_cluster` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorApacheKafkaCluster {
  const MskReplicatorApacheKafkaCluster({
    required this.apacheKafkaClusterId,
    required this.bootstrapBrokerString,
  });

  final TfArg<String> apacheKafkaClusterId;

  final TfArg<String> bootstrapBrokerString;

  @internal
  Map<String, Object?> encode() => {
    'apache_kafka_cluster_id': apacheKafkaClusterId.toTfJson(),
    'bootstrap_broker_string': bootstrapBrokerString.toTfJson(),
  };
}

/// Typed helper for the `kafka_cluster.client_authentication` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorClientAuthentication {
  const MskReplicatorClientAuthentication({this.mtls, this.saslScram});

  final MskReplicatorMtls? mtls;

  final MskReplicatorSaslScram? saslScram;

  @internal
  Map<String, Object?> encode() => {
    'mtls': ?mtls?.encode(),
    'sasl_scram': ?saslScram?.encode(),
  };
}

/// Typed helper for the `kafka_cluster.client_authentication.mtls` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorMtls {
  const MskReplicatorMtls({required this.secretArn});

  final TfArg<String> secretArn;

  @internal
  Map<String, Object?> encode() => {'secret_arn': secretArn.toTfJson()};
}

/// Typed helper for the `kafka_cluster.client_authentication.sasl_scram` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorSaslScram {
  const MskReplicatorSaslScram({
    required this.mechanism,
    required this.secretArn,
  });

  final MskReplicatorMechanism mechanism;

  final RefTo<AwsSecretsmanagerSecret> secretArn;

  @internal
  Map<String, Object?> encode() => {
    'mechanism': mechanism.toTfJson(),
    'secret_arn': secretArn.encodeAs('arn').toTfJson(),
  };
}

/// `mechanism` — derived from the provider schema description.
extension type const MskReplicatorMechanism._(TfArg<String> _)
    implements TfArg<String> {
  MskReplicatorMechanism.variable(String name) : this._(TfArg.variable(name));
  MskReplicatorMechanism.expression(String template)
    : this._(TfArg.expression(template));
  const MskReplicatorMechanism.arg(TfArg<String> arg) : this._(arg);

  static const sha256 = MskReplicatorMechanism._(TfArgLiteral('SHA256'));
  static const sha512 = MskReplicatorMechanism._(TfArgLiteral('SHA512'));

  static const List<MskReplicatorMechanism> values = [sha256, sha512];
}

/// Typed helper for the `kafka_cluster.encryption_in_transit` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorEncryptionInTransit {
  const MskReplicatorEncryptionInTransit({required this.rootCaCertificate});

  final RefTo<AwsSecretsmanagerSecret> rootCaCertificate;

  @internal
  Map<String, Object?> encode() => {
    'root_ca_certificate': rootCaCertificate.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `kafka_cluster.vpc_config` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorVpcConfig {
  const MskReplicatorVpcConfig({
    this.securityGroupsIds,
    required this.subnetIds,
  });

  final TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupsIds;

  final TfArg<List<RefTo<AwsSubnet>>> subnetIds;

  @internal
  Map<String, Object?> encode() => {
    'security_groups_ids': ?securityGroupsIds?.encodeAs('id').toTfJson(),
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `log_delivery` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorLogDelivery {
  const MskReplicatorLogDelivery({this.replicatorLogDelivery});

  final MskReplicatorReplicatorLogDelivery? replicatorLogDelivery;

  @internal
  Map<String, Object?> encode() => {
    'replicator_log_delivery': ?replicatorLogDelivery?.encode(),
  };
}

/// Typed helper for the `log_delivery.replicator_log_delivery` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorReplicatorLogDelivery {
  const MskReplicatorReplicatorLogDelivery({
    this.cloudwatchLogs,
    this.firehose,
    this.s3,
  });

  final MskReplicatorCloudwatchLogs? cloudwatchLogs;

  final MskReplicatorFirehose? firehose;

  final MskReplicatorS3? s3;

  @internal
  Map<String, Object?> encode() => {
    'cloudwatch_logs': ?cloudwatchLogs?.encode(),
    'firehose': ?firehose?.encode(),
    's3': ?s3?.encode(),
  };
}

/// Typed helper for the `log_delivery.replicator_log_delivery.cloudwatch_logs` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorCloudwatchLogs {
  const MskReplicatorCloudwatchLogs({required this.enabled, this.logGroup});

  final TfArg<bool> enabled;

  final RefTo<AwsCloudwatchLogGroup>? logGroup;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'log_group': ?logGroup?.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `log_delivery.replicator_log_delivery.firehose` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorFirehose {
  const MskReplicatorFirehose({this.deliveryStream, required this.enabled});

  final RefTo<AwsKinesisFirehoseDeliveryStream>? deliveryStream;

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {
    'delivery_stream': ?deliveryStream?.encodeAs('name').toTfJson(),
    'enabled': enabled.toTfJson(),
  };
}

/// Typed helper for the `log_delivery.replicator_log_delivery.s3` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorS3 {
  const MskReplicatorS3({this.bucket, required this.enabled, this.prefix});

  final RefTo<AwsS3Bucket>? bucket;

  final TfArg<bool> enabled;

  final TfArg<String>? prefix;

  @internal
  Map<String, Object?> encode() => {
    'bucket': ?bucket?.encodeAs('id').toTfJson(),
    'enabled': enabled.toTfJson(),
    'prefix': ?prefix?.toTfJson(),
  };
}

/// Typed helper for the `replication_info_list` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorReplicationInfoList {
  const MskReplicatorReplicationInfoList({
    required this.sourceKafkaCluster,
    required this.targetCompressionType,
    required this.targetKafkaCluster,
    required this.consumerGroupReplication,
    required this.topicReplication,
  });

  final MskReplicatorSourceKafkaCluster sourceKafkaCluster;

  final TfArg<String> targetCompressionType;

  final MskReplicatorTargetKafkaCluster targetKafkaCluster;

  final List<MskReplicatorConsumerGroupReplication> consumerGroupReplication;

  final List<MskReplicatorTopicReplication> topicReplication;

  @internal
  Map<String, Object?> encode() => {
    ...sourceKafkaCluster.encode(),
    'target_compression_type': targetCompressionType.toTfJson(),
    ...targetKafkaCluster.encode(),
    'consumer_group_replication': [
      for (final e in consumerGroupReplication) e.encode(),
    ],
    'topic_replication': [for (final e in topicReplication) e.encode()],
  };
}

/// Exactly one of `source_kafka_cluster_arn`, `source_kafka_cluster_id` on the `replication_info_list` block of `aws_msk_replicator`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.sourceKafkaClusterArn(...)`.
sealed class MskReplicatorSourceKafkaCluster {
  const MskReplicatorSourceKafkaCluster();

  /// Sets `source_kafka_cluster_arn`.
  const factory MskReplicatorSourceKafkaCluster.sourceKafkaClusterArn(
    RefTo<AwsMskCluster> sourceKafkaClusterArn,
  ) = MskReplicatorSourceKafkaClusterArn;

  /// Sets `source_kafka_cluster_id`.
  const factory MskReplicatorSourceKafkaCluster.sourceKafkaClusterId(
    TfArg<String> sourceKafkaClusterId,
  ) = MskReplicatorSourceKafkaClusterId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [MskReplicatorSourceKafkaCluster.sourceKafkaClusterArn] choice: sets `source_kafka_cluster_arn`.
final class MskReplicatorSourceKafkaClusterArn
    extends MskReplicatorSourceKafkaCluster {
  const MskReplicatorSourceKafkaClusterArn(this.sourceKafkaClusterArn);

  final RefTo<AwsMskCluster> sourceKafkaClusterArn;

  @internal
  @override
  String get blockKey => 'source_kafka_cluster_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_kafka_cluster_arn': sourceKafkaClusterArn
        .encodeAs('arn')
        .toTfJson(),
  };
}

/// The [MskReplicatorSourceKafkaCluster.sourceKafkaClusterId] choice: sets `source_kafka_cluster_id`.
final class MskReplicatorSourceKafkaClusterId
    extends MskReplicatorSourceKafkaCluster {
  const MskReplicatorSourceKafkaClusterId(this.sourceKafkaClusterId);

  final TfArg<String> sourceKafkaClusterId;

  @internal
  @override
  String get blockKey => 'source_kafka_cluster_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_kafka_cluster_id': sourceKafkaClusterId.toTfJson(),
  };
}

/// Exactly one of `target_kafka_cluster_arn`, `target_kafka_cluster_id` on the `replication_info_list` block of `aws_msk_replicator`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.targetKafkaClusterArn(...)`.
sealed class MskReplicatorTargetKafkaCluster {
  const MskReplicatorTargetKafkaCluster();

  /// Sets `target_kafka_cluster_arn`.
  const factory MskReplicatorTargetKafkaCluster.targetKafkaClusterArn(
    RefTo<AwsMskCluster> targetKafkaClusterArn,
  ) = MskReplicatorTargetKafkaClusterArn;

  /// Sets `target_kafka_cluster_id`.
  const factory MskReplicatorTargetKafkaCluster.targetKafkaClusterId(
    TfArg<String> targetKafkaClusterId,
  ) = MskReplicatorTargetKafkaClusterId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [MskReplicatorTargetKafkaCluster.targetKafkaClusterArn] choice: sets `target_kafka_cluster_arn`.
final class MskReplicatorTargetKafkaClusterArn
    extends MskReplicatorTargetKafkaCluster {
  const MskReplicatorTargetKafkaClusterArn(this.targetKafkaClusterArn);

  final RefTo<AwsMskCluster> targetKafkaClusterArn;

  @internal
  @override
  String get blockKey => 'target_kafka_cluster_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'target_kafka_cluster_arn': targetKafkaClusterArn
        .encodeAs('arn')
        .toTfJson(),
  };
}

/// The [MskReplicatorTargetKafkaCluster.targetKafkaClusterId] choice: sets `target_kafka_cluster_id`.
final class MskReplicatorTargetKafkaClusterId
    extends MskReplicatorTargetKafkaCluster {
  const MskReplicatorTargetKafkaClusterId(this.targetKafkaClusterId);

  final TfArg<String> targetKafkaClusterId;

  @internal
  @override
  String get blockKey => 'target_kafka_cluster_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'target_kafka_cluster_id': targetKafkaClusterId.toTfJson(),
  };
}

/// Typed helper for the `replication_info_list.consumer_group_replication` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorConsumerGroupReplication {
  const MskReplicatorConsumerGroupReplication({
    this.consumerGroupOffsetSyncMode,
    this.consumerGroupsToExclude,
    required this.consumerGroupsToReplicate,
    this.detectAndCopyNewConsumerGroups,
    this.synchroniseConsumerGroupOffsets,
  });

  final MskReplicatorConsumerGroupOffsetSyncMode? consumerGroupOffsetSyncMode;

  final TfArg<List<String>>? consumerGroupsToExclude;

  final TfArg<List<String>> consumerGroupsToReplicate;

  final TfArg<bool>? detectAndCopyNewConsumerGroups;

  final TfArg<bool>? synchroniseConsumerGroupOffsets;

  @internal
  Map<String, Object?> encode() => {
    'consumer_group_offset_sync_mode': ?consumerGroupOffsetSyncMode?.toTfJson(),
    'consumer_groups_to_exclude': ?consumerGroupsToExclude?.toTfJson(),
    'consumer_groups_to_replicate': consumerGroupsToReplicate.toTfJson(),
    'detect_and_copy_new_consumer_groups': ?detectAndCopyNewConsumerGroups
        ?.toTfJson(),
    'synchronise_consumer_group_offsets': ?synchroniseConsumerGroupOffsets
        ?.toTfJson(),
  };
}

/// `consumer_group_offset_sync_mode` — derived from the provider schema description.
extension type const MskReplicatorConsumerGroupOffsetSyncMode._(TfArg<String> _)
    implements TfArg<String> {
  MskReplicatorConsumerGroupOffsetSyncMode.variable(String name)
    : this._(TfArg.variable(name));
  MskReplicatorConsumerGroupOffsetSyncMode.expression(String template)
    : this._(TfArg.expression(template));
  const MskReplicatorConsumerGroupOffsetSyncMode.arg(TfArg<String> arg)
    : this._(arg);

  static const legacy = MskReplicatorConsumerGroupOffsetSyncMode._(
    TfArgLiteral('LEGACY'),
  );
  static const enhanced = MskReplicatorConsumerGroupOffsetSyncMode._(
    TfArgLiteral('ENHANCED'),
  );

  static const List<MskReplicatorConsumerGroupOffsetSyncMode> values = [
    legacy,
    enhanced,
  ];
}

/// Typed helper for the `replication_info_list.topic_replication` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorTopicReplication {
  const MskReplicatorTopicReplication({
    this.copyAccessControlListsForTopics,
    this.copyTopicConfigurations,
    this.detectAndCopyNewTopics,
    this.topicsToExclude,
    required this.topicsToReplicate,
    this.startingPosition,
    this.topicNameConfiguration,
  });

  final TfArg<bool>? copyAccessControlListsForTopics;

  final TfArg<bool>? copyTopicConfigurations;

  final TfArg<bool>? detectAndCopyNewTopics;

  final TfArg<List<String>>? topicsToExclude;

  final TfArg<List<String>> topicsToReplicate;

  final MskReplicatorStartingPosition? startingPosition;

  final MskReplicatorTopicNameConfiguration? topicNameConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'copy_access_control_lists_for_topics': ?copyAccessControlListsForTopics
        ?.toTfJson(),
    'copy_topic_configurations': ?copyTopicConfigurations?.toTfJson(),
    'detect_and_copy_new_topics': ?detectAndCopyNewTopics?.toTfJson(),
    'topics_to_exclude': ?topicsToExclude?.toTfJson(),
    'topics_to_replicate': topicsToReplicate.toTfJson(),
    'starting_position': ?startingPosition?.encode(),
    'topic_name_configuration': ?topicNameConfiguration?.encode(),
  };
}

/// Typed helper for the `replication_info_list.topic_replication.starting_position` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorStartingPosition {
  const MskReplicatorStartingPosition({this.type});

  final MskReplicatorStartingPositionType? type;

  @internal
  Map<String, Object?> encode() => {'type': ?type?.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const MskReplicatorStartingPositionType._(TfArg<String> _)
    implements TfArg<String> {
  MskReplicatorStartingPositionType.variable(String name)
    : this._(TfArg.variable(name));
  MskReplicatorStartingPositionType.expression(String template)
    : this._(TfArg.expression(template));
  const MskReplicatorStartingPositionType.arg(TfArg<String> arg) : this._(arg);

  static const latest = MskReplicatorStartingPositionType._(
    TfArgLiteral('LATEST'),
  );
  static const earliest = MskReplicatorStartingPositionType._(
    TfArgLiteral('EARLIEST'),
  );

  static const List<MskReplicatorStartingPositionType> values = [
    latest,
    earliest,
  ];
}

/// Typed helper for the `replication_info_list.topic_replication.topic_name_configuration` block of
/// `aws_msk_replicator` (derived from provider schema).
@immutable
final class MskReplicatorTopicNameConfiguration {
  const MskReplicatorTopicNameConfiguration({this.type});

  final MskReplicatorTopicNameConfigurationType? type;

  @internal
  Map<String, Object?> encode() => {'type': ?type?.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const MskReplicatorTopicNameConfigurationType._(TfArg<String> _)
    implements TfArg<String> {
  MskReplicatorTopicNameConfigurationType.variable(String name)
    : this._(TfArg.variable(name));
  MskReplicatorTopicNameConfigurationType.expression(String template)
    : this._(TfArg.expression(template));
  const MskReplicatorTopicNameConfigurationType.arg(TfArg<String> arg)
    : this._(arg);

  static const prefixedWithSourceClusterAlias =
      MskReplicatorTopicNameConfigurationType._(
        TfArgLiteral('PREFIXED_WITH_SOURCE_CLUSTER_ALIAS'),
      );
  static const identical = MskReplicatorTopicNameConfigurationType._(
    TfArgLiteral('IDENTICAL'),
  );

  static const List<MskReplicatorTopicNameConfigurationType> values = [
    prefixedWithSourceClusterAlias,
    identical,
  ];
}

/// Factory wrapper for `aws_msk_replicator`.
final class AwsMskReplicator extends Resource {
  AwsMskReplicator(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? region,
    required TfArg<String> replicatorName,
    required RefTo<AwsIamRole> serviceExecutionRoleArn,
    TfArg<Map<String, String>>? tags,
    required List<MskReplicatorKafkaCluster> kafkaCluster,
    MskReplicatorLogDelivery? logDelivery,
    required MskReplicatorReplicationInfoList replicationInfoList,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'region': ?region,
           'replicator_name': replicatorName,
           'service_execution_role_arn': serviceExecutionRoleArn.encodeAs(
             'arn',
           ),
           'tags': ?tags,
           'kafka_cluster': TfArg.literal([
             for (final e in kafkaCluster) e.encode(),
           ]),
           if (logDelivery != null)
             'log_delivery': TfArg.literal(logDelivery.encode()),
           'replication_info_list': TfArg.literal(replicationInfoList.encode()),
         },
       );

  static const String tfType = 'aws_msk_replicator';

  @override
  Set<String> get sensitiveFields => _awsMskReplicatorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsMskReplicator>`.
  RefTo<AwsMskReplicator> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `current_version` attribute.
  TfRef<String> get currentVersion =>
      TfRef.attribute<String>(this, 'current_version');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `replicator_name` attribute.
  TfRef<String> get replicatorName =>
      TfRef.attribute<String>(this, 'replicator_name');

  /// Reference to `service_execution_role_arn` attribute.
  TfRef<String> get serviceExecutionRoleArn =>
      TfRef.attribute<String>(this, 'service_execution_role_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
