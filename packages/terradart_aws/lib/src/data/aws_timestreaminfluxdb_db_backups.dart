// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../timestreaminfluxdb/aws_timestreaminfluxdb_db_instance.dart'
    show AwsTimestreaminfluxdbDbInstance;

/// Sensitive field paths for `aws_timestreaminfluxdb_db_backups`.
const Set<String> _awsTimestreaminfluxdbDbBackupsSensitive = <String>{};

/// Factory wrapper for `aws_timestreaminfluxdb_db_backups`.
final class DataAwsTimestreaminfluxdbDbBackups extends Data {
  DataAwsTimestreaminfluxdbDbBackups(
    super.localName, {
    RefTo<AwsTimestreaminfluxdbDbInstance>? dbResourceId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'db_resource_id': ?dbResourceId?.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_timestreaminfluxdb_db_backups';

  @override
  Set<String> get sensitiveFields => _awsTimestreaminfluxdbDbBackupsSensitive;

  /// Reference to `backups` attribute.
  TfRef<List<Map<String, Object?>>> get backups =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'backups');

  /// Reference to `db_resource_id` attribute.
  TfRef<String> get dbResourceId =>
      TfRef.attribute<String>(this, 'db_resource_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
