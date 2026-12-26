// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../msk/aws_msk_cluster.dart' show AwsMskCluster;

/// Sensitive field paths for `aws_msk_broker_nodes`.
const Set<String> _awsMskBrokerNodesSensitive = <String>{};

/// Factory wrapper for `aws_msk_broker_nodes`.
final class DataAwsMskBrokerNodes extends Data {
  DataAwsMskBrokerNodes(
    super.localName, {
    required RefTo<AwsMskCluster> clusterArn,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'cluster_arn': clusterArn.encodeAs('arn'), 'region': ?region},
       );

  static const String tfType = 'aws_msk_broker_nodes';

  @override
  Set<String> get sensitiveFields => _awsMskBrokerNodesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `node_info_list` attribute.
  TfRef<List<Map<String, Object?>>> get nodeInfoList =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'node_info_list');

  /// Reference to `cluster_arn` attribute.
  TfRef<String> get clusterArn => TfRef.attribute<String>(this, 'cluster_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
