// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../odb/aws_odb_cloud_exadata_infrastructure.dart'
    show AwsOdbCloudExadataInfrastructure;

/// Sensitive field paths for `aws_odb_db_servers`.
const Set<String> _awsOdbDbServersSensitive = <String>{};

/// Factory wrapper for `aws_odb_db_servers`.
final class DataAwsOdbDbServers extends Data {
  DataAwsOdbDbServers(
    super.localName, {
    required RefTo<AwsOdbCloudExadataInfrastructure>
    cloudExadataInfrastructureId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cloud_exadata_infrastructure_id': cloudExadataInfrastructureId
               .encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_odb_db_servers';

  @override
  Set<String> get sensitiveFields => _awsOdbDbServersSensitive;

  /// Reference to `db_servers` attribute.
  TfRef<List<Map<String, Object?>>> get dbServers =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'db_servers');

  /// Reference to `cloud_exadata_infrastructure_id` attribute.
  TfRef<String> get cloudExadataInfrastructureId =>
      TfRef.attribute<String>(this, 'cloud_exadata_infrastructure_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
