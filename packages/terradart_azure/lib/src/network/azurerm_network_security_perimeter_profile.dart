// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_network_security_perimeter.dart'
    show AzurermNetworkSecurityPerimeter;

/// Sensitive field paths for `azurerm_network_security_perimeter_profile`.
const Set<String> _azurermNetworkSecurityPerimeterProfileSensitive = <String>{};

/// Factory wrapper for `azurerm_network_security_perimeter_profile`.
final class AzurermNetworkSecurityPerimeterProfile extends Resource {
  AzurermNetworkSecurityPerimeterProfile(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermNetworkSecurityPerimeter> networkSecurityPerimeterId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'network_security_perimeter_id': networkSecurityPerimeterId.encodeAs(
             'id',
           ),
         },
       );

  static const String tfType = 'azurerm_network_security_perimeter_profile';

  @override
  Set<String> get sensitiveFields =>
      _azurermNetworkSecurityPerimeterProfileSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermNetworkSecurityPerimeterProfile>`.
  RefTo<AzurermNetworkSecurityPerimeterProfile> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `network_security_perimeter_id` attribute.
  TfRef<String> get networkSecurityPerimeterId =>
      TfRef.attribute<String>(this, 'network_security_perimeter_id');
}
