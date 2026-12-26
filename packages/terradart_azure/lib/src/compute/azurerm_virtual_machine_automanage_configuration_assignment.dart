// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../automanage/azurerm_automanage_configuration.dart'
    show AzurermAutomanageConfiguration;

/// Sensitive field paths for `azurerm_virtual_machine_automanage_configuration_assignment`.
const Set<String>
_azurermVirtualMachineAutomanageConfigurationAssignmentSensitive = <String>{};

/// Factory wrapper for `azurerm_virtual_machine_automanage_configuration_assignment`.
final class AzurermVirtualMachineAutomanageConfigurationAssignment
    extends Resource {
  AzurermVirtualMachineAutomanageConfigurationAssignment(
    super.localName, {
    required RefTo<AzurermAutomanageConfiguration> configurationId,
    required TfArg<String> virtualMachineId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'configuration_id': configurationId.encodeAs('id'),
           'virtual_machine_id': virtualMachineId,
         },
       );

  static const String tfType =
      'azurerm_virtual_machine_automanage_configuration_assignment';

  @override
  Set<String> get sensitiveFields =>
      _azurermVirtualMachineAutomanageConfigurationAssignmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermVirtualMachineAutomanageConfigurationAssignment>`.
  RefTo<AzurermVirtualMachineAutomanageConfigurationAssignment> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `configuration_id` attribute.
  TfRef<String> get configurationId =>
      TfRef.attribute<String>(this, 'configuration_id');

  /// Reference to `virtual_machine_id` attribute.
  TfRef<String> get virtualMachineId =>
      TfRef.attribute<String>(this, 'virtual_machine_id');
}
