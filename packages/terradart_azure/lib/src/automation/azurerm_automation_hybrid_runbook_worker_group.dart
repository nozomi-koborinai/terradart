// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../automation/azurerm_automation_account.dart'
    show AzurermAutomationAccount;
import '../automation/azurerm_automation_credential.dart'
    show AzurermAutomationCredential;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_automation_hybrid_runbook_worker_group`.
const Set<String> _azurermAutomationHybridRunbookWorkerGroupSensitive =
    <String>{};

/// Factory wrapper for `azurerm_automation_hybrid_runbook_worker_group`.
final class AzurermAutomationHybridRunbookWorkerGroup extends Resource {
  AzurermAutomationHybridRunbookWorkerGroup(
    super.localName, {
    required RefTo<AzurermAutomationAccount> automationAccountName,
    RefTo<AzurermAutomationCredential>? credentialName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'automation_account_name': automationAccountName.encodeAs('name'),
           'credential_name': ?credentialName?.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_automation_hybrid_runbook_worker_group';

  @override
  Set<String> get sensitiveFields =>
      _azurermAutomationHybridRunbookWorkerGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermAutomationHybridRunbookWorkerGroup>`.
  RefTo<AzurermAutomationHybridRunbookWorkerGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `automation_account_name` attribute.
  TfRef<String> get automationAccountName =>
      TfRef.attribute<String>(this, 'automation_account_name');

  /// Reference to `credential_name` attribute.
  TfRef<String> get credentialName =>
      TfRef.attribute<String>(this, 'credential_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
