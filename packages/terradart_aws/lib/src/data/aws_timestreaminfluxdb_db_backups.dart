// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_timestreaminfluxdb_db_backups`.
const Set<String> _awsTimestreaminfluxdbDbBackupsSensitive = <String>{};

/// Factory wrapper for `aws_timestreaminfluxdb_db_backups`.
final class DataAwsTimestreaminfluxdbDbBackups extends Data {
  static const String tfType = 'aws_timestreaminfluxdb_db_backups';

  DataAwsTimestreaminfluxdbDbBackups(
    super.localName, {
    TfArg<String>? dbResourceId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'db_resource_id': ?dbResourceId, 'region': ?region},
       );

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
