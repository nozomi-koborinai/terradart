// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../oracle/google_oracle_database_cloud_vm_cluster.dart'
    show GoogleOracleDatabaseCloudVmCluster;

/// Sensitive field paths for `google_oracle_database_db_nodes`.
const Set<String> _googleOracleDatabaseDbNodesSensitive = <String>{};

/// Factory wrapper for `google_oracle_database_db_nodes`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleOracleDatabaseDbNodes extends Data {
  DataGoogleOracleDatabaseDbNodes(
    super.localName, {
    required RefTo<GoogleOracleDatabaseCloudVmCluster> cloudVmCluster,
    required TfArg<String> location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloud_vm_cluster': cloudVmCluster.encodeAs('cloud_vm_cluster_id'),
           'location': location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_oracle_database_db_nodes';

  @override
  Set<String> get sensitiveFields => _googleOracleDatabaseDbNodesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `db_nodes` attribute.
  TfRef<List<Map<String, Object?>>> get dbNodes =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'db_nodes');

  /// Reference to `cloud_vm_cluster` attribute.
  TfRef<String> get cloudVmCluster =>
      TfRef.attribute<String>(this, 'cloud_vm_cluster');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
