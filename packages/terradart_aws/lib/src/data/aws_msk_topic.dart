// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../msk/aws_msk_cluster.dart' show AwsMskCluster;
import '../msk/aws_msk_topic.dart';

/// Sensitive field paths for `aws_msk_topic`.
const Set<String> _awsMskTopicSensitive = <String>{};

/// Factory wrapper for `aws_msk_topic`.
final class DataAwsMskTopic extends Data {
  DataAwsMskTopic(
    super.localName, {
    required RefTo<AwsMskCluster> clusterArn,
    required TfArg<String> name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_arn': clusterArn.encodeAs('arn'),
           'name': name,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_msk_topic';

  @override
  Set<String> get sensitiveFields => _awsMskTopicSensitive;

  /// A reference to the `aws_msk_topic` this data source reads, for
  /// arguments typed `RefTo<AwsMskTopic>`.
  RefTo<AwsMskTopic> get ref => refAs<AwsMskTopic>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `configs` attribute.
  TfRef<String> get configs => TfRef.attribute<String>(this, 'configs');

  /// Reference to `partition_count` attribute.
  TfRef<num> get partitionCount =>
      TfRef.attribute<num>(this, 'partition_count');

  /// Reference to `replication_factor` attribute.
  TfRef<num> get replicationFactor =>
      TfRef.attribute<num>(this, 'replication_factor');

  /// Reference to `cluster_arn` attribute.
  TfRef<String> get clusterArn => TfRef.attribute<String>(this, 'cluster_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
