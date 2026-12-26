// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../logic/azurerm_logic_app_workflow.dart' show AzurermLogicAppWorkflow;

/// Sensitive field paths for `azurerm_logic_app_action_custom`.
const Set<String> _azurermLogicAppActionCustomSensitive = <String>{};

/// Factory wrapper for `azurerm_logic_app_action_custom`.
///
/// Manages a Custom Action within a Logic App Workflow.
final class AzurermLogicAppActionCustom extends Resource {
  AzurermLogicAppActionCustom(
    super.localName, {
    required TfArg<String> body,
    required RefTo<AzurermLogicAppWorkflow> logicAppId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'body': body,
           'logic_app_id': logicAppId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'azurerm_logic_app_action_custom';

  @override
  Set<String> get sensitiveFields => _azurermLogicAppActionCustomSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermLogicAppActionCustom>`.
  RefTo<AzurermLogicAppActionCustom> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `logic_app_id` attribute.
  TfRef<String> get logicAppId => TfRef.attribute<String>(this, 'logic_app_id');
}
