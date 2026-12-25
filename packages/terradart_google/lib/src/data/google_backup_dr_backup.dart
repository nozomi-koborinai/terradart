// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../backup_dr/google_backup_dr_backup_vault.dart'
    show GoogleBackupDrBackupVault;

/// Sensitive field paths for `google_backup_dr_backup`.
const Set<String> _googleBackupDrBackupSensitive = <String>{};

/// Factory wrapper for `google_backup_dr_backup`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBackupDrBackup extends Data {
  DataGoogleBackupDrBackup(
    super.localName, {
    required RefTo<GoogleBackupDrBackupVault> backupVaultId,
    required TfArg<String> dataSourceId,
    required TfArg<String> location,
    required TfArg<String> project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_vault_id': backupVaultId.encodeAs('backup_vault_id'),
           'data_source_id': dataSourceId,
           'location': location,
           'project': project,
         },
       );

  static const String tfType = 'google_backup_dr_backup';

  @override
  Set<String> get sensitiveFields => _googleBackupDrBackupSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `backups` attribute.
  TfRef<List<Map<String, Object?>>> get backups =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'backups');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `backup_vault_id` attribute.
  TfRef<String> get backupVaultId =>
      TfRef.attribute<String>(this, 'backup_vault_id');

  /// Reference to `data_source_id` attribute.
  TfRef<String> get dataSourceId =>
      TfRef.attribute<String>(this, 'data_source_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
