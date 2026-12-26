// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../automation/azurerm_automation_account.dart'
    show AzurermAutomationAccount;
import '../automation/azurerm_automation_hybrid_runbook_worker_group.dart'
    show AzurermAutomationHybridRunbookWorkerGroup;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_automation_hybrid_runbook_worker`.
const Set<String> _azurermAutomationHybridRunbookWorkerSensitive = <String>{};

/// Factory wrapper for `azurerm_automation_hybrid_runbook_worker`.
final class AzurermAutomationHybridRunbookWorker extends Resource {
  AzurermAutomationHybridRunbookWorker(
    super.localName, {
    required RefTo<AzurermAutomationAccount> automationAccountName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required TfArg<String> vmResourceId,
    required RefTo<AzurermAutomationHybridRunbookWorkerGroup> workerGroupName,
    required TfArg<String> workerId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'automation_account_name': automationAccountName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'vm_resource_id': vmResourceId,
           'worker_group_name': workerGroupName.encodeAs('name'),
           'worker_id': workerId,
         },
       );

  static const String tfType = 'azurerm_automation_hybrid_runbook_worker';

  @override
  Set<String> get sensitiveFields =>
      _azurermAutomationHybridRunbookWorkerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermAutomationHybridRunbookWorker>`.
  RefTo<AzurermAutomationHybridRunbookWorker> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ip` attribute.
  TfRef<String> get ip => TfRef.attribute<String>(this, 'ip');

  /// Reference to `last_seen_date_time` attribute.
  TfRef<String> get lastSeenDateTime =>
      TfRef.attribute<String>(this, 'last_seen_date_time');

  /// Reference to `registration_date_time` attribute.
  TfRef<String> get registrationDateTime =>
      TfRef.attribute<String>(this, 'registration_date_time');

  /// Reference to `worker_name` attribute.
  TfRef<String> get workerName => TfRef.attribute<String>(this, 'worker_name');

  /// Reference to `worker_type` attribute.
  TfRef<String> get workerType => TfRef.attribute<String>(this, 'worker_type');

  /// Reference to `automation_account_name` attribute.
  TfRef<String> get automationAccountName =>
      TfRef.attribute<String>(this, 'automation_account_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `vm_resource_id` attribute.
  TfRef<String> get vmResourceId =>
      TfRef.attribute<String>(this, 'vm_resource_id');

  /// Reference to `worker_group_name` attribute.
  TfRef<String> get workerGroupName =>
      TfRef.attribute<String>(this, 'worker_group_name');

  /// Reference to `worker_id` attribute.
  TfRef<String> get workerId => TfRef.attribute<String>(this, 'worker_id');
}
