// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_application_security_group.dart'
    show AzurermApplicationSecurityGroup;
import '../network/azurerm_network_interface.dart' show AzurermNetworkInterface;

/// Sensitive field paths for `azurerm_network_interface_application_security_group_association`.
const Set<String>
_azurermNetworkInterfaceApplicationSecurityGroupAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_network_interface_application_security_group_association`.
///
/// Manages the association between a Network Interface and an Application
/// Security Group.
final class AzurermNetworkInterfaceApplicationSecurityGroupAssociation
    extends Resource {
  AzurermNetworkInterfaceApplicationSecurityGroupAssociation(
    super.localName, {
    required RefTo<AzurermApplicationSecurityGroup> applicationSecurityGroupId,
    required RefTo<AzurermNetworkInterface> networkInterfaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_security_group_id': applicationSecurityGroupId.encodeAs(
             'id',
           ),
           'network_interface_id': networkInterfaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_network_interface_application_security_group_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermNetworkInterfaceApplicationSecurityGroupAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetworkInterfaceApplicationSecurityGroupAssociation>`.
  RefTo<AzurermNetworkInterfaceApplicationSecurityGroupAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application_security_group_id` attribute.
  TfRef<String> get applicationSecurityGroupId =>
      TfRef.attribute<String>(this, 'application_security_group_id');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');
}
