// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../oracle/azurerm_oracle_autonomous_database.dart'
    show AzurermOracleAutonomousDatabase;

/// Sensitive field paths for `azurerm_oracle_autonomous_database_backups`.
const Set<String> _azurermOracleAutonomousDatabaseBackupsSensitive = <String>{};

/// Factory wrapper for `azurerm_oracle_autonomous_database_backups`.
final class DataAzurermOracleAutonomousDatabaseBackups extends Data {
  DataAzurermOracleAutonomousDatabaseBackups(
    super.localName, {
    required RefTo<AzurermOracleAutonomousDatabase> autonomousDatabaseId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'autonomous_database_id': autonomousDatabaseId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_oracle_autonomous_database_backups';

  @override
  Set<String> get sensitiveFields =>
      _azurermOracleAutonomousDatabaseBackupsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `autonomous_database_backups` attribute.
  TfRef<List<Map<String, Object?>>> get autonomousDatabaseBackups =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'autonomous_database_backups',
      );

  /// Reference to `autonomous_database_id` attribute.
  TfRef<String> get autonomousDatabaseId =>
      TfRef.attribute<String>(this, 'autonomous_database_id');
}
