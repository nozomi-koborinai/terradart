// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../backup_dr/google_backup_dr_backup_vault.dart'
    show GoogleBackupDrBackupVault;

/// Sensitive field paths for `google_backup_dr_data_sources`.
const Set<String> _googleBackupDrDataSourcesSensitive = <String>{};

/// Factory wrapper for `google_backup_dr_data_sources`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBackupDrDataSources extends Data {
  DataGoogleBackupDrDataSources(
    super.localName, {
    required RefTo<GoogleBackupDrBackupVault> backupVaultId,
    TfArg<String>? filter,
    required TfArg<String> location,
    TfArg<String>? orderBy,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_vault_id': backupVaultId.encodeAs('backup_vault_id'),
           'filter': ?filter,
           'location': location,
           'order_by': ?orderBy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_backup_dr_data_sources';

  @override
  Set<String> get sensitiveFields => _googleBackupDrDataSourcesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `data_sources` attribute.
  TfRef<List<Map<String, Object?>>> get dataSources =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'data_sources');

  /// Reference to `backup_vault_id` attribute.
  TfRef<String> get backupVaultId =>
      TfRef.attribute<String>(this, 'backup_vault_id');

  /// Reference to `filter` attribute.
  TfRef<String> get filter => TfRef.attribute<String>(this, 'filter');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `order_by` attribute.
  TfRef<String> get orderBy => TfRef.attribute<String>(this, 'order_by');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
