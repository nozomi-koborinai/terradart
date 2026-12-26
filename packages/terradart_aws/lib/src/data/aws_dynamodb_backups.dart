// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dynamodb/aws_dynamodb_table.dart' show AwsDynamodbTable;

/// Sensitive field paths for `aws_dynamodb_backups`.
const Set<String> _awsDynamodbBackupsSensitive = <String>{};

/// Data Dynamodb Backups Backup enum for `backup_type`.
extension type const DataDynamodbBackupsBackupType._(TfArg<String> _)
    implements TfArg<String> {
  DataDynamodbBackupsBackupType.variable(String name)
    : this._(TfArg.variable(name));
  DataDynamodbBackupsBackupType.expression(String template)
    : this._(TfArg.expression(template));
  const DataDynamodbBackupsBackupType.arg(TfArg<String> arg) : this._(arg);

  static const user = DataDynamodbBackupsBackupType._(TfArgLiteral('USER'));
  static const system = DataDynamodbBackupsBackupType._(TfArgLiteral('SYSTEM'));
  static const awsBackup = DataDynamodbBackupsBackupType._(
    TfArgLiteral('AWS_BACKUP'),
  );
  static const all = DataDynamodbBackupsBackupType._(TfArgLiteral('ALL'));

  static const List<DataDynamodbBackupsBackupType> values = [
    user,
    system,
    awsBackup,
    all,
  ];
}

/// Factory wrapper for `aws_dynamodb_backups`.
final class DataAwsDynamodbBackups extends Data {
  DataAwsDynamodbBackups(
    super.localName, {
    DataDynamodbBackupsBackupType? backupType,
    TfArg<String>? region,
    RefTo<AwsDynamodbTable>? tableName,
    TfArg<String>? timeRangeLowerBound,
    TfArg<String>? timeRangeUpperBound,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_type': ?backupType,
           'region': ?region,
           'table_name': ?tableName?.encodeAs('name'),
           'time_range_lower_bound': ?timeRangeLowerBound,
           'time_range_upper_bound': ?timeRangeUpperBound,
         },
       );

  static const String tfType = 'aws_dynamodb_backups';

  @override
  Set<String> get sensitiveFields => _awsDynamodbBackupsSensitive;

  /// Reference to `backup_summaries` attribute.
  TfRef<List<Map<String, Object?>>> get backupSummaries =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'backup_summaries');

  /// Reference to `backup_type` attribute.
  TfRef<String> get backupType => TfRef.attribute<String>(this, 'backup_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `table_name` attribute.
  TfRef<String> get tableName => TfRef.attribute<String>(this, 'table_name');

  /// Reference to `time_range_lower_bound` attribute.
  TfRef<String> get timeRangeLowerBound =>
      TfRef.attribute<String>(this, 'time_range_lower_bound');

  /// Reference to `time_range_upper_bound` attribute.
  TfRef<String> get timeRangeUpperBound =>
      TfRef.attribute<String>(this, 'time_range_upper_bound');
}
