// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../oracle/google_oracle_database_cloud_exadata_infrastructure.dart'
    show GoogleOracleDatabaseCloudExadataInfrastructure;

/// Sensitive field paths for `google_oracle_database_db_servers`.
const Set<String> _googleOracleDatabaseDbServersSensitive = <String>{};

/// Factory wrapper for `google_oracle_database_db_servers`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleOracleDatabaseDbServers extends Data {
  DataGoogleOracleDatabaseDbServers(
    super.localName, {
    required RefTo<GoogleOracleDatabaseCloudExadataInfrastructure>
    cloudExadataInfrastructure,
    required TfArg<String> location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloud_exadata_infrastructure': cloudExadataInfrastructure.encodeAs(
             'cloud_exadata_infrastructure_id',
           ),
           'location': location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_oracle_database_db_servers';

  @override
  Set<String> get sensitiveFields => _googleOracleDatabaseDbServersSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `db_servers` attribute.
  TfRef<List<Map<String, Object?>>> get dbServers =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'db_servers');

  /// Reference to `cloud_exadata_infrastructure` attribute.
  TfRef<String> get cloudExadataInfrastructure =>
      TfRef.attribute<String>(this, 'cloud_exadata_infrastructure');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
