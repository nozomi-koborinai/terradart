// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../virtual_desktop/azurerm_virtual_desktop_host_pool.dart'
    show AzurermVirtualDesktopHostPool;
import '../virtual_desktop/azurerm_virtual_desktop_scaling_plan.dart'
    show AzurermVirtualDesktopScalingPlan;

/// Sensitive field paths for `azurerm_virtual_desktop_scaling_plan_host_pool_association`.
const Set<String>
_azurermVirtualDesktopScalingPlanHostPoolAssociationSensitive = <String>{};

/// Factory wrapper for `azurerm_virtual_desktop_scaling_plan_host_pool_association`.
///
/// Manages a Virtual Desktop Scaling Plan Host Pool Association.
final class AzurermVirtualDesktopScalingPlanHostPoolAssociation
    extends Resource {
  AzurermVirtualDesktopScalingPlanHostPoolAssociation(
    super.localName, {
    required TfArg<bool> enabled,
    required RefTo<AzurermVirtualDesktopHostPool> hostPoolId,
    required RefTo<AzurermVirtualDesktopScalingPlan> scalingPlanId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'enabled': enabled,
           'host_pool_id': hostPoolId.encodeAs('id'),
           'scaling_plan_id': scalingPlanId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_virtual_desktop_scaling_plan_host_pool_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermVirtualDesktopScalingPlanHostPoolAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermVirtualDesktopScalingPlanHostPoolAssociation>`.
  RefTo<AzurermVirtualDesktopScalingPlanHostPoolAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `host_pool_id` attribute.
  TfRef<String> get hostPoolId => TfRef.attribute<String>(this, 'host_pool_id');

  /// Reference to `scaling_plan_id` attribute.
  TfRef<String> get scalingPlanId =>
      TfRef.attribute<String>(this, 'scaling_plan_id');
}
