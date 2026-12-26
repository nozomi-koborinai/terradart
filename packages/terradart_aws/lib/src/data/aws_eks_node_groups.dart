// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eks/aws_eks_cluster.dart' show AwsEksCluster;

/// Sensitive field paths for `aws_eks_node_groups`.
const Set<String> _awsEksNodeGroupsSensitive = <String>{};

/// Factory wrapper for `aws_eks_node_groups`.
final class DataAwsEksNodeGroups extends Data {
  DataAwsEksNodeGroups(
    super.localName, {
    required RefTo<AwsEksCluster> clusterName,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_name': clusterName.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_eks_node_groups';

  @override
  Set<String> get sensitiveFields => _awsEksNodeGroupsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `names` attribute.
  TfRef<List<String>> get names => TfRef.attribute<List<String>>(this, 'names');

  /// Reference to `cluster_name` attribute.
  TfRef<String> get clusterName =>
      TfRef.attribute<String>(this, 'cluster_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
