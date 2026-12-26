// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../backup/aws_backup_vault.dart' show AwsBackupVault;

/// Sensitive field paths for `aws_backup_vault_policy`.
const Set<String> _awsBackupVaultPolicySensitive = <String>{};

/// Factory wrapper for `aws_backup_vault_policy`.
final class AwsBackupVaultPolicy extends Resource {
  AwsBackupVaultPolicy(
    super.localName, {
    required RefTo<AwsBackupVault> backupVaultName,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_vault_name': backupVaultName.encodeAs('name'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_backup_vault_policy';

  @override
  Set<String> get sensitiveFields => _awsBackupVaultPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBackupVaultPolicy>`.
  RefTo<AwsBackupVaultPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `backup_vault_arn` attribute.
  TfRef<String> get backupVaultArn =>
      TfRef.attribute<String>(this, 'backup_vault_arn');

  /// Reference to `backup_vault_name` attribute.
  TfRef<String> get backupVaultName =>
      TfRef.attribute<String>(this, 'backup_vault_name');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
