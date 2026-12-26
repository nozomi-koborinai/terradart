// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../odb/aws_odb_cloud_vm_cluster.dart' show AwsOdbCloudVmCluster;

/// Sensitive field paths for `aws_odb_db_nodes`.
const Set<String> _awsOdbDbNodesSensitive = <String>{};

/// Factory wrapper for `aws_odb_db_nodes`.
final class DataAwsOdbDbNodes extends Data {
  DataAwsOdbDbNodes(
    super.localName, {
    required RefTo<AwsOdbCloudVmCluster> cloudVmClusterId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloud_vm_cluster_id': cloudVmClusterId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_odb_db_nodes';

  @override
  Set<String> get sensitiveFields => _awsOdbDbNodesSensitive;

  /// Reference to `db_nodes` attribute.
  TfRef<List<Map<String, Object?>>> get dbNodes =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'db_nodes');

  /// Reference to `cloud_vm_cluster_id` attribute.
  TfRef<String> get cloudVmClusterId =>
      TfRef.attribute<String>(this, 'cloud_vm_cluster_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
