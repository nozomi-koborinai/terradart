// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../automation/azurerm_automation_account.dart'
    show AzurermAutomationAccount;
import '../automation/azurerm_automation_variable_string.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_automation_variable_string`.
const Set<String> _azurermAutomationVariableStringSensitive = <String>{};

/// Factory wrapper for `azurerm_automation_variable_string`.
///
/// Use this data source to access information about an existing Automation
/// String Variable.
final class DataAzurermAutomationVariableString extends Data {
  DataAzurermAutomationVariableString(
    super.localName, {
    required RefTo<AzurermAutomationAccount> automationAccountName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'automation_account_name': automationAccountName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_automation_variable_string';

  @override
  Set<String> get sensitiveFields => _azurermAutomationVariableStringSensitive;

  /// A reference to the `azurerm_automation_variable_string` this data source reads, for
  /// arguments typed `RefTo<AzurermAutomationVariableString>`.
  RefTo<AzurermAutomationVariableString> get ref =>
      refAs<AzurermAutomationVariableString>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `encrypted` attribute.
  TfRef<bool> get encrypted => TfRef.attribute<bool>(this, 'encrypted');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');

  /// Reference to `automation_account_name` attribute.
  TfRef<String> get automationAccountName =>
      TfRef.attribute<String>(this, 'automation_account_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
