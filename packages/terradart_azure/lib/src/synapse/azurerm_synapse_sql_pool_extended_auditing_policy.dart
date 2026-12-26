// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../synapse/azurerm_synapse_sql_pool.dart' show AzurermSynapseSqlPool;

/// Sensitive field paths for `azurerm_synapse_sql_pool_extended_auditing_policy`.
const Set<String> _azurermSynapseSqlPoolExtendedAuditingPolicySensitive =
    <String>{'storage_account_access_key'};

/// Factory wrapper for `azurerm_synapse_sql_pool_extended_auditing_policy`.
///
/// Manages a Synapse SQL Pool Extended Auditing Policy.
final class AzurermSynapseSqlPoolExtendedAuditingPolicy extends Resource {
  AzurermSynapseSqlPoolExtendedAuditingPolicy(
    super.localName, {
    TfArg<bool>? logMonitoringEnabled,
    TfArg<num>? retentionInDays,
    required RefTo<AzurermSynapseSqlPool> sqlPoolId,
    Sensitive<String>? storageAccountAccessKey,
    TfArg<bool>? storageAccountAccessKeyIsSecondary,
    RefTo<AzurermStorageAccount>? storageEndpoint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'log_monitoring_enabled': ?logMonitoringEnabled,
           'retention_in_days': ?retentionInDays,
           'sql_pool_id': sqlPoolId.encodeAs('id'),
           'storage_account_access_key': ?storageAccountAccessKey,
           'storage_account_access_key_is_secondary':
               ?storageAccountAccessKeyIsSecondary,
           'storage_endpoint': ?storageEndpoint?.encodeAs(
             'primary_blob_endpoint',
           ),
         },
       );

  static const String tfType =
      'azurerm_synapse_sql_pool_extended_auditing_policy';

  @override
  Set<String> get sensitiveFields =>
      _azurermSynapseSqlPoolExtendedAuditingPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSynapseSqlPoolExtendedAuditingPolicy>`.
  RefTo<AzurermSynapseSqlPoolExtendedAuditingPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `log_monitoring_enabled` attribute.
  TfRef<bool> get logMonitoringEnabled =>
      TfRef.attribute<bool>(this, 'log_monitoring_enabled');

  /// Reference to `retention_in_days` attribute.
  TfRef<num> get retentionInDays =>
      TfRef.attribute<num>(this, 'retention_in_days');

  /// Reference to `sql_pool_id` attribute.
  TfRef<String> get sqlPoolId => TfRef.attribute<String>(this, 'sql_pool_id');

  /// Reference to `storage_account_access_key` attribute.
  TfRef<String> get storageAccountAccessKey =>
      TfRef.attribute<String>(this, 'storage_account_access_key');

  /// Reference to `storage_account_access_key_is_secondary` attribute.
  TfRef<bool> get storageAccountAccessKeyIsSecondary =>
      TfRef.attribute<bool>(this, 'storage_account_access_key_is_secondary');

  /// Reference to `storage_endpoint` attribute.
  TfRef<String> get storageEndpoint =>
      TfRef.attribute<String>(this, 'storage_endpoint');
}
