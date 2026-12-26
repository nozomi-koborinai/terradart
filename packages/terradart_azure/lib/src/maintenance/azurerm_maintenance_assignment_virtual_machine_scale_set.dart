// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../maintenance/azurerm_maintenance_configuration.dart'
    show AzurermMaintenanceConfiguration;

/// Sensitive field paths for `azurerm_maintenance_assignment_virtual_machine_scale_set`.
const Set<String> _azurermMaintenanceAssignmentVirtualMachineScaleSetSensitive =
    <String>{};

/// Factory wrapper for `azurerm_maintenance_assignment_virtual_machine_scale_set`.
final class AzurermMaintenanceAssignmentVirtualMachineScaleSet
    extends Resource {
  AzurermMaintenanceAssignmentVirtualMachineScaleSet(
    super.localName, {
    required TfArg<String> location,
    required RefTo<AzurermMaintenanceConfiguration> maintenanceConfigurationId,
    required TfArg<String> virtualMachineScaleSetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'maintenance_configuration_id': maintenanceConfigurationId.encodeAs(
             'id',
           ),
           'virtual_machine_scale_set_id': virtualMachineScaleSetId,
         },
       );

  static const String tfType =
      'azurerm_maintenance_assignment_virtual_machine_scale_set';

  @override
  Set<String> get sensitiveFields =>
      _azurermMaintenanceAssignmentVirtualMachineScaleSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMaintenanceAssignmentVirtualMachineScaleSet>`.
  RefTo<AzurermMaintenanceAssignmentVirtualMachineScaleSet> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `maintenance_configuration_id` attribute.
  TfRef<String> get maintenanceConfigurationId =>
      TfRef.attribute<String>(this, 'maintenance_configuration_id');

  /// Reference to `virtual_machine_scale_set_id` attribute.
  TfRef<String> get virtualMachineScaleSetId =>
      TfRef.attribute<String>(this, 'virtual_machine_scale_set_id');
}
