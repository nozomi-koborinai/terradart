// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lighthouse/azurerm_lighthouse_definition.dart'
    show AzurermLighthouseDefinition;

/// Sensitive field paths for `azurerm_lighthouse_assignment`.
const Set<String> _azurermLighthouseAssignmentSensitive = <String>{};

/// Factory wrapper for `azurerm_lighthouse_assignment`.
///
/// Manages a [Lighthouse](https://learn.microsoft.com/azure/lighthouse)
/// Assignment to a subscription, or to a Resource Group.
final class AzurermLighthouseAssignment extends Resource {
  AzurermLighthouseAssignment(
    super.localName, {
    required RefTo<AzurermLighthouseDefinition> lighthouseDefinitionId,
    TfArg<String>? name,
    required TfArg<String> scope,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'lighthouse_definition_id': lighthouseDefinitionId.encodeAs('id'),
           'name': ?name,
           'scope': scope,
         },
       );

  static const String tfType = 'azurerm_lighthouse_assignment';

  @override
  Set<String> get sensitiveFields => _azurermLighthouseAssignmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermLighthouseAssignment>`.
  RefTo<AzurermLighthouseAssignment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `lighthouse_definition_id` attribute.
  TfRef<String> get lighthouseDefinitionId =>
      TfRef.attribute<String>(this, 'lighthouse_definition_id');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');
}
